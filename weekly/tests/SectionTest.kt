package explorer

fun main() {
    for(rate in listOf(60,90,120,144)) {
        val m=SectionMotion()
        fun move(page:Int,frames:Int) {
            m.spring.target=m.target(page)
            repeat(frames) {
                m.spring.advance(1f/rate,false)
                val t=m.spring.value
                check(m.amount(t,true)*m.amount(t,false)==0f)
            }
        }
        // Cold launch on Weekly, switch within Training, then return from Achievements.
        for(page in listOf(0,1,0,3,0,2,0)) {
            move(page,rate)
            val t=m.spring.value
            check(m.amount(t,false)==if(page==0 || page==1) 1f else 0f)
            check(m.amount(t,true)==if(page==3) 1f else 0f)
        }
        for(page in listOf(0,3,1,2,3,0,3,1)) {
            move(page,rate/12)
            move(if(page==3) 1 else 3,rate/20)
            move(page,rate)
            check(m.spring.value==m.target(page))
        }
    }
    println("Section ownership and gesture reversal checks passed")
}
