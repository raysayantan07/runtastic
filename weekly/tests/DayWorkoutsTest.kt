package explorer

fun main() {
    fun workout(t:Int,label:String)=WeekSession(t,30,label,5.0,listOf("squat"),true,listOf("repeat"),emptyList())
    val run=workout(1,"run")
    val gym=workout(5,"gym")
    val rest=workout(0,"rest")
    val speed=workout(4,"speed")
    val day=DayWorkouts.pack(listOf(run,gym,speed))
    fun names(s:WeekSession)=DayWorkouts.all(s).map { it.note }
    val promoted=DayWorkouts.remove(day,0)
    check(names(promoted)==listOf("gym","speed"))
    check(promoted.exercises==gym.exercises && promoted.extraWorkouts!!.single().intervals==speed.intervals)
    val remaining=DayWorkouts.remove(promoted,0)
    check(remaining.note=="speed" && remaining.extraWorkouts==null)
    check(names(DayWorkouts.remove(day,1))==listOf("run","speed"))
    check(names(day)==listOf("run","gym","speed"))
    check(runCatching { DayWorkouts.remove(remaining,0) }.isFailure)
    val week=listOf(day,workout(2,"long"),rest,rest,rest,rest,rest)
    val swapped=DayWorkouts.swap(week,1,0,0,1)
    check(names(swapped[0])==listOf("run","long","speed"))
    check(swapped[1].exercises==gym.exercises && swapped[1].note=="gym")
    check(names(DayWorkouts.swap(week,0,2,0,0)[0])==listOf("gym","speed"))
    check(DayWorkouts.swap(week,0,1,-1,0)[1]===day)
    check(names(DayWorkouts.primary(day,gym))==listOf("gym","gym","speed"))
    val saved=mutableMapOf<Int,WeekSession>()
    DayWorkouts.entries(week.mapIndexed { i,s -> i to s }.toMap()).forEach { (i,s) ->
        DayWorkouts.append(saved,i,DayWorkouts.single(s))
    }
    check(saved.size==7 && names(saved.getValue(0))==listOf("run","gym","speed"))
    check(saved.getValue(0).extraWorkouts!!.last().intervals==speed.intervals)
    println("Multi-workout edits, rest days, swaps and repeated day entries passed")
}
