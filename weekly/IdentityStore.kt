package explorer

import android.content.Context
import android.content.SharedPreferences
import java.time.LocalDate

object IdentityStore {
    private lateinit var plans:SharedPreferences
    private lateinit var marks:SharedPreferences

    @JvmStatic fun init(context:Context) {
        plans=context.getSharedPreferences("week-plan",0)
        marks=context.getSharedPreferences("weekly-completion",0)
        val (changes,ticks)=Identity.migrate(plans.all,marks.all)
        if(ticks.isNotEmpty()) marks.edit().apply { ticks.forEach { (k,v)->putBoolean(k,v) } }.apply()
        if(changes.isNotEmpty()) plans.edit().apply { changes.forEach { (k,v)->putString(k,v) } }.apply()
    }

    // Old compact weekly strings carry no JSON fields. Bind once on first read.
    // The next edit serializes a complete Day, including this same key.
    @JvmStatic @Synchronized fun compact(day:WeekSession,date:String) {
        if(day.type==0) return
        val key="compact:$date"
        val saved=plans.getString(key,null)
        val id=saved ?: day.identity!!.id
        day.identity=PlannedId(id,LocalDate.parse(date))
        if(saved==null) {
            if(marks.contains(date)) marks.edit().putBoolean("workout:$id",marks.getBoolean(date,false)).apply()
            plans.edit().putString(key,id).apply()
        }
    }

    fun manual(w:WeekSession)=marks.getBoolean(Identity.key(w,""),false)

    private fun linkKey(w:WeekSession)="linked:"+requireNotNull(w.identity).id
    private fun pins(w:WeekSession)=PlanMatching.decode(plans.getString(linkKey(w),null))

    @Synchronized fun assign(day:WeekSession,refs:List<SessionRef>):DayMatch {
        distanceRevision(false)
        val items=DayWorkouts.members(day)
        val keys=items.map { "match:"+it.identity!!.id }
        val saved=keys.map { plans.getString(it,null) }
        val available=LocalWorkouts.visible(refs)
        val result=PlanMatching.match(day,available,available.associate { recordToken(it) to PlanRecords.measure(it) },
            items.map(::pins),items.map(::manual),saved,::acceptsWorkout)
        var edit:SharedPreferences.Editor?=null
        for((i,records) in result.links.withIndex()) {
            if(result.explicit[i].isNotEmpty()) continue
            val token=records.singleOrNull()?.let(::recordToken) ?: continue
            if(token!=saved[i]) edit=(edit ?: plans.edit()).putString(keys[i],token)
        }
        edit?.apply()
        return result
    }

    @Synchronized fun link(day:WeekSession,slot:Int,snapshot:DayMatch,selection:Set<String>):Boolean {
        val items=DayWorkouts.members(day)
        val w=items[slot]
        if(!w.run && selection.size>1) return false
        val eligible=LocalWorkouts.visible(snapshot.available).filter { acceptsWorkout(w.type,it.type,it.title) }
        if(!eligible.map(::recordToken).containsAll(selection)) return false
        val current=items.map(::pins)
        if(current!=snapshot.explicit) return false
        val changed=PlanMatching.change(current,slot,selection)
        val edit=plans.edit()
        for((i,item) in items.withIndex()) {
            if(i!=slot && current[i]==changed[i]) continue
            if(changed[i].isEmpty()) edit.remove(linkKey(item))
            else edit.putString(linkKey(item),PlanMatching.encode(changed[i]))
            edit.remove("match:"+item.identity!!.id)
        }
        edit.apply()
        distanceRevision(true)
        return true
    }

    fun mark(w:WeekSession,value:Boolean) {
        marks.edit().putBoolean(Identity.key(w,""),value).apply()
        distanceRevision(true)
    }
}
