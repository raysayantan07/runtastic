package explorer

fun main() {
    val groups=listOf(
        Circuit(2,30,listOf(Exercise("Arm circles",1,"30 sec each way"),Exercise("Wall push-up",1,"10–12"))),
        Circuit(1,45,listOf(Exercise("Plank",1,"1 min")))
    )
    val w=WeekSession(5,30,"Rest 60 sec between rounds.",0.0,emptyList(),true,emptyList(),groups)
    val plan=StrengthSteps(w,"Upper body")
    val steps=plan.steps.toList()
    check(plan.count==2 && steps.map { it.seconds }==listOf(30,30,30,0,60,30,30,30,0,30,60))
    check(steps[3].reps=="10–12" && steps[4].name=="Rest" && steps[5].round==2)
    check(steps.last().set==1 && steps.last().name=="Plank")
    val single=WeekSession(6,15,"",0.0,listOf(Exercise("Squats",3,"10 per side")),true,emptyList(),emptyList())
    check(StrengthSteps(single,"Legs").steps.toList().let { it.size==3 && it.all { s->s.seconds==0 } })
    val blank=WeekSession(6,15,"",0.0,emptyList(),true,emptyList(),emptyList())
    check(StrengthSteps(blank,"Legs").steps.single().seconds==900)
    val clock=StepClock()
    clock.reset(30,100)
    clock.pause(1600)
    check(clock.left(200000)==28500L)
    clock.resume(200000)
    check(clock.left(228499)==1L && clock.left(228501)==0L)
    println("Strength rounds, rests, rep ranges, timed sides and pause/resume passed")
}
