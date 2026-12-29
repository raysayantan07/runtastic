package explorer

import java.time.*
import kotlin.math.*

fun main() {
    val day=LocalDate.of(2026,2,17)
    val data=medals(listOf(ResultRun(day,Instant.EPOCH,5.0,1758.0)),0,0,0,emptyList())
    val card=data[2]
    val label=ArcaneLabel(card,data.size)
    check(card.level==2 && card.result=="29:18")
    check(label.title=="SUB 30" && label.strip=="5K   PERSONAL BEST")
    check(label.note=="17 Feb 2026" && label.serial=="RUNTASTIC  3/72")
    for(i in -1..1) {
        val d=i.toFloat()
        check(ArcaneDeck.opacity(d)==1f && ArcaneDeck.offset(d)==-ArcaneDeck.offset(-d))
        check(ArcaneDeck.pick(ArcaneDeck.offset(d),0f,1,2)==1+i)
        check(ArcaneDeck.yaw(d)==-ArcaneDeck.yaw(-d))
    }
    check(ArcaneDeck.pick(-1f,0f,0,2)==-1)
    check(ArcaneDeck.opacity(2f)==0f)
    println("Arcane personal best, serial, date, shelf geometry and taps passed")
}
