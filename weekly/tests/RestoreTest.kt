package explorer
import java.io.*
import java.nio.file.Files
import java.time.Instant

class Finish(val id:String="one", val photos:List<String> = listOf("one.jpg"),
    val details:List<String> = emptyList(), val bib:String="", val start:Instant=Instant.now(),
    val route:DoubleArray=doubleArrayOf(0.1), val name:String="Run", val day:String="2026-01-01",
    val city:String?=null,val wave:String="",val category:String="",val startText:String=""):Serializable

fun main(){
    val root=Files.createTempDirectory("restore").toFile()
    try {
        val stores=mapOf("week-plan" to mapOf("a" to "run","b" to 2,"c" to 3L,"d" to 4f),
            "weekly-completion" to mapOf("done" to true),"calendar-overrides" to mapOf("changes" to setOf("x")))
        val album=File(root,"race-album").apply { mkdir() }
        File(album,"one.jpg").writeText("image")
        val record=File(album,"one.finish")
        ObjectOutputStream(record.outputStream()).use { it.writeObject(Finish()) }
        fun zip(plan:Boolean):ByteArray {
            val out=ByteArrayOutputStream()
            Backup.write(plan,root,{ stores.getValue(it) },{out})
            return out.toByteArray()
        }
        val plan=zip(true)
        val races=zip(false)
        record.writeText("bad")
        val invalid=zip(false)
        var saved:Stores?=null
        fun apply(bytes:ByteArray,plans:Boolean)=Restore.apply(bytes.inputStream(),plans,root){saved=it}
        check(runCatching { apply(races,true) }.isFailure)
        check(runCatching { apply(plan,false) }.isFailure)
        check(runCatching { apply(plan.copyOf(45),true) }.isFailure)
        check(runCatching { apply(invalid,false) }.isFailure)
        check(saved==null && record.readText()=="bad")
        apply(plan,true)
        check(saved==stores && record.readText()=="bad")
        apply(races,false)
        check(ObjectInputStream(record.inputStream()).use { it.readObject() } is Finish)
        check(File(album,"one.jpg").readText()=="image")
        println("Restore tests passed")
    } finally { root.deleteRecursively() }
}
