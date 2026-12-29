package explorer

import java.io.*
import java.nio.file.Files
import java.time.*

fun main() {
    val root=Files.createTempDirectory("unified").toFile()
    try {
        val album=File(root,"race-album").apply { mkdir() }
        val photo=File(album,"one.jpg")
        photo.writeText("original")
        val instant=Instant.parse("2026-03-01T09:00:00Z")
        ObjectOutputStream(File(album,"one.finish").outputStream()).use { it.writeObject(Finish(start=instant)) }
        val cards=medals(listOf(ResultRun(LocalDate.parse("2026-03-01"),instant,5.0,1758.0)),0,0,14,emptyList())
        val stores:Stores=mapOf(
            "week-plan" to mapOf("selected" to 1,"program" to "plan"),
            "calendar-overrides" to mapOf("breaks" to "break","reschedule" to "swap"),
            "weekly-completion" to mapOf("entry" to true),
            "run-distances" to mapOf("uid:private-id:$instant" to 5020),
            "earned-cards" to ProgressArchive.encode(cards),
            "streak-days" to mapOf("2026-03-01" to "1:Done","2026-03-02" to "0:Protected")
        )
        for(invalid in listOf(
            mapOf("week-plan" to mapOf("selected" to "1")),
            mapOf("streak-days" to mapOf("2026-03-01" to "1:invalid")),
            mapOf("run-distances" to mapOf("time:$instant:RUNNING" to -1))
        )) check(runCatching { ProgressArchive.validate(invalid) }.isFailure)
        val cache=File(root,"private").apply { mkdir() }
        val file=PreparedBackup.build(cache,root,stores::getValue)
        val output=ByteArrayOutputStream()
        check(PreparedBackup.save(file,{ output },{ output.toByteArray().inputStream() })==file.length())
        val bytes=output.toByteArray()
        check(bytes.isNotEmpty())
        for(broken in listOf(ByteArray(0),bytes.copyOf(90),ByteArray(bytes.size))) {
            check(runCatching { PreparedBackup.save(file,{ ByteArrayOutputStream() },{ broken.inputStream() }) }.isFailure)
        }
        check(runCatching { PreparedBackup.save(file,{ throw IOException() },{ bytes.inputStream() }) }.isFailure)
        file.delete()
        check(runCatching { PreparedBackup.build(cache,root) { throw IOException() } }.isFailure)
        check(cache.listFiles()!!.isEmpty())
        println("Verified saved ZIP, rejected empty, truncated and corrupt output, cleaned failed staging")
        val parts=Part.values()
        for(mask in 1..31) {
            photo.writeText("current")
            val selected=parts.filterIndexed { i,_ -> mask and (1 shl i)!=0 }.toSet()
            var saved:Stores=emptyMap()
            Restore.full(bytes.inputStream(),selected,root) { saved=it }
            check(saved.keys==selected.flatMap { it.stores.toList() }.toSet())
            for((key,value) in saved) {
                if(key=="run-distances") check(value==mapOf("time:$instant:RUNNING" to 5020))
                else check(stores[key]==value)
            }
            check(photo.readText()==if(Part.RACES in selected) "original" else "current")
        }
        val record=ObjectInputStream(File(album,"one.finish").inputStream()).use { it.readObject() as Finish }
        check(record.start==instant)
        val recovered=ProgressArchive.combine(medals(emptyList(),0,0,0,emptyList()),stores.getValue("earned-cards"))
        check(recovered.filter { it.count>0 }==cards.filter { it.count>0 })
        photo.writeText("live")
        check(runCatching { Restore.full(bytes.inputStream(),parts.toSet(),root) { throw IOException() } }.isFailure)
        check(photo.readText()=="live")
        check(runCatching { Restore.full(bytes.inputStream(),emptySet(),root) {} }.isFailure)
        var changed=false
        check(runCatching { Restore.full(bytes.copyOf(145).inputStream(),parts.toSet(),root) { changed=true } }.isFailure)
        check(!changed && photo.readText()=="live")
        println("All 31 category selections, linked race, progress evidence and rollback passed")
    } finally { root.deleteRecursively() }
}
