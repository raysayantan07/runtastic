package explorer
import java.time.Duration

object DistanceMath {
    fun meters(input:String):Double? {
        val km=input.trim().replace(',','.')
        if(!Regex("""(?:[0-9]+(?:\.[0-9]{0,3})?|\.[0-9]{1,3})""").matches(km)) return null
        return km.toDoubleOrNull()?.takeIf { it in .001..9999.999 }?.let { Math.round(it*1000).toDouble() }
    }
    fun speed(meters:Double,active:Duration):Double? {
        val seconds=active.seconds+active.nano/1e9
        return if(seconds>0) meters/seconds else null
    }
}
