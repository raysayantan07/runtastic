package explorer

import android.view.Choreographer
import android.view.MotionEvent

/** The existing layer animations take over again after the gesture settles. */
object FooterDrag : Choreographer.FrameCallback {
    private val motion=FooterMotion()
    private val spring=FoilMotion.Spring()
    private val override=angle() // zero passes through, 1..2 tracks the finger
    // The plan/goal panel observes only drags that belong to it.
    private val panelDrag=angle()
    private var page=-1
    private var enabled=false
    private var open=false
    private var held=false
    private var travel=0f
    private var displayed=0f
    private var rawY=0f
    private var previous=0f
    private var cancelled=false
    private var last=0L
    private var until=0L
    private val detail=FoilMotion.Spring()
    private val shown=angle()
    private var summary=false
    private var dismiss:(()->Unit)?=null
    private var render:((Float)->Unit)?=null

    // The parent remains the moving gesture surface. Cancel its rise on the
    // neighbours and move them away from the active title horizontally.
    @JvmStatic fun label(layer:Any,offset:Float,x:Float,lift:Float,alpha:Float) {
        val side=FooterMotion.side(offset)
        val scale=(1f-.53f*side)*(1f-.24f*lift*(1f-side))
        dayScale(layer,scale,scale)
        translateLayer(layer,x*(1f+side*lift*1.65f),travel*lift*side)
        transform(layer,alpha,(1f-side)*3f*kotlin.math.sin(lift*9.424778f))
    }

    @JvmStatic fun summaryProgress()=readAngle(shown)
    fun openSummary(draw:((Float)->Unit)?=null) {
        if(summary) return
        summary=true
        render=draw
        val continuing=last!=0L && spring.target==1f
        if(!continuing) {
            spring.value=displayed
            spring.speed=0f
        }
        spring.target=1f
        detail.value=0f
        detail.target=1f
        detail.speed=spring.speed.coerceIn(0f,5f)
        writeAngle(shown,0f)
        draw?.invoke(0f)
        startFrames()
    }
    private fun startFrames() {
        val clock=Choreographer.getInstance()
        clock.removeFrameCallback(this)
        last=System.nanoTime()
        clock.postFrameCallback(this)
    }
    @JvmStatic fun closeSummary(done:()->Unit):Boolean {
        if(!summary) return false
        if(dismiss==null) {
            dismiss=done
            detail.target=0f
            spring.target=0f
            startFrames()
        }
        return true
    }
    fun abandonSummary() {
        if(summary) reset()
    }

    private fun publish(state:Float) {
        writeAngle(override,state)
        writeAngle(panelDrag,FooterMotion.panelState(page,state))
        if(page==3) Achievements.footerLift((state-1f).coerceIn(0f,1f))
    }

    private fun reset() {
        Choreographer.getInstance().removeFrameCallback(this)
        summary=false
        dismiss=null
        render=null
        until=0L
        held=false
        last=0
        publish(0f)
    }

    @JvmStatic fun bind(active:Int,expanded:Boolean,emptyGoals:Boolean) {
        enabled=!(active==2 && emptyGoals)
        if((held || last!=0L || summary) && (page!=active || !enabled ||
            expanded!=open && (held || expanded!=(spring.target==1f)))) reset()
        page=active
        open=expanded
    }

    // Compose owns gesture arbitration. Screen coordinates avoid feedback from the moving layer.
    @JvmStatic fun touch(event:MotionEvent) {
        rawY=event.rawY
        when(event.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                previous=rawY
                cancelled=false
            }
            MotionEvent.ACTION_CANCEL, MotionEvent.ACTION_POINTER_DOWN -> cancelled=true
        }
    }

    @JvmStatic fun begin() {
        if(summary || !enabled || travel<=0f) return
        Choreographer.getInstance().removeFrameCallback(this)
        last=0
        held=true
        motion.start(displayed)
        publish(1f+motion.progress)
    }

    @JvmStatic fun drag() {
        if(!held || cancelled) return
        motion.move((previous-rawY)/travel)
        previous=rawY
        publish(1f+motion.progress)
    }

    @JvmStatic fun release(velocity:Float):Int {
        if(!held) return if(cancelled) 0 else 2
        drag()
        held=false
        val target=motion.destination(velocity,open,cancelled)
        spring.value=motion.progress
        spring.speed=if(cancelled) 0f else (-velocity/travel).coerceIn(-6f,6f)
        spring.target=if(target) 1f else 0f
        last=System.nanoTime()
        if(target!=open) until=last+1_200_000_000L
        Choreographer.getInstance().postFrameCallback(this)
        return if(target==open) 0 else if(target) 1 else -1
    }

    override fun doFrame(frameTimeNanos:Long) {
        val dt=((frameTimeNanos-last)*1e-9f).coerceIn(0f,.04f)
        val moving=spring.advance(dt,false)
        last=frameTimeNanos
        if(summary) {
            val sliding=detail.advance(dt*.76f,false)
            val p=detail.value.coerceIn(0f,1f)
            writeAngle(shown,p)
            render?.invoke(p)
            if(!sliding && !moving) {
                last=0L
                val finish=dismiss
                if(finish!=null) {
                    reset()
                    finish()
                } else publish(2f)
                return
            }
        } else if(!moving && last>=until) return reset()
        publish(1f+spring.value.coerceIn(0f,1f))
        Choreographer.getInstance().postFrameCallback(this)
    }

    @JvmStatic fun measure(raw:Float,distance:Float):Float {
        travel=distance.coerceAtLeast(1f)
        displayed=lift(raw)
        return displayed
    }
    private inline fun map(raw:Float,transform:(Float)->Float):Float {
        val state=readAngle(override)
        return if(state==0f) raw else transform(state-1f).coerceIn(0f,1f)
    }
    @JvmStatic fun lift(raw:Float)=map(raw){it}
    @JvmStatic fun flight(raw:Float)=map(raw){it*1.12f}
    @JvmStatic fun weekly(raw:Float)=map(raw){1f-it*1.12f}
    @JvmStatic fun reveal(raw:Float):Float {
        val state=readAngle(panelDrag)
        return if(state==0f) raw else ((state-1f-.52f)/.48f).coerceIn(0f,1f)
    }
}
