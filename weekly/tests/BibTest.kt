package explorer
fun main(){
    for(color in listOf(0xff37824a,0xffffc725,0xffdd1623,0xff207cda,0xff9b33bf)){
        val pixels = IntArray(10000) {
            when {
                it/100 in 31..68 -> if(it%7<2) 0xff161616.toInt() else color.toInt()
                it/100 in 5..8 -> 0xfff43796.toInt()
                else -> -1
            }
        }
        check(BibColor.pick(pixels,100,100,0)==color.toInt())
    }
    check(BibColor.pick(IntArray(100){0},10,10,123)==123)
    check(BibColor.pick(IntArray(100){-1},10,10,0)==0xff999999.toInt())
    println("Passed 5 colored bibs, transparent image and monochrome tests")
}
