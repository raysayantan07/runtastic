package explorer

fun main() {
    for((w,h) in listOf(360f to 430f,412f to 600f,600f to 390f)) {
        val b=BinderLayout(w,h,78f,72)
        for(i in 0 until 72) {
            val scroll=b.center(i)
            check(b.hit(b.x(i),b.y(i,scroll),scroll)==i)
            check(b.progress(i,0f)==0f && b.progress(i,1f)==1f)
            check((0..99).all { b.progress(i,it/100f)<b.progress(i,(it+1)/100f) })
        }
        check(b.hit(0f,0f,0f)==-1)
    }
    val empty=medals(emptyList(),0,0,0,emptyList())
    check(empty.filter { it.family=="YEARLY DISTANCE" }.map { it.title }==listOf("200 KM","300 KM","500 KM","750 KM","1000 KM"))
    for((i,n) in listOf(14,30,60,90,180).withIndex()) {
        fun unlocked(days:Int)=medals(emptyList(),0,0,days,emptyList()).count { it.family=="CONSISTENCY" && it.count>0 }
        check(unlocked(n)==i+1 && unlocked(n-1)==i)
    }
    println("Verified binder cells, transition endpoints and revised thresholds")
}
