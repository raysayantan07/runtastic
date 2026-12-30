package explorer

import android.animation.ObjectAnimator
import android.content.Context
import android.content.Intent
import android.graphics.*
import android.os.SystemClock
import android.view.*
import android.widget.*

class DeleteWorkout(ctx:Context):TextView(ctx) {
    private val d=resources.displayMetrics.density
    private val paintFill=Paint(Paint.ANTI_ALIAS_FLAG)
    private val bounds=RectF()
    private val clip=Path()
    private var key=""
    private var started=0L
    private var progress=0f
    private var wiggle:ObjectAnimator?=null
    private val tick=object:Runnable {
        override fun run() {
            if(started==0L || !isAttachedToWindow || !hasWindowFocus() || !isShown) return cancelHold()
            progress=((SystemClock.uptimeMillis()-started)/LocalWorkouts.HOLD_MS.toFloat()).coerceIn(0f,1f)
            invalidate()
            if(progress<1f) postOnAnimation(this) else {
                started=0L
                val prefs=context.getSharedPreferences("local-workout-removals",0)
                prefs.edit().putBoolean(key,true).apply()
                LocalWorkouts.removed=prefs.all.keys.toSet()
                performHapticFeedback(HapticFeedbackConstants.LONG_PRESS)
                Toast.makeText(context,"Workout removed from Runtastic only",Toast.LENGTH_SHORT).show()
                context.startActivity(Intent().setClassName(context,"explorer.MainActivity")
                    .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK))
            }
        }
    }
    init {
        text="DELETE"
        gravity=Gravity.CENTER
        typeface=Typeface.DEFAULT_BOLD
        setTextColor(0xffffaaa4.toInt())
        setAutoSizeTextTypeUniformWithConfiguration(9,12,1,android.util.TypedValue.COMPLEX_UNIT_SP)
        contentDescription="Hold to delete workout from Runtastic only"
        setOnClickListener {
            wiggle?.cancel()
            wiggle=ObjectAnimator.ofFloat(this,"translationX",0f,-4*d,4*d,-3*d,2*d,0f).apply {
                duration=290
                start()
            }
        }
    }
    fun bind(id:String) {
        if(key!=id) cancelHold()
        key=id
    }
    private fun cancelHold() {
        removeCallbacks(tick)
        started=0L
        progress=0f
        invalidate()
    }
    override fun onTouchEvent(e:MotionEvent):Boolean {
        when(e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                cancelHold()
                wiggle?.cancel()
                translationX=0f
                started=SystemClock.uptimeMillis()
                postOnAnimation(tick)
            }
            MotionEvent.ACTION_MOVE -> if(!inside(e)) cancelHold()
            MotionEvent.ACTION_UP -> {
                val tap=started!=0L && inside(e)
                cancelHold()
                if(tap) performClick()
            }
            MotionEvent.ACTION_POINTER_DOWN,MotionEvent.ACTION_CANCEL -> cancelHold()
        }
        return true
    }
    private fun inside(e:MotionEvent)=e.x>=0 && e.y>=0 && e.x<width && e.y<height
    override fun onDetachedFromWindow() {
        cancelHold()
        wiggle?.cancel()
        super.onDetachedFromWindow()
    }
    override fun onWindowFocusChanged(hasFocus:Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if(!hasFocus) cancelHold()
    }
    override fun onDraw(canvas:Canvas) {
        val mid=height*.5f
        bounds.set(0f,mid-17*d,width.toFloat(),mid+17*d)
        clip.rewind()
        clip.addRoundRect(bounds,17*d,17*d,Path.Direction.CW)
        paintFill.color=0xff301b20.toInt()
        canvas.drawPath(clip,paintFill)
        if(progress>0f) {
            canvas.save()
            canvas.clipPath(clip)
            paintFill.color=0xff922332.toInt()
            canvas.drawRect(0f,0f,width*progress,height.toFloat(),paintFill)
            canvas.restore()
        }
        super.onDraw(canvas)
    }
}
