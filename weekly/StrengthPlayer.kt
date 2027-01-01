package explorer

import android.app.Dialog
import android.app.Activity
import android.app.Application
import android.content.ContextWrapper
import android.os.Build
import android.os.Bundle
import android.content.Context
import android.graphics.*
import android.graphics.drawable.GradientDrawable
import android.os.SystemClock
import android.view.*
import android.widget.*
import java.util.Locale

internal class StrengthPlayer(private val ctx:Context,private val session:StrengthSession):
    Dialog(ctx,android.R.style.Theme_Material_NoActionBar) {
    constructor(ctx:Context,w:WeekSession):this(ctx,StrengthSession(StrengthSteps(w,workoutTypes()[w.type])))
    private val plan=session.plan
    private val clock=session.clock
    private val current get()=session.current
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
    private val upcoming=textView(110).apply {
        setLineSpacing(0f,.95f)
        setTextColor(Color.BLACK)
    }
    private val preview=LinearLayout(ctx).apply {
        orientation=LinearLayout.VERTICAL
        addView(textView(40).apply { text="UP NEXT"; setTextColor(Color.BLACK); setPadding(0,0,0,0) },-1,dp(64))
        addView(upcoming,LinearLayout.LayoutParams(-1,0,1f))
        setPadding(dp(12),0,dp(12),dp(12))
    }
    private val card:StepCard=StepCard(ctx) {
        if(!clock.paused && current!=null) advance()
    }.apply {
        addView(title)
        addView(preview,FrameLayout.LayoutParams(-1,-1,Gravity.BOTTOM))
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
        if(current?.phase==Phase.SET_BREAK && ms<=58000L) title.text="REST"
        if(current?.preview(ms)==true && preview.visibility==View.GONE) {
            session.next?.let { exercise ->
                title.animate().scaleX(.32f).scaleY(.32f).translationY(-card.height*.34f)
                    .setDuration(420).setInterpolator(android.view.animation.DecelerateInterpolator()).start()
                preview.layoutParams=FrameLayout.LayoutParams(-1,(card.height*.66f).toInt(),Gravity.BOTTOM)
                upcoming.text=exercise.name.uppercase(Locale.US)
                preview.alpha=0f
                preview.translationY=dp(18).toFloat()
                preview.visibility=View.VISIBLE
                preview.animate().alpha(1f).translationY(0f).setStartDelay(140).setDuration(320).start()
            }
        }
        val s=(ms+999)/1000
        number.text=String.format(Locale.US,"%02d:%02d",s/60,s%60)
        root.postDelayed(update,(ms-1)%1000+1)
    }
    private fun advance() {
        root.removeCallbacks(update)
        session.advance(SystemClock.elapsedRealtime())
        render()
    }
    private fun render() {
        val step=current
        card.clearHold()
        card.isEnabled=step!=null
        tint=if(card.liquid==0) palette.random().toInt() else card.liquid
        card.liquid=palette.filter { it.toInt()!=tint }.random().toInt()
        title.animate().cancel()
        title.scaleX=1f
        title.scaleY=1f
        title.translationY=0f
        preview.animate().cancel()
        preview.visibility=View.GONE
        card.background=shape(tint,28)
        title.text=if(step?.phase==Phase.SET_BREAK) "SET ${step.set+1} DONE" else (step?.name ?: "Workout finished").uppercase(Locale.US)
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
        if(step.seconds==0) number.text=step.reps.ifBlank { "REPS" }.uppercase(Locale.US)
        if(clock.paused) showPause() else if(step.seconds>0) tick()
    }
    private fun pause() {
        if(clock.paused || current==null) return
        card.clearHold()
        clock.pause(SystemClock.elapsedRealtime())
        root.removeCallbacks(update)
        showPause()
    }
    private fun showPause() {
        page.importantForAccessibility=View.IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
        pauseLayer.visibility=View.VISIBLE
    }
    override fun onBackPressed() { if(current==null) dismiss() else pause() }
    override fun onWindowFocusChanged(hasFocus:Boolean) {
        super.onWindowFocusChanged(hasFocus)
        if(!hasFocus && isShowing) pause()
    }
    override fun onStop() { card.clearHold(); root.removeCallbacks(update); super.onStop() }
    private fun followActivity(host:Activity) {
        val app=host.application
        val task=host.taskId
        val component=host.componentName
        val listener=object:Application.ActivityLifecycleCallbacks {
            private var waiting=false
            override fun onActivityPaused(a:Activity) { if(a===host) pause() }
            override fun onActivityDestroyed(a:Activity) {
                if(a!==host) return
                waiting=a.isChangingConfigurations && current!=null && isShowing
                if(waiting) {
                    pause()
                    setOnDismissListener(null)
                } else app.unregisterActivityLifecycleCallbacks(this)
                dismiss()
            }
            override fun onActivityResumed(a:Activity) {
                if(!waiting || a.taskId!=task || a.componentName!=component) return
                waiting=false
                app.unregisterActivityLifecycleCallbacks(this)
                StrengthPlayer(a,session).launch()
            }
            override fun onActivityCreated(a:Activity,b:Bundle?) {}
            override fun onActivityStarted(a:Activity) {}
            override fun onActivityStopped(a:Activity) {}
            override fun onActivitySaveInstanceState(a:Activity,b:Bundle) {}
        }
        app.registerActivityLifecycleCallbacks(listener)
        setOnDismissListener { app.unregisterActivityLifecycleCallbacks(listener) }
    }
    fun launch() {
        val host=generateSequence(ctx) { (it as? ContextWrapper)?.baseContext }.filterIsInstance<Activity>().firstOrNull()
        if(host!=null) followActivity(host)
        if(Build.VERSION.SDK_INT>=30) {
            window!!.setDecorFitsSystemWindows(false)
            root.setOnApplyWindowInsetsListener { view,insets ->
                val safe=insets.getInsets(WindowInsets.Type.systemBars() or WindowInsets.Type.displayCutout())
                view.setPadding(safe.left,safe.top,safe.right,safe.bottom)
                insets
            }
        }
        root.addOnLayoutChangeListener { _,l,t,r,b,ol,ot,or,ob ->
            if(or>ol && ob>ot && (r-l!=or-ol || b-t!=ob-ot)) {
                pause()
                preview.visibility=View.GONE
            }
        }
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
        if(Build.VERSION.SDK_INT>=30) window!!.insetsController?.show(WindowInsets.Type.statusBars())
        if(current==null) advance() else render()
    }
}
