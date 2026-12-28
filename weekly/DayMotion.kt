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
