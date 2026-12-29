package explorer

import java.time.Instant

// Compile-only counterpart of the original summary, excluded by compile.sh.
class Effort(val start:Instant,val seconds:Double?,val meters:Double?,val hr:Double?,
             val peak:Double?,val vo:Double?,val cadence:Double?,val kcal:Double?)

object Corrections {
    // Older summaries contain a start instant but no Samsung ID.
    fun start(key:String):Instant? {
        val text=when {
            key.startsWith("uid:") -> key.substring((key.lastIndexOf('T')-10).coerceAtLeast(0))
            key.startsWith("time:") -> key.removePrefix("time:").substringBeforeLast(':')
            else -> return null
        }
        return runCatching { Instant.parse(text) }.getOrNull()
    }
    fun index(values:Map<String,*>):Map<Instant,Int> {
        val result=mutableMapOf<Instant,Int>()
        for((key,m) in values) {
            if(m !is Int || m !in 1..9999999) continue
            val at=start(key) ?: continue
            result[at]=if(at in result && result[at]!=m) 0 else m
        }
        return result.filterValues { it>0 }
    }
    // A Samsung reimport can change the UID. Reuse the existing preference
    // so editing or resetting the reimport never leaves a stale override.
    fun aliases(key:String,values:Map<String,*>):List<String> {
        val at=start(key) ?: return listOf(key)
        val matches=values.keys.filter { start(it)==at }
        return if(matches.isNotEmpty() && matches.map { values[it] }.distinct().size==1) matches else listOf(key)
    }
    fun corrected(day:DayRuns,index:Map<Instant,Int>):DayRuns {
        if(index.isEmpty() || day.efforts.none { (it as Effort).start in index }) return day
        val efforts=day.efforts.map {
            val e=it as Effort
            val m=index[e.start] ?: return@map e
            Effort(e.start,e.seconds,m.toDouble(),e.hr,e.peak,e.vo,e.cadence,e.kcal)
        }
        val total=if(efforts.size==day.runCount && efforts.all { it.meters!=null })
            efforts.sumOf { it.meters!! } else null
        return DayRuns(day.refs,total,efforts)
    }
    fun project(raw:HeatMap,index:Map<Instant,Int>):HeatMap {
        if(index.isEmpty()) return raw
        val result=HashMap(raw)
        for((month,days) in raw) {
            var changed:MutableMap<java.time.LocalDate,DayRuns>?=null
            for((date,day) in days) {
                val adjusted=corrected(day,index)
                if(adjusted===day) continue
                if(changed==null) changed=HashMap(days)
                changed[date]=adjusted
            }
            if(changed!=null) result[month]=changed
        }
        return result
    }
}

// Portable backup deliberately omits Samsung IDs, sensor data and routes.
object DistanceArchive {
    private const val NAME="runtastic-distances-v1.bin"
    fun write(out:java.io.OutputStream,values:Map<String,*>) {
        val entries=Corrections.index(values)
        require(entries.size<=100000 && values.keys.all { Corrections.start(it) in entries.keys })
        java.util.zip.ZipOutputStream(out.buffered()).use { zip ->
            zip.putNextEntry(java.util.zip.ZipEntry(NAME))
            val data=java.io.DataOutputStream(zip)
            data.writeInt(entries.size)
            for((time,meters) in entries) {
                data.writeLong(time.epochSecond)
                data.writeInt(time.nano)
                data.writeInt(meters)
            }
            zip.closeEntry()
        }
    }
    fun merge(input:java.io.InputStream,current:Map<String,*>):Map<String,Int> {
        val occupied=current.keys.mapNotNull { Corrections.start(it) }.toSet()
        val seen=hashSetOf<Instant>()
        val additions=mutableMapOf<String,Int>()
        java.util.zip.ZipInputStream(input.buffered()).use { zip ->
            require(zip.nextEntry?.name==NAME)
            val data=java.io.DataInputStream(zip)
            val count=data.readInt()
            require(count in 0..100000)
            repeat(count) {
                val seconds=data.readLong()
                val nanos=data.readInt()
                val meters=data.readInt()
                require(nanos in 0..999999999 && meters in 1..9999999)
                val at=Instant.ofEpochSecond(seconds,nanos.toLong())
                require(seen.add(at))
                if(at !in occupied) additions["time:$at:RUNNING"]=meters
            }
            require(data.read()==-1 && zip.nextEntry==null)
        }
        return additions
    }
}
