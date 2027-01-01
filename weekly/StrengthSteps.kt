package explorer

class Exercise(val name:String,val sets:Int,val reps:String)
class Circuit(val rounds:Int,val restSeconds:Int,val moves:List<Exercise>)
data class StrengthStep(val set:Int,val name:String,val reps:String,val seconds:Int,val round:Int,val rounds:Int)

private val timed=Regex("""(?i)^\s*(\d+)\s*(s|sec(?:ond)?s?|m|min(?:ute)?s?)(?:\s+(each way|each side|per side))?\s*$""")
private val recovery=Regex("""(?i)rest\s+(\d+)\s*(s|sec(?:ond)?s?|m|min(?:ute)?s?)\s+between rounds""")
private fun seconds(n:String,unit:String)=(n.toIntOrNull() ?: 0).coerceIn(0,86400)*if(unit.startsWith("m",true)) 60 else 1

class StrengthSteps(w:WeekSession,title:String) {
    private val groups=w.groups.filterIsInstance<Circuit>().filter { it.moves.isNotEmpty() }+
        w.exercises.filterIsInstance<Exercise>().map { Circuit(1,0,listOf(it)) }
    val count=maxOf(1,groups.size)
    private val between=recovery.find(w.note)?.let { seconds(it.groupValues[1],it.groupValues[2]) }
    val steps=sequence {
        if(groups.isEmpty()) yield(StrengthStep(0,title,"",w.minutes.coerceIn(0,1440)*60,1,1))
        groups.forEachIndexed { i,g ->
            val rounds=maxOf(1,g.rounds)
            for(round in 1..rounds) g.moves.forEachIndexed { j,e ->
                val duration=timed.matchEntire(e.reps)?.groupValues
                val time=duration?.let { seconds(it[1],it[2]) } ?: 0
                val sides=if(duration?.get(3).isNullOrEmpty()) 1 else 2
                val sets=maxOf(1,e.sets)
                for(rep in 1..sets) {
                    for(side in 1..sides) {
                        val suffix=if(sides==1) "" else if(duration!![3].endsWith("way",true)) " · $side/2" else if(side==1) " · Left" else " · Right"
                        yield(StrengthStep(i,e.name+suffix,e.reps,time,round,rounds))
                    }
                    val last=rep==sets && j==g.moves.lastIndex
                    val rest=if(last && round<rounds) between ?: g.restSeconds else g.restSeconds
                    if(rest>0 && !(last && round==rounds && i==groups.lastIndex))
                        yield(StrengthStep(i,"Rest","",rest,round,rounds))
                }
            }
        }
    }
}

class StepClock {
    private var start=0L
    private var remaining=0L
    var paused=false
        private set
    fun reset(seconds:Int,now:Long) { remaining=seconds*1000L; start=now; paused=false }
    fun left(now:Long)=if(paused) remaining else (remaining-(now-start)).coerceAtLeast(0)
    fun pause(now:Long) { remaining=left(now); paused=true }
    fun resume(now:Long) { start=now; paused=false }
}
