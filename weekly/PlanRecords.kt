package explorer

import android.os.Handler
import android.os.Looper
import java.time.LocalDate
import java.util.concurrent.ConcurrentHashMap

// Projections of the installed cache types. No archive reads in Compose.
class WorkoutCache { external fun detail(ref:SessionRef):CalendarRead }
class CalendarRead(val run:Run?)

object PlanRecords {
    private val raw=ConcurrentHashMap<String,Measurement>()

    // Invoked by the existing background month reader. An Effort lacks a UID,
    // so resolve start-time collisions against individual archive entries.
    @JvmStatic fun publish(cache:WorkoutCache,refs:List<SessionRef>,days:Map<LocalDate,DayRuns>) {
        val efforts=days.values.flatMap { it.efforts.filterIsInstance<Effort>() }.groupBy { it.start }
        val counts=refs.groupingBy { it.start }.eachCount()
        var changed=false
        for(ref in refs) {
            if(!acceptsWorkout(0,ref.type,ref.title)) continue
            val e=efforts[ref.start]?.singleOrNull()?.takeIf { counts[ref.start]==1 && ref.type!="OTHER" }
            val value=if(e!=null) Measurement(e.meters,e.seconds?.toLong()) else {
                val run=try { cache.detail(ref).run } catch(_:Exception) { null } ?: continue
                if(run.start!=ref.start) continue
                Measurement(run.meters,run.duration.seconds)
            }
            if(raw.put(recordToken(ref),value)!=value) changed=true
        }
        if(changed) Handler(Looper.getMainLooper()).post { distanceRevision(true) }
    }

    fun measure(ref:SessionRef):Measurement {
        val m=raw[recordToken(ref)] ?: Measurement(null,null)
        if(ref.type=="OTHER") return m
        val key=DistanceEdit.key(ref.uid,ref.start,ref.type)
        return m.copy(meters=DistanceEdit.adjust(key,m.meters)?.takeIf { it.isFinite() && it>=0 })
    }
}
