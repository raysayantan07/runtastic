package explorer

// Keep the slot assignments alongside the list consumed by recorded-workout UI.
// Rebuild from the current date's inputs so swaps never carry a completion along.
object Checkoff {
    fun assigned(matches:List<SessionRef>,index:Int)=(matches as? Slots)?.assigned?.getOrNull(index)
    private class Slots(val assigned:List<SessionRef?>):AbstractList<SessionRef>() {
        val records=assigned.filterNotNull()
        override val size get()=records.size
        override fun get(index:Int)=records[index]
    }

    @JvmStatic fun matches(day:WeekSession,refs:List<SessionRef>?,original:List<SessionRef>):List<SessionRef> =
        if(day.extraWorkouts==null) original else Slots(assignRecords(day,refs.orEmpty(),::acceptsWorkout))

    @JvmStatic fun done(records:List<SessionRef>,original:Boolean):Boolean =
        if(records is Slots) records.size==records.assigned.size else original

    @JvmStatic fun completed(day:WeekSession,refs:List<SessionRef>):Boolean =
        assignRecords(day,refs,::acceptsWorkout).all { it!=null }

    @JvmStatic fun title(day:WeekSession,records:List<SessionRef>):String =
        if(records is Slots) workoutTypes()[day.type]+"  "+records.size+"/"+records.assigned.size
        else Multi.title(day)

    @JvmStatic fun notes(day:WeekSession,records:List<SessionRef>):String {
        if(records !is Slots) return Multi.notes(day)
        val types=workoutTypes()
        return DayWorkouts.all(day).mapIndexed { i,w ->
            val status=if(records.assigned[i]!=null) "✓" else "○"
            "$status  "+types[w.type]+"  ·  "+w.duration()+if(w.note.isBlank()) "" else "\n"+w.note
        }.joinToString("\n")
    }
}
