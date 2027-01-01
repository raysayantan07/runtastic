package explorer

fun main() {
    for(hz in listOf(60,90,120,144)) {
        val hold=StepHold()
        val dt=1.0/hz
        hold.begin(0)
        var advances=0
        repeat(hz*2) { frame ->
            val now=frame*1000L/hz
            if(hold.frame(now,dt)) {
                check(now>=820 && now<=840)
                advances++
            }
            check(hold.fill in 0.0..1.0)
        }
        check(advances==1 && !hold.active)
        hold.begin(2000)
        check(!hold.frame(2600,dt) && hold.fill>.75)
        hold.release()
        repeat(hz) { check(!hold.frame(2600+it*1000L/hz,dt)) }
        check(!hold.active)
        hold.begin(4000)
        check(!hold.frame(4819,dt))
        hold.reset()
        check(!hold.frame(5000,dt) && !hold.active)
    }
    println("Step hold completion, recoil and interrupted steps passed at 60–144 Hz")
}
