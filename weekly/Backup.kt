package explorer
import java.io.*
import java.time.Instant
import java.util.zip.*
import org.json.*

enum class Part(val label:String,vararg val stores:String) {
    PLANS("Workout plans","week-plan","calendar-overrides","weekly-completion"),
    RACES("Races, links & photos"),
    EDITS("Workout distance edits","run-distances"),
    CARDS("Unlocked milestones","earned-cards"),
    STREAKS("Streak history","streak-days")
}

object Backup {
    fun full(root:File,read:(String)->Map<String,*>,out:()->OutputStream)=archive(null,root,read,out)

    fun write(plans:Boolean, filesDir:File, readStore:(String)->Map<String,*>, output:()->OutputStream)=archive(plans,filesDir,readStore,output)

    private fun archive(plans:Boolean?, filesDir:File, readStore:(String)->Map<String,*>, output:()->OutputStream) {
        val full=plans==null
        val manifest = JSONObject().put("format","Runtastic").put("schema",if(full) 2 else 1)
            .put("created",Instant.now().toString()).put("category",if(full) "complete" else if(plans==true) "workout-plans" else "my-races")
        val album = File(filesDir,"race-album")
        val files = if(plans!=true && album.exists()) {
            (album.listFiles() ?: throw IOException()).filter {
                it.isFile && it.extension.lowercase() in setOf("finish","jpg","jpeg","png","webp")
            }
        } else emptyList()
        val prefs = JSONObject()
        val stores=if(full) Part.values().flatMap { it.stores.toList() } else Part.PLANS.stores.toList()
        if(plans!=false) for(store in stores) {
            val values = JSONObject()
            val raw=readStore(store)
            val data=if(store=="run-distances") {
                val indexed=Corrections.index(raw)
                require(raw.keys.all { Corrections.start(it) in indexed.keys })
                indexed.mapKeys { "time:${it.key}:RUNNING" }
            } else raw
            for((key,value) in data) {
                val type = when(value) {
                    is String -> "string"
                    is Boolean -> "boolean"
                    is Int -> "int"
                    is Long -> "long"
                    is Float -> "float"
                    is Set<*> -> "stringSet"
                    else -> throw IOException()
                }
                values.put(key,JSONObject().put("type",type).put("value",if(value is Set<*>) JSONArray(value) else value.toString()))
            }
            prefs.put(store,values)
        }
        manifest.put("files",JSONArray(files.map { "race-album/"+it.name }))
        if(full) {
            ProgressArchive.validate(Part.PLANS.stores.associateWith(readStore))
            require(files.size<=9999 && files.sumOf { it.length() }+prefs.toString(2).toByteArray().size+1048576L<2147483648L)
            require(files.all { it.length()<=if(it.extension=="finish") 16777216L else 67108864L })
            require(prefs.toString(2).toByteArray().size<=16777216)
            files.filter { it.extension=="finish" }.forEach(Restore::validate)
        }
        val stream = output()
        ZipOutputStream(BufferedOutputStream(stream)).use { zip ->
            fun json(name:String, obj:JSONObject) {
                zip.putNextEntry(ZipEntry(name))
                zip.write(obj.toString(2).toByteArray(Charsets.UTF_8))
                zip.closeEntry()
            }
            json("manifest.json",manifest)
            if(full) json("data.json",prefs) else if(plans==true) json("workout-plans.json",prefs)
            for(file in files) {
                zip.putNextEntry(ZipEntry("race-album/"+file.name))
                file.inputStream().use { it.copyTo(zip) }
                zip.closeEntry()
            }
        }
    }
}

// Only store earned evidence. Re-evaluating the live data can add new awards.
object ProgressArchive {
    fun encode(cards:List<Medal>)=cards.filter { it.serial>0 && it.count>0 }.associate {
        it.serial.toString() to JSONArray(listOf(it.family,it.title,it.count,it.result,it.note)).toString()
    }
    fun combine(cards:List<Medal>,saved:Map<String,*>):List<Medal> = cards.map { card ->
        val value=saved[card.serial.toString()] as? String ?: return@map card
        val data=JSONArray(value)
        if(card.family!=data.getString(0) || card.title!=data.getString(1)) return@map card
        val count=data.getInt(2)
        if(card.family.startsWith("YEARLY") && card.count>0) {
            val years=(card.note.split("  ·  ")+data.getString(4).split("  ·  ")).distinct().sorted()
            card.copy(count=years.size,note=years.joinToString("  ·  "))
        } else if(count>card.count) card.copy(count=count,result=data.getString(3),note=data.getString(4)) else card
    }
    private val result=Regex("[01]:(Done|Bonus|Protected|Missed|Rest|Pending|Upcoming)")
    fun validate(stores:Stores) {
        // Android's typed preference getters throw on mismatched values at startup.
        for((key,value) in stores["week-plan"].orEmpty()) {
            if(key=="selected") require(value is Int)
            if(key in listOf("program","past","breaks","undo")) require(value is String)
        }
        require(stores["weekly-completion"].orEmpty().values.all { it is Boolean })
        require(stores["calendar-overrides"].orEmpty().values.all { it is String })
        for((key,value) in stores["run-distances"].orEmpty()) {
            require(Corrections.start(key)!=null && value is Int && value in 1..9999999)
        }
        for((key,value) in stores["earned-cards"].orEmpty()) {
            val row=JSONArray(value as String)
            require(key.toInt() in 1..10000 && row.length()==5 && row.getInt(2) in 1..100000)
            for(i in listOf(0,1,3,4)) require((row.get(i) as String).length<=4096)
        }
        for((key,value) in stores["streak-days"].orEmpty()) {
            java.time.LocalDate.parse(key)
            require(value is String && value.matches(result))
        }
    }
}

// Finish the archive before ACTION_CREATE_DOCUMENT can create a public file.
object PreparedBackup {
    fun build(cache:File,root:File,read:(String)->Map<String,*>):File {
        val file=File.createTempFile("runtastic-export-", ".zip",cache)
        try {
            Backup.full(root,read) { file.outputStream() }
            ZipFile(file).use { zip ->
                for(name in listOf("manifest.json","data.json")) {
                    check((zip.getEntry(name)?.size ?: 0L)>0)
                }
                val buffer=ByteArray(65536)
                for(entry in zip.entries().asSequence()) {
                    val crc=CRC32()
                    var length=0L
                    zip.getInputStream(entry).use { input ->
                        while(true) {
                            val n=input.read(buffer)
                            if(n<0) break
                            crc.update(buffer,0,n)
                            length+=n
                        }
                    }
                    check(length==entry.size && crc.value==entry.crc)
                }
            }
            return file
        } catch(e:Throwable) {
            file.delete()
            throw e
        }
    }

    // A provider can accept a write and still expose an empty or truncated file.
    fun save(file:File,output:()->OutputStream,reopen:()->InputStream):Long {
        val length=file.length()
        check(length>0)
        val digest=java.security.MessageDigest.getInstance("SHA-256")
        file.inputStream().use { source ->
            java.security.DigestOutputStream(output().buffered(),digest).use {
                check(source.copyTo(it,65536)==length)
            }
        }
        val expected=digest.digest()
        reopen().use { source ->
            val buffer=ByteArray(65536)
            var total=0L
            while(true) {
                val n=source.read(buffer)
                if(n<0) break
                total+=n
                check(total<=length)
                digest.update(buffer,0,n)
            }
            check(total==length && expected.contentEquals(digest.digest()))
        }
        return length
    }
}
