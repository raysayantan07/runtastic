package explorer

import java.time.LocalDate

fun main() {
    val race=LocalDate.of(2025,12,29)
    fun awards(h:TrainingHistory)=medals(emptyList(),0,0,0,emptyList(),h)
    val days=(1L..5L).associate { race.plusDays(it) to 1 }
    for((i,event) in listOf("5K","10K","HM","25K","FM").withIndex()) {
        val h=TrainingHistory(days,days.keys,listOf(RaceDay(race,event)),listOf(BreakDays(race.minusWeeks(i+1L).plusDays(1),race)))
        val a=awards(h)
        check(a.single { it.family=="WARRIOR" && it.count>0 }.level==i)
        check(a.single { it.family=="COMEBACK" && it.count>0 }.level==i)
        check(a.single { it.family=="RUNTASTIC" && it.count>0 }.level==0)
        check(a.filter { it.secret && it.count==0 }.all { it.locked().family=="SECRET" && it.locked().title=="???" })
        val missed=awards(h.copy(workouts=mapOf(race.plusDays(1) to 2,race.plusDays(8) to 1)))
        check(missed.none { it.family=="WARRIOR" && it.count>0 })
    }
    val years=awards(TrainingHistory(mapOf(race to 300,race.plusYears(1) to 100)))
    check(years.single { it.title=="100 SESSIONS" }.note=="2025  ·  2026")
    check(years.single { it.title=="300 SESSIONS" }.note=="2025")
    check(years.filter { it.family=="YEARLY WORKOUTS" }.map { it.count }==listOf(2,1,1,1,1))
    check(galleryCards(years).filter { it.family=="SAMPLE" }.map { it.level }==listOf(3,4))
    check(raceClass(null,25.3)=="25K" && raceClass("HM",20.7)=="HM")
    println("Verified secret cards, annual repeats and samples")
}
