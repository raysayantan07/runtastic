package explorer
import java.time.*
fun main(){
    val t=Instant.parse("2001-01-01T06:30:00Z")
    val r=Run("RUNNING",t,t.plusSeconds(1805),Duration.ofSeconds(1800),300.0,
        meters=4500.0,meanHr=140.0,meanSpeed=2.5,log=listOf(
        Sample(t,140.0,150.0,2.0),Sample(t.plusSeconds(25),150.0,160.0,3.0),
        Sample(t.plusSeconds(60),null,null,2.0,105.0)))
    val a=CoachReport.render(r,5000.0,ZoneId.of("Asia/Kolkata"))
    for(x in listOf("Please analyze","12:00:00","Distance   5.000 km","4.500 km","6:00 min/km","10.00 km/h","0:00:00 | 145.0 | 155.0 | 9.0 | -","0:01:00 | - | - | 7.2 | 105.0")) check(x in a){x}
    val b=CoachReport.render(Run("STRENGTH",t,t.plusSeconds(90),Duration.ofSeconds(90),40.0),null)
    check("No interval samples" in b && "Average pace" !in b && "null" !in b)
    val c=CoachReport.render(r,null)
    check("corrected distance" !in c && "6:40 min/km" in c)
    println("Coach reports passed")
    print(a)
}
