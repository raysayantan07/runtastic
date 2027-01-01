package explorer

import android.animation.ValueAnimator
import android.content.Context
import android.graphics.*
import android.os.SystemClock
import android.view.*
import android.widget.FrameLayout
import kotlin.math.*

internal class StepCard(ctx:Context,private val skip:()->Unit):FrameLayout(ctx),Runnable {
    var liquid=0
    private val hold=StepHold()
    private val paint=Paint(Paint.ANTI_ALIAS_FLAG)
    private val wave=Path()
    private val rays=Path()
    private val slop=ViewConfiguration.get(ctx).scaledTouchSlop
    private var last=0L
    private var time=0f
    private var motion=true
    private val dx=FloatArray(68) { cos(it*2*PI/68).toFloat() }
    private val dy=FloatArray(68) { sin(it*2*PI/68).toFloat() }
    init {
        clipToOutline=true
        setWillNotDraw(false)
    }
    fun clearHold() {
        removeCallbacks(this)
        hold.reset()
        invalidate()
    }
    override fun onDetachedFromWindow() { clearHold(); super.onDetachedFromWindow() }
    override fun onTouchEvent(e:MotionEvent):Boolean {
        when(e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                if(!isEnabled) return false
                clearHold()
                motion=ValueAnimator.areAnimatorsEnabled()
                last=e.eventTime
                hold.begin(last)
                postOnAnimation(this)
            }
            MotionEvent.ACTION_MOVE -> if(e.x < -slop || e.y < -slop || e.x>width+slop || e.y>height+slop) hold.release()
            MotionEvent.ACTION_UP,MotionEvent.ACTION_CANCEL,MotionEvent.ACTION_POINTER_DOWN -> hold.release()
        }
        return true
    }
    override fun run() {
        val now=SystemClock.uptimeMillis()
        val dt=(now-last).coerceIn(0,50)/1000.0
        last=now
        time=(now%60000)/1000f
        if(hold.frame(now,dt)) {
            if(isEnabled && isShown && hasWindowFocus()) {
                performHapticFeedback(HapticFeedbackConstants.LONG_PRESS)
                skip()
            }
        } else if(hold.active) postOnAnimation(this)
        invalidate()
    }
    override fun onDraw(c:Canvas) {
        super.onDraw(c)
        val f=hold.fill.toFloat()
        if(f<=0) return
        val w=width.toFloat()
        val h=height.toFloat()
        val amplitude=if(motion) h*.045f*sin(PI*f).toFloat() else 0f
        wave.rewind()
        wave.moveTo(0f,h)
        for(i in 0..48) {
            val u=i/48f
            val ripple=sin(u*7-time*11)+.38f*sin(u*14+time*16)
            wave.lineTo(w*u,h*(1-f)+amplitude*ripple)
        }
        wave.lineTo(w,h)
        wave.close()
        paint.color=liquid
        c.drawPath(wave,paint)
        if(!motion) return
        paint.color=Color.WHITE
        paint.style=Paint.Style.STROKE
        paint.strokeWidth=resources.displayMetrics.density*2f
        paint.alpha=(180*sin(PI*f)).toInt().coerceIn(0,255)
        c.drawPath(wave,paint)
        paint.style=Paint.Style.FILL
        // Stagger the tapered streaks in elliptical rings, leaving the center legible.
        rays.rewind()
        for(i in dx.indices) {
            val phase=(i*.618f+time*(1.6f+i%5*.23f))%1f
            val inner=.54f+phase*.75f
            val outer=inner+(.18f+.05f*(i%4))*f
            val x=dx[i]*w*.5f
            val y=dy[i]*h*.5f
            val d=.004f*(1+i%3)
            rays.moveTo(w*.5f+x*inner,h*.5f+y*inner)
            rays.lineTo(w*.5f+x*outer-y*d,h*.5f+y*outer+x*d)
            rays.lineTo(w*.5f+x*outer+y*d,h*.5f+y*outer-x*d)
            rays.close()
        }
        paint.color=Color.WHITE
        paint.alpha=(215*sqrt(f)).toInt()
        c.drawPath(rays,paint)
    }
    override fun drawChild(c:Canvas,child:View,drawingTime:Long):Boolean {
        if(!motion || !hold.active) return super.drawChild(c,child,drawingTime)
        val f=hold.fill.toFloat()
        val phase=time*64f+child.top*.02f
        val save=c.save()
        c.translate(width*.018f*f*sin(phase),height*.012f*f*cos(phase*1.3f))
        c.rotate(5.5f*f*cos(phase),width*.5f,child.top+child.height*.5f)
        val result=super.drawChild(c,child,drawingTime)
        c.restoreToCount(save)
        return result
    }
}
