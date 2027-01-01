package explorer

import android.content.Context
import android.graphics.*
import android.view.*
import android.widget.*
import java.time.LocalDate
import java.time.ZoneId
import java.time.format.DateTimeFormatter
import java.util.Locale

// Compile-only projections of the existing plan models.
class Exercise(val name:String,val sets:Int,val reps:String)
class Circuit(val moves:List<Exercise>,val rounds:Int,val restSeconds:Int)
class Leg { external fun label():String }
class RepeatPair(val work:Leg,val rest:Leg,val repeats:Int)

object WorkoutPages {
    @JvmStatic fun labels(day:WeekSession,matches:List<SessionRef>):String {
        val types=workoutTypes()
        return workoutTapes(DayWorkouts.all(day).mapIndexed { i,w ->
            val tick=if(Checkoff.checked(matches,i)) "✓ " else ""
            tick+types[w.type]+" · "+w.duration()
        }).joinToString("\n").uppercase(Locale.US)
    }

    // Draw inside the original tape's animated translation, rotation and scale.
    @JvmStatic fun draw(c:Canvas,p:Paint,label:String,width:Float):Boolean {
        if('\n' !in label) return false
        val lines=label.split('\n')
        val unit=p.textSize
        val gap=unit*.32f
        val plus=lines.size>2
        val paint=Paint(p).apply { textScaleX=1f; textAlign=Paint.Align.CENTER }
        fun strip(text:String,x:Float,y:Float,limit:Float,rotation:Float) {
            val save=c.save()
            c.translate(x,y)
            c.rotate(rotation)
            paint.textScaleX=1f
            paint.textScaleX=((limit-unit*.65f).coerceAtLeast(1f)/paint.measureText(text).coerceAtLeast(1f)).coerceAtMost(1f)
            val half=(paint.measureText(text)+unit*.65f)/2
            val h=unit*.64f
            paint.color=0xfffff6df.toInt()
            c.drawRect(-half,-h,half,h,paint)
            paint.color=0xff121016.toInt()
            c.drawText(text,0f,-(paint.ascent()+paint.descent())/2,paint)
            c.restoreToCount(save)
        }
        strip(lines[0],0f,-1.46f*unit,width,0f)
        val reserve=if(plus) unit*1.5f+gap else 0f
        val second=minOf(width-reserve,paint.apply { textScaleX=1f }.measureText(lines[1])+unit*.65f)
        strip(lines[1],-reserve/2,0f,second,2f)
        if(plus) strip("+",(second+gap)/2,0f,unit*1.5f,-3f)
        p.textScaleX=1f
        return true
    }

    @JvmStatic fun show(day:WeekSession,matches:List<SessionRef>,date:LocalDate,record:Any,selected:Any,mod:Any,composer:Any) {
        dayPanel(mod,composer,{ Panel(it) },{ (it as Panel).bind(day,matches,date,record) }) {
            Expanded.dismiss(selected)
        }
    }

    private class Panel(ctx:Context):LinearLayout(ctx) {
        private fun dp(n:Int)=(n*resources.displayMetrics.density+.5f).toInt()
        private val ink=0xff18161b.toInt()
        private val titles=LinearLayout(ctx)
        private val head=HorizontalScrollView(ctx).apply {
            isHorizontalScrollBarEnabled=false
            addView(titles)
        }
        private val pages=LinearLayout(ctx)
        private var index=0
        private var pageWidth=0
        private var key:Any?=null
        private var open:Any?=null
        private val pager=object:HorizontalScrollView(ctx) {
            var flung=false
            override fun fling(velocityX:Int) {
                flung=true
                select(index+if(velocityX>0) 1 else -1)
            }
            override fun onTouchEvent(e:MotionEvent):Boolean {
                if(e.actionMasked==MotionEvent.ACTION_DOWN) flung=false
                val result=super.onTouchEvent(e)
                if(e.actionMasked==MotionEvent.ACTION_CANCEL) select(index)
                if(e.actionMasked==MotionEvent.ACTION_UP && !flung)
                    select(nearestWorkout(scrollX,pageWidth,pages.childCount))
                return result
            }
        }
        init {
            orientation=VERTICAL
            pager.isHorizontalScrollBarEnabled=false
            pager.addView(pages)
            addView(head,LayoutParams(-1,dp(46)))
            addView(pager,LayoutParams(-1,-2))
        }
        override fun onMeasure(w:Int,h:Int) {
            val width=MeasureSpec.getSize(w)
            if(width!=pageWidth) {
                pageWidth=width
                for(i in 0 until pages.childCount) {
                    pages.getChildAt(i).layoutParams=LayoutParams(width,-2)
                    titles.getChildAt(i).layoutParams=LayoutParams(if(pages.childCount==2) width/2 else maxOf(width/3,dp(124)),-1)
                }
                post { select(index,false) }
            }
            val cap=minOf(dp(260),if(MeasureSpec.getMode(h)==MeasureSpec.UNSPECIFIED) Int.MAX_VALUE else MeasureSpec.getSize(h))
            super.onMeasure(MeasureSpec.makeMeasureSpec(width,MeasureSpec.EXACTLY),MeasureSpec.makeMeasureSpec(cap,MeasureSpec.AT_MOST))
        }
        private fun select(n:Int,animate:Boolean=true) {
            if(pages.childCount==0) return
            val next=n.coerceIn(0,pages.childCount-1)
            if(next!=index && animate) sectionTick(this)
            index=next
            for(i in 0 until titles.childCount) {
                val tab=titles.getChildAt(i) as TextView
                tab.isSelected=i==index
                tab.setTextColor(if(tab.isSelected) Color.WHITE else ink)
                tab.background=if(tab.isSelected) android.graphics.drawable.GradientDrawable().apply {
                    cornerRadius=dp(22).toFloat()
                    setColor(ink)
                    setBounds(0,0,tab.width,tab.height)
                }.let { android.graphics.drawable.InsetDrawable(it,dp(5)) } else null
            }
            val tab=titles.getChildAt(index)
            head.smoothScrollTo(tab.left+(tab.width-width)/2,0)
            if(animate) pager.smoothScrollTo(index*pageWidth,0) else pager.scrollTo(index*pageWidth,0)
        }
        private fun label(value:String,bold:Boolean=false)=TextView(context).apply {
            text=value
            setTextColor(ink)
            textSize=if(bold) 15f else 14f
            typeface=Typeface.create("sans-serif-condensed",if(bold) Typeface.BOLD else Typeface.NORMAL)
            gravity=Gravity.CENTER
            setPadding(dp(12),dp(4),dp(12),dp(4))
        }
        private fun intervalRow(pair:RepeatPair):View {
            val row=LinearLayout(context).apply {
                gravity=Gravity.CENTER_VERTICAL
                setPadding(dp(8),dp(8),dp(8),dp(8))
                background=android.graphics.drawable.GradientDrawable().apply {
                    cornerRadius=dp(14).toFloat()
                    setColor(0x1419171d)
                }
            }
            fun leg(name:String,value:String) {
                val chip=label("$name  │  $value",true).apply {
                    textSize=13f
                    setPadding(dp(7),dp(6),dp(7),dp(6))
                    background=android.graphics.drawable.GradientDrawable().apply {
                        cornerRadius=dp(16).toFloat()
                        setColor(0x9effffff.toInt())
                    }
                }
                row.addView(chip,LayoutParams(0,-2,1f).apply { marginEnd=dp(5) })
            }
            leg("Run",pair.work.label())
            leg("Rest",pair.rest.label())
            row.addView(label("×"+pair.repeats,true).apply {
                setPadding(dp(3),0,dp(3),0)
                typeface=resources.getFont(0x7f050000)
                textSize=22f
            },LayoutParams(-2,-2))
            return row
        }
        fun bind(day:WeekSession,matches:List<SessionRef>,date:LocalDate,callback:Any) {
            open=callback
            val next=Triple(date,day,matches.toList())
            if(next==key) return
            key=next
            titles.removeAllViews()
            pages.removeAllViews()
            pageWidth=0
            val types=workoutTypes()
            val workouts=DayWorkouts.all(day)
            workouts.forEachIndexed { i,w ->
                val ref=Checkoff.assigned(matches,i)
                val number=if(workouts.count { it.type==w.type }>1) " "+(i+1) else ""
                titles.addView(label((if(Checkoff.checked(matches,i)) "✓ " else "")+types[w.type]+number,true).apply {
                    setOnClickListener { select(i) }
                })
                val box=LinearLayout(context).apply {
                    orientation=VERTICAL
                    setPadding(dp(10),dp(6),dp(10),dp(12))
                }
                fun line(value:String,bold:Boolean=false) { box.addView(label(value,bold),LayoutParams(-1,-2)) }
                fun spaced()=LayoutParams(-1,-2).apply { bottomMargin=dp(6) }
                fun pill(text:String,notes:Boolean) {
                    val view=label(text,true).apply {
                        setPadding(dp(12),dp(8),dp(12),dp(8))
                        setTextColor(if(notes) Color.WHITE else ink)
                        background=android.graphics.drawable.GradientDrawable().apply {
                            cornerRadius=dp(18).toFloat()
                            setColor(if(notes) ink else 0x88ffffff.toInt())
                        }
                    }
                    box.addView(view,spaced())
                }
                if(w.groups.isEmpty() && w.exercises.isEmpty()) line(w.duration().uppercase(Locale.US),true)
                if(w.note.isNotBlank()) {
                    box.addView(label("NOTES",true).apply { gravity=Gravity.START })
                    pill(w.note,true)
                }
                for(pair in w.intervals.filterIsInstance<RepeatPair>())
                    box.addView(intervalRow(pair),spaced())
                for(e in w.exercises.filterIsInstance<Exercise>())
                    pill(e.name+"   |   "+e.reps+"     ×"+e.sets,false)
                // Use the same composable as the single-workout poster for every circuit.
                w.groups.filterIsInstance<Circuit>().forEachIndexed { j,group ->
                    box.addView(strengthView(context) { composer,_ ->
                        drawSet(j+1,group,composer)
                    },spaced())
                }
                if(ref!=null) {
                    val time=ref.start.atZone(ZoneId.systemDefault()).format(DateTimeFormatter.ofPattern("HH:mm"))
                    box.addView(label("✓   Samsung Health   ·   "+time+"   ↗",true).apply {
                        minimumHeight=dp(44)
                        setOnClickListener {
                            val pos=IntArray(2)
                            getLocationInWindow(pos)
                            val x=pos[0].toFloat()
                            val y=pos[1].toFloat()
                            openSession(requireNotNull(open),date,listOf(ref),x,y,x+width,y+height)
                        }
                    },LayoutParams(-1,-2))
                }
                pages.addView(ScrollView(context).apply { addView(box) })
            }
            select(index,false)
        }
    }
}
