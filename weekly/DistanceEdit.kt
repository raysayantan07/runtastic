package explorer

import android.app.AlertDialog
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.text.InputType
import android.view.*
import android.widget.*
import java.time.*

object DistanceEdit {
    @Volatile private var prefs:SharedPreferences?=null
    @Volatile private var index=emptyMap<Instant,Int>()
    private var previous:HeatMap?=null
    private var previousIndex:Map<Instant,Int>?=null
    private var projected:Any?=null
    @JvmStatic fun summaries(original:Any,raw:HeatMap):Any {
        distanceRevision(false)
        val edits=index
        if(edits.isEmpty()) return original
        if(previous===raw && previousIndex===edits) return projected!!
        val next=Corrections.project(raw,edits)
        val snapshot=summaryMap(next)
        previous=raw
        previousIndex=edits
        projected=snapshot
        return snapshot
    }
    @JvmStatic fun effortMeters(e:Effort):Double? {
        distanceRevision(false)
        return index[e.start]?.toDouble() ?: e.meters
    }
    @JvmStatic fun dailyMeters(day:DayRuns):Double? {
        distanceRevision(false)
        return Corrections.corrected(day,index).meters
    }
    @JvmStatic fun raceKm(start:Instant?,km:Double):Double {
        distanceRevision(false)
        return start?.let { index[it] }?.div(1000.0) ?: km
    }
    @JvmStatic fun init(context:Context) {
        LocalWorkouts.removed=context.getSharedPreferences("local-workout-removals",0).all.keys.toSet()
        Achievements.streaks=context.applicationContext.getSharedPreferences("streak-days",0)
        prefs=context.applicationContext.getSharedPreferences("run-distances",Context.MODE_PRIVATE)
        index=Corrections.index(requireNotNull(prefs).all)
    }
    @JvmStatic fun key(uid:String?,start:Instant,type:String?) =
        if(uid.isNullOrBlank()) "time:$start:$type" else "uid:$uid:$start"

    private fun correction(key:String):Double? {
        distanceRevision(false)
        val direct=prefs?.getInt(key,0) ?: 0
        if(direct>0) return direct.toDouble()
        return Corrections.start(key)?.let { index[it]?.toDouble() }
    }
    @JvmStatic fun adjust(key:String,original:Double?)=correction(key) ?: original
    @JvmStatic fun adjust(key:String,original:Double?,active:Duration):Double? =
        correction(key)?.let { DistanceMath.speed(it,active) } ?: original

    @JvmStatic fun factory():(Context)->View = { ctx ->
        val d=ctx.resources.displayMetrics.density
        LinearLayout(ctx).apply {
            orientation=LinearLayout.HORIZONTAL
            gravity=Gravity.CENTER_VERTICAL
            repeat(2) { index ->
                val control=FrameLayout(ctx)
                val label=TextView(ctx).apply {
                    textSize=12f
                    typeface=Typeface.DEFAULT_BOLD
                    setTextColor(0xffe5ff62.toInt())
                    gravity=Gravity.CENTER
                    setPadding((12*d).toInt(),0,(12*d).toInt(),0)
                    background=GradientDrawable().apply {
                        cornerRadius=24*d
                        setColor(0xff19191e.toInt())
                    }
                    setAutoSizeTextTypeUniformWithConfiguration(9,12,1,android.util.TypedValue.COMPLEX_UNIT_SP)
                    maxLines=2
                }
                control.addView(label,FrameLayout.LayoutParams(-1,(34*d).toInt(),Gravity.CENTER_VERTICAL))
                addView(control,LinearLayout.LayoutParams(0,(48*d).toInt(),if(index==0) 1.6f else 1f).apply {
                    if(index==1) marginStart=(8*d).toInt()
                })
            }
            addView(DeleteWorkout(ctx),LinearLayout.LayoutParams(0,(48*d).toInt(),1f).apply {
                marginStart=(8*d).toInt()
            })
        }
    }
    @JvmStatic fun bind(key:String,raw:Double?,run:Run):(View)->Unit = { view ->
        val row=view as LinearLayout
        val edit=row.getChildAt(0) as FrameLayout
        val export=row.getChildAt(1) as FrameLayout
        (edit.getChildAt(0) as TextView).text=if(correction(key)==null) "EDIT DISTANCE" else "EDIT DISTANCE · CORRECTED"
        edit.setOnClickListener { show(it.context,key,raw) }
        val label=export.getChildAt(0) as TextView
        (row.getChildAt(2) as DeleteWorkout).bind(key)
        label.text="EXPORT"
        export.contentDescription="Export workout for running coach"
        export.setOnClickListener { if(label.isEnabled) CoachExport.save(label,run,correction(key)) }
    }
    private fun km(m:Double)=java.math.BigDecimal.valueOf(Math.round(m),3).stripTrailingZeros().toPlainString()
    private fun show(ctx:Context,key:String,raw:Double?) {
        val saved=correction(key)
        val input=EditText(ctx).apply {
            hint="Distance in km"
            inputType=InputType.TYPE_CLASS_NUMBER or InputType.TYPE_NUMBER_FLAG_DECIMAL
            setSingleLine()
            setText((saved ?: raw)?.takeIf { it.isFinite() && it>0 }?.let(::km).orEmpty())
            selectAll()
        }
        val pad=(24*ctx.resources.displayMetrics.density).toInt()
        val box=FrameLayout(ctx).apply { setPadding(pad,0,pad,0); addView(input) }
        val source=raw?.takeIf { it.isFinite() }?.let { km(it)+" km" } ?: "No distance"
        fun store(value:Double?) {
            val edit=requireNotNull(prefs).edit()
            for(alias in Corrections.aliases(key,requireNotNull(prefs).all)) edit.remove(alias)
            if(value!=null) edit.putInt(key,value.toInt())
            edit.apply()
            index=Corrections.index(requireNotNull(prefs).all)
            distanceRevision(true)
        }
        val builder=AlertDialog.Builder(ctx).setTitle("Edit distance (km)")
            .setMessage("Samsung Health · $source\nChanges apply only in Runtastic.")
            .setView(box).setNegativeButton("Cancel",null).setPositiveButton("Save",null)
        if(saved!=null) builder.setNeutralButton("Reset") { _,_ -> store(null) }
        val dialog=builder.create()
        dialog.setOnShowListener {
            dialog.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener {
                val meters=DistanceMath.meters(input.text.toString())
                if(meters==null) input.error="Enter 0.001 to 9999.999 km, up to 3 decimal places."
                else {
                    if(saved!=null || raw==null || !raw.isFinite() || meters!=Math.round(raw).toDouble()) store(meters)
                    dialog.dismiss()
                }
            }
            input.requestFocus()
        }
        dialog.window?.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_VISIBLE)
        dialog.show()
    }
}
