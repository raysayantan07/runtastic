package explorer

import org.json.JSONArray

data class Measurement(val meters:Double?,val seconds:Long?)
data class DayMatch(
    val available:List<SessionRef>,
    val data:Map<String,Measurement>,
    val links:List<List<SessionRef>>,
    val manual:List<Boolean>,
    val explicit:List<Set<String>>,
    val checked:List<Boolean>
) {
    fun meters(ref:SessionRef)=data[recordToken(ref)]?.meters ?: 0.0
    fun owner(token:String)=links.indexOfFirst { rows -> rows.any { recordToken(it)==token } }
}

object PlanMatching {
    fun target(w:WeekSession)=if(w.run && w.distance>0) w.distance*1000 else 0.0
    fun qualifies(w:WeekSession,meters:Double)=meters+1e-6>=target(w)
    fun encode(tokens:Set<String>)=JSONArray(tokens.toList()).toString()
    fun decode(raw:String?):Set<String> {
        if(raw==null) return emptySet()
        val list=JSONArray(raw)
        return List(list.length()) { list.getString(it) }.toSet()
    }
    fun change(current:List<Set<String>>,slot:Int,selection:Set<String>):List<Set<String>> =
        current.mapIndexed { i,old -> if(i==slot) selection.toSet() else old-selection }

    fun match(day:WeekSession,refs:List<SessionRef>,data:Map<String,Measurement>,
              pinned:List<Set<String>>,manual:List<Boolean>,saved:List<String?>,
              accepts:(Int,String,String?)->Boolean):DayMatch {
        val items=DayWorkouts.members(day)
        val records=LocalWorkouts.visible(refs).sortedBy { it.start }.distinctBy {
            it.uid?.takeIf(String::isNotBlank) ?: it.start
        }
        val free=records.toMutableList()
        val links=List(items.size) { mutableListOf<SessionRef>() }
        fun meters(r:SessionRef)=data[recordToken(r)]?.meters ?: 0.0
        fun compatible(i:Int,r:SessionRef)=accepts(items[i].type,r.type,r.title)
        fun put(i:Int,r:SessionRef) { links[i].add(r); free.remove(r) }
        for((i,w) in items.withIndex()) {
            for(r in records) if(r in free && recordToken(r) in pinned[i] && compatible(i,r)) {
                put(i,r)
                if(!w.run) break
            }
        }
        fun open(i:Int)=links[i].isEmpty() && !manual[i]
        // All run types accept the same sports. Eligibility is a nested set:
        // give the longest target the shortest adequate run. Exchanging that
        // pair with any other feasible pairing cannot increase cardinality
        // or reduce total surplus. Equal targets retain prescription order.
        val chosen=mutableListOf<SessionRef>()
        val winners=mutableListOf<Int>()
        for(i in items.indices.filter { open(it) && target(items[it])>0 }.sortedByDescending { target(items[it]) }) {
            val r=free.filter { compatible(i,it) && qualifies(items[i],meters(it)) }.minByOrNull(::meters) ?: continue
            chosen.add(r)
            winners.add(i)
            free.remove(r)
        }
        // Cost is now fixed. Choose the earliest record for each winner that
        // leaves the remaining targets feasible, even when targets differ.
        chosen.sortBy { it.start }
        winners.sort()
        for((k,i) in winners.withIndex()) {
            val remaining=winners.drop(k+1).sortedBy { target(items[it]) }
            val r=chosen.first { candidate ->
                qualifies(items[i],meters(candidate)) &&
                    (chosen-candidate).sortedBy(::meters).withIndex().all { (j,other) ->
                        qualifies(items[remaining[j]],meters(other))
                    }
            }
            links[i].add(r)
            chosen.remove(r)
        }
        // Keep the previous stable, chronological behaviour for untargeted work.
        for(reserve in listOf(true,false)) for((i,w) in items.withIndex()) {
            if(target(w)>0 || links[i].isNotEmpty() || (!reserve && manual[i])) continue
            free.firstOrNull { compatible(i,it) && (!reserve || recordToken(it)==saved[i]) }?.let { put(i,it) }
        }
        val checked=items.indices.map { i ->
            manual[i] || (links[i].isNotEmpty() && qualifies(items[i],links[i].sumOf(::meters)))
        }
        return DayMatch(records,data,links,manual,pinned,checked)
    }
}
