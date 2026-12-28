package explorer
import java.time.Duration
fun main() {
    for(v in listOf("5","5.00","5,000"," 5.0 ")) check(DistanceMath.meters(v)==5000.0)
    for(v in listOf("","0","-1","1.1234","NaN","2..0","1e9","10000")) check(DistanceMath.meters(v)==null)
    check(DistanceMath.meters(".001")==1.0)
    val duration=Duration.ofSeconds(1800L)
    val speed=DistanceMath.speed(5000.0,duration)!!
    check(Math.round(1000/speed)==360L)
    check(Math.round(speed*36)==100L)
    check(DistanceMath.speed(5.0,Duration.ZERO)==null)
    println("Passed. 5 km in 30:00 gives 6:00/km and 10 km/h")
}
