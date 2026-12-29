package explorer

import android.content.Context
import android.graphics.*
import android.view.*
import android.widget.*
import kotlin.math.*

// Compile-only projection of the original race record.
class Finish(val km:Double,val seconds:Double,val start:java.time.Instant?)

object Achievements {
    private val state=angle()
    private var owner=java.lang.ref.WeakReference<FoilCard>(null)
    private val onBack:()->Unit={ owner.get()?.closeCard(); Unit }
    @JvmStatic fun focused()=readAngle(state)>0f
    @JvmStatic fun dismiss()=onBack
    internal fun focus(view:FoilCard,active:Boolean) {
        if(!active && owner.get()!==view) return
        owner=java.lang.ref.WeakReference(if(active) view else null)
        writeAngle(state,if(active) 1f else 0f)
    }
    @JvmStatic fun update(days:HeatMap,races:List<Finish>):(View)->Unit = { view ->
        val fast=races.any { subThirty(DistanceEdit.raceKm(it.start,it.km)*1000,it.seconds) } ||
            days.values.any { month -> month.values.any { day ->
                day.efforts.any { it is Effort && subThirty(DistanceEdit.raceKm(it.start,(it.meters?:0.0)/1000)*1000,it.seconds) }
            } }
        (view as FoilCard).records(fast,races.size)
    }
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
        performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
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

internal class FoilCard(ctx:Context):View(ctx) {
    private var motion=FoilMotion()
    private val gallery=GalleryMotion()
    private val dp=resources.displayMetrics.density
    private val caption=Paint(Paint.ANTI_ALIAS_FLAG).apply {
        typeface=resources.getFont(0x7f050000)
        textAlign=Paint.Align.CENTER
    }
    private var fast=false
    private var finishes=0
    private val earnedCount get()=(if(fast) 1 else 0)+(if(finishes>=5) 1 else 0)
    private fun earned(i:Int)=if(i==0) fast else finishes>=5
    private val small get()=min(width*.425f,height*.34f)
    private var preview=false
    private val single get()=earnedCount==1 && !preview
    private val filterY get()=slotY+small*.68f+86*dp
    private fun slotX(i:Int)=if(single) width*.5f else width*.5f+small*(if(i==0) -.545f else .545f)
    private val slotY get()=height*.48f
    private var pressedCard=-1
    fun records(speed:Boolean,count:Int) {
        if(speed==fast && finishes==count) return
        fast=speed
        finishes=count
        invalidate()
    }
    fun closeCard() {
        if(gallery.selected<0 || gallery.closing) return
        gallery.close(motion.yaw.value,motion.yaw.speed)
        motion.release(cancel=true)
        motion.yaw.value=0f
        motion.yaw.speed=0f
        motion.yaw.target=0f
        postInvalidateOnAnimation()
    }
    private fun openCard(i:Int) {
        motion=FoilMotion()
        gallery.open(i)
        Achievements.focus(this,true)
        performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
        contentDescription=if(i==0) "Sub 30 5K. Tap to flip." else "Finish 5 races. Tap to flip."
        postInvalidateOnAnimation()
    }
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
        contentDescription="Milestones. Sub 30 5K and Finish 5 races."
        alpha=0f
        translationX=resources.displayMetrics.widthPixels*.25f
        animate().alpha(1f).translationX(0f).setDuration(340).setInterpolator(android.view.animation.DecelerateInterpolator()).start()
    }
    override fun performClick():Boolean {
        super.performClick()
        if(gallery.selected<0) openCard(pressedCard.coerceAtLeast(0))
        else if(!gallery.closing) motion.flip()
        postInvalidateOnAnimation()
        return true
    }
    override fun onTouchEvent(e:MotionEvent):Boolean {
        if(gallery.closing) return true
        if(gallery.selected<0) {
            when(e.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    if(earnedCount==1 && abs(e.y-filterY)<22*dp && abs(e.x-width*.5f)<85*dp) {
                        pressedCard=-2
                        startX=e.x
                        startY=e.y
                        return true
                    }
                    pressedCard=if(single) (if(fast) 0 else 1) else if(e.x<width*.5f) 0 else 1
                    if(abs(e.x-slotX(pressedCard))>small*.5f || abs(e.y-slotY)>small*.68f) return false
                    startX=e.x
                    startY=e.y
                }
                MotionEvent.ACTION_UP -> if(hypot(e.x-startX,e.y-startY)<ViewConfiguration.get(context).scaledTouchSlop) {
                    if(pressedCard==-2) {
                        preview=!preview
                        performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
                        invalidate()
                    } else performClick()
                }
            }
            return true
        }
        val w=span.coerceAtLeast(1f)
        when(e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                if(abs(e.x-width/2)>w*.6f || abs(e.y-height/2)>w*.76f) { closeCard(); return true }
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
        Achievements.focus(this,false)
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
        val dt=((now-last)*1e-9f).coerceIn(0f,.04f)
        last=now
        val wasClosing=gallery.closing
        val moving=gallery.step(dt) or motion.tick(dt)
        if(wasClosing && gallery.selected<0) {
            Achievements.focus(this,false)
            contentDescription="Milestones. Sub 30 5K and Finish 5 races."
        }
        val selected=gallery.selected
        val t=gallery.focus.value
        val fade=(1f-t*1.35f).coerceIn(0f,1f)
        sweep=((now-epoch)%8_000_000_000L)/8_000_000_000f
        removeCallbacks(wake)
        if(moving || selected>=0) postInvalidateOnAnimation()
        else postDelayed(wake,50)
        if(fade>0f) {
            caption.textSize=16*dp
            caption.color=Color.WHITE
            caption.alpha=(fade*255).toInt()
            c.drawText("$earnedCount / 2   EARNED",width*.5f,slotY-small*.68f-36*dp,caption)
            if(earnedCount==1) {
                caption.textSize=12*dp
                caption.color=0xffffac10.toInt()
                caption.alpha=(fade*255).toInt()
                c.drawText(if(preview) "EARNED ONLY" else "SHOW ALL CARDS",width*.5f,filterY+4*dp,caption)
            }
            for(i in 0..1) {
                if(single && !earned(i)) continue
                val x=slotX(i)
                if(i!=selected) {
                    c.save()
                    c.translate(x+(x-width*.5f)*t,slotY+small*.15f*t)
                    c.scale(small/500,small/500)
                    if(fade<1) c.saveLayerAlpha(-300f,-390f,300f,390f,(fade*255).toInt())
                    art.rainbow=i==1
                    art.face(c,true,0f,0f,sweep)
                    c.save()
                    art.emblem(c,true,15f,0f,0f)
                    c.restore()
                    if(fade<1) c.restore()
                    c.restore()
                }
                caption.textSize=14*dp
                caption.color=Color.WHITE
                caption.alpha=(fade*255).toInt()
                c.drawText(if(i==0) "SUB 30 5K" else "FINISH 5 RACES",x,slotY+small*.68f+26*dp,caption)
                caption.textSize=11*dp
                caption.color=if(earned(i)) 0xffffac10.toInt() else 0xff99999f.toInt()
                caption.alpha=(fade*255).toInt()
                c.drawText(if(earned(i)) "EARNED" else "PREVIEW",x,slotY+small*.68f+44*dp,caption)
            }
        }
        if(selected<0) return
        art.rainbow=selected==1
        art.finishes=finishes
        val yaw=(motion.yaw.value+gallery.spin.value)*(PI/180).toFloat()
        val pitch=(motion.pitch.value-13*sin(PI*t).toFloat())*(PI/180).toFloat()
        cy=cos(yaw); sy=sin(yaw); cx=cos(pitch); sx=sin(pitch)
        val size=small+(span-small)*t
        val scale=size/500*(1+.045f*motion.lift.value)
        val x=slotX(selected)
        c.translate(x+(width*.5f-x)*t+size*motion.x.value,
            slotY+(height*.5f-slotY)*t+size*motion.y.value-span*.14f*sin(PI*t).toFloat())
        c.scale(scale,scale)
        aura.alpha=(t.coerceIn(0f,1f)*255).toInt()
        aura.colorFilter=if(art.rainbow || sy>.24f) rose else if(sy<-.24f) ice else null
        c.drawCircle(120*sy,-120*sx,520f,aura)
        for(z in -4..4) plane(c,z.toFloat(),0)
        plane(c,4.3f,1)
        for(z in 5..15 step 2) plane(c,z.toFloat(),2)
    }
}
