package explorer

import java.time.*

fun main() {
    fun run(day:String,km:Double,seconds:Double?)=ResultRun(LocalDate.parse(day),Instant.parse(day+"T00:00:00Z"),km,seconds)
    val first=run("2025-01-01",5.0,1758.0)
    val later=run("2025-02-01",5.0,1600.0)
    val list=medals(listOf(later,first,first,run("2025-03-01",240.0,null),run("2026-01-01",250.0,null)),
        3,14,60,listOf(9 to 10,10 to 10,8 to 10,0 to 0,9 to 10))
    check(list.filterNot { it.secret }.map { it.legacySerial }==(1..57).map { "$it/72" })
    check(list.filter { it.secret }.map { it.legacySerial }==(1..15).map { "S$it" })
    check(list.map { it.legacySerial }==medals(emptyList(),0,0,0,emptyList()).map { it.legacySerial })
    check(list.first().legacyTitle=="SUB 40 5K")
    check(list.count { it.category=="PERSONAL BEST" }==20)
    check(list.all { '•' !in it.legacyTitle && it.category!="PB" })
    check(list.filter { it.family!="PB" }.all { it.category==it.family })
    check(list.filter { it.secret }.all { it.locked().category=="SECRET" && it.locked().legacyTitle=="???" })
    fun award(title:String)=list.single { it.title==title }
    check(award("SUB 30 • 5K").result=="29:18")
    check(award("SUB 30 • 5K").years()==listOf(2025))
    check(list.single { it.family=="YEARLY DISTANCE" && it.level==0 }.years()==listOf(2025,2026))
    check(award("3 GOALS").years().isEmpty())
    val dates=TrainingHistory(finishes=List(5){ RaceDay(LocalDate.of(2020+it,1,1),"5K") },planYears=listOf(2023,2024))
    val dated=medals(listOf(run("2024-01-01",900.0,null),run("2025-02-01",100.0,null)),0,5,0,listOf(9 to 10,10 to 10),dates)
    check(dated.single { it.title=="5 RACES" }.years()==listOf(2024))
    check(dated.single { it.title=="90% COMPLETE" }.years()==listOf(2023,2024))
    check(dated.single { it.family=="LIFETIME" && it.level==0 }.years()==listOf(2025))
    check(award("SUB 25 • 5K").count==0)
    check(award("3 GOALS").count==1 && award("5 GOALS").count==0)
    check(award("10 RACES").count==1 && award("15 RACES").count==0)
    check(award("2 MONTHS").count==1 && award("3 MONTHS").count==0)
    check(award("90% COMPLETE").count==3 && award("100% COMPLETE").count==1)
    check(award("200 KM").count==2 && award("200 KM").note=="2025  ·  2026")
    check(medals(emptyList(),0,0,0,emptyList()).all { it.count==0 })
    check(medals(listOf(first,first),0,0,0,emptyList()).none { it.title=="10 KM" && it.count>0 })
    check(list.size==72)
    for(family in listOf("PB","RACES","GOALS","YEARLY DISTANCE","CONSISTENCY","YEARLY WORKOUTS","SINGLE RUN","LIFETIME")) {
        val group=list.filter { it.family==family }
        check(group.size==if(family=="PB") 20 else 5)
        group.forEachIndexed { i,m -> check(m.level==i%5) }
    }
    check(award("5 RACES").metal=="BRONZE")
    for((event,km,limits) in listOf(
        Triple("5K",5.0,listOf(40,35,30,27,25)),Triple("10K",10.0,listOf(75,70,65,60,55)),
        Triple("HM",21.0975,listOf(180,165,150,120,105)),Triple("FM",42.195,listOf(360,330,300,240,210)))) {
        for((i,n) in limits.withIndex()) {
            fun at(distance:Double,seconds:Double)=medals(listOf(run("2026-03-01",distance,seconds)),0,0,0,emptyList())
                .single { it.family=="PB" && it.title.endsWith("• $event") && it.level==i }
            check(at(km,n*60.0).count==0 && at(km,n*60.0-1).count==1)
            check(at(km-.001,n*60.0-1).count==0)
        }
    }
    var errors=0
    val restored=listOf(1,2,3,4).mapNotNull { n ->
        readAwardRecord({ errors++ }) {
            if(n==2) error("incomplete record")
            if(n==3) throw NoSuchMethodError()
            n
        }
    }
    check(restored==listOf(1,4) && errors==2)
    val invalid=run("2025-03-02",Double.NaN,null)
    val partial=medals(listOf(invalid,first),1,5,0,listOf(0 to 0))
    check(partial.single { it.title=="5 RACES" }.count==1)
    check(partial.single { it.title=="SUB 30 • 5K" }.count==1)
    println("Verified ${list.size} milestones, evidence, repeats and boundaries")
}
