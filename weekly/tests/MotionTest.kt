package explorer
import kotlin.math.*

fun main() {
    for(hz in listOf(60,90,120,144)) {
        val dt=1.0/hz
        for(frames in listOf(1,hz/8,hz/5,hz)) {
            val tile=DaySpring(16.5,19.0)
            val reveal=DayReveal()
            var bounced=false
            repeat(frames) {
                reveal.step(dt,tile.position,false)
                if(reveal.expansion>1.02f) bounced=true
                tile.advance(dt,1.0)
            }
            if(frames==hz) {
                check(bounced && reveal.settled(1.0))
                check(!reveal.step(dt,tile.position,true))
                check(reveal.details<1f && reveal.expansion>.99f)
            }
            repeat(hz*2) {
                if(reveal.step(dt,tile.position,true)) {
                    check(reveal.expansion==0f)
                    tile.advance(dt,0.0)
                }
            }
            check(reveal.settled(0.0) && tile.settled(0.0))
        }
    }
    println("Day expansion, rebound and interrupted dismissal passed")

    for((decay,frequency) in listOf(16.5 to 19.0,13.5 to 21.0,16.0 to 18.0)) {
        for(hz in listOf(60,90,120,144)) {
            // The two directions must mirror one another, including rebound.
            val opening=DaySpring(decay,frequency)
            val closing=DaySpring(decay,frequency)
            closing.finish(1.0)
            repeat(hz) {
                val step=if(it==4) 2.0/hz else 1.0/hz
                opening.advance(step,1.0)
                closing.advance(step,0.0)
                check(abs(opening.position+closing.position-1)<1e-10)
                check(abs(opening.velocity+closing.velocity)<1e-10)
                check(opening.settled(1.0)==closing.settled(0.0))
            }
            val s=DaySpring(decay,frequency)
            val dt=1.0/hz
            check(openingStep(dt,dt)==dt)
            val delayed=DaySpring(decay,frequency)
            delayed.advance(openingStep(.085,dt),1.0)
            check(delayed.position in 0.0..0.17)
            repeat(hz) { delayed.advance(openingStep(dt,dt),1.0) }
            check(delayed.settled(1.0))
            for(goal in listOf(1.0,0.0)) {
                var overshoot=0.0
                var frames=0
                while(!s.settled(goal) && frames<hz) {
                    s.advance(dt,goal)
                    frames++
                    val p=s.position.toFloat()
                    check(unfold(p) in 0f..1f && detailOpacity(p) in 0f..1f)
                    overshoot=max(overshoot,if(goal==1.0) s.position-1 else -s.position)
                }
                check(s.settled(goal) && overshoot in .055.. .14)
                if(hz==120) println("decay=$decay target=$goal frames=$frames overshoot=$overshoot")
                s.finish(goal)
            }
            // Reverse during opening without dropping velocity.
            s.advance(.05,1.0)
            val speed=s.velocity
            s.advance(.000001,0.0)
            check(speed>0 && abs(s.velocity-speed)<.002)
            s.advance(.8,0.0)
            check(s.settled(0.0))
            // Same elapsed time with a skipped frame must produce the same state.
            val a=DaySpring(decay,frequency)
            val b=DaySpring(decay,frequency)
            repeat(6) { a.advance(dt,1.0) }
            b.advance(2*dt,1.0)
            b.advance(4*dt,1.0)
            check(abs(a.position-b.position)<1e-10 && abs(a.velocity-b.velocity)<1e-10)
        }
    }
    println("Spring checks passed at 60, 90, 120 and 144 Hz")
}
