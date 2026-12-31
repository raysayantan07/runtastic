package explorer

import java.time.Instant

fun main() {
    fun session(type:Int)=WeekSession(type,30,"",0.0,emptyList(),true,emptyList(),emptyList())
    fun record(id:String,time:Long,type:String="RUNNING")=SessionRef(type,Instant.ofEpochSecond(time),id)
    fun match(day:WeekSession,vararg refs:SessionRef)=assignRecords(day,refs.toList()) { t,sport,title ->
        if(t==5) sport=="OTHER" && title!="Other workout (auto)" else sport=="RUNNING"
    }
    val run=record("r",10)
    val strength=record("s",20,"OTHER")
    val mixed=DayWorkouts.pack(listOf(session(1),session(5)))
    check(match(mixed,run)==listOf(run,null))
    check(match(mixed,strength)==listOf(null,strength))
    check(match(mixed,run,SessionRef("OTHER",strength.start,"s","Other workout (auto)"))==listOf(run,null))
    check(match(mixed,strength,run)==listOf(run,strength))
    val double=DayWorkouts.pack(listOf(session(1),session(2)))
    val later=record("b",40)
    check(match(double,later,run)==listOf(run,later))
    check(match(double,run,record("r",10))==listOf(run,null))
    check(match(double,SessionRef("RUNNING",run.start),SessionRef("RUNNING",run.start)).last()==null)
    val moved=DayWorkouts.swap(listOf(mixed,session(0)),0,1,1,0)
    check(match(moved[0],run)==listOf(run))
    check(match(moved[1])==listOf(null))
    check(match(moved[1],strength)==listOf(strength))
    println("Per-session checkoff, partial days, duplicate records and rescheduling passed")
}
