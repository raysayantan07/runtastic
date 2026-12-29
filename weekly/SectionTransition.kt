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

    // Read the shared departure in the graphics layer, without recomposing awards.
    @JvmStatic fun gallery(mod:Any,departure:()->Float):Any = dayLayer(mod) { layer ->
        translateLayer(layer,layerWidth(layer)*departure(),0f)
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

internal object ShelfFlight:Choreographer.FrameCallback {
    val flight=ShelfMotion(achievementSection(-1))
    private val race=angle()
    private val leaving=angle()
    private var last=0L
    private var running=false
    private var waiting=false
    private var gallery=java.lang.ref.WeakReference<View>(null)
    fun bind(view:View) { gallery=java.lang.ref.WeakReference(view) }
    fun ready(page:Int) {
        if(waiting && flight.page==page) {
            waiting=false
            schedule()
        }
    }
    fun offset():Float {
        ready(0)
        return readAngle(race)
    }
    fun year(show:Boolean)=show && readAngle(leaving)==0f
    private fun schedule() {
        if(running) return
        running=true
        last=0L
        Choreographer.getInstance().postFrameCallback(this)
    }
    fun go(page:Int) {
        if(page==flight.target) return
        flight.go(page)
        writeAngle(leaving,page.toFloat())
        if(!waiting) schedule()
    }
    override fun doFrame(time:Long) {
        val dt=if(last==0L) 0f else ((time-last)*1e-9f).coerceIn(0f,.04f)
        last=time
        val old=flight.page
        running=flight.step(dt)
        writeAngle(race,flight.departure)
        if(old!=flight.page) {
            running=false
            waiting=true
            achievementSection(flight.page)
        } else {
            if(old==1) gallery.get()?.invalidate()
            if(running) Choreographer.getInstance().postFrameCallback(this)
        }
    }
}
