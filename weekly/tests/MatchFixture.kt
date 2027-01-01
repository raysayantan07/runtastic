package explorer

fun assignRecords(day:WeekSession,records:List<SessionRef>,
                  saved:List<String?> = emptyList(),manual:List<Boolean> = emptyList(),
                  accepts:(Int,String,String?)->Boolean):List<SessionRef?> {
    val n=DayWorkouts.members(day).size
    return PlanMatching.match(day,records,emptyMap(),List(n){ emptySet() },
        List(n){ manual.getOrNull(it)==true },List(n){ saved.getOrNull(it) },accepts).links.map { it.singleOrNull() }
}
