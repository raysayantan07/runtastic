package explorer

fun main() {
    val drag=FooterMotion()
    for(rate in listOf(60,90,120,144)) {
        check(FooterMotion.side(0f)==0f)
        check(FooterMotion.side(-1f)==1f && FooterMotion.side(1f)==1f)
        for(speed in listOf(0f,3f,5f)) {
            val panel=FoilMotion.Spring()
            panel.speed=speed
            panel.target=1f
            repeat(rate/8) { panel.advance(.76f/rate,false) }
            check(panel.value in .1f..1f)
            val before=panel.value
            panel.target=0f
            check(panel.value==before)
            repeat(rate*2) { panel.advance(.76f/rate,false) }
            check(panel.value==0f && panel.speed==0f)
        }
        // Exercise both directions across the old 52% reveal threshold.
        for(frame in 0..2*rate) {
            val progress=1f-kotlin.math.abs(frame-rate)/rate.toFloat()
            val state=1f+progress
            check(FooterMotion.panelState(3,state)==0f)
            for(page in 0..2) check(FooterMotion.panelState(page,state)==state)
        }
        check(FooterMotion.panelState(3,0f)==0f)
        drag.start(0f)
        repeat(rate){drag.move(.85f/rate)}
        check(drag.destination(0f,false,false))
        check(!drag.destination(600f,false,false))
        check(!drag.destination(0f,false,true))
        drag.move(-.2f)
        check(!drag.destination(0f,false,false))
        drag.move(-1f)
        check(drag.progress==0f)
        drag.move(.01f)
        check(drag.destination(-900f,false,false))
        val spring=FoilMotion.Spring(drag.progress)
        spring.target=1f
        spring.speed=4f
        repeat(rate/12){spring.advance(1f/rate,false)}
        drag.start(spring.value)
        check(drag.progress==spring.value)
        repeat(rate){spring.advance(1f/rate,false)}
        check(spring.value==1f)
    }
}
