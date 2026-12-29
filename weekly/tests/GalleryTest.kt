package explorer
fun main() {
    check(subThirty(5000.0,1799.9))
    check(!subThirty(4999.0,1700.0) && !subThirty(5000.0,1800.0) && !subThirty(null,0.0))
    for(rate in listOf(60,90,120,144)) for(i in 0..1) for(frames in listOf(1,rate)) {
        val g=GalleryMotion()
        g.open(i)
        repeat(frames){g.step(1f/rate)}
        g.close(180f,-200f)
        check(g.closing)
        repeat(rate*2){g.step(1f/rate)}
        check(g.selected==-1 && g.focus.value==0f && g.spin.value==0f)
    }
    println("Gallery return, early dismissal and 5K threshold checks passed")
}
