package explorer
import java.time.*
// Compile-only projections of the existing classes2.dex models.
class Sample(val time:Instant,val bpm:Double?=null,val cadence:Double?=null,
    val speedMps:Double?=null,val watts:Double?=null)
class Run(val type:String,val start:Instant,val end:Instant,val duration:Duration,
    val kcal:Double,val meters:Double?=null,val meanSpeed:Double?=null,val maxSpeed:Double?=null,
    val meanHr:Double?=null,val minHr:Double?=null,val maxHr:Double?=null,
    val meanCadence:Double?=null,val maxCadence:Double?=null,val vo2Max:Double?=null,
    val meanPower:Double?=null,val maxPower:Double?=null,val gain:Double?=null,
    val loss:Double?=null,val minAltitude:Double?=null,val maxAltitude:Double?=null,
    val count:Int?=null,val countType:String?=null,val log:List<Sample> = emptyList())
