package explorer

import java.io.ByteArrayOutputStream
import java.nio.file.Files
import java.time.Instant

fun main() {
    fun workout(km:Int,type:Int=1)=WeekSession(type,0,"",km.toDouble(),emptyList(),true,emptyList(),emptyList())
    fun ref(n:Int,type:String="RUNNING")=SessionRef(type,Instant.ofEpochSecond(n.toLong()),"record-$n")
    val a=ref(1)
    val b=ref(2)
    val c=ref(3)
    val records=listOf(a,b,c)
    fun pins(vararg refs:SessionRef)=refs.map(::recordToken).toSet()
    fun solve(work:List<WeekSession>,dist:List<Int>,explicit:List<Set<String>> = List(work.size){ emptySet() },
              refs:List<SessionRef> = records.take(dist.size),manual:List<Boolean> = List(work.size){false}):DayMatch {
        val data=refs.zip(dist).associate { (r,m) -> recordToken(r) to Measurement(m.toDouble(),100L) }
        return PlanMatching.match(DayWorkouts.pack(work),refs.reversed(),data,explicit,manual,List(work.size){null}) { type,sport,_ ->
            (type==5)==(sport=="OTHER")
        }
    }
    val five=workout(5)
    val fast=workout(3,3)
    val pair=listOf(five,fast)
    check(solve(pair,listOf(3000)).checked==listOf(false,true))
    check(solve(pair,listOf(3000,5000)).links==listOf(listOf(b),listOf(a)))
    check(solve(listOf(five,workout(5,3)),listOf(5000)).checked==listOf(true,false))
    check(solve(listOf(five,workout(10)),listOf(10000)).checked==listOf(false,true))
    check(solve(pair,listOf(5001,5100)).links==listOf(listOf(a),listOf(b)))
    check(solve(pair,listOf(3000,3001,5000)).links==listOf(listOf(c),listOf(a)))
    check(solve(pair,listOf(4999,3000)).checked==listOf(false,true))
    check(solve(pair,listOf(5000,3000)).checked.all { it })
    val long=listOf(workout(15))
    val split=listOf(9000,6000)
    check(!solve(long,split).checked.single())
    val combined=listOf(pins(a,b))
    check(solve(long,split,combined).checked.single())
    check(!solve(long,listOf(9000,5999),combined).checked.single())
    check(!solve(long,emptyList(),combined).checked.single())
    check(solve(long,split,combined).links.single()==listOf(a,b))
    check(!solve(long,split,combined,listOf(a,a)).checked.single())
    LocalWorkouts.removed=setOf("uid:${b.uid}:${b.start}")
    check(!solve(long,split,combined).checked.single())
    LocalWorkouts.removed=emptySet()
    val priority=listOf(pins(a),emptySet())
    val fixed=solve(pair,listOf(3000,5000),priority)
    check(fixed.checked==listOf(false,true) && fixed.owner(recordToken(a))==0)
    val draft=PlanMatching.change(priority,1,pins(a))
    check(priority[0]==pins(a) && draft[0].isEmpty())
    check(solve(pair,listOf(3000,5000),draft).checked.all { it })
    check(solve(pair,listOf(3000,5000),PlanMatching.change(priority,0,emptySet())).checked.all { it })
    check(solve(pair,listOf(3000),priority,manual=listOf(true,false)).checked==listOf(true,false))
    val strength=listOf(ref(1,"OTHER"),ref(2,"OTHER"))
    check(solve(listOf(workout(0,5)),listOf(0,0),listOf(pins(*strength.toTypedArray())),strength).links.single().size==1)
    check(solve(listOf(workout(0)),listOf(0)).checked.single())
    val root=Files.createTempDirectory("linked-workouts").toFile()
    try {
        val key="linked:"+long.single().identity!!.id
        val out=ByteArrayOutputStream()
        Backup.full(root,{ if(it=="week-plan") mapOf(key to PlanMatching.encode(combined.single())) else emptyMap<String,String>() },{out})
        var restored=false
        Restore.full(out.toByteArray().inputStream(),setOf(Part.PLANS),root) { stores ->
            val saved=PlanMatching.decode(stores.getValue("week-plan")[key] as String)
            check(solve(long,split,listOf(saved)).checked.single())
            restored=true
        }
        check(restored)
    } finally { root.deleteRecursively() }
    println("Distance matching, sync, corrections, conflicts, manual combinations, exclusions and restore passed")
}
