package explorer

fun main() {
    val groups=listOf(
        Circuit(2,30,listOf(Exercise("Arm circles",1,"30 sec each way"),Exercise("Wall push-up",1,"10–12"))),
        Circuit(1,45,listOf(Exercise("Plank",1,"1 min")))
    )
    val w=WeekSession(5,30,"Rest 60 sec between rounds.",0.0,emptyList(),true,emptyList(),groups)
    val plan=StrengthSteps(w,"Upper body")
    val steps=plan.steps.drop(1).toList()
    check(plan.count==2 && steps.map { it.seconds }==listOf(30,30,30,0,30,30,30,30,0,60,60))
    check(steps[3].reps=="10–12" && steps[4].name=="Rest" && steps[5].round==2)
    check(steps.last().set==1 && steps.last().name=="Plank")
    val single=WeekSession(6,15,"",0.0,listOf(Exercise("Squats",3,"10 per side")),true,emptyList(),emptyList())
    check(StrengthSteps(single,"Legs").steps.drop(1).toList().let { it.size==3 && it.all { s->s.seconds==0 } })
    val blank=WeekSession(6,15,"",0.0,emptyList(),true,emptyList(),emptyList())
    check(StrengthSteps(blank,"Legs").steps.last().seconds==900)
    val sample=WeekSession(5,30,"",0.0,emptyList(),true,emptyList(),listOf(
        Circuit(2,30,listOf(Exercise("A",1,"30 sec"),Exercise("B",1,"10"),Exercise("C",1,"15"))),
        Circuit(1,20,listOf(Exercise("D",1,"5")))
    ))
    val sequence=StrengthSteps(sample,"Strength").steps.toList()
    check(sequence.map { it.name }==listOf("Get ready","A","Rest","B","Rest","C","Rest","A","Rest","B","Rest","C","Rest","D"))
    check(sequence.map { it.seconds }==listOf(10,30,30,0,30,0,30,30,30,0,30,0,60,0))
    check(sequence.filter { it.seconds==0 }.map { it.reps }==listOf("10","15","10","15","5"))
    check(sequence[7].round==2 && sequence.last().set==1)
    check(!sequence[0].preview(1) && !sequence[1].preview(20000))
    check(!sequence[2].preview(20001) && sequence[2].preview(20000))
    check(sequence[12].phase==Phase.SET_BREAK && sequence[12].preview(50000))
    check(!sequence[2].copy(seconds=10).preview(0))
    val clock=StepClock()
    clock.reset(30,100)
    clock.pause(1600)
    check(clock.left(200000)==28500L)
    check(!sequence[2].preview(clock.left(200000)))
    clock.resume(200000)
    check(sequence[2].preview(clock.left(208500)))
    check(clock.left(228499)==1L && clock.left(228501)==0L)
    println("Strength rounds, rests, rep ranges, timed sides and pause/resume passed")
}
