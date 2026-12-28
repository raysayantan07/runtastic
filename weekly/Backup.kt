package explorer
import java.io.*
import java.time.Instant
import java.util.zip.*
import org.json.*

object Backup {
    fun write(plans:Boolean, filesDir:File, readStore:(String)->Map<String,*>, output:()->OutputStream) {
        val manifest = JSONObject().put("format","Runtastic").put("schema",1)
            .put("created",Instant.now().toString()).put("category",if(plans) "workout-plans" else "my-races")
        val album = File(filesDir,"race-album")
        val files = if(!plans && album.exists()) {
            (album.listFiles() ?: throw IOException()).filter {
                it.isFile && it.extension.lowercase() in setOf("finish","jpg","jpeg","png","webp")
            }
        } else emptyList()
        val prefs = JSONObject()
        if(plans) for(store in listOf("week-plan","calendar-overrides","weekly-completion")) {
            val values = JSONObject()
            for((key,value) in readStore(store)) {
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
        val stream = output()
        ZipOutputStream(BufferedOutputStream(stream)).use { zip ->
            fun json(name:String, obj:JSONObject) {
                zip.putNextEntry(ZipEntry(name))
                zip.write(obj.toString(2).toByteArray(Charsets.UTF_8))
                zip.closeEntry()
            }
            json("manifest.json",manifest)
            if(plans) json("workout-plans.json",prefs)
            for(file in files) {
                zip.putNextEntry(ZipEntry("race-album/"+file.name))
                file.inputStream().use { it.copyTo(zip) }
                zip.closeEntry()
            }
        }
    }
}
