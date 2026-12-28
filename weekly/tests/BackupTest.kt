package explorer
import java.io.*
import java.util.zip.*
import org.json.JSONObject
import java.nio.file.Files

fun main() {
    val root = Files.createTempDirectory("backup-test").toFile()
    val album = File(root,"race-album").apply { mkdir() }
    val names = listOf("race.finish","photo.jpg","bib.png")
    for(n in names+"race.tmp") File(album,n).writeBytes(byteArrayOf(0,1,-1,4))
    val stores = mapOf("weekly-completion" to mapOf("2026-01-01" to true),
        "week-plan" to mapOf("program" to "5K · strides","selected" to 12,"past" to setOf("a","b")),
        "calendar-overrides" to mapOf("breaks" to "[1,2]"))
    for(plans in listOf(true,false)) {
        val file = File(root,"test.zip")
        Backup.write(plans,root,{ check(plans); stores.getValue(it) },{ file.outputStream() })
        ZipFile(file).use { zip ->
            fun bytes(name:String) = zip.getInputStream(zip.getEntry(name)).readBytes()
            val metadata = JSONObject(String(bytes("manifest.json")))
            check(metadata.getInt("schema")==1)
            if(plans) {
                check(zip.size()==2)
                val data = JSONObject(String(bytes("workout-plans.json")))
                check(data.getJSONObject("weekly-completion").getJSONObject("2026-01-01").getString("value")=="true")
                check(data.getJSONObject("week-plan").getJSONObject("program").getString("value")=="5K · strides")
                check(data.getJSONObject("week-plan").getJSONObject("past").getJSONArray("value").length()==2)
                check(data.getJSONObject("calendar-overrides").getJSONObject("breaks").getString("value")=="[1,2]")
            } else {
                check(zip.size()==4)
                names.forEach { check(bytes("race-album/"+it).contentEquals(File(album,it).readBytes())) }
            }
        }
    }
    check(runCatching { Backup.write(true,root,{stores.getValue(it)},{throw IOException()}) }.isFailure)
    root.deleteRecursively()
    println("Passed both ZIP round trips, category separation, temporary file exclusion and write failure.")
}
