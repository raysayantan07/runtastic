package explorer
import android.animation.ValueAnimator
import android.graphics.*
import android.graphics.drawable.Drawable
import android.view.View
import android.view.animation.LinearInterpolator
import java.lang.ref.WeakReference
import java.time.LocalDate
import kotlin.math.*

// Carry the existing page through the marked callback, scoped to the active week.
class Tickets(val page:Any, val original:()->Unit):()->Unit {
    override fun invoke() = original()
    private val centers = LongArray(7)
    private val rotation = angle()
    private var motion:ValueAnimator? = null
    private fun wiggle() {
        motion?.cancel()
        motion = ValueAnimator.ofFloat(0f,1f).apply {
            duration = 1050
            interpolator = LinearInterpolator()
            addUpdateListener {
                val t = it.animatedFraction
                writeAngle(rotation, (2.6*sin(10*PI*t)*(1-t*t)).toFloat())
            }
            start()
        }
    }
    fun ticket(mod:Any, i:Int, date:LocalDate, paused:Any?):Any {
        val current = source(page) // -2 modify, -1 awaiting first reschedule tap
        val chosen = current == i
        val opacity = if(current >= 0 && !chosen) .67f else 1f
        val hold:(()->Unit)? = if(current != -2 || paused != null) null else ({
            val host = view(page)
            Warp.open(host, centers[i])
            edit(page,i,date)
        })
        val measured = if(hold == null) mod else observe(mod) { centers[i] = center(it) }
        return decorate(measured, { transform(it, opacity, if(chosen) readAngle(rotation) else 0f) },chosen,{
            if(paused == null) {
                when {
                    current != -2 -> Multi.reschedule(page,i,current) { wiggle() }
                    weekDraft(page)[i].extraWorkouts!=null -> hold?.invoke()
                    else -> tap(page,i)
                }
            } else view(page).performHapticFeedback(android.view.HapticFeedbackConstants.REJECT)
        }, hold)
    }
}

// Animate a transient rendering of the outgoing screen over the incoming screen.
object Warp {
    private var host = WeakReference<View>(null)
    private var point = 0L
    fun open(v:View,packed:Long) {
        host = WeakReference(v)
        point = packed
        transition(v,false)
    }
    @JvmStatic fun close() {
        val v = host.get() ?: return
        host.clear()
        transition(v,true)
    }
    private fun transition(v:View, back:Boolean) {
        if(!v.isAttachedToWindow || v.width==0 || v.height==0 || !ValueAnimator.areAnimatorsEnabled()) return
        val w = v.width
        val h = v.height
        val frame = Bitmap.createBitmap(max(1,w/2),max(1,h/2),Bitmap.Config.ARGB_8888)
        val c = Canvas(frame)
        c.scale(.5f,.5f)
        // Some hardware-backed image providers cannot draw on a bitmap canvas.
        try { v.draw(c) } catch (_: IllegalArgumentException) { return }
        val x = if(point == 0L) w*.5f else Float.fromBits((point shr 32).toInt())
        val y = if(point == 0L) h*.5f else Float.fromBits(point.toInt())
        val image = object:Drawable() {
            val paint = Paint(Paint.FILTER_BITMAP_FLAG)
            var progress = 0f
            override fun draw(canvas:Canvas) {
                val t = progress
                val k = if(back) -t else t
                canvas.save()
                canvas.translate(x,y)
                canvas.scale(1+k*.52f,1+k*.78f)
                canvas.skew(.035f*sin(PI*t).toFloat()*if(back) -1 else 1,0f)
                canvas.translate(-x,-y)
                paint.alpha = (255*(1-t*t)).toInt()
                canvas.drawBitmap(frame,null,bounds,paint)
                canvas.restore()
            }
            override fun setAlpha(alpha:Int) {}
            override fun setColorFilter(cf:ColorFilter?) {}
            override fun getOpacity() = PixelFormat.TRANSLUCENT
        }
        image.setBounds(0,0,w,h)
        v.overlay.add(image)
        ValueAnimator.ofFloat(0f,1f).apply {
            duration = 330
            addUpdateListener {
                image.progress = it.animatedFraction
                image.invalidateSelf()
            }
            addListener(object:android.animation.AnimatorListenerAdapter(){
                override fun onAnimationEnd(animation:android.animation.Animator) { v.overlay.remove(image) }
            })
            start()
        }
    }
}
