package explorer

// Compile-time projection. The installed model lives in WeekSession.smali.
class Program(val start:java.time.LocalDate,val length:Int,days:Map<Int,WeekSession>) {
    val days=Identity.prepare(start,days)
}
class WeekSession(val type:Int,val minutes:Int,val note:String,val km:Double,val exercises:List<Any>,
                  val custom:Boolean,val intervals:List<Any>,val groups:List<Any>) {
    @JvmField var identity=Identity.create(type)
    @JvmField var extraWorkouts:List<WeekSession>?=null
    external fun duration():String
    external fun switch(t:Int):WeekSession
}

// Keep seven calendar slots. Only the first entry owns the sibling list.
// Never mutate sessions already held by saved plans or Compose snapshots.
object DayWorkouts {
    fun single(s:WeekSession,note:String=s.note)=WeekSession(s.type,s.minutes,note,s.km,s.exercises,s.custom,s.intervals,s.groups).also { Identity.inherit(s,it) }
    // Read-only iteration without allocating a fresh primary for every match.
    fun members(s:WeekSession)=listOf(s)+s.extraWorkouts.orEmpty()
    fun all(s:WeekSession)=listOf(single(s))+s.extraWorkouts.orEmpty()
    fun remove(day:WeekSession,index:Int):WeekSession {
        val items=all(day).toMutableList()
        require(items.size>1)
        items.removeAt(index)
        return pack(items)
    }
    fun pack(items:List<WeekSession>):WeekSession {
        val seen=mutableSetOf<String>()
        val active=items.filter { it.type!=0 }.map { w ->
            if(seen.add(w.identity!!.id)) w else single(w).also { it.identity=PlannedId() }
        }
        if(active.isEmpty()) return single(items.first())
        return single(active.first()).also { if(active.size>1) it.extraWorkouts=active.drop(1) }
    }
    @JvmStatic fun primary(old:WeekSession,next:WeekSession):WeekSession {
        val edited=single(next).also { Identity.inherit(old,it) }
        return if(old.extraWorkouts==null) edited else pack(listOf(edited)+old.extraWorkouts.orEmpty())
    }
    @JvmStatic fun append(days:MutableMap<Int,WeekSession>,key:Int,item:WeekSession) {
        val prev=days[key]
        days[key]=if(prev==null) item else pack(all(prev)+item)
    }
    @JvmStatic fun entries(days:Map<Int,WeekSession>):Iterator<Map.Entry<Int,WeekSession>> =
        days.entries.asSequence().flatMap { (key,item) ->
            sequenceOf(item).plus(item.extraWorkouts.orEmpty().asSequence()).map {
                java.util.AbstractMap.SimpleImmutableEntry(key,it)
            }
        }.iterator()
    fun swap(days:List<WeekSession>,a:Int,b:Int,left:Int,right:Int):List<WeekSession> {
        if(a==b) return days
        val result=days.toMutableList()
        if(left<0 || right<0) {
            result[a]=days[b]
            result[b]=days[a]
        } else {
            val one=all(days[a]).toMutableList()
            val two=all(days[b]).toMutableList()
            val moved=one[left]
            one[left]=two[right]
            two[right]=moved
            result[a]=pack(one)
            result[b]=pack(two)
        }
        return result
    }
}

fun recordToken(record:SessionRef)="${record.start}|${record.type}|${record.uid.orEmpty()}"

// Reserve still-eligible associations before filling gaps in chronological order.
// A manually completed workout should not consume another workout's only record.
fun assignRecords(day:WeekSession,records:List<SessionRef>,
                  saved:List<String?> = emptyList(),manual:List<Boolean> = emptyList(),
                  accepts:(Int,String,String?)->Boolean):List<SessionRef?> {
    val available=records.sortedBy { it.start }.distinctBy {
        it.uid?.takeIf(String::isNotBlank) ?: it.start
    }.toMutableList()
    val items=DayWorkouts.members(day)
    val result=MutableList<SessionRef?>(items.size) { null }
    for(reserve in listOf(true,false)) for((i,w) in items.withIndex()) {
        if(result[i]!=null || (!reserve && manual.getOrNull(i)==true)) continue
        val index=available.indexOfFirst {
            (!reserve || saved.getOrNull(i)==recordToken(it)) && accepts(w.type,it.type,it.title)
        }
        if(index>=0) result[i]=available.removeAt(index)
    }
    return result
}

fun workoutTapes(labels:List<String>):List<String> =
    if(labels.size>2) labels.take(2)+"+" else labels

fun nearestWorkout(offset:Int,width:Int,count:Int):Int =
    ((offset+width/2)/width.coerceAtLeast(1)).coerceIn(0,count-1)
