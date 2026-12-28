package explorer
import java.time.*

fun main() {
    for (month in 1..12) {
        val today = LocalDate.of(2026,month,1)
        val rolling = List(12) { YearMonth.from(today).minusMonths(it.toLong()) }
        val current = RaceWindow(today,2026)
        val prior = RaceWindow(today,2025)
        check(prior != current && prior == prior.copy())
        check(current.months(rolling)==rolling)
        check(RaceWindow(today,2027).months(rolling)==rolling)
        for (year in listOf(2025,2022,2024,2025)) {
            val months = RaceWindow(today,year).months(rolling)
            check(months.take(12)==rolling && months.distinct()==months)
            check(months.count { it.year==year }==12)
            check(months.all { it.year==year || it in rolling })
        }
    }
    val start = Instant.parse("2026-01-01T00:30:00Z")
    val local = start.atZone(ZoneId.of("America/Los_Angeles"))
    check(RaceWindow.includes(local,2025,false) && !RaceWindow.includes(local,2026,false))
    check(!RaceWindow.includes(local,2025,true))
    check(RaceWindow.includes(start.atZone(ZoneId.of("Asia/Kolkata")),2026,true))
    for(h in 0..23) {
        val t = ZonedDateTime.of(2024,2,29,h,59,59,0,ZoneOffset.UTC)
        check(RaceWindow.includes(t,2024,true) == (h < 12))
        check(RaceWindow.includes(t,2024,false))
        check(!RaceWindow.includes(t,2025,false))
    }
    val noon = ZonedDateTime.parse("2025-01-01T12:00:00Z")
    check(!RaceWindow.includes(noon,2025,true))
    check(RaceWindow.includes(noon.minusNanos(1),2025,true))
    println("Passed calendar, timezone, year and morning toggle checks")
}
