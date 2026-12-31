package explorer

import java.time.*

// Compile-only declarations for the existing model classes.
class BreakDays(val from:LocalDate,val until:LocalDate?) { fun covers(d:LocalDate)=d>=from && (until==null || d<=until) }
class SessionRef(val type:String,val start:Instant=Instant.EPOCH,val uid:String?=null,val title:String?=null)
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
    private class ProtectedMap(days:HeatMap,val breaks:List<BreakDays>):HeatMap by days
    @JvmStatic fun withBreaks(days:HeatMap,breaks:List<BreakDays>):HeatMap =
        if(breaks.isEmpty()) days else ProtectedMap(days,breaks)

    fun mark(date:LocalDate,days:HeatMap,year:Int):Int {
        if(date.year!=year) return 0
        fun day(d:LocalDate)=days[YearMonth.from(d)]?.get(d)
        fun protectedDay(d:LocalDate)=(days as? ProtectedMap)?.breaks?.any { it.covers(d) } == true
        val here=day(date)
        if(here!=null && here.strength) return if(here.runCount>0) 2 else 1
        if(here!=null && here.runCount>0) return 0
        if(protectedDay(date)) return 4
        val monday=date.minusDays(date.dayOfWeek.value-1L)
        val workouts=(0L..6L).sumOf { offset ->
            val d=monday.plusDays(offset)
            if(protectedDay(d)) 0 else day(d)?.refs?.size ?: 0
        }
        return if(workouts>=5) 3 else 0
    }
}

// Never use the distance editor's time-only alias matching for deletion.
object LocalWorkouts {
    const val HOLD_MS=1400L
    @Volatile var removed:Set<String> = emptySet()
    @JvmStatic fun visible(sessions:List<SessionRef>):List<SessionRef> {
        val ids=removed
        if(ids.isEmpty()) return sessions
        return sessions.filterNot {
            val id=if(it.uid.isNullOrBlank()) "time:${it.start}:${it.type}" else "uid:${it.uid}:${it.start}"
            id in ids
        }
    }
}
