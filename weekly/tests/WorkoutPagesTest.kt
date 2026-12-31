package explorer

fun main() {
    val sessions=listOf("Easy run · 5 km","Upper body · 30 min","Intervals","Yoga")
    check(workoutTapes(sessions.take(2))==sessions.take(2))
    for(n in 3..4) check(workoutTapes(sessions.take(n))==sessions.take(2)+"+")
    check(workoutTapes(listOf("Run","Run"))==listOf("Run","Run"))
    for(w in listOf(280,360,745)) {
        check(nearestWorkout(w/3,w,2)==0)
        check(nearestWorkout(w*2/3,w,2)==1)
        check(nearestWorkout(4*w,w,4)==3)
        check(nearestWorkout(-w,w,4)==0)
    }
    println("Workout tape ordering, overflow, identical titles and page snapping passed")
}
