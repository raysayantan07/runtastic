package explorer
import kotlin.math.*

// Closed-form damped oscillator. A reversal changes the target only, retaining velocity.
class DaySpring(private val decay:Double, private val frequency:Double) {
    var position=0.0
        private set
    var velocity=0.0
        private set
    fun advance(seconds:Double, goal:Double) {
        val delta=position-goal
        val b=(velocity+decay*delta)/frequency
        val phase=frequency*seconds
        val c=cos(phase)
        val s=sin(phase)
        val envelope=exp(-decay*seconds)
        position=goal+envelope*(delta*c+b*s)
        velocity=envelope*(velocity*c-(frequency*delta+decay*b)*s)
    }
    fun settled(goal:Double)=abs(position-goal)<.0002 && abs(velocity)<.006
    fun finish(goal:Double) { position=goal; velocity=0.0 }
    fun launch(speed:Double) { velocity=speed }
}

fun unfold(p:Float):Float {
    val t=((p-.18f)/.82f).coerceIn(0f,1f)
    return t*t*(3-2*t)
}
fun detailOpacity(p:Float)=((p-.012f)/.11f).coerceIn(0f,1f)

// A delayed first traversal must not consume a large portion of the spring in one frame.
// Stretch wall time only on a missed display deadline, keeping both springs in sync.
fun openingStep(elapsed:Double,interval:Double):Double =
    elapsed.coerceAtMost(max(1.5*interval,1.0/60))

// A completion belongs to the original press, even if the step changes under a finger.
class StepHold {
    private var start:Long?=null
    private val recoil=DaySpring(17.0,20.0)
    var fill=0.0
        private set
    val active get()=start!=null || fill>0
    fun begin(now:Long) {
        reset()
        start=now
    }
    fun release() {
        start=null
        recoil.finish(fill)
    }
    fun reset() { start=null; fill=0.0 }
    fun frame(now:Long,dt:Double):Boolean {
        val down=start
        if(down==null) {
            if(fill>0) {
                recoil.advance(dt,0.0)
                fill=recoil.position.coerceAtLeast(0.0)
            }
            return false
        }
        val p=((now-down)/820.0).coerceIn(0.0,1.0)
        fill=p*p*(3-2*p)
        if(p<1) return false
        reset()
        return true
    }
}

fun setDestination(position:Double,speed:Double,count:Int):Int =
    (position+speed.coerceIn(-7.0,7.0)*.19).roundToInt().coerceIn(0,max(0,count-1))

// Let the details retreat before the sheet contracts. Only release the tile
// once the sheet has reached the poster, including mid-opening reversals.
class DayReveal {
    private val sheet=DaySpring(13.0,15.0)
    private val rows=DaySpring(15.0,21.0)
    val expansion get()=sheet.position.toFloat()
    val details get()=rows.position.toFloat()
    fun step(dt:Double,poster:Double,closing:Boolean):Boolean {
        if(closing) {
            rows.advance(dt,0.0)
            if(rows.position<=0.0) rows.finish(0.0)
            if(rows.position<.45) sheet.advance(dt,0.0)
            if(sheet.position<=.002) sheet.finish(0.0)
            return sheet.position==0.0
        }
        if(poster>.82) sheet.advance(dt,1.0)
        if(sheet.position>.42) rows.advance(dt,1.0)
        return true
    }
    fun settled(goal:Double)=sheet.settled(goal) && rows.settled(goal)
    fun finish(goal:Double) { sheet.finish(goal); rows.finish(goal) }
}
