package explorer

import kotlin.math.abs
import kotlin.math.roundToInt

fun main() {
    val ticks=CardTicks()
    val times=mutableListOf<Long>()
    fun poll(t:Long)=ticks.drain(t) { times.add(t) }
    ticks.crossed(0,0)
    check(poll(0)==-1L && times.isEmpty())
    ticks.crossed(1,4)
    check(poll(0)==40L && poll(10)==30L)
    ticks.crossed(4,3)
    check(poll(40)==40L && poll(80)==40L && poll(120)==-1L)
    check(times==listOf(0L,40L,80L,120L))
    ticks.crossed(2,8)
    ticks.clear()
    check(poll(200)==-1L && times.size==4)

    for(groove in listOf(false,true)) for(hz in listOf(60,90,120,144)) {
        for(speed in listOf(-17f,-3f,3f,17f)) {
            val deck=DeckMotion(groove)
            deck.stop(10f)
            deck.release(speed,20)
            ticks.clear()
            times.clear()
            var expected=0
            repeat(hz*4) { frame ->
                val from=deck.value.roundToInt()
                deck.advance(1f/hz,false,20)
                val to=deck.value.roundToInt()
                expected+=abs(to-from)
                ticks.crossed(from,to)
                poll(frame*1000L/hz)
            }
            check(expected>0 && times.size==expected)
            check(times.zipWithNext().all { (a,b)->b-a>=40L })
        }
    }
    println("Legacy and Groove haptic requests passed for slow, fast, reversed and interrupted movement")
}
