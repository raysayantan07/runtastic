package explorer

import java.time.LocalDate
import java.time.Instant
import kotlin.math.roundToInt

data class ResultRun(val day:LocalDate,val start:Instant,val km:Double,val seconds:Double?)
data class Medal(val title:String,val family:String,val level:Int,val count:Int,val result:String,val note:String,val serial:Int) {
    val metal get()=metals[level]
    companion object { val metals=listOf("BRONZE","SILVER","GOLD","CHROMATIC SILVER","CHROMATIC GOLD") }
}

// Keep failures in a legacy record local to that record. Never persist partial counts.
internal inline fun <T> readAwardRecord(report:(Throwable)->Unit, read:()->T):T? {
    return try { read() }
    catch(e:RuntimeException) { report(e); null }
    catch(e:LinkageError) { report(e); null }
}

fun medals(input:List<ResultRun>, goals:Int, races:Int, streak:Int, plans:List<Pair<Int,Int>>):List<Medal> {
    val runs=input.filter { it.km.isFinite() && it.km>0 }.sortedBy { it.start }.distinctBy { it.start }
    val cards=mutableListOf<Medal>()
    fun add(title:String,family:String,level:Int,count:Int,result:String,note:String=title) {
        cards+=Medal(title,family,level.coerceAtMost(4),count,result,note,cards.size+1)
    }
    // The first run crossing a time gate remains its evidence even after a faster PB.
    val gates=listOf(
        Triple("5K",5.0,listOf(40,35,30,27,25)),
        Triple("10K",10.0,listOf(75,70,65,60,55)),
        Triple("HM",21.0975,listOf(180,165,150,120,105)),
        Triple("FM",42.195,listOf(360,330,300,240,210))
    )
    fun clock(minutes:Int)="%d:%02d".format(java.util.Locale.US,minutes/60,minutes%60)
    for((event,km,limits) in gates) {
        for((i,limit) in limits.withIndex()) {
            val run=runs.firstOrNull { it.km>=km && it.seconds!=null && it.seconds>0 && it.seconds<limit*60 }
            val secs=run?.seconds?.toInt()?:0
            val gate=if(km>10) clock(limit) else limit.toString()
            val time=if(secs<3600) clock(secs) else clock(secs/60)+":%02d".format(java.util.Locale.US,secs%60)
            add("SUB $gate • $event","PB",i,if(run==null) 0 else 1,time,"$event   /   ${run?.day}")
        }
    }
    fun series(name:String,values:List<Int>,actual:Int) {
        for((i,n) in values.withIndex()) add("$n "+if(n==1) name.dropLast(1) else name,name,i,
            if(actual>=n) 1 else 0,actual.toString(),"$n REQUIRED")
    }
    series("GOALS",listOf(1,3,5,10,15),goals)
    series("RACES",listOf(5,10,15,20,25),races)
    for(m in (1..12).toList()+listOf(24,36)) {
        val days=m/12*365+m%12*30
        val label=when(m){1->"1 MONTH";12->"1 YEAR";24,36->"${m/12} YEARS";else->"$m MONTHS"}
        add(label,"STREAK",listOf(3,6,12,24).count { m>=it },if(streak>=days) 1 else 0,"$streak","BEST STREAK IN DAYS")
    }
    for(n in listOf(90,100)) {
        val copies=plans.count { (done,total)->total>0 && done*100>=n*total }
        add("$n% COMPLETE","PLAN",if(n==90) 3 else 4,copies,"$n%","$copies PLANS")
    }
    for((i,n) in listOf(5,10,21,42,50).withIndex()) {
        val first=runs.firstOrNull { it.km>=n }
        add("$n KM","SINGLE RUN",i,if(first==null) 0 else 1,"$n KM",first?.day.toString())
    }
    val years=runs.groupBy { it.day.year }.mapValues { (_,rs)->rs.sumOf { (it.km*1000).roundToInt().toLong() } }
    for((i,n) in listOf(250,500,750,1000,1500).withIndex()) {
        val copies=years.values.count { it>=n*1000 }
        add("$n KM","YEARLY",i,copies,"$n KM","$copies QUALIFYING YEARS")
    }
    var lifetime=0L
    for(total in years.values) lifetime+=total
    for((i,n) in listOf(1000,2500,5000,7500,10000).withIndex())
        add("$n KM","LIFETIME",i,if(lifetime>=n*1000) 1 else 0,"$n KM","LIFETIME DISTANCE")
    return cards
}
