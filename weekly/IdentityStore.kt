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

    @Synchronized fun assign(day:WeekSession,refs:List<SessionRef>):List<SessionRef?> {
        val items=DayWorkouts.members(day)
        val keys=items.map { "match:"+it.identity!!.id }
        val saved=keys.map { plans.getString(it,null) }
        val assigned=assignRecords(day,refs,saved,items.map(::manual),::acceptsWorkout)
        var edit:SharedPreferences.Editor?=null
        for((i,record) in assigned.withIndex()) {
            // A cache miss during sync cannot erase a link or count as evidence.
            val token=record?.let(::recordToken) ?: continue
            if(token!=saved[i]) edit=(edit ?: plans.edit()).putString(keys[i],token)
        }
        edit?.apply()
        return assigned
    }
}
