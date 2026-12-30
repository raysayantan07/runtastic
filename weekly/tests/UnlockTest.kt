package explorer
import kotlin.math.abs

fun main() {
    val sample=Medal("DEMO","SAMPLE",3,1,"","",0)
    val first=Medal("5 KM","SINGLE RUN",0,1,"5 KM","",1)
    val repeated=Medal("250 KM","YEARLY DISTANCE",0,2,"250 KM","",2)
    val locked=first.copy(count=0,serial=3)
    val cards=listOf(sample,first,repeated,locked)
    check(newlyEarned(cards,emptyMap<String,Int>())==listOf(first,repeated))
    check(newlyEarned(cards,mapOf("1" to 1,"2" to 1))==listOf(repeated))
    check(newlyEarned(cards,mapOf("1" to 1,"2" to 2)).isEmpty())
    for(rate in listOf(60,90,120,144)) {
        val prize=FoilMotion()
        prize.grab()
        prize.drag(.6f,.2f)
        repeat(rate/3) { prize.tick(1f/rate) }
        check(prize.pitch.value<0 && prize.x.value>0 && prize.lift.value>0)
        prize.release()
        repeat(rate*2) { prize.tick(1f/rate) }
        check(prize.yaw.value==180f && prize.pitch.value==0f && prize.x.value==0f)
        prize.flip()
        repeat(rate*2) { prize.tick(1f/rate) }
        check(prize.yaw.value==360f)
        var bounce=false
        var previous=0f
        for(frame in 0..rate*3) {
            val t=frame.toFloat()/rate
            val drop=AwardFlight.drop(t)
            if(t<.36f) check(drop==0f)
            bounce=bounce || drop>1.02f
            check(AwardFlight.spin(t) in previous..1f)
            previous=AwardFlight.spin(t)
        }
        check(bounce && abs(AwardFlight.drop(3f)-1f)<.001f)
        check(AwardFlight.yaw(2.3f)==0f && previous==1f)
        check(AwardFlight.insert(-1f)==0f && abs(AwardFlight.insert(.98f)-1f)<.002f)
    }
    for(last in 0..72) for(index in 0..last) {
        val start=AwardFlight.start(index,last)
        check(start in 0..last && (start!=index || last==0))
        check(start+(index-start)*AwardFlight.spin(1.2f)==index.toFloat())
    }
    println("Award detection, repeat counts, preview isolation, spin, spring and all gallery slots passed")
}
