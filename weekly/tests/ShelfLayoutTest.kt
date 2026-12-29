package explorer

fun main() {
    val h=DeckHinge()
    for(center in 0..8) {
        val visible=(0..8).filter { h.opacity((it-center).toFloat())>0 }
        check(visible==(maxOf(0,center-2)..minOf(8,center+2)).toList())
        for(i in visible) {
            val d=(i-center).toFloat()
            val x=when(d.toInt()) {
                -2 -> -.87f
                -1 -> -.61f
                1 -> .61f
                2 -> .87f
                else -> 0f
            }
            check(h.hit(x,0f,center,8)==i)
            check(h.offset(d)==-h.offset(-d) && h.scale(d)==h.scale(-d))
        }
    }
    check(h.hit(-.6f,0f,0,8)==-1 && h.hit(.6f,0f,8,8)==-1)
    println("Verified first, middle and final shelf layouts and both exposed layers")
}
