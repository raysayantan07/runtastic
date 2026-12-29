package explorer

import android.view.Choreographer
import android.view.View
import kotlin.math.*

object SectionTransition : Choreographer.FrameCallback {
    private val motion=SectionMotion()
    private val progress=angle()
    private var last=0L
    private var running=false

    @JvmStatic fun navigate(page:Int) {
        val next=motion.target(page)
        if(next==motion.spring.target) return
        motion.spring.target=next
        if(!running) {
            running=true
            last=0L
            Choreographer.getInstance().postFrameCallback(this)
        }
    }

    override fun doFrame(time:Long) {
        val dt=if(last==0L) 0f else ((time-last)*1e-9f).coerceIn(0f,.04f)
        last=time
        running=motion.spring.advance(dt,false)
        writeAngle(progress,motion.spring.value)
        if(running) Choreographer.getInstance().postFrameCallback(this)
    }

    @JvmStatic fun layer(mod:Any,achievements:Boolean):Any = dayLayer(mod) { layer ->
        val t=motion.amount(readAngle(progress),achievements)
        val side=if(achievements) 1 else -1
        val size=if(t==0f) .001f else .42f+.58f*t
        dayScale(layer,size,size)
        transform(layer,(t*1.65f).coerceIn(0f,1f),side*(1-t)*cos(t*7f)*6f)
        translateLayer(layer,0f,if(t==0f) 10000f else 20f*(1-t))
    }
}

// One continuous spring carries momentum across the off-screen handoff.
internal object ShelfFlight:Choreographer.FrameCallback {
    private val flight=ShelfMotion(achievementSection(-1))
    private val race=angle()
    private var last=0L
    private var running=false
    private var gallery=java.lang.ref.WeakReference<View>(null)
    fun bind(view:View) {
        gallery=java.lang.ref.WeakReference(view)
        place(view)
    }
    private fun place(view:View) {
        val x=flight.milestoneOffset
        view.translationX=x*(if(view.width>0) view.width else view.resources.displayMetrics.widthPixels)
        view.alpha=(1f-x*x).coerceIn(0f,1f)
    }
    fun offset()=readAngle(race)
    fun go(page:Int) {
        flight.spring.target=page.toFloat()
        if(!running) {
            running=true
            last=0L
            Choreographer.getInstance().postFrameCallback(this)
        }
    }
    override fun doFrame(time:Long) {
        val dt=if(last==0L) 0f else ((time-last)*1e-9f).coerceIn(0f,.04f)
        last=time
        running=flight.spring.advance(dt*.48f,false)
        writeAngle(race,flight.raceOffset)
        gallery.get()?.let { place(it) }
        if(achievementSection(-1)!=flight.page) achievementSection(flight.page)
        if(running) Choreographer.getInstance().postFrameCallback(this)
    }
}
