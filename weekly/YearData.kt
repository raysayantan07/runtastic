package explorer

import java.time.*

// Compile-only declarations for the existing model classes.
class SessionRef(val type:String)
class DayRuns(val refs:List<SessionRef>, val meters:Double?, val efforts:List<Any>) {
    val runCount get()=refs.count { it.type!="OTHER" }
    val strength get()=refs.any { it.type=="OTHER" }
}
typealias HeatMap = Map<YearMonth,Map<LocalDate,DayRuns>>
object YearData {
    fun months(today:LocalDate,year:Int):List<YearMonth> =
        ((if(year==today.year) today.monthValue else 12) downTo 1).map { YearMonth.of(year,it) }

    // The UI passes immutable Compose snapshots, stable until a write.
    private var previousRuns:HeatMap?=null
    private var previousSessions:Map<YearMonth,Map<LocalDate,List<SessionRef>>>?=null
    private var combined:HeatMap=emptyMap()
    @JvmStatic @Synchronized fun heat(runs:HeatMap,sessions:Map<YearMonth,Map<LocalDate,List<SessionRef>>>):HeatMap {
        if(runs===previousRuns && sessions===previousSessions) return combined
        val result=HashMap(runs)
        for((month,days) in sessions) {
            var changed:MutableMap<LocalDate,DayRuns>?=null
            for((date,refs) in days) {
                val strength=refs.filter { it.type=="OTHER" }
                if(strength.isEmpty()) continue
                val old=runs[month]?.get(date)
                if(changed==null) changed=HashMap(runs[month].orEmpty())
                changed[date]=DayRuns(old?.refs.orEmpty().filter { it.type!="OTHER" }+strength,old?.meters,old?.efforts.orEmpty())
            }
            if(changed!=null) result[month]=changed
        }
        previousRuns=runs
        previousSessions=sessions
        combined=result
        return result
    }
    fun mark(date:LocalDate,days:HeatMap,year:Int):Int {
        if(date.year!=year) return 0
        fun day(d:LocalDate)=days[YearMonth.from(d)]?.get(d)
        val here=day(date)
        if(here!=null && here.strength) return if(here.runCount>0) 2 else 1
        if(here!=null && here.runCount>0) return 0
        val monday=date.minusDays(date.dayOfWeek.value-1L)
        val workouts=(0L..6L).sumOf { day(monday.plusDays(it))?.refs?.size ?: 0 }
        return if(workouts>=5) 3 else 0
    }
}
