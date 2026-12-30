package explorer

import java.time.Instant

fun main() {
    val t=Instant.parse("2025-01-01T00:00:00Z")
    val original=SessionRef("RUNNING",t,"watch")
    val duplicate=SessionRef("RUNNING",t,"strava")
    val second=SessionRef("RUNNING",t.plusSeconds(1),"strava")
    val other=SessionRef("OTHER",t)
    val all=listOf(original,duplicate,second,other)
    check(LocalWorkouts.visible(all)===all)
    LocalWorkouts.removed=setOf("uid:strava:$t")
    check(LocalWorkouts.visible(all)==listOf(original,second,other))
    check(LocalWorkouts.visible(all.reversed())==listOf(other,second,original))
    LocalWorkouts.removed=setOf("time:$t:OTHER")
    check(LocalWorkouts.visible(all)==all.take(3))
    check(all.size==4)
}
