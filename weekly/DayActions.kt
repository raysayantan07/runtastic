package explorer

import android.animation.ValueAnimator
import android.graphics.*
import android.view.*
import android.widget.*
import java.lang.ref.WeakReference
import java.time.LocalDate

// Carry the actual displayed week through the existing marked callback.
class DayRoute(val page:Any,val start:LocalDate,val days:List<WeekSession>,val running:Program?,val marked:()->Unit):()->Unit {
    override fun invoke()=marked()
    companion object {
        private var plans=WeakReference<List<Program?>>(null)
        private var slot=WeakReference<Any>(null)
        private var target=-1
        @JvmStatic fun plans(list:List<Program?>) { plans=WeakReference(list) }
        @JvmStatic fun state(value:Any,open:Int) {
            slot=WeakReference(value)
            if(open<0) target=-1
        }
        @JvmStatic fun week()=maxOf(0,target/7)
        @JvmStatic fun scroll()=if(target>=0) 100000 else 0
        fun focused(i:Int)=target==i
    }

    fun modify(date:LocalDate,w:WeekSession):Boolean {
        val i=(date.toEpochDay()-start.toEpochDay()).toInt()
        if(i !in days.indices || DayWorkouts.members(days[i]).none { it.identity==w.identity }) return false
        val list=plans.get() ?: return false
        val id=w.identity
        for((n,p) in list.withIndex()) {
            if(p==null) continue
            val day=if(id!=null) p.days.entries.firstOrNull { entry ->
                DayWorkouts.members(entry.value).any { it.identity==id }
            }?.key else if(p===running) (date.toEpochDay()-p.start.toEpochDay()).toInt() else null
            if(day!=null && day in 0 until p.length) {
                val state=slot.get() ?: return false
                target=day
                openDayPlan(state,n)
                return true
            }
        }
        editStandalone(page,i,date,days)
        return true
    }
}

class DayActions(val route:Any,val date:LocalDate,var item:WeekSession,val close:()->Unit):()->Unit {
    override fun invoke()=close()
    private var play:View?=null
    fun select(w:WeekSession) {
        item=w
        play?.visibility=if(w.type!=0 && !w.run) View.VISIBLE else View.GONE
    }
    fun bind(row:LinearLayout) {
        bind(row.getChildAt(0),row.getChildAt(1),row.getChildAt(2))
    }
    fun bind(modify:View,player:View,exit:View) {
        play=player
        select(item)
        modify.setOnClickListener {
            sectionTick(it)
            if((route as? DayRoute)?.modify(date,item)==true) close()
            else Toast.makeText(it.context,"Reopen this day to edit it",Toast.LENGTH_SHORT).show()
        }
        exit.setOnClickListener { close() }
        play!!.setOnClickListener { button ->
            val workout=item
            sectionTick(button)
            button.isEnabled=false
            val spring=DaySpring(10.0,15.0)
            var last=0f
            ValueAnimator.ofFloat(0f,1f).apply {
                duration=650
                interpolator=android.view.animation.LinearInterpolator()
                addUpdateListener {
                    val t=it.animatedFraction
                    spring.advance(((t-last)*.65).toDouble(),1.0)
                    last=t
                    val p=spring.position.toFloat()
                    button.rotation=360*p
                    button.scaleX=1+.26f*kotlin.math.sin(Math.PI*p).toFloat()
                    button.scaleY=button.scaleX
                }
                addListener(object:android.animation.AnimatorListenerAdapter() {
                    override fun onAnimationEnd(animation:android.animation.Animator) {
                        button.rotation=0f; button.scaleX=1f; button.scaleY=1f
                        button.isEnabled=true
                        if(button.isShown && button.hasWindowFocus() && item.identity==workout.identity)
                            StrengthPlayer(button.context,workout).launch()
                    }
                })
                start()
            }
        }
    }
}
