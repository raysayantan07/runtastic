package explorer

import kotlin.math.*

private fun edge(h:DeckHinge,slot:Int,x:Float,side:Int):Float {
    val d=slot-x
    val yaw=h.angle(slot)
    val u=side*250f*sign(cos(yaw))
    val z=4.3f*sign(cos(yaw))
    val depth=z*cos(yaw)-u*sin(yaw)
    val px=(u*cos(yaw)+z*sin(yaw))*1550f/(1550f-depth)
    return h.offset(d)+h.scale(d)*px/500
}

fun main() {
    for(direction in listOf(1,-1)) {
        val h=DeckHinge()
        val origin=if(direction==1) 4 else 5
        h.update(origin.toFloat())
        for(k in 1..999) {
            val x=origin+direction*k/1000f
            h.update(x)
            check(h.angle(origin+direction)==0f)
            if(k==500) check(abs(cos(h.angle(origin)))<.00001f)
            if(k in 400..600) check(edge(h,4,x,1)<edge(h,5,x,-1)) { "Overlap at $x" }
        }
        h.update(origin+direction*.5f)
        check(abs(cos(h.angle(origin)))<.00001f)
        h.update(origin.toFloat())
        check(h.angle(origin)==0f)
    }
    for(rate in listOf(60,90,120,144)) {
        val deck=DeckMotion()
        deck.release(100f,25)
        repeat(rate*3) {
            val prev=deck.value
            deck.advance(1f/rate,false,25)
            check(abs(deck.value-prev)<=.201f)
        }
    }
    println("Verified mirrored hinge clearance, reversal and fling frame steps")
}
