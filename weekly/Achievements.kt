package explorer

import android.content.Context
import android.graphics.*
import android.view.*
import android.widget.*
import kotlin.math.*

object Achievements {
    @JvmStatic fun card():(Context)->View = { FoilCard(it) }
    @JvmStatic fun sections():(Context)->View = { Sections(it) }
}

private class Sections(ctx:Context):LinearLayout(ctx) {
    private val dp=resources.displayMetrics.density
    private val line=Paint(Paint.ANTI_ALIAS_FLAG).apply { color=0xffff6500.toInt() }
    private var selected=achievementSection(-1)
    private var pos=selected.toFloat()
    private var down=0f
    private var slide:android.animation.ValueAnimator?=null
    init {
        clipToPadding=false
        setPadding((54*dp).toInt(),0,(54*dp).toInt(),0)
        gravity=Gravity.CENTER
        setWillNotDraw(false)
        for((index,name) in listOf("RACES","MILESTONES").withIndex()) {
            addView(TextView(ctx).apply {
                text=name
                typeface=resources.getFont(0x7f050000)
                gravity=Gravity.CENTER
                textSize=20f
                letterSpacing=-.025f
                setSingleLine()
                setOnClickListener { select(index) }
            }, LayoutParams((108*dp).toInt(),LayoutParams.MATCH_PARENT))
        }
        styleTabs()
    }
    private fun styleTabs() {
        for(i in 0..1) (getChildAt(i) as TextView).apply {
            isSelected=i==selected
            val strength=1f-abs(pos-i).coerceAtMost(1f)
            scaleX=.76f+.24f*strength
            scaleY=scaleX
            translationX=(.5f-pos)*108*dp
            setTextColor(if(isSelected) 0xffffac10.toInt() else 0xff858585.toInt())
        }
    }
    private fun select(index:Int) {
        if(index==selected) return
        selected=index
        styleTabs()
        slide?.cancel()
        slide=android.animation.ValueAnimator.ofFloat(pos,index.toFloat()).apply {
            duration=320
            interpolator=android.view.animation.OvershootInterpolator(1.3f)
            addUpdateListener { pos=it.animatedValue as Float; styleTabs(); invalidate() }
            start()
        }
        achievementSection(index)
    }
    override fun dispatchTouchEvent(e:MotionEvent):Boolean {
        if(e.actionMasked==MotionEvent.ACTION_DOWN) {
            down=e.x
            parent.requestDisallowInterceptTouchEvent(true)
        }
        if(e.actionMasked==MotionEvent.ACTION_UP && abs(e.x-down)>28*dp) {
            val cancel=MotionEvent.obtain(e)
            cancel.action=MotionEvent.ACTION_CANCEL
            super.dispatchTouchEvent(cancel)
            cancel.recycle()
            select(if(e.x<down) 1 else 0)
            return true
        }
        return super.dispatchTouchEvent(e)
    }
    override fun onDraw(c:Canvas) {
        val mid=width*.5f
        val top=height*.5f+16*dp
        c.drawRoundRect(mid-9*dp,top,mid+9*dp,top+2.6f*dp,2*dp,2*dp,line)
    }
}

private class FoilCard(ctx:Context):View(ctx) {
    private val motion=FoilMotion()
    private val art=Silver(ctx)
    private var last=0L
    private val epoch=System.nanoTime()
    private var sweep=0f
    private val wake=Runnable { postInvalidateOnAnimation() }
    private var startX=0f
    private var startY=0f
    private var tracker:VelocityTracker?=null
    private val span get()=min(width*.665f,height*.54f)
    private val points=floatArrayOf(-250f,-340f,250f,-340f,250f,340f,-250f,340f)
    private val projected=FloatArray(8)
    private val matrix=Matrix()
    private val rose=LightingColorFilter(0xffffccff.toInt(),0x00660000)
    private val ice=LightingColorFilter(0xffccffff.toInt(),0x00005400)
    private val aura=Paint().apply {
        shader=RadialGradient(0f,0f,520f,intArrayOf(0x994eaaff.toInt(),0x62463598,0x004c33a8),null,Shader.TileMode.CLAMP)
    }
    init {
        isClickable=true
        contentDescription="Sub 30 5K milestone. Swipe horizontally or tap to flip."
        alpha=0f
        translationX=resources.displayMetrics.widthPixels*.25f
        animate().alpha(1f).translationX(0f).setDuration(340).setInterpolator(android.view.animation.DecelerateInterpolator()).start()
    }
    override fun performClick():Boolean {
        super.performClick()
        motion.flip()
        postInvalidateOnAnimation()
        return true
    }
    override fun onTouchEvent(e:MotionEvent):Boolean {
        val w=span.coerceAtLeast(1f)
        when(e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                if(abs(e.x-width/2)>w*.6f || abs(e.y-height/2)>w*.76f) return false
                parent.requestDisallowInterceptTouchEvent(true)
                startX=e.x
                startY=e.y
                tracker=VelocityTracker.obtain()
                motion.grab()
            }
            MotionEvent.ACTION_MOVE -> motion.drag((e.x-startX)/w,(e.y-startY)/w)
            MotionEvent.ACTION_UP,MotionEvent.ACTION_CANCEL -> {
                val cancel=e.actionMasked==MotionEvent.ACTION_CANCEL
                val dx=e.x-startX
                val dy=e.y-startY
                if(!cancel) motion.drag(dx/w,dy/w)
                tracker?.computeCurrentVelocity(1000)
                motion.release((tracker?.xVelocity?:0f)/w,cancel)
                tracker?.recycle()
                tracker=null
                if(!cancel && hypot(dx,dy)<ViewConfiguration.get(context).scaledTouchSlop) performClick()
            }
        }
        tracker?.addMovement(e)
        postInvalidateOnAnimation()
        return true
    }
    override fun onDetachedFromWindow() {
        removeCallbacks(wake)
        tracker?.recycle()
        tracker=null
        super.onDetachedFromWindow()
    }
    private var cy=1f
    private var sy=0f
    private var cx=1f
    private var sx=0f
    // Rotate a plane at local depth z, then perspective-project its four vertices.
    private fun plane(c:Canvas,z:Float,part:Int) {
        val front=cy>=0
        val side=if(front) 1f else -1f
        for(i in 0..6 step 2) {
            val x=points[i]*side
            val y=points[i+1]
            val depth=z*side*cy-x*sy
            val perspective=1550f/(1550f-depth*cx-y*sx)
            projected[i]=(x*cy+z*side*sy)*perspective
            projected[i+1]=(y*cx-depth*sx)*perspective
        }
        if(!matrix.setPolyToPoly(points,0,projected,0,4)) return
        c.save()
        c.concat(matrix)
        when(part) {
            0 -> art.edge(c,z)
            1 -> art.face(c,front,sy*side,sx,sweep)
            else -> art.emblem(c,front,z,sy*side,sx)
        }
        c.restore()
    }
    override fun onDraw(c:Canvas) {
        val now=System.nanoTime()
        val phase=(now-epoch)%6_000_000_000L
        sweep=(phase/2_200_000_000f).coerceIn(0f,1f)
        removeCallbacks(wake)
        if(motion.tick((now-last)*1e-9f) || sweep<1f) postInvalidateOnAnimation()
        else postDelayed(wake,(6_000_000_000L-phase)/1_000_000L+1)
        last=now
        val yaw=motion.yaw.value*(PI/180).toFloat()
        val pitch=motion.pitch.value*(PI/180).toFloat()
        cy=cos(yaw); sy=sin(yaw); cx=cos(pitch); sx=sin(pitch)
        val size=span
        val scale=size/500*(1+.045f*motion.lift.value)
        c.translate(width*.5f+size*motion.x.value,height*.5f+size*motion.y.value)
        c.scale(scale,scale)
        aura.colorFilter=if(sy>.24f) rose else if(sy<-.24f) ice else null
        c.drawCircle(120*sy,-120*sx,520f,aura)
        for(z in -4..4) plane(c,z.toFloat(),0)
        plane(c,4.3f,1)
        for(z in 5..15 step 2) plane(c,z.toFloat(),2)
    }
}
