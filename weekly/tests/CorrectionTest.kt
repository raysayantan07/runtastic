package explorer
import java.time.*

fun main(){
    val start=Instant.parse("2001-01-01T12:00:00Z")
    val key="uid:SamsungTEST:$start"
    val date=LocalDate.parse("2001-01-01")
    val month=YearMonth.from(date)
    fun effort(at:Instant,m:Double?)=Effort(at,1800.0,m,140.0,160.0,45.0,170.0,300.0)
    fun raw(vararg samples:Effort)=mapOf(month to mapOf(date to DayRuns(samples.map { SessionRef("RUNNING") }, samples.sumOf { it.meters ?: 0.0 },samples.toList())))
    val before=raw(effort(start,4500.0))
    val edits=Corrections.index(mapOf(key to 5000))
    check(edits[start]==5000)
    check(Corrections.index(mapOf("time:$start:RUNNING" to 5000))==edits)
    check(Corrections.index(mapOf(key to 5000,"uid:another:$start" to 6000)).isEmpty())
    fun result(data:HeatMap)=Corrections.project(data,edits).getValue(month).getValue(date)
    val corrected=result(before)
    check(corrected.meters==5000.0)
    val sample=corrected.efforts.single() as Effort
    check(sample.meters==5000.0 && sample.hr==140.0 && sample.kcal==300.0)
    check(Math.round(sample.seconds!!*1000/sample.meters)==360L)
    check(result(raw(effort(start,null))).meters==5000.0)
    check(result(raw(effort(start,4500.0),effort(start.plusSeconds(7200),2400.0))).meters==7400.0)
    check(Corrections.project(before,emptyMap()).getValue(month).getValue(date).meters==4500.0)
    println("Correction index, pace, same-day sessions, missing distance, reset passed")
}
