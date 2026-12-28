package explorer
fun main() {
    for(hz in listOf(60,90,120,144)) for(dir in listOf(-1f,1f)) {
        val m=FoilMotion()
        fun frames(n:Int) { repeat(n) { m.tick(1f/hz) } }
        fun swipe(distance:Float,cancel:Boolean=false) {
            m.grab()
            m.drag(distance*dir,.25f)
            frames(hz/4)
            check(m.pitch.value<0 && m.y.value>0)
            m.release(dir,cancel)
            frames(2*hz)
            check(!m.tick(.01f) && m.y.value==0f && m.pitch.value==0f)
        }
        swipe(.49f)
        check(m.yaw.value==0f)
        swipe(.75f,true)
        check(m.yaw.value==0f)
        swipe(.51f)
        check(m.yaw.value==180*dir)
        swipe(-.7f)
        check(m.yaw.value==0f)
    }
    println("Foil flip threshold, cancel and spring return passed at 60–144 Hz")
}
