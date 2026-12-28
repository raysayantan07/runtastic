package explorer

import android.content.*
import android.content.pm.*
import android.os.*
import java.io.*
import java.net.*
import java.security.MessageDigest
import java.util.concurrent.atomic.AtomicBoolean
import javax.net.ssl.HttpsURLConnection

object Updates {
    private val checking=AtomicBoolean()
    private val main=Handler(Looper.getMainLooper())
    private val listeners=mutableSetOf<()->Unit>()
    fun listen(callback:()->Unit) { listeners.add(callback) }
    fun forget(callback:()->Unit) { listeners.remove(callback) }
    private fun changed()=main.post { listeners.toList().forEach { it() } }
    fun prefs(c:Context)=c.getSharedPreferences("software-update",Context.MODE_PRIVATE)
    fun installed(c:Context)=c.packageManager.getPackageInfo(c.packageName,PackageManager.GET_SIGNING_CERTIFICATES)
    fun latest(c:Context)=runCatching { ReleaseInfo.latest(prefs(c).getString("metadata","[]")!!) }.getOrNull()
    fun busy()=checking.get()
    fun folder(c:Context)=File(c.cacheDir,"updates")
    @JvmStatic fun launch(context:Context) {
        val c=context.applicationContext
        Thread {
            runCatching {
                val code=installed(c).longVersionCode
                val stale=System.currentTimeMillis()-86400000L
                folder(c).listFiles()?.forEach { file ->
                    val obsolete=file.extension=="apk" && (file.nameWithoutExtension.toLongOrNull() ?: Long.MAX_VALUE)<=code
                    if(obsolete || (file.extension=="part" && file.lastModified()<stale)) file.delete()
                }
                if(prefs(c).getBoolean("auto",true)) check(c,false)
            }
        }.start()
    }
    private fun connection(url:String)= (URL(url).openConnection() as HttpsURLConnection).apply {
        connectTimeout=12000
        readTimeout=18000
        setRequestProperty("User-Agent","Runtastic-Android")
        setRequestProperty("Accept-Encoding","identity")
        useCaches=false
    }
    fun check(context:Context,manual:Boolean) {
        val c=context.applicationContext
        val p=prefs(c)
        val now=System.currentTimeMillis()
        if(!manual && now-p.getLong("attempt",0) in 0 until ReleaseInfo.INTERVAL) return
        if(now<p.getLong("retry",0) || !checking.compareAndSet(false,true)) return
        p.edit().putLong("attempt",now).apply()
        changed()
        Thread {
            val edit=p.edit()
            try {
                val conn=connection("https://api.github.com/repos/${ReleaseInfo.REPO}/releases?per_page=15")
                conn.setRequestProperty("Accept","application/vnd.github+json")
                p.getString("etag",null)?.let { conn.setRequestProperty("If-None-Match",it) }
                try {
                    when(conn.responseCode) {
                        304 -> Unit
                        200 -> {
                            val data=conn.inputStream.bufferedReader().use { it.readText() }
                            require(data.length<900000)
                            val r=ReleaseInfo.latest(data)
                            val all=org.json.JSONArray(data)
                            if(r==null && all.length()>0) throw IOException("assets")
                            edit.putString("metadata",data).putString("etag",conn.getHeaderField("ETag"))
                        }
                        403,429 -> {
                            val retry=conn.getHeaderField("Retry-After")?.toLongOrNull()?.let { now+1000*it }
                                ?: conn.getHeaderField("X-RateLimit-Reset")?.toLongOrNull()?.times(1000)
                                ?: (now+3600000L)
                            edit.putLong("retry",retry.coerceIn(now+60000,now+86400000))
                            throw IOException("rate")
                        }
                        404 -> throw IOException("absent")
                        else -> throw IOException("server")
                    }
                    edit.putLong("checked",now).remove("error").remove("retry")
                } finally { conn.disconnect() }
            } catch(e:Exception) {
                edit.putString("error",when(e.message) {
                    "rate" -> "GitHub rate limit reached."
                    "assets" -> "No compatible APK with a checksum is available."
                    "absent" -> "Release channel unavailable."
                    else -> "Check failed. Check your connection and retry."
                })
            } finally {
                edit.apply()
                checking.set(false)
                changed()
            }
        }.start()
    }

    fun verify(c:Context,r:ReleaseInfo,file:File) {
        require(file.length()==r.size) { "Incomplete download." }
        val md=MessageDigest.getInstance("SHA-256")
        file.inputStream().use {
            val buf=ByteArray(65536)
            while(true) { val n=it.read(buf); if(n<0) break; md.update(buf,0,n) }
        }
        require(ReleaseInfo.hex(md.digest())==r.sha) { "APK checksum mismatch." }
        val pkg=c.packageManager.getPackageArchiveInfo(file.absolutePath,PackageManager.GET_SIGNING_CERTIFICATES)
            ?: error("Invalid Android package.")
        val current=installed(c)
        fun signer(info:PackageInfo)=ReleaseInfo.hex(MessageDigest.getInstance("SHA-256").digest(
            info.signingInfo?.apkContentsSigners?.singleOrNull()?.toByteArray() ?: error("Unrecognized signature.")))
        require(signer(current)==ReleaseInfo.CERT && signer(pkg)==ReleaseInfo.CERT) { "Signing certificate mismatch." }
        require(r.compatible(pkg.packageName,current.longVersionCode,pkg.longVersionCode,pkg.versionName,
            signer(pkg),Build.VERSION.SDK_INT,pkg.applicationInfo?.minSdkVersion ?: Int.MAX_VALUE)) { "Incompatible package or version." }
    }

    class Download(val r:ReleaseInfo) {
        @Volatile var cancelled=false
        @Volatile private var active:HttpsURLConnection?=null
        fun cancel() { cancelled=true; Thread { active?.disconnect() }.start() }
        fun fetch(c:Context,progress:(Long)->Unit):File {
            val dir=folder(c).apply { mkdirs() }
            val file=File(dir,"${r.code}.apk")
            if(file.exists()) {
                if(runCatching { verify(c,r,file) }.isSuccess) return file
                file.delete()
            }
            require(dir.usableSpace>r.size*2+16*1024*1024) { "Free up storage and retry." }
            val tmp=File.createTempFile("${r.code}.",".part",dir)
            try {
                val conn=connection(r.url)
                active=conn
                require(conn.responseCode==200) { "Download unavailable. Check for updates again." }
                var bytes=0L
                var last=-1L
                conn.inputStream.use { input ->
                    tmp.outputStream().use { out ->
                        val buf=ByteArray(65536)
                        while(!cancelled) {
                            val n=input.read(buf)
                            if(n<0) break
                            bytes+=n
                            require(bytes<=r.size) { "Unexpected file size." }
                            out.write(buf,0,n)
                            if(bytes*100/r.size!=last) { last=bytes*100/r.size; progress(bytes) }
                        }
                    }
                }
                check(!cancelled)
                verify(c,r,tmp)
                check(!cancelled)
                if(!tmp.renameTo(file)) throw IOException()
                return file
            } finally { tmp.delete(); active?.disconnect(); active=null }
        }
    }
}
