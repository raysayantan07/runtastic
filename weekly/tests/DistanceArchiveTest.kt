package explorer
import java.time.Instant
import java.io.ByteArrayOutputStream

fun main() {
    val start=Instant.parse("2025-08-01T04:05:06.123Z")
    val key="uid:first:$start"
    val next="uid:second:$start"
    val values=mapOf(key to 5000,"time:${start.plusSeconds(7200)}:RUNNING" to 7000)
    check(Corrections.aliases(next,values)==listOf(key))
    val bytes=ByteArrayOutputStream().also { DistanceArchive.write(it,values) }.toByteArray()
    val restored=DistanceArchive.merge(bytes.inputStream(),emptyMap<String,Int>())
    check(Corrections.index(restored)==Corrections.index(values))
    check(Corrections.aliases(next,restored)==listOf("time:$start:RUNNING"))
    check(DistanceArchive.merge(bytes.inputStream(),restored).isEmpty())
    val current=mapOf(next to 5100)
    val merged=current+DistanceArchive.merge(bytes.inputStream(),current)
    check(merged.size==2 && Corrections.index(merged)[start]==5100)
    check(runCatching { DistanceArchive.merge(bytes.copyOf(55).inputStream(),current) }.isFailure)
    check(runCatching { DistanceArchive.write(ByteArrayOutputStream(),mapOf(key to -1)) }.isFailure)
    println("Distance backup, changed ID, collision protection and corrupt input checks passed")
}
