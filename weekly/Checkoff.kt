package explorer

object Checkoff {
    fun checked(matches:List<SessionRef>,index:Int)=(matches as? Slots)?.match?.checked?.getOrNull(index)==true
    fun snapshot(day:WeekSession,matches:List<SessionRef>)=(matches as? Slots)?.match ?: IdentityStore.assign(day,matches)

    // Retain all candidate records for the inline editor, including short runs.
    // Only the actual linked records are exposed to existing record navigation.
    private class Slots(val match:DayMatch):AbstractList<SessionRef>() {
        val records=match.links.flatten()
        override val size get()=records.size
        override fun get(index:Int)=records[index]
    }

    @JvmStatic fun matches(day:WeekSession,refs:List<SessionRef>?,original:List<SessionRef>):List<SessionRef> =
        if(day.type==0) original else Slots(IdentityStore.assign(day,refs.orEmpty()))

    @JvmStatic fun done(records:List<SessionRef>,original:Boolean):Boolean =
        if(records is Slots) records.match.checked.all { it } else original

    @JvmStatic fun completed(day:WeekSession,refs:List<SessionRef>):Boolean =
        day.type!=0 && IdentityStore.assign(day,refs).checked.all { it }

    @JvmStatic fun title(day:WeekSession,records:List<SessionRef>):String =
        if(records is Slots && day.extraWorkouts!=null) workoutTypes()[day.type]+"  "+records.match.checked.count { it }+"/"+records.match.links.size
        else Multi.title(day)

    @JvmStatic fun notes(day:WeekSession,records:List<SessionRef>):String {
        if(records !is Slots || day.extraWorkouts==null) return Multi.notes(day)
        val types=workoutTypes()
        return DayWorkouts.members(day).mapIndexed { i,w ->
            val status=if(records.match.checked[i]) "✓" else "○"
            "$status  "+types[w.type]+"  ·  "+w.duration()+if(w.note.isBlank()) "" else "\n"+w.note
        }.joinToString("\n")
    }
}
