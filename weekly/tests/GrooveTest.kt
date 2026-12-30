package explorer

import kotlin.math.abs

fun main() {
    for(hz in listOf(60,90,120,144)) {
        val dt=1f/hz
        fun swipe(start:Int,v:Float,end:Int) {
            val deck=DeckMotion(true)
            deck.stop(start.toFloat())
            deck.release(v,12)
            var peak=0f
            var rebound=false
            repeat(hz*2) {
                deck.advance(dt,false,12)
                peak=maxOf(peak,abs(deck.roll(0f)))
                if((deck.value-end)*v>0f) rebound=true
            }
            check(peak>.1f && rebound)
            check(deck.value==end.toFloat() && deck.roll(0f)==0f)
        }
        swipe(1,3f,2)
        swipe(1,18f,5)
        swipe(11,20f,12)
        swipe(1,-19f,0)
        val deck=DeckMotion(true)
        deck.drag(2f)
        repeat(hz/4) { deck.advance(dt,true,12) }
        check(abs(deck.value-2f)<.1f)
        deck.release(-4f,12)
        repeat(hz*2) { deck.advance(dt,false,12) }
        check(deck.value==1f)
    }
    println("Groove motion passed")
}
