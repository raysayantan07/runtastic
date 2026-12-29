package explorer

import java.time.*

fun main() {
    fun run(day:String,km:Double,seconds:Double?)=ResultRun(LocalDate.parse(day),Instant.parse(day+"T00:00:00Z"),km,seconds)
    val first=run("2025-01-01",5.0,1758.0)
    val later=run("2025-02-01",5.0,1600.0)
    val list=medals(listOf(later,first,first,run("2025-03-01",90.0,null),run("2026-01-01",100.0,null)),
        3,14,60,listOf(9 to 10,10 to 10,8 to 10,0 to 0,9 to 10))
    fun award(title:String)=list.single { it.title==title }
    check(award("SUB 30 • 5K").result=="29:18")
    check(award("SUB 25 • 5K").count==0)
    check(award("3 GOALS").count==1 && award("5 GOALS").count==0)
    check(award("10 RACES").count==1 && award("15 RACES").count==0)
    check(award("2 MONTHS").count==1 && award("3 MONTHS").count==0)
    check(award("90% COMPLETE").count==3 && award("100% COMPLETE").count==1)
    check(award("100 KM").count==2)
    check(medals(emptyList(),0,0,0,emptyList()).all { it.count==0 })
    check(medals(listOf(first,first),0,0,0,emptyList()).none { it.title=="10 KM" && it.count>0 })
    println("Verified ${list.size} milestones, evidence, repeats and boundaries")
}
