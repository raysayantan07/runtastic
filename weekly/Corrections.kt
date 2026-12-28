package explorer

import java.time.Instant

// Compile-only counterpart of the original summary, excluded by compile.sh.
class Effort(val start:Instant,val seconds:Double?,val meters:Double?,val hr:Double?,
             val peak:Double?,val vo:Double?,val cadence:Double?,val kcal:Double?)

object Corrections {
    // Older summaries contain a start instant but no Samsung ID.
    fun index(values:Map<String,*>):Map<Instant,Int> {
        val result=mutableMapOf<Instant,Int>()
        for((key,m) in values) {
            if(m !is Int || m<=0) continue
            val text=when {
                key.startsWith("uid:") -> key.substring((key.lastIndexOf('T')-10).coerceAtLeast(0))
                key.startsWith("time:") -> key.removePrefix("time:").substringBeforeLast(':')
                else -> continue
            }
            val start=runCatching { Instant.parse(text) }.getOrNull() ?: continue
            result[start]=if(start in result) 0 else m
        }
        return result.filterValues { it>0 }
    }
    fun corrected(day:DayRuns,index:Map<Instant,Int>):DayRuns {
        if(index.isEmpty() || day.efforts.none { (it as Effort).start in index }) return day
        val efforts=day.efforts.map {
            val e=it as Effort
            val m=index[e.start] ?: return@map e
            Effort(e.start,e.seconds,m.toDouble(),e.hr,e.peak,e.vo,e.cadence,e.kcal)
        }
        val total=if(efforts.size==day.runCount && efforts.all { it.meters!=null })
            efforts.sumOf { it.meters!! } else null
        return DayRuns(day.refs,total,efforts)
    }
    fun project(raw:HeatMap,index:Map<Instant,Int>):HeatMap {
        if(index.isEmpty()) return raw
        val result=HashMap(raw)
        for((month,days) in raw) {
            var changed:MutableMap<java.time.LocalDate,DayRuns>?=null
            for((date,day) in days) {
                val adjusted=corrected(day,index)
                if(adjusted===day) continue
                if(changed==null) changed=HashMap(days)
                changed[date]=adjusted
            }
            if(changed!=null) result[month]=changed
        }
        return result
    }
}
