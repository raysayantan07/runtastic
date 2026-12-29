package explorer

import kotlin.math.*

fun main() {
    for(dp in listOf(1f,2.625f,3.5f)) for(height in listOf(280f,420f,700f)) {
        val mid=StackGeometry.center(height*dp,dp)
        check(abs((mid-34*dp)-(height*dp+26*dp-mid))<.01f)
    }
    for(side in listOf(-1,1)) for(center in 0..12) {
        val order=(6 downTo 0).map { StackGeometry.layer(center,side,it) }.filter { it in 0..12 }
        check(order.last()==center && order.distinct()==order)
        for(pick in listOf(center-1,center+1).filter { it in 0..12 }) {
            val motion=GalleryMotion()
            motion.open(pick)
            repeat(120){motion.step(1f/120)}
            motion.close(180f,-170f)
            repeat(240) {
                motion.step(1f/120)
                if(motion.focus.value*1.35f<1f) {
                    val layers=order.map { if(it==motion.selected) "flight" else it.toString() }
                    check(layers.last()==center.toString())
                    check(layers.count { it=="flight" || it==pick.toString() }==1)
                }
            }
            check(motion.selected<0)
        }
    }
    for(deg in -180..180) {
        val sy=sin(deg*PI/180).toFloat()
        val heights=listOf(-250f,250f).map { StackGeometry.elevation(it,0f,sy,1f,0f,0f) }
        check(abs(heights.min()-24f)<.001f)
        check(abs(heights[0]-heights[1]-500f*sy)<.001f)
    }
    println("Verified gallery centering, side-card return order and moving shadow heights")
}
