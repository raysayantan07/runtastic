package explorer

import android.app.Dialog
import android.content.Context
import android.graphics.*
import android.graphics.drawable.GradientDrawable
import android.os.SystemClock
import android.view.*
import android.widget.*
import java.util.Locale

internal class StrengthPlayer(ctx:Context,w:WeekSession):Dialog(ctx,android.R.style.Theme_Material_NoActionBar_Fullscreen) {
    private val plan=StrengthSteps(w,workoutTypes()[w.type])
    private val steps=plan.steps.iterator()
    private var next:StrengthStep?=steps.next()
    private val clock=StepClock()
    private val density=ctx.resources.displayMetrics.density
    private fun dp(n:Int)=(density*n+.5f).toInt()
    private val font=ctx.resources.getFont(0x7f050000)
    private val palette=listOf(0xffc8f527,0xffee81b9,0xff87dcfb,0xffff943e,0xffd0b0ff,0xffffdc40)
    private var tint=0
    private val root=FrameLayout(ctx)
    private val page=LinearLayout(ctx).apply {
        orientation=LinearLayout.VERTICAL
        setPadding(dp(14),dp(14),dp(14),dp(12))
    }
    private fun shape(color:Int,r:Int)=GradientDrawable().apply { cornerRadius=dp(r).toFloat(); setColor(color) }
    private fun textView(max:Int)=TextView(context).apply {
        gravity=Gravity.CENTER
        typeface=font
        setTextColor(Color.WHITE)
        letterSpacing=-.025f
        setPadding(dp(8),dp(6),dp(8),dp(6))
        setAutoSizeTextTypeUniformWithConfiguration(10,max,1,android.util.TypedValue.COMPLEX_UNIT_SP)
    }
    private val title=textView(158).apply { setTextColor(Color.BLACK); setPadding(dp(16),dp(16),dp(16),dp(16)) }
    private val upcoming=textView(58).apply {
        setTextColor(Color.BLACK)
        setPadding(dp(18),dp(8),dp(18),dp(18))
    }
    private val card=FrameLayout(ctx).apply {
        addView(title)
        addView(upcoming,FrameLayout.LayoutParams(-1,-1,Gravity.BOTTOM))
    }
    private val number=textView(120)
    private val done=textView(26).apply {
        text="DONE"
        background=shape(Color.WHITE,100)
        setTextColor(Color.BLACK)
        setOnClickListener { if(!clock.paused) { sectionTick(this); advance() } }
    }
    private val doneSlot=FrameLayout(ctx)
    private val info=textView(16)
    private var current:StrengthStep?=null
    private val bar=object:View(ctx) {
        val paint=Paint(Paint.ANTI_ALIAS_FLAG)
        override fun onDraw(c:Canvas) {
            val unit=width.toFloat()/plan.count
            val step=current
            for(i in 0 until plan.count) {
                paint.color=when {
                    step==null || i<step.set || (i==step.set && step.phase==Phase.SET_BREAK) -> Color.WHITE
                    i==step.set -> tint
                    else -> 0xff37373a.toInt()
                }
                c.drawRoundRect(i*unit,0f,(i+1)*unit-minOf(unit*.2f,dp(4).toFloat()),height.toFloat(),height/2f,height/2f,paint)
            }
        }
    }
    private val pauseLayer=LinearLayout(ctx).apply {
        orientation=LinearLayout.VERTICAL
        gravity=Gravity.CENTER
        setBackgroundColor(0xec000000.toInt())
        isClickable=true
        visibility=View.GONE
        addView(textView(34).apply { text="PAUSED" },-1,dp(68))
        fun option(label:String,color:Int,action:()->Unit) {
            addView(textView(21).apply {
                text=label
                setTextColor(Color.BLACK)
                background=shape(color,32)
                setOnClickListener { action() }
            },LinearLayout.LayoutParams(dp(242),dp(56)).apply { topMargin=dp(12) })
        }
        option("Resume workout",0xffc8f527.toInt()) {
            visibility=View.GONE
            page.importantForAccessibility=View.IMPORTANT_FOR_ACCESSIBILITY_AUTO
            clock.resume(SystemClock.elapsedRealtime())
            if((current?.seconds ?: 0)>0) tick()
        }
        option("Cancel workout",Color.WHITE) { dismiss() }
    }
    private val update=Runnable { tick() }
    private fun tick() {
        if(clock.paused || !isShowing) return
        val ms=clock.left(SystemClock.elapsedRealtime())
        if(ms==0L) { advance(); return }
        if(current?.preview(ms)==true && upcoming.visibility==View.GONE) {
            next?.let { exercise ->
                title.animate().scaleX(.42f).scaleY(.42f).translationY(-card.height*.30f)
                    .setDuration(420).setInterpolator(android.view.animation.DecelerateInterpolator()).start()
                upcoming.layoutParams=FrameLayout.LayoutParams(-1,(card.height*.58f).toInt(),Gravity.BOTTOM)
                upcoming.text="UP NEXT:\n"+exercise.name.uppercase(Locale.US)
                upcoming.alpha=0f
                upcoming.translationY=dp(18).toFloat()
                upcoming.visibility=View.VISIBLE
                upcoming.animate().alpha(1f).translationY(0f).setStartDelay(140).setDuration(320).start()
            }
        }
        val s=(ms+999)/1000
        number.text=String.format(Locale.US,"%02d:%02d",s/60,s%60)
        root.postDelayed(update,(ms-1)%1000+1)
    }
    private fun advance() {
        root.removeCallbacks(update)
        val step=next
        next=if(steps.hasNext()) steps.next() else null
        current=step
        tint=palette.filter { it.toInt()!=tint }.random().toInt()
        title.animate().cancel()
        title.scaleX=1f
        title.scaleY=1f
        title.translationY=0f
        upcoming.animate().cancel()
        upcoming.visibility=View.GONE
        card.background=shape(tint,28)
        title.text=(step?.name ?: "Workout finished").uppercase(Locale.US)
        card.scaleX=.95f; card.scaleY=.95f; card.alpha=.55f
        card.animate().scaleX(1f).scaleY(1f).alpha(1f).setDuration(260)
            .setInterpolator(android.view.animation.OvershootInterpolator(1.4f)).start()
        bar.invalidate()
        info.text=if(step==null) "SYNC OR MARK COMPLETE MANUALLY" else
            "SET ${step.set+1} / ${plan.count}     ·     ROUND ${step.round} / ${step.rounds}"
        doneSlot.visibility=if(step!=null && step.seconds>0) View.GONE else View.VISIBLE
        if(step==null) {
            number.text="FINISH"
            done.setOnClickListener { dismiss() }
            return
        }
        clock.reset(step.seconds,SystemClock.elapsedRealtime())
        if(step.seconds>0) tick() else number.text=step.reps.ifBlank { "REPS" }.uppercase(Locale.US)
    }
    private fun pause() {
        if(clock.paused || current==null) return
        clock.pause(SystemClock.elapsedRealtime())
        root.removeCallbacks(update)
        page.importantForAccessibility=View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
        pauseLayer.visibility=View.VISIBLE
    }
    override fun onBackPressed() { if(current==null) dismiss() else pause() }
    override fun onWindowFocusChanged(hasFocus:Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if(!hasFocus && isShowing) pause()
    }
    override fun onStop() { root.removeCallbacks(update); super.onStop() }
    fun launch() {
        window!!.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        root.setBackgroundColor(Color.BLACK)
        root.addView(page)
        page.addView(bar,-1,dp(5))
        page.addView(info,-1,dp(36))
        page.addView(card,LinearLayout.LayoutParams(-1,0,2f))
        val row=LinearLayout(context).apply { gravity=Gravity.CENTER }
        val metrics=context.resources.displayMetrics
        val side=minOf(dp(168), (metrics.widthPixels*.32f).toInt(),metrics.heightPixels/5)
        doneSlot.addView(done,FrameLayout.LayoutParams(side,side,Gravity.CENTER))
        row.addView(number,LinearLayout.LayoutParams(0,-1,1f))
        row.addView(doneSlot,LinearLayout.LayoutParams(0,-1,1f))
        row.setPaddingRelative((metrics.widthPixels*.06f).toInt(),0,(metrics.widthPixels*.06f).toInt(),0)
        page.addView(row,LinearLayout.LayoutParams(-1,0,1f))
        root.addView(pauseLayer)
        setContentView(root)
        show()
        window!!.setLayout(-1,-1)
        advance()
    }
}
