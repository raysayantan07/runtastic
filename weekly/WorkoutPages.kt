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
class Leg(val value:Int) { external fun label():String }
class RepeatPair(val work:Leg,val rest:Leg,val repeats:Int)

object WorkoutPages {
    @JvmStatic fun labels(day:WeekSession,matches:List<SessionRef>):String {
        val types=workoutTypes()
        return workoutTapes(DayWorkouts.all(day).mapIndexed { i,w ->
            val tick=if(Checkoff.checked(matches,i)) "✓ " else ""
            tick+types[w.type]+" · "+w.duration()
        }).joinToString("\n").uppercase(Locale.US)
    }

    @JvmStatic fun posterLabels(day:WeekSession,matches:List<SessionRef>):String? {
        if(day.extraWorkouts==null && day.intervals.isEmpty()) return null
        val types=workoutTypes()
        return workoutTapes(DayWorkouts.members(day).mapIndexed { i,w ->
            val tick=if(day.extraWorkouts!=null && Checkoff.checked(matches,i)) "✓ " else ""
            val amount=when {
                w.intervals.isEmpty() -> w.duration()
                w.distance>0 -> java.math.BigDecimal.valueOf(w.distance).setScale(3,java.math.RoundingMode.HALF_UP)
                    .stripTrailingZeros().toPlainString()+" km"
                else -> {
                    val seconds=w.intervals.filterIsInstance<RepeatPair>().sumOf { (it.work.value+it.rest.value)*it.repeats }
                    String.format(Locale.US,"%d:%02d min",seconds/60,seconds%60)
                }
            }
            tick+types[w.type]+" · "+amount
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

    @JvmStatic fun show(day:WeekSession,matches:List<SessionRef>,date:LocalDate,record:Any,selected:Any,mod:Any,composer:Any,route:Any) {
        val controls=DayActions(route,date,day) { Expanded.dismiss(selected) }
        dayPanel(mod,composer,{ Panel(it) },{
            val panel=it as Panel
            panel.controls=controls
            panel.bind(day,matches,date,record)
            controls.select(DayWorkouts.members(day)[panel.index])
        },controls)
    }

    @JvmStatic fun modern(day:WeekSession,matches:List<SessionRef>,date:LocalDate,record:Any,selected:Any,
                          composer:Any,route:Any,index:Int,host:View):Boolean {
        if(!host.context.getSharedPreferences("card-theme",Context.MODE_PRIVATE).getBoolean("modernDay",true)) return false
        val controls=DayActions(route,date,day) { Expanded.dismiss(selected) }
        multiButton(composer,{ ModernDay(it,date,index) },{ (it as ModernDay).bind(day,controls,matches,record) })
        return true
    }

    internal class Panel(ctx:Context,private val modern:Boolean=false):LinearLayout(ctx) {
        var onCompletion:((Boolean)->Unit)?=null
        private var completed=emptyList<Boolean>()
        private val blocks=mutableListOf<SetBlock>()
        private fun dp(n:Int)=(n*resources.displayMetrics.density+.5f).toInt()
        private val ink=0xff18161b.toInt()
        private val titles=LinearLayout(ctx)
        private val head=HorizontalScrollView(ctx).apply {
            isHorizontalScrollBarEnabled=false
            addView(titles)
        }
        private val pages=LinearLayout(ctx)
        lateinit var controls:DayActions
        var index=0
        private var workouts=listOf<WeekSession>()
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
        private val resize=DaySpring(16.0,18.0)
        private var goal=0.0
        private var lastFrame=0L
        private val frame=object:Choreographer.FrameCallback {
            override fun doFrame(time:Long) {
                resize.advance(((time-lastFrame)*1e-9).coerceIn(0.0,.04),goal)
                if(kotlin.math.abs(resize.position-goal)<.5 && kotlin.math.abs(resize.velocity)<8) {
                    resize.finish(goal)
                    lastFrame=0L
                } else {
                    lastFrame=time
                    Choreographer.getInstance().postFrameCallback(this)
                }
                // A small tilt follows the spring velocity and reverses on rebound.
                pager.rotation=(resize.velocity/dp(1)*.00035).coerceIn(-1.0,1.0).toFloat()
                requestLayout()
            }
        }
        override fun onDetachedFromWindow() {
            Choreographer.getInstance().removeFrameCallback(frame)
            lastFrame=0L
            resize.finish(goal)
            pager.rotation=0f
            super.onDetachedFromWindow()
        }
        fun animateDetails(progress:Float) {
            val box=(pages.getChildAt(index) as? ScrollView)?.getChildAt(0) as? LinearLayout ?: return
            val remaining=1f-progress
            head.translationY=-dp(14)*remaining
            for(i in 0 until box.childCount) {
                val row=box.getChildAt(i)
                val delay=minOf(i,5)*.055f
                val p=((progress-delay)/(1f-delay)).coerceAtLeast(0f)
                row.alpha=p.coerceAtMost(1f)
                when(i%3) {
                    0 -> row.translationX=-dp(42)*(1-p)
                    1 -> {
                        row.scaleX=.72f+.28f*p
                        row.scaleY=row.scaleX
                    }
                    else -> row.translationY=dp(28)*(1-p)
                }
            }
        }
        // Reserve the tallest set plus the active workout's notes, links and controls.
        fun fullHeight(width:Int):Int {
            val box=(pages.getChildAt(index) as? ScrollView)?.getChildAt(0) ?: return 0
            box.measure(MeasureSpec.makeMeasureSpec(width,MeasureSpec.EXACTLY),0)
            return box.measuredHeight+if(head.visibility==GONE) 0 else dp(46)
        }
        override fun onMeasure(w:Int,h:Int) {
            val width=MeasureSpec.getSize(w)
            val side=if(modern) dayInset(width)+dp(12) else 0
            if(modern) (head.layoutParams as LayoutParams).apply { leftMargin=side; rightMargin=side }
            val tabWidth=width-2*side
            if(width!=pageWidth) {
                pageWidth=width
                for(i in 0 until pages.childCount) {
                    pages.getChildAt(i).layoutParams=LayoutParams(width,-2)
                    titles.getChildAt(i).layoutParams=LayoutParams(if(pages.childCount==2) tabWidth/2 else maxOf(tabWidth/3,dp(124)),-1)
                }
                post { select(index,false) }
            }
            if(modern) {
                pager.layoutParams.height=(MeasureSpec.getSize(h)-(if(head.visibility==GONE) 0 else dp(46))).coerceAtLeast(0)
                super.onMeasure(MeasureSpec.makeMeasureSpec(width,MeasureSpec.EXACTLY),h)
                return
            }
            // The weighted Compose body receives the space left after art and close.
            // Measure just the selected content. The pager would use its tallest sibling.
            val box=(pages.getChildAt(index) as? ScrollView)?.getChildAt(0)
            val exact=MeasureSpec.makeMeasureSpec(width,MeasureSpec.EXACTLY)
            box?.measure(exact,MeasureSpec.makeMeasureSpec(0,MeasureSpec.UNSPECIFIED))
            val tabs=if(head.visibility==GONE) 0 else dp(46)
            val room=if(MeasureSpec.getMode(h)==MeasureSpec.UNSPECIFIED) Int.MAX_VALUE
                else (MeasureSpec.getSize(h)-tabs).coerceAtLeast(0)
            val target=minOf(box?.measuredHeight ?: 0,room).toDouble()
            if(goal!=target) {
                val initial=goal==0.0 || !isLaidOut
                goal=target
                if(initial) resize.finish(goal)
                else if(lastFrame==0L) {
                    lastFrame=System.nanoTime()
                    Choreographer.getInstance().postFrameCallback(frame)
                }
            }
            pager.layoutParams.height=(resize.position+.5).toInt().coerceIn(0,room)
            super.onMeasure(exact,h)
        }
        private fun select(n:Int,animate:Boolean=true) {
            if(pages.childCount==0) return
            val next=n.coerceIn(0,pages.childCount-1)
            if(next!=index && animate) sectionTick(this)
            if(index!=next) requestLayout()
            index=next
            controls.select(workouts[index])
            onCompletion?.invoke(completed.getOrNull(index)==true)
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
            head.smoothScrollTo(tab.left+(tab.width-head.width)/2,0)
            if(animate) pager.smoothScrollTo(index*pageWidth,0) else pager.scrollTo(index*pageWidth,0)
        }
        private fun label(value:String,bold:Boolean=false)=TextView(context).apply {
            text=value
            setTextColor(ink)
            gravity=Gravity.CENTER
            if(modern) {
                textSize=13f
                typeface=modernFace(if(bold) 550 else 450)
                letterSpacing=-.015f
                setPadding(dp(6),dp(5),dp(6),dp(5))
            } else {
                textSize=if(bold) 15f else 14f
                typeface=Typeface.create("sans-serif-condensed",if(bold) Typeface.BOLD else Typeface.NORMAL)
                setPadding(dp(12),dp(4),dp(12),dp(4))
            }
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
        private fun button(title:String,primary:Boolean,click:()->Unit)=label(title,true).apply {
            minimumHeight=dp(44)
            background=android.graphics.drawable.GradientDrawable().apply {
                cornerRadius=dp(24).toFloat()
                setColor(if(primary) ink else if(modern) 0xffe9eff2.toInt() else 0x99ffffff.toInt())
            }
            setTextColor(if(primary) Color.WHITE else ink)
            setOnClickListener { sectionTick(this); click() }
        }
        private fun km(m:Double)=String.format(Locale.US,"%.2f",m/1000)
        private fun progress(w:WeekSession,m:Double):String {
            val target=PlanMatching.target(w)
            if(target<=0) return km(m)+" km"
            val left=target-m
            return km(m)+" / "+km(target)+" km"+when {
                PlanMatching.qualifies(w,m) -> ""
                left<10 -> "  ·  <0.01 km remaining"
                else -> "  ·  "+km(left)+" km remaining"
            }
        }

        private fun editLinks(box:LinearLayout,day:WeekSession,i:Int,match:DayMatch,name:String,redraw:()->Unit) {
            val items=DayWorkouts.members(day)
            val w=items[i]
            val options=match.available.filter { acceptsWorkout(w.type,it.type,it.title) }
            val selected=match.links[i].mapTo(linkedSetOf(),::recordToken)
            val checks=mutableListOf<CheckBox>()
            box.removeAllViews()
            (box.parent as? ScrollView)?.scrollTo(0,0)
            box.addView(label(name+"   ·   "+w.duration(),true),LayoutParams(-1,-2))
            val summary=label("",true)
            box.addView(summary,LayoutParams(-1,-2))
            val warning=label("")
            var confirming=false
            lateinit var apply:TextView
            apply=button("Apply",true) {
                val conflict=selected.any { match.owner(it).let { owner->owner>=0 && owner!=i } }
                if(conflict && !confirming) {
                    confirming=true
                    warning.text="Move the selected records from their current workouts?"
                    apply.text="Confirm move"
                } else if(IdentityStore.link(day,i,match,selected)) redraw()
                else warning.text="Workouts changed. Cancel and reopen to review."
            }
            fun update() {
                confirming=false
                apply.text="Apply"
                apply.isEnabled=selected.isNotEmpty()
                apply.alpha=if(apply.isEnabled) 1f else .4f
                val count=selected.size
                summary.text=if(w.run) "$count "+(if(count==1) "run" else "runs")+" selected\n"+
                    progress(w,options.filter { recordToken(it) in selected }.sumOf(match::meters))
                    else "$count selected"
                warning.text=if(match.explicit[i].any { token->options.none { recordToken(it)==token } })
                    "Some linked records are unavailable. Applying replaces the saved selection." else ""
                options.forEachIndexed { j,ref-> checks[j].isChecked=recordToken(ref) in selected }
            }
            for(ref in options) {
                val token=recordToken(ref)
                val metric=match.data[token]
                val time=ref.start.atZone(ZoneId.systemDefault()).format(DateTimeFormatter.ofPattern("HH:mm"))
                val duration=metric?.seconds?.let { String.format(Locale.US,"%d:%02d:%02d",it/3600,it/60%60,it%60) } ?: "—"
                val distance=metric?.meters?.let { km(it)+" km" } ?: "— km"
                val owner=match.owner(token)
                val assigned=if(owner<0 || owner==i) "" else "\nLinked to #"+(owner+1)+" · "+workoutTypes()[items[owner].type]
                val check=CheckBox(context).apply {
                    text="$time   ·   $distance   ·   $duration"+assigned
                    typeface=if(!modern) Typeface.create("sans-serif-condensed",Typeface.BOLD) else modernFace(550)
                    setTextColor(ink)
                    buttonTintList=android.content.res.ColorStateList.valueOf(ink)
                    minimumHeight=dp(48)
                    setOnClickListener {
                        if(isChecked) {
                            if(!w.run) selected.clear()
                            selected.add(token)
                        } else selected.remove(token)
                        update()
                    }
                }
                checks.add(check)
                box.addView(check,LayoutParams(-1,-2))
            }
            if(options.isEmpty()) box.addView(label("No compatible Samsung workouts for this day."),LayoutParams(-1,-2))
            box.addView(warning,LayoutParams(-1,-2))
            val actions=LinearLayout(context)
            actions.addView(button("Cancel",false,redraw),LayoutParams(0,-2,1f).apply { marginEnd=dp(6) })
            actions.addView(apply,LayoutParams(0,-2,1f))
            box.addView(actions,LayoutParams(-1,-2))
            box.addView(button("Unlink · Reset to automatic",false) {
                if(IdentityStore.link(day,i,match,emptySet())) redraw()
                else warning.text="Workouts changed. Cancel and reopen to review."
            },LayoutParams(-1,-2).apply { topMargin=dp(6) })
            update()
        }

        private fun modernBox()=object:LinearLayout(context) {
            init { orientation=VERTICAL }
            override fun onMeasure(w:Int,h:Int) {
                val side=dayInset(MeasureSpec.getSize(w))+dp(18)
                // Padding clips drawing to the text column, even with negative child
                // margins. Keep the viewport full width and inset only ordinary rows.
                setPadding(0,0,0,dp(4))
                for(i in 0 until childCount) {
                    val child=getChildAt(i)
                    val inset=if(child is SetBlock) 0 else side
                    val lp=child.layoutParams as LinearLayout.LayoutParams
                    lp.leftMargin=inset
                    lp.rightMargin=inset
                }
                super.onMeasure(w,h)
            }
        }
        fun bind(day:WeekSession,matches:List<SessionRef>,date:LocalDate,callback:Any) {
            open=callback
            if(day.type==0 && modern) {
                if(key==(date to matches)) return
                completed=emptyList()
                onCompletion?.invoke(false)
                key=date to matches
                pages.removeAllViews()
                head.visibility=GONE
                val rest=modernBox()
                rest.addView(WorkoutTape(context,"Rest day",48,true),LayoutParams(-1,-2))
                if(day.note.isNotBlank()) rest.addView(label(day.note))
                matches.forEach { ref ->
                    val time=ref.start.atZone(ZoneId.systemDefault()).format(DateTimeFormatter.ofPattern("HH:mm"))
                    rest.addView(button("Samsung Health   ·   $time   ↗",true) {
                        val pos=IntArray(2)
                        rest.getLocationInWindow(pos)
                        val x=pos[0].toFloat()
                        val y=pos[1].toFloat()
                        openSession(requireNotNull(open),date,listOf(ref),x,y,x+rest.width,y+rest.height)
                    },LayoutParams(-1,-2).apply { topMargin=dp(6) })
                }
                titles.removeAllViews()
                titles.addView(label("Rest"))
                workouts=listOf(day)
                pageWidth=0
                pages.addView(ScrollView(context).apply { addView(rest) })
                return
            }
            val match=Checkoff.snapshot(day,matches)
            val next=Triple(date,day,match)
            if(next==key) return
            key=next
            completed=match.checked
            val selectedSets=blocks.map { it.selected }
            blocks.clear()
            titles.removeAllViews()
            pages.removeAllViews()
            pageWidth=0
            val types=workoutTypes()
            workouts=DayWorkouts.members(day)
            head.visibility=if(workouts.size==1) GONE else VISIBLE
            index=index.coerceIn(0,workouts.lastIndex)
            workouts.forEachIndexed { i,w ->
                val number=if(workouts.count { it.type==w.type }>1) " "+(i+1) else ""
                titles.addView(label((if(match.checked[i]) "✓ " else "")+types[w.type]+number,true).apply {
                    setOnClickListener { select(i) }
                })
                val box=if(modern) modernBox() else LinearLayout(context).apply {
                    orientation=VERTICAL
                    setPadding(dp(10),dp(6),dp(10),dp(12))
                }
                fun line(value:String,bold:Boolean=false) { box.addView(label(value,bold),LayoutParams(-1,-2)) }
                fun spaced()=LayoutParams(-1,-2).apply { bottomMargin=dp(6) }
                fun pill(text:String,notes:Boolean) {
                    val view=label(text,true).apply {
                        setPadding(dp(12),dp(8),dp(12),dp(8))
                        setTextColor(if(notes && !modern) Color.WHITE else ink)
                        background=android.graphics.drawable.GradientDrawable().apply {
                            cornerRadius=dp(18).toFloat()
                            setColor(if(modern) 0xffeef4f6.toInt() else if(notes) ink else 0x88ffffff.toInt())
                        }
                    }
                    box.addView(view,spaced())
                }
                if(modern) {
                    val saved=selectedSets.getOrNull(i) ?: 0
                    val block=SetBlock(context,w,saved)
                    blocks.add(block)
                    box.addView(block,spaced())
                }
                if(w.note.isNotBlank()) {
                    if(!modern) box.addView(label("NOTES",true).apply { gravity=Gravity.START })
                    else box.addView(label("NOTES",true).apply {
                        typeface=Typeface.create("sans-serif-condensed",Typeface.BOLD)
                        letterSpacing=.045f
                        setTextColor(Color.WHITE)
                        tapeSurface(Color.BLACK)
                        rotation=-3f
                        setPadding(dp(12),dp(3),dp(12),dp(3))
                    },LayoutParams(-2,-2).apply {
                        gravity=Gravity.CENTER_HORIZONTAL
                        topMargin=dp(3)
                        bottomMargin=dp(6)
                    })
                    pill(w.note,true)
                }
                for(pair in w.intervals.filterIsInstance<RepeatPair>())
                    box.addView(intervalRow(pair),spaced())
                if(!modern) for(e in w.exercises.filterIsInstance<Exercise>())
                    pill(e.name+"   |   "+e.reps+"     ×"+e.sets,false)
                // Use the same composable as the single-workout poster for every circuit.
                if(!modern) w.groups.filterIsInstance<Circuit>().forEachIndexed { j,group ->
                    box.addView(strengthView(context) { composer,_ ->
                        drawSet(j+1,group,composer)
                    },spaced())
                }
                fun redraw() {
                    key=null
                    bind(day,Checkoff.matches(day,match.available,emptyList()),date,callback)
                }
                val linked=match.links[i]
                val total=linked.sumOf(match::meters)
                if(linked.isNotEmpty() && PlanMatching.target(w)>0) {
                    line(progress(w,total),true)
                }
                val action=if(linked.isEmpty() && match.explicit[i].isEmpty()) "Link workouts" else "Edit linked workouts"
                val actions=LinearLayout(context)
                actions.addView(button(action,true) {
                    editLinks(box,day,i,match,types[w.type]+number,::redraw)
                },LayoutParams(0,-1,1f))
                if(!date.isAfter(LocalDate.now())) {
                    val marked=match.manual[i]
                    actions.addView(button(if(marked) "Undo manual completion" else "Mark complete manually",false) {
                        IdentityStore.mark(w,!marked)
                        redraw()
                    },LayoutParams(0,-1,1f).apply { marginStart=dp(6) })
                }
                box.addView(actions,spaced().apply {
                    // LinkedGlow already reserves 6 dp above its visible pill.
                    if(modern && linked.isNotEmpty()) {
                        topMargin=dp(3)
                        bottomMargin=dp(3)
                    }
                })
                for(ref in linked) {
                    val time=ref.start.atZone(ZoneId.systemDefault()).format(DateTimeFormatter.ofPattern("HH:mm"))
                    box.addView(label("Samsung Health   ·   "+time+"   ↗",true).apply {
                        minimumHeight=dp(if(!modern) 44 else 54)
                        background=if(modern) LinkedGlow(resources.displayMetrics.density)
                        else android.graphics.drawable.GradientDrawable().apply {
                            cornerRadius=dp(24).toFloat()
                            setColor(0x1419171d)
                            setStroke(dp(1),0x2019171d)
                        }
                        setOnClickListener {
                            val pos=IntArray(2)
                            getLocationInWindow(pos)
                            val x=pos[0].toFloat()
                            val y=pos[1].toFloat()
                            openSession(requireNotNull(open),date,listOf(ref),x,y,x+width,y+height)
                        }
                    },spaced())
                }
                pages.addView(ScrollView(context).apply {
                    overScrollMode=OVER_SCROLL_IF_CONTENT_SCROLLS
                    addView(box)
                })
            }
            select(index,false)
        }
    }
}
