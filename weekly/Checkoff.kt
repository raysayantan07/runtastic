package explorer

// Keep the slot assignments alongside the list consumed by recorded-workout UI.
// Slot positions are transient UI projections of ID-based matches.
object Checkoff {
    fun checked(matches:List<SessionRef>,index:Int)=(matches as? Slots)?.checked?.getOrNull(index)==true
    fun assigned(matches:List<SessionRef>,index:Int)=(matches as? Slots)?.assigned?.getOrNull(index)
    private class Slots(day:WeekSession,refs:List<SessionRef>):AbstractList<SessionRef>() {
        val assigned=IdentityStore.assign(day,refs)
        val checked=DayWorkouts.members(day).mapIndexed { i,w -> assigned[i]!=null || IdentityStore.manual(w) }
        val records=assigned.filterNotNull()
        override val size get()=records.size
        override fun get(index:Int)=records[index]
    }

    @JvmStatic fun matches(day:WeekSession,refs:List<SessionRef>?,original:List<SessionRef>):List<SessionRef> {
        if(day.type==0) return original
        val slots=Slots(day,refs.orEmpty())
        return if(day.extraWorkouts==null) original else slots
    }

    @JvmStatic fun done(records:List<SessionRef>,original:Boolean):Boolean =
        if(records is Slots) records.checked.all { it } else original

    @JvmStatic fun completed(day:WeekSession,refs:List<SessionRef>):Boolean =
        day.type!=0 && Slots(day,refs).checked.all { it }

    @JvmStatic fun title(day:WeekSession,records:List<SessionRef>):String =
        if(records is Slots) workoutTypes()[day.type]+"  "+records.checked.count { it }+"/"+records.assigned.size
        else Multi.title(day)

    @JvmStatic fun notes(day:WeekSession,records:List<SessionRef>):String {
        if(records !is Slots) return Multi.notes(day)
        val types=workoutTypes()
        return DayWorkouts.all(day).mapIndexed { i,w ->
            val status=if(records.checked[i]) "✓" else "○"
            "$status  "+types[w.type]+"  ·  "+w.duration()+if(w.note.isBlank()) "" else "\n"+w.note
        }.joinToString("\n")
    }
}
