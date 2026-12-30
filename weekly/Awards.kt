package explorer

import java.time.LocalDate
import java.time.Instant
import kotlin.math.roundToInt

data class ResultRun(val day:LocalDate,val start:Instant,val km:Double,val seconds:Double?)
data class Medal(val title:String,val family:String,val level:Int,val count:Int,val result:String,val note:String,val serial:Int,
                 val legacySerial:String="DEMO",val earnedYears:List<Int> = emptyList()) {
    fun years():List<Int> {
        if(count==0) return emptyList()
        val evidence=when(family) {
            "PB","SINGLE RUN" -> listOfNotNull(runCatching { LocalDate.parse(note.substringAfterLast('/').trim()).year }.getOrNull())
            "YEARLY DISTANCE","YEARLY WORKOUTS" -> note.split("·").mapNotNull { it.trim().toIntOrNull() }.distinct()
            else -> earnedYears
        }
        return evidence.take(count)
    }
    // Keep the original title for award identity and Arcane's event split.
    val legacyTitle=title.replace(" • "," ")
    val category=if(family=="PB") "PERSONAL BEST" else family
    val secret get()=family=="RUNTASTIC" || family=="WARRIOR" || family=="COMEBACK"
    fun locked()=if(secret) copy(title="???",family="SECRET",result="",note="") else this
    val metal get()=metals[level]
    companion object { val metals=listOf("BRONZE","SILVER","GOLD","CHROMATIC SILVER","CHROMATIC GOLD") }
}

// Keep failures in a legacy record local to that record. Never persist partial counts.
internal inline fun <T> readAwardRecord(report:(Throwable)->Unit, read:()->T):T? {
    return try { read() }
    catch(e:RuntimeException) { report(e); null }
    catch(e:LinkageError) { report(e); null }
}

fun medals(input:List<ResultRun>, goals:Int, races:Int, streak:Int, plans:List<Pair<Int,Int>>,history:TrainingHistory=TrainingHistory()):List<Medal> {
    val runs=input.filter { it.km.isFinite() && it.km>0 }.sortedBy { it.start }.distinctBy { it.start }
    val cards=mutableListOf<Medal>()
    fun add(title:String,family:String,level:Int,count:Int,result:String,note:String=title,earned:List<Int> = emptyList()) {
        cards+=Medal(title,family,level.coerceAtMost(4),count,result,note,cards.size+1,earnedYears=earned)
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
    val raceYears=history.finishes.map { it.date.year }.sorted()
    fun series(name:String,values:List<Int>,actual:Int) {
        for((i,n) in values.withIndex()) add("$n "+if(n==1) name.dropLast(1) else name,name,i,
            if(actual>=n) 1 else 0,actual.toString(),"$n REQUIRED",
            if(name=="RACES" && raceYears.size==races) listOfNotNull(raceYears.getOrNull(n-1)) else emptyList())
    }
    series("GOALS",listOf(1,3,5,10,15),goals)
    series("RACES",listOf(5,10,15,20,25),races)
    for((i,days) in listOf(14,30,60,90,180).withIndex()) {
        val label=when(days){14->"2 WEEKS";30->"1 MONTH";else->"${days/30} MONTHS"}
        add(label,"CONSISTENCY",i,if(streak>=days) 1 else 0,"$streak","BEST STREAK IN DAYS")
    }
    for(n in listOf(90,100)) {
        val copies=plans.count { (done,total)->total>0 && done*100>=n*total }
        add("$n% COMPLETE","PLAN",if(n==90) 3 else 4,copies,"$n%","$copies PLANS",
            plans.mapIndexedNotNull { index,(done,total) ->
                history.planYears.getOrNull(index)?.takeIf { total>0 && done*100>=n*total }
            })
    }
    for((i,n) in listOf(5,10,21,42,50).withIndex()) {
        val first=runs.firstOrNull { it.km>=n }
        add("$n KM","SINGLE RUN",i,if(first==null) 0 else 1,"$n KM",first?.day.toString())
    }
    val years=runs.groupBy { it.day.year }.mapValues { (_,rs)->rs.sumOf { (it.km*1000).roundToInt().toLong() } }
    for((i,n) in listOf(200,300,500,750,1000).withIndex()) {
        val earned=years.filterValues { it>=n*1000 }.keys.sorted()
        add("$n KM","YEARLY DISTANCE",i,earned.size,"$n KM",earned.joinToString("  ·  "))
    }
    var lifetime=0L
    for(total in years.values) lifetime+=total
    for((i,n) in listOf(1000,2500,5000,7500,10000).withIndex())
        add("$n KM","LIFETIME",i,if(lifetime>=n*1000) 1 else 0,"$n KM","LIFETIME DISTANCE",
            listOfNotNull(years.keys.sorted().firstOrNull { y -> years.filterKeys { it<=y }.values.sum()>=n*1000L }))
    val daily=history.workouts.toMutableMap()
    val dates=history.runDays.toMutableSet()
    for((day,group) in runs.groupBy { it.day }) {
        dates.add(day)
        daily[day]=maxOf(daily[day]?:0,group.size)
    }
    val annual=mutableMapOf<Int,Int>()
    for((day,n) in daily) annual[day.year]=(annual[day.year]?:0)+n
    for((i,n) in listOf(100,150,200,250,300).withIndex()) {
        val earned=annual.filterValues { it>=n }.keys.sorted()
        add("$n SESSIONS","YEARLY WORKOUTS",i,earned.size,"$n",earned.joinToString("  ·  "))
    }
    val chainYears=mutableMapOf<Int,Int>()
    var longest=0
    var chain=0
    var previous:LocalDate?=null
    for(day in dates.sorted()) {
        chain=if(previous?.plusDays(1)==day) chain+1 else 1
        chainYears.putIfAbsent(chain,day.year)
        longest=maxOf(longest,chain)
        previous=day
    }
    for((i,n) in listOf(5,15,30,50,100).withIndex())
        add("$n DAYS","RUNTASTIC",i,if(longest>=n) 1 else 0,"$n","CONSECUTIVE RUN DAYS",listOfNotNull(chainYears[n]))
    val raceDates=history.finishes.map { it.date }.toSet()
    for((i,event) in listOf("5K","10K","HM","25K","FM").withIndex()) {
        val earned=history.finishes.filter { it.category==event }.mapNotNull { race ->
            (1L..7L).filter {
                val date=race.date.plusDays(it)
                date !in raceDates && (daily[date]?:0)>0
            }.getOrNull(1)?.let { race.date.plusDays(it) }
        }.minOrNull()
        add(event,"WARRIOR",i,if(earned!=null) 1 else 0,event,"2 TRAINING DAYS AFTER RACING",listOfNotNull(earned?.year))
    }
    val returns=history.pauses.mapNotNull { pause ->
        val end=pause.until ?: return@mapNotNull null
        val weeks=((end.toEpochDay()-pause.from.toEpochDay()+1)/7).coerceAtMost(5).toInt()
        val sessions=(1L..7L).sumOf {
            val date=end.plusDays(it)
            if(history.pauses.any { b -> b.covers(date) }) 0 else daily[date]?:0
        }
        if(sessions>=5) weeks to end.plusDays(7).year else null
    }
    for(n in 1..5) {
        val label=when(n){1->"1 WEEK";5->"5+ WEEKS";else->"$n WEEKS"}
        add(label,"COMEBACK",n-1,if(returns.any { it.first==n }) 1 else 0,label,"PERFECT WEEK AFTER BREAK",listOfNotNull(returns.filter { it.first==n }.minOfOrNull { it.second }))
    }
    // Number the complete catalogue before filtering by ownership.
    var secretNumber=0
    return cards.map { m ->
        m.copy(legacySerial=if(m.secret) "S${++secretNumber}" else "${m.serial}/${cards.size}")
    }
}

data class RaceDay(val date:LocalDate,val category:String)
data class TrainingHistory(
    val workouts:Map<LocalDate,Int> = emptyMap(),
    val runDays:Set<LocalDate> = emptySet(),
    val finishes:List<RaceDay> = emptyList(),
    val pauses:List<BreakDays> = emptyList(),
    val planYears:List<Int> = emptyList()
)

fun raceClass(category:String?,km:Double):String? {
    val label=category?.uppercase(java.util.Locale.US)?.replace(" ","")?.replace("KM","K")
    return when(label) {
        "5K","10K","25K","HM","FM" -> label
        "HALFMARATHON","21K","21.1K" -> "HM"
        "MARATHON","FULLMARATHON","42K","42.2K" -> "FM"
        else -> when(km) {
            in 4.75..5.5 -> "5K"
            in 9.5..11.0 -> "10K"
            in 20.0..22.5 -> "HM"
            in 23.75..26.5 -> "25K"
            in 40.0..44.5 -> "FM"
            else -> null
        }
    }
}

fun galleryCards(all:List<Medal>):List<Medal> {
    val earned=all.filter { it.count>0 }.toMutableList()
    if(all.isNotEmpty()) earned.addAll(earned.size/2,listOf(
        Medal("POLAR LIGHT","SAMPLE",3,1,"24:38","5K   /   SAMPLE DATA",0),
        Medal("SOLAR FLARE","SAMPLE",4,1,"52:10","10K   /   SAMPLE DATA",0)))
    return earned
}

internal class ArcaneLabel(m:Medal,total:Int) {
    val title=m.title.substringBefore(" • ")
    val strip=if(m.family=="PB") m.title.substringAfter(" • ")+"   PERSONAL BEST" else m.family
    val serial=if(m.serial==0) "SAMPLE" else "RUNTASTIC  ${m.serial}/$total"
    val note=if(m.family=="PB" || m.family=="SINGLE RUN") runCatching {
        java.time.LocalDate.parse(m.note.substringAfterLast('/').trim()).format(
            java.time.format.DateTimeFormatter.ofPattern("dd MMM yyyy",java.util.Locale.ENGLISH))
    }.getOrDefault(m.note) else m.note
}

internal fun newlyEarned(cards:List<Medal>,seen:Map<String,*>)=cards.filter {
    it.serial>0 && it.count>((seen[it.serial.toString()] as? Int) ?: 0)
}
