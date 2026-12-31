package explorer

import android.animation.ValueAnimator
import android.app.Dialog
import android.graphics.Color
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.RippleDrawable
import android.view.*
import android.widget.*
import kotlin.math.min

/** A selection is committed only after the picker has left the screen. */
internal class SwapPicker(
    private val host:View, source:Boolean, names:List<String>, private val commit:(Int)->Unit
): Dialog(host.context,android.R.style.Theme_Material_NoActionBar), Choreographer.FrameCallback {
    private val clock=Choreographer.getInstance()
    private val spring=DaySpring(16.0,18.0)
    private val root=FrameLayout(context)
    private val panel=LinearLayout(context)
    private val gold=0xffffdf29.toInt()
    private var last=0L
    private var closing=false
    private var choice:Int?=null
    private fun dp(n:Int)=(context.resources.displayMetrics.density*n+.5f).toInt()
    private fun rounded(fill:Int,radius:Int)=GradientDrawable().apply {
        setColor(fill)
        cornerRadius=dp(radius).toFloat()
    }
    private fun text(value:String,size:Float)=TextView(context).apply {
        text=value
        gravity=Gravity.CENTER
        textSize=size
        setTextColor(Color.WHITE)
        setTypeface(null,android.graphics.Typeface.BOLD)
        setPadding(dp(14),dp(6),dp(14),dp(6))
    }
    private fun action(name:String,slot:Int?):View {
        val whole=slot==-1
        return text(name,16f).apply {
            minHeight=dp(48)
            if(whole) setTextColor(Color.BLACK)
            if(slot==null) setTextColor(0xffbebec6.toInt())
            val fill=when { whole -> gold; slot==null -> Color.TRANSPARENT; else -> 0xff323238.toInt() }
            background=RippleDrawable(android.content.res.ColorStateList.valueOf(0x33ffffff),rounded(fill,28),rounded(Color.WHITE,28))
            setOnClickListener { sectionTick(it); leave(slot) }
            accessibilityDelegate=object:View.AccessibilityDelegate() {
                override fun onInitializeAccessibilityNodeInfo(host:View,info:android.view.accessibility.AccessibilityNodeInfo) {
                    super.onInitializeAccessibilityNodeInfo(host,info)
                    info.className=Button::class.java.name
                }
            }
        }
    }
    init {
        val win=requireNotNull(window)
        win.setBackgroundDrawable(ColorDrawable(Color.TRANSPARENT))
        win.setWindowAnimations(0)
        win.clearFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND)
        win.statusBarColor=Color.TRANSPARENT
        win.navigationBarColor=Color.TRANSPARENT
        root.setOnClickListener { leave(null) }
        panel.apply {
            orientation=LinearLayout.VERTICAL
            gravity=Gravity.CENTER_HORIZONTAL
            background=rounded(0xff1c1c20.toInt(),30).apply { setStroke(dp(1),0x16ffffff) }
            isClickable=true
            elevation=dp(12).toFloat()
            setPadding(dp(16),dp(18),dp(16),dp(4))
            alpha=0f
        }
        panel.addView(text(if(source) "MOVE WORKOUT" else "SWAP WITH",25f).apply {
            typeface=resources.getFont(0x7f050000)
            isAccessibilityHeading=true
        },LinearLayout.LayoutParams(-1,-2))
        val list=LinearLayout(context).apply { orientation=LinearLayout.VERTICAL }
        names.forEachIndexed { i,name ->
            list.addView(action(name,i).apply {
                contentDescription="Workout "+(i+1)+", "+name
            },LinearLayout.LayoutParams(-1,-2).apply { topMargin=dp(7) })
        }
        val scroll=ScrollView(context).apply { addView(list); isVerticalFadingEdgeEnabled=true }
        panel.addView(scroll,LinearLayout.LayoutParams(-1,-2,1f))
        panel.addView(action("Swap entire days",-1),LinearLayout.LayoutParams(-1,-2).apply { topMargin=dp(12) })
        panel.addView(action("Cancel",null),LinearLayout.LayoutParams(-1,-2))
        val width=min(dp(368),(host.rootView.width*.88f).toInt())
        root.addView(panel,FrameLayout.LayoutParams(width,-2,Gravity.CENTER).apply {
            topMargin=dp(18)
            bottomMargin=dp(18)
        })
        setContentView(root)
    }
    override fun onStart() {
        super.onStart()
        window?.setLayout(-1,-1)
        clock.postFrameCallback(this)
    }
    override fun onStop() {
        clock.removeFrameCallback(this)
        super.onStop()
    }
    override fun cancel()=leave(null)
    private fun leave(result:Int?) {
        if(closing) return
        closing=true
        choice=result
        last=0
        clock.removeFrameCallback(this)
        clock.postFrameCallback(this)
    }
    override fun doFrame(time:Long) {
        val goal=if(closing) 0.0 else 1.0
        if(!ValueAnimator.areAnimatorsEnabled()) spring.finish(goal)
        else if(last!=0L) spring.advance((time-last)*1e-9,goal)
        last=time
        val settled=spring.settled(goal)
        if(settled) spring.finish(goal)
        val p=spring.position.toFloat()
        val fade=p.coerceIn(0f,1f)
        root.setBackgroundColor(Color.argb((175*fade).toInt(),0,0,0))
        panel.alpha=fade
        panel.scaleX=.86f+.14f*p
        panel.scaleY=panel.scaleX
        panel.translationY=dp(30)*(1f-p)
        if(!settled) clock.postFrameCallback(this)
        else if(closing) {
            dismiss()
            if(host.isAttachedToWindow) choice?.let(commit)
        }
    }
}
