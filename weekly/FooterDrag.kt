package explorer

import android.view.Choreographer
import android.view.MotionEvent

/** The existing layer animations take over again after the gesture settles. */
object FooterDrag : Choreographer.FrameCallback {
    private val motion=FooterMotion()
    private val spring=FoilMotion.Spring()
    private val override=angle() // zero passes through, 1..2 tracks the finger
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

    private fun reset() {
        Choreographer.getInstance().removeFrameCallback(this)
        held=false
        last=0
        writeAngle(override,0f)
    }

    @JvmStatic fun bind(active:Int,expanded:Boolean,emptyGoals:Boolean) {
        enabled=active!=3 && !(active==2 && emptyGoals)
        if((held || last!=0L) && (page!=active || !enabled ||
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
        if(!enabled || travel<=0f) return
        Choreographer.getInstance().removeFrameCallback(this)
        last=0
        held=true
        motion.start(displayed)
        writeAngle(override,1f+motion.progress)
    }

    @JvmStatic fun drag() {
        if(!held || cancelled) return
        motion.move((previous-rawY)/travel)
        previous=rawY
        writeAngle(override,1f+motion.progress)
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
        val moving=spring.advance(((frameTimeNanos-last)*1e-9f).coerceIn(0f,.05f),false)
        last=frameTimeNanos
        if(!moving && last>=until) return reset()
        writeAngle(override,1f+spring.value.coerceIn(0f,1f))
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
    @JvmStatic fun reveal(raw:Float)=map(raw){(it-.52f)/.48f}
}
