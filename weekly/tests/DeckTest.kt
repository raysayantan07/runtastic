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
            var overlap=0
            var stagger=false
            var bounce=false
            repeat(rate*4) {
                flight.step(dt)
                if(flight.departure in .05f.. .95f && flight.cards.first().value in .4f..1.1f) {
                    check(flight.gallery && flight.races)
                    overlap++
                }
                if(flight.cards.first().value!=flight.cards.last().value) stagger=true
                if(flight.pill.value>1f) bounce=true
                if(dest==1) check((flight.glow.value>0f)==(flight.cards.first().value>0f))
            }
            check(overlap>0 && flight.gallery==(dest==1) && flight.races==(dest==0) && stagger)
            check(flight.glow.value==dest.toFloat() && (dest==0 || bounce))
        }
        val training=ShelfMotion(1)
        val section=ShelfMotion(1)
        training.footer(false)
        section.go(0)
        repeat(rate) {
            training.step(dt)
            section.step(dt)
            check(training.cards.indices.all { training.cards[it].value==section.cards[it].value })
            check(training.pill.value==section.pill.value && !training.races && training.gallery)
        }
        check(training.cards.all { it.value==0f })
        training.footer(true)
        repeat(rate*3) { training.step(dt) }
        check(training.cards.all { it.value==1f } && training.glow.value==1f)
        for(start in 0..1) for(delay in listOf(.08f,.4f,.95f,1.2f,1.7f)) {
            val turn=ShelfMotion(start)
            turn.go(1-start)
            repeat((delay*rate).toInt()) { turn.step(dt) }
            turn.go(start)
            repeat(rate*4) { turn.step(dt) }
            check(turn.gallery==(start==1) && turn.races==(start==0) && turn.settled && turn.glow.value==start.toFloat())
        }
    }
    println("Deck coast, braking, edge spring and mirrored section handoffs passed")
}
