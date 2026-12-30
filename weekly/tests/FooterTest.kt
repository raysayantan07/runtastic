package explorer

fun main() {
    val drag=FooterMotion()
    for(rate in listOf(60,90,120,144)) {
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
