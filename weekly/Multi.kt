package explorer

import android.graphics.*
import android.graphics.drawable.GradientDrawable
import android.view.*
import android.widget.*
import java.lang.ref.WeakReference

object Multi {
    private val gold=0xffffdf29.toInt()
    private fun name(s:WeekSession)=workoutTypes()[s.type]
    @JvmStatic fun title(s:WeekSession)=name(s)+(s.extraWorkouts?.let { " +"+it.size } ?: "")
    @JvmStatic fun notes(s:WeekSession)=buildList {
        if(s.note.isNotBlank()) add(s.note)
        for((index,w) in s.extraWorkouts.orEmpty().withIndex()) {
            add("Workout "+(index+2)+"  ·  "+name(w)+"  ·  "+w.duration())
            if(w.note.isNotBlank()) add(w.note)
        }
    }.joinToString("\n")

    // Reserve a separate round control at the end of the original day row.
    @JvmStatic fun pill(mod:Any,color:Long,index:Int):Any {
        val paint=Paint(Paint.ANTI_ALIAS_FLAG).apply { this.color=(color ushr 32).toInt() }
        return overlay(mod) { scope ->
            val size=extent(scope)
            val width=Float.fromBits((size shr 32).toInt())
            val height=Float.fromBits(size.toInt())
            val r=height/2
            surface(scope).drawRoundRect(0f,0f,width-54*density(scope),height,r,r,paint)
            if(DayRoute.focused(index)) {
                val stroke=Paint(Paint.ANTI_ALIAS_FLAG).apply {
                    style=Paint.Style.STROKE
                    strokeWidth=3*density(scope)
                    this.color=Color.WHITE
                }
                val inset=stroke.strokeWidth/2
                surface(scope).drawRoundRect(inset,inset,width-54*density(scope)-inset,height-inset,r,r,stroke)
            }
            content(scope)
        }
    }

    private fun button(composer:Any,text:String,small:Boolean=false,description:String=text,action:()->Unit) {
        multiButton(composer,{ ctx ->
            object:TextView(ctx) {
                override fun onMeasure(w:Int,h:Int) {
                    val unit=resources.displayMetrics.density
                    val width=if(small) (46*unit).toInt() else MeasureSpec.getSize(w)
                    super.onMeasure(MeasureSpec.makeMeasureSpec(resolveSize(width,w),MeasureSpec.EXACTLY),
                        MeasureSpec.makeMeasureSpec((46*unit).toInt(),MeasureSpec.EXACTLY))
                }
            }.apply {
                gravity=Gravity.CENTER
                textSize=if(small) 25f else 15f
                setTypeface(null,Typeface.BOLD)
                isClickable=true
            }
        },{ view ->
            val add=text.startsWith("+")
            (view as TextView).apply {
                this.text=text
                contentDescription=description
                setTextColor(if(add) Color.BLACK else Color.WHITE)
                background=GradientDrawable().apply {
                    cornerRadius=1000f
                    setColor(if(add) gold else 0xff38383f.toInt())
                }
                setOnClickListener { sectionTick(it); action() }
            }
        })
    }

    private fun add(s:WeekSession):WeekSession {
        val next=WeekSession(1,0,"",5.0,emptyList(),true,emptyList(),emptyList())
        return DayWorkouts.pack(DayWorkouts.all(s)+next)
    }
    @JvmStatic fun plus(s:WeekSession,day:Int,draft:Any,selected:Any,composer:Any) {
        button(composer,"+",true,"Add workout to day "+(day+1)) {
            updatePlanDay(day,draft,selected,add(s))
        }
    }
    private fun removeButton(day:WeekSession,index:Int,composer:Any,save:(WeekSession)->Unit) {
        if(day.extraWorkouts==null) return
        button(composer,"WORKOUT "+(index+1)+"     ·     REMOVE  ×") {
            save(DayWorkouts.remove(day,index))
        }
    }
    @JvmStatic fun firstPlan(s:WeekSession,day:Int,draft:Any,composer:Any) {
        removeButton(s,0,composer) { updatePlanDay(day,draft,null,it) }
    }
    @JvmStatic fun firstWeek(s:WeekSession,state:Any,options:MutableMap<*,*>,composer:Any) {
        removeButton(s,0,composer) {
            options.clear()
            updateWeekDay(state,it)
        }
    }
    @JvmStatic fun plan(s:WeekSession,day:Int,draft:Any,composer:Any) {
        extras(s,composer) { updatePlanDay(day,draft,null,it) }
    }
    @JvmStatic fun week(s:WeekSession,state:Any,composer:Any) {
        extras(s,composer) { updateWeekDay(state,it) }
        button(composer,"+  ADD EXTRA WORKOUT") { updateWeekDay(state,add(s)) }
    }
    private fun extras(s:WeekSession,composer:Any,save:(WeekSession)->Unit) {
        val siblings=s.extraWorkouts ?: return
        val types=workoutTypes()
        for((i,w) in siblings.withIndex()) {
            fun replace(next:WeekSession) {
                val items=DayWorkouts.all(s).toMutableList()
                items[i+1]=next.also { Identity.inherit(w,it) }
                save(DayWorkouts.pack(items))
            }
            removeButton(s,i+1,composer,save)
            multiFields(composer,w,listOf("‹",types[w.type],"›"),{ j ->
                if(j!=1) {
                    val type=1+Math.floorMod(w.type-1+j-1,types.size-1)
                    val base=WeekSession(0,0,w.note,0.0,emptyList(),true,emptyList(),emptyList())
                    val changed=if(type==4) WeekSession(4,0,w.note,0.0,emptyList(),true,emptyList(),emptyList())
                        else base.switch(type)
                    replace(DayWorkouts.single(changed,w.note))
                }
            },{ replace(it) },{ replace(DayWorkouts.single(w,it.take(160))) })
        }
    }

    // The ticket callback is recreated by Compose. Keep the selected slot
    // only for the exact draft and source that opened the picker.
    private var selectedDraft=WeakReference<List<WeekSession>>(null)
    private var selectedDay=-1
    private var slot=-1
    fun reschedule(page:Any,i:Int,chosen:Int,wiggle:()->Unit) {
        val days=weekDraft(page)
        val host=view(page)
        val first=if(chosen==selectedDay && selectedDraft.get()===days) slot else -1
        fun commit(pick:Int) {
            if(weekDraft(page)!==days || source(page)!=chosen) return
            if(chosen<0) {
                selectedDraft=WeakReference(days)
                selectedDay=i
                slot=pick
                tap(page,i)
                wiggle()
            } else {
                selectedDraft.clear()
                if(first<0 || pick<0 || i==chosen) tap(page,i)
                else {
                    replaceDraft(page,DayWorkouts.swap(days,chosen,i,first,pick))
                    sectionTick(host)
                }
            }
        }
        val day=days[i]
        if(i==chosen || chosen>=0 && first<0) return commit(-1)
        if(day.extraWorkouts==null) return commit(0)
        SwapPicker(host,chosen<0,DayWorkouts.all(day).map(::name),::commit).show()
    }
}
