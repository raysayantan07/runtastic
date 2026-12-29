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
            flight.go(dest)
            var changes=0
            var stagger=false
            var bounce=false
            var raceFrames=0
            repeat(rate*4) {
                val old=flight.page
                val running=flight.step(dt)
                if(old!=flight.page) {
                    changes++
                    check(flight.departure==1f && flight.cards.all { it.value==0f })
                }
                if(flight.page==0 && flight.departure>0f && flight.departure<1f) raceFrames++
                if(flight.cards.first().value!=flight.cards.last().value) stagger=true
                if(flight.pill.value>1f) bounce=true
                if(dest==1 && !flight.settled) check(flight.glow.value==0f)
                if(!running) check(flight.page==dest && flight.settled)
            }
            check(changes==1 && flight.page==dest && stagger && raceFrames>rate/5)
            check(flight.glow.value==dest.toFloat() && (dest==0 || bounce))
        }
        for(start in 0..1) for(delay in listOf(.08f,.4f,.95f,1.2f,1.7f)) {
            val turn=ShelfMotion(start)
            turn.go(1-start)
            repeat((delay*rate).toInt()) { turn.step(dt) }
            turn.go(start)
            repeat(rate*4) { turn.step(dt) }
            check(turn.page==start && turn.settled && turn.glow.value==start.toFloat())
        }
    }
    println("Deck coast, braking, edge spring and mirrored section handoffs passed")
}
