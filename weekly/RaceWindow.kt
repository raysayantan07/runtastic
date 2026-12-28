package explorer

import java.time.LocalDate
import java.time.YearMonth

// Both fields are part of the Compose sync key. Preserve the rolling calendar
// as the prefix so the normal current-month refresh and cache scan still work.
data class RaceWindow(val today:LocalDate, val year:Int, val trainingYear:Int=today.year) {
    fun months(rolling:List<YearMonth>):List<YearMonth> {
        if(year >= today.year && trainingYear==today.year) return rolling
        val result = LinkedHashSet(rolling)
        for(y in setOf(year,trainingYear)) if(y < today.year)
            for(month in 12 downTo 1) result.add(YearMonth.of(y,month))
        return result.toList()
    }
    fun syncMonths()=months(List(12) { YearMonth.from(today).minusMonths(it.toLong()) })
    companion object {
        @JvmStatic fun includes(start:java.time.ZonedDateTime, year:Int, morning:Boolean) =
            start.year == year && (!morning || start.hour < 12)
        @JvmStatic fun heading(year:Int) = "SAMSUNG RUNS  ·  $year  /  FILTER BY DATE"
    }
}
