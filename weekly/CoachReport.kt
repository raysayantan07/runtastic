package explorer
import java.time.*
import java.time.format.DateTimeFormatter
import java.util.Locale
import kotlin.math.*

object CoachReport {
    private fun fmt(n:Double,digits:Int=1)=String.format(Locale.US,"%.${digits}f",n)
    private fun clock(seconds:Long)=String.format(Locale.US,"%d:%02d:%02d",seconds/3600,seconds/60%60,seconds%60)
    private class Average {
        var sum=0.0
        var count=0
        fun add(value:Double?) {
            if(value!=null && value.isFinite() && value>=0) { sum+=value; count++ }
        }
        fun text()=if(count==0) "-" else fmt(sum/count)
    }
    fun render(run:Run,corrected:Double?,zone:ZoneId=ZoneId.systemDefault())=buildString {
        appendLine("RUNNING COACH | SINGLE WORKOUT REVIEW")
        appendLine("Please analyze the workout statistics below as my running coach. Start with the most important finding and cite the numbers behind it. Assess pacing, effort, heart rate, cadence and fatigue where the evidence allows. Compare early and late segments at similar speeds if possible. Account for breaks, terrain and sensor gaps. Use my training goals and recent workouts if available. Give one practical adjustment and a recommendation for my next session. Flag uncertainty and ask for missing context. Do not invent splits, heart rate zones or missing measurements.")
        appendLine()
        appendLine("Samsung Health via Runtastic")
        appendLine("Workout   "+run.type.replace('_',' '))
        val time=DateTimeFormatter.ofPattern("uuuu-MM-dd HH:mm:ss XXX")
        appendLine("Start   "+run.start.atZone(zone).format(time))
        appendLine("End   "+run.end.atZone(zone).format(time))
        val elapsed=Duration.between(run.start,run.end).seconds
        appendLine("Active time   "+clock(run.duration.seconds))
        appendLine("Elapsed time   "+clock(elapsed))
        fun stat(label:String,n:Double?,unit:String,precision:Int=1) {
            if(n!=null && n.isFinite()) appendLine("$label   ${fmt(n,precision)} $unit")
        }
        val distance=corrected ?: run.meters
        stat("Distance",distance?.div(1000),"km",3)
        if(corrected!=null) {
            appendLine("Use the corrected distance above for overall pace and speed. Sensor samples and peak speed remain as recorded.")
            stat("Original Samsung distance",run.meters?.div(1000),"km",3)
        }
        val speed=if(corrected!=null) DistanceMath.speed(corrected,run.duration)
            else run.meanSpeed ?: distance?.let { DistanceMath.speed(it,run.duration) }
        if(speed!=null && speed.isFinite() && speed>0) {
            val pace=(1000/speed).roundToLong()
            appendLine("Average pace   "+String.format(Locale.US,"%d:%02d min/km",pace/60,pace%60))
            stat("Average speed",speed*3.6,"km/h",2)
        }
        stat("Peak speed",run.maxSpeed?.times(3.6),"km/h",2)
        stat("Energy",run.kcal,"kcal")
        stat("Average HR",run.meanHr,"bpm")
        stat("Minimum HR",run.minHr,"bpm")
        stat("Maximum HR",run.maxHr,"bpm")
        stat("Average cadence",run.meanCadence,"spm")
        stat("Peak cadence",run.maxCadence,"spm")
        stat("Estimated VO2 max",run.vo2Max,"mL/kg/min")
        stat("Average power",run.meanPower,"W")
        stat("Peak power",run.maxPower,"W")
        stat("Elevation gain",run.gain,"m")
        stat("Elevation loss",run.loss,"m")
        stat("Low elevation",run.minAltitude,"m")
        stat("High elevation",run.maxAltitude,"m")
        run.count?.let { appendLine("Count   $it ${run.countType.orEmpty()}") }
        val width=max(60L,ceil(elapsed/36000.0).toLong()*60)
        val rows=sortedMapOf<Long,Array<Average>>()
        for(s in run.log) {
            val sec=Duration.between(run.start,s.time).seconds
            if(sec !in 0..elapsed) continue
            val bucket=min(sec,max(0L,elapsed-1))/width
            val row=rows.getOrPut(bucket) { Array(4){Average()} }
            row[0].add(s.bpm?.takeIf { it>0 })
            row[1].add(s.cadence)
            row[2].add(s.speedMps?.times(3.6))
            row[3].add(s.watts)
        }
        appendLine()
        appendLine("Recorded sample averages per ${width/60} elapsed minute(s). Unweighted, including any recorded pauses. Missing values are marked - and empty intervals are omitted.")
        appendLine("Interval start (h:mm:ss) | HR (bpm) | cadence (spm) | speed (km/h) | power (W)")
        var written=0
        for((i,row) in rows) if(row.any { it.count>0 }) {
            appendLine(clock(i*width)+" | "+row.joinToString(" | ") { it.text() })
            written++
        }
        if(written==0) appendLine("No interval samples available. Use the summary only.")
    }
}
