package explorer
import kotlin.math.abs

fun main() {
    check(setDestination(.48,0.0,4)==0)
    check(setDestination(.55,0.0,4)==1)
    check(setDestination(.26,2.0,4)==1)
    check(setDestination(1.8,-2.0,4)==1)
    check(setDestination(-.3,-8.0,4)==0)
    check(setDestination(3.2,10.0,4)==3)
    check(setDestination(.45,4.0,1)==0)
    for(hz in listOf(60,90,120,144)) {
        val spring=DaySpring(13.5,21.0)
        spring.finish(.35)
        spring.launch(3.0)
        var rebound=false
        repeat(hz) {
            spring.advance(1.0/hz,1.0)
            if(spring.position>1.0) rebound=true
        }
        check(rebound && spring.settled(1.0))
        spring.launch(-4.0)
        repeat(hz) { spring.advance(1.0/hz,0.0) }
        check(abs(spring.position)<.0002)
    }
    println("Set selection, momentum, end stops and rebound passed at 60–144 Hz")
}
