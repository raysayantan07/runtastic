package explorer

import org.json.*
import java.time.Instant
import java.util.Locale

data class ReleaseInfo(val version:String,val code:Int,val date:String,val size:Long,
                       val notes:String,val url:String,val sha:String) {
    companion object {
        const val REPO="raysayantan07/runtastic"
        const val ID="dev.running.explorer.beta"
        const val CERT="0f5185d85be0176b0fb69609e36d1d923b43a06564dd672a155206480a102d63"
        const val INTERVAL=12*60*60*1000L
        fun code(tag:String):Int?=Regex("v0\\.([1-9][0-9]{0,8})").matchEntire(tag)?.groupValues?.get(1)?.toIntOrNull()
        fun latest(json:String):ReleaseInfo? {
            val releases=JSONArray(json)
            var best:ReleaseInfo?=null
            for(i in 0 until releases.length()) {
                val item=releases.optJSONObject(i) ?: continue
                if(item.optBoolean("draft")) continue
                val tag=item.optString("tag_name")
                val n=code(tag) ?: continue
                if(n<141 || n<=(best?.code ?: 0)) continue
                val date=item.optString("published_at")
                if(runCatching { Instant.parse(date) }.isFailure) continue
                val assets=item.optJSONArray("assets") ?: continue
                val name="Runtastic-$tag.apk"
                val url="https://github.com/$REPO/releases/download/$tag/$name"
                for(j in 0 until assets.length()) {
                    val a=assets.optJSONObject(j) ?: continue
                    val size=a.optLong("size")
                    val digest=a.optString("digest").lowercase(Locale.ROOT)
                    if(a.optString("name")!=name || a.optString("browser_download_url")!=url ||
                       size !in 1L..268435456L || !digest.matches(Regex("sha256:[a-f0-9]{64}"))) continue
                    best=ReleaseInfo(tag.drop(1),n,date.take(10),size,
                        item.optString("body","").take(8000).ifBlank { "No notes supplied." },url,digest.substring(7))
                    break
                }
            }
            return best
        }
        fun hex(bytes:ByteArray)=bytes.joinToString("") { "%02x".format(it.toInt() and 255) }
    }
    fun compatible(id:String,installed:Long,incoming:Long,name:String?,certificate:String,
                   sdk:Int,minimum:Int)=id==ID && installed<incoming && incoming==code.toLong() &&
                   name==version && certificate==CERT && sdk>=minimum
}
