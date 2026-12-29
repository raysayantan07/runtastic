package explorer

import kotlin.math.abs

fun main() {
    for(rate in listOf(60,90,120,144)) {
        val dt=1f/rate
        val deck=DeckMotion()
        deck.release(30f,12)
        repeat(rate/2) { deck.advance(dt,false,12) }
        check(deck.value in 5.5f..6.01f)
        repeat(rate*3) { deck.advance(dt,false,12) }
        check(deck.value==9f)
        deck.release(36f,12)
        var max=0f
        repeat(rate*2) {
            deck.advance(dt,false,12)
            max=maxOf(max,deck.value)
        }
        check(max>12f && max<12.5f && deck.value==12f)
        deck.release(-28f,12)
        repeat(rate/4) { deck.advance(dt,false,12) }
        deck.stop()
        val stopped=deck.value
        repeat(rate) { deck.advance(dt,false,12) }
        check(deck.value==stopped)
        val flight=ShelfMotion(0)
        for(dest in listOf(1,0)) {
            flight.spring.target=dest.toFloat()
            var changes=0
            repeat(rate*2) {
                val old=flight.page
                flight.spring.advance(dt*.48f,false)
                if(old!=flight.page) changes++
                check(abs(flight.raceOffset)==1f || flight.milestoneOffset==1f)
            }
            check(changes==1 && flight.page==dest)
        }
    }
    println("Deck coast, braking, edge spring and mirrored section handoffs passed")
}
