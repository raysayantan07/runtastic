package explorer

import java.time.LocalDate
import java.util.UUID
import org.json.JSONObject

class PlannedId(val id:String=UUID.randomUUID().toString(), original:LocalDate?=null) {
    var originalDate=original
        private set
    fun schedule(date:LocalDate) { if(originalDate==null) originalDate=date }
    override fun equals(other:Any?)=other is PlannedId && id==other.id
    override fun hashCode()=id.hashCode()
}

object Identity {
    @JvmStatic fun create(type:Int)=if(type==0) null else PlannedId()
    @JvmStatic fun inherit(old:WeekSession,next:WeekSession) {
        if(next.type!=0 && old.identity!=null) next.identity=old.identity
    }
    @JvmStatic fun key(day:WeekSession,date:String)=day.identity?.let { "workout:"+it.id } ?: date
    @JvmStatic fun schedule(day:WeekSession,start:LocalDate,index:Int) {
        val date=start.plusDays(index.toLong())
        day.identity?.schedule(date)
        day.extraWorkouts?.forEach { it.identity?.schedule(date) }
    }

    // Return the draft map unchanged unless an actual duplicate needs detaching.
    @JvmStatic fun prepare(start:LocalDate,days:Map<Int,WeekSession>):Map<Int,WeekSession> {
        val seen=mutableSetOf<PlannedId>()
        var result:MutableMap<Int,WeekSession>?=null
        for((offset,day) in days) {
            if(day.type==0) continue
            var replacement:MutableList<WeekSession>?=null
            for((i,w) in DayWorkouts.members(day).withIndex()) {
                if(w.identity?.let(seen::add)==true) continue
                val list=replacement ?: DayWorkouts.all(day).toMutableList().also { replacement=it }
                list[i]=DayWorkouts.single(w).also { it.identity=PlannedId() }
            }
            val item=replacement?.let { DayWorkouts.pack(it) } ?: day
            if(item!==day) {
                if(result==null) result=days.toMutableMap()
                result[offset]=item
            }
            schedule(item,start,offset)
        }
        return result ?: days
    }

    // Imported revisions should count changed prescriptions, not newly minted IDs.
    @JvmStatic fun samePrescription(a:WeekSession?,b:WeekSession?):Boolean {
        if(a==null || b==null) return a===b
        val left=DayWorkouts.members(a)
        val right=DayWorkouts.members(b)
        return left.size==right.size && left.indices.all { i ->
            val x=left[i]
            val y=right[i]
            x.type==y.type && x.minutes==y.minutes && x.note==y.note && x.km==y.km &&
                x.exercises==y.exercises && x.custom==y.custom && x.intervals==y.intervals && x.groups==y.groups
        }
    }

    // Ordinals pair the native JSON writer's rows with their objects only during I/O.
    private fun visit(root:JSONObject,action:(JSONObject,Int,Int)->Unit) {
        val rows=root.getJSONArray("workouts")
        val counts=mutableMapOf<Int,Int>()
        for(i in 0 until rows.length()) {
            val row=rows.getJSONObject(i)
            if(row.optString("type")=="rest") continue
            val offset=(row.getInt("week")-1)*7+row.getInt("day")-1
            val ordinal=counts[offset] ?: 0
            action(row,offset,ordinal)
            counts[offset]=ordinal+1
        }
    }
    private const val ID="workoutId"
    private const val DATE="originalDate"
    @JvmStatic fun strip(raw:String):String {
        if(ID !in raw && DATE !in raw) return raw
        val root=JSONObject(raw)
        val rows=root.getJSONArray("workouts")
        for(i in 0 until rows.length()) {
            rows.getJSONObject(i).apply { remove(ID); remove(DATE) }
        }
        return root.toString()
    }
    private fun read(row:JSONObject,date:LocalDate,seen:MutableSet<String>):PlannedId {
        val id=runCatching { UUID.fromString(row.optString(ID)).toString() }.getOrNull()
        if(id==null || !seen.add(id)) return PlannedId(original=date)
        return PlannedId(id,runCatching { LocalDate.parse(row.optString(DATE)) }.getOrDefault(date))
    }
    private fun JSONObject.write(key:PlannedId) {
        put(ID,key.id)
        put(DATE,requireNotNull(key.originalDate).toString())
    }
    private fun Program.item(offset:Int,index:Int):WeekSession {
        val day=days.getValue(offset)
        return if(index==0) day else day.extraWorkouts!![index-1]
    }
    @JvmStatic fun restore(plan:Program,raw:String) {
        if(ID !in raw) return
        val seen=mutableSetOf<String>()
        visit(JSONObject(raw)) { row,d,i ->
            plan.item(d,i).identity=read(row,plan.start.plusDays(d.toLong()),seen)
        }
    }
    @JvmStatic fun serialize(plan:Program,raw:String):String {
        val root=JSONObject(raw)
        visit(root) { row,d,i -> row.write(requireNotNull(plan.item(d,i).identity)) }
        return root.toString()
    }

    // Upgrade once in the same stores that ship in schema 2. A legacy day flag
    // had no individual meaning on multi-session days. Never fan it out.
    fun migrate(plans:Map<String,*>,marks:Map<String,*>):Pair<Map<String,String>,Map<String,Boolean>> {
        val updates=mutableMapOf<String,String>()
        val ticks=mutableMapOf<String,Boolean>()
        val claimed=mutableSetOf<String>()
        val selected="program"+(plans["selected"] ?: -1)
        val programKey=Regex("(program|undo)[0-9]*")
        for(name in plans.keys.sortedBy { when { it==selected -> 0; it.startsWith("past")->1; else->2 } }) {
            val raw=plans[name] as? String ?: continue
            if(!raw.trimStart().startsWith("{")) continue
            val date=if(name.matches(programKey)) null else
                runCatching { LocalDate.parse(name.removePrefix("past")) }.getOrNull() ?: continue
            runCatching {
                val root=JSONObject(raw)
                val start=date ?: LocalDate.parse(root.getString("start"))
                val seen=mutableSetOf<String>()
                val owners=mutableMapOf<String,String?>()
                var changed=false
                visit(root) { row,d,i ->
                    val current=date ?: start.plusDays(d.toLong())
                    val key=read(row,current,seen)
                    val missing=!row.has(ID)
                    if(row.optString(ID)!=key.id || row.optString(DATE)!=key.originalDate.toString()) {
                        row.write(key)
                        changed=true
                    }
                    owners[current.toString()]=if(i==0 && missing) "workout:"+key.id else null
                }
                if(changed) updates[name]=root.toString()
                if(name==selected || date!=null) for((day,key) in owners) {
                    if(!claimed.add(day) || key==null || key in marks) continue
                    (marks[day] as? Boolean)?.let { ticks[key]=it }
                }
            }
        }
        return updates to ticks
    }
}
