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
                peak=maxOf(peak,abs(deck.rotation(end,0f)))
                if((deck.value-end)*v>0f) rebound=true
            }
            check(peak>.1f && rebound)
            check(deck.value==end.toFloat() && deck.rotation(end,0f)==0f)
        }
        for(sign in listOf(-1,1)) {
            val wave=DeckMotion(true)
            wave.stop(6f)
            wave.release(3f*sign,12)
            val leader=6-2*sign
            val next=6-sign
            var widest=1f
            var tightest=1f
            var first=-1
            var second=-1
            repeat(2*hz) { frame ->
                wave.advance(dt,false,12)
                if(first<0 && abs(wave.distance(leader)+2*sign)>.01f) first=frame
                if(second<0 && abs(wave.distance(next)+sign)>.01f) second=frame
                val gap=(wave.distance(next)-wave.distance(leader))*sign
                widest=maxOf(widest,gap)
                tightest=minOf(tightest,gap)
            }
            check(first>=0 && second>first)
            check(widest>1.11f && tightest<.999f)
            check(wave.distance(next)==-2f*sign)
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
