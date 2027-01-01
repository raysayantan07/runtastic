package explorer

import java.io.ByteArrayOutputStream
import java.nio.file.Files
import java.time.Instant
import java.time.LocalDate

fun main() {
    val start=LocalDate.parse("2026-12-28")
    fun session(type:Int)=WeekSession(type,30,"",0.0,emptyList(),true,emptyList(),emptyList())
    fun ids(day:WeekSession)=DayWorkouts.all(day).map { it.identity!!.id }
    val run=session(1)
    val gym=session(5)
    val speed=session(4)
    val day=DayWorkouts.pack(listOf(run,gym,speed))
    Identity.schedule(day,start,0)
    val first=SessionRef("RUNNING",Instant.ofEpochSecond(1),"a")
    val second=SessionRef("RUNNING",Instant.ofEpochSecond(2),"b")
    val links=mapOf(ids(run).first() to recordToken(first),ids(speed).first() to recordToken(second))
    fun matches(w:WeekSession)=assignRecords(w,listOf(second,first),ids(w).map { links[it] }) { t,s,_ -> t!=5 && s=="RUNNING" }
    check(matches(day)==listOf(first,null,second))
    val deleted=DayWorkouts.remove(day,1)
    check(matches(deleted)==listOf(first,second))
    check(matches(DayWorkouts.remove(deleted,0))==listOf(second))
    val inserted=DayWorkouts.pack(listOf(session(1),speed,run))
    check(matches(inserted)==listOf(null,second,first))
    check(ids(DayWorkouts.pack(listOf(run,run))).distinct().size==2)
    val duplicate=Program(start,30,mapOf(0 to day,2 to day))
    val copy=duplicate.days.getValue(2)
    check(Identity.samePrescription(copy,day))
    check(ids(copy).none { it in ids(day) } && copy.identity!!.originalDate==start.plusDays(2))
    val edited=DayWorkouts.primary(deleted,session(5))
    check(ids(edited)==ids(deleted) && matches(edited)==listOf(null,second))
    val moved=DayWorkouts.swap(listOf(day,session(0)),0,1,2,0)
    Identity.schedule(moved[1],start,1)
    check(ids(moved[1])==ids(speed) && moved[1].identity!!.originalDate==start)
    check(DayWorkouts.swap(moved,0,1,-1,-1)[0].identity==speed.identity)
    val legacy="""{"start":"$start","months":1,"name":"fixture","workouts":[{"week":1,"day":1,"type":"easy"},{"week":1,"day":2,"type":"intervals"}]}"""
    val (changes,ticks)=Identity.migrate(mapOf("program0" to legacy,"selected" to 0),mapOf(start.toString() to true))
    val raw=changes.getValue("program0")
    check(Identity.migrate(changes,ticks)==(emptyMap<String,String>() to emptyMap<String,Boolean>()))
    fun load(data:String)=Program(start,30,mapOf(0 to session(1),1 to session(4))).also { Identity.restore(it,data) }
    val plan=load(raw)
    check(ticks==mapOf(Identity.key(plan.days.getValue(0),"") to true))
    val mixed="""{"start":"$start","months":1,"name":"multi","workouts":[{"week":1,"day":1,"type":"easy"},{"week":1,"day":1,"type":"intervals"},{"week":1,"day":2,"type":"rest"}]}"""
    val (legacyDays,ambiguous)=Identity.migrate(mapOf("program2" to mixed,"selected" to 2),mapOf(start.toString() to true))
    check(ambiguous.isEmpty() && "workoutId" in legacyDays.getValue("program2"))
    val sorted=DayWorkouts.pack(listOf(speed,run))
    val json=Identity.serialize(Program(start,30,mapOf(0 to sorted,1 to session(0))),mixed)
    val reloaded=Program(start,30,mapOf(0 to DayWorkouts.pack(listOf(session(4),session(1))),1 to session(0)))
    Identity.restore(reloaded,json)
    check(ids(reloaded.days.getValue(0))==ids(sorted) && matches(reloaded.days.getValue(0))==listOf(second,first))
    val checked=assignRecords(sorted,listOf(first),manual=listOf(true,false)) { _,_,_->true }
    check(checked==listOf(null,first))
    val a=load(Identity.strip(raw))
    val b=load(Identity.strip(raw))
    check((listOf(plan,a,b).flatMap { it.days.values }.map { it.identity }).distinct().size==6)
    val packed=Identity.serialize(Program(start,30,mapOf(0 to run,1 to moved[1])),legacy)
    val key=Identity.key(run,"")
    val stores=mapOf("week-plan" to mapOf("program0" to packed,"match:"+speed.identity!!.id to recordToken(second)),
                     "weekly-completion" to mapOf(key to true))
    val root=Files.createTempDirectory("identity").toFile()
    try {
        val zip=ByteArrayOutputStream()
        Backup.full(root,{ stores[it].orEmpty() },{ zip })
        var verified=false
        Restore.full(zip.toByteArray().inputStream(),setOf(Part.PLANS),root) { restored ->
            val saved=restored.getValue("week-plan")
            val days=load(saved.getValue("program0") as String).days
            check(days.getValue(1).identity!!.originalDate==start)
            check(saved["match:"+days.getValue(1).identity!!.id]==recordToken(second))
            check(restored.getValue("weekly-completion")[Identity.key(days.getValue(0),"")]==true)
            verified=true
        }
        check(verified)
    } finally { root.deleteRecursively() }
    println("Workout identity, matching, legacy migration, independent imports and ZIP restore passed")
}
