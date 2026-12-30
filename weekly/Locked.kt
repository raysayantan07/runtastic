package explorer

import android.app.Dialog
import android.content.Context
import android.graphics.*
import android.graphics.drawable.*
import android.view.*
import android.widget.*

private val guidance=mapOf(
    "PERSONAL BEST" to "Beat time targets at 5K, 10K, half and full marathon distances.",
    "GOALS" to "Complete goals from your Goals page.",
    "RACES" to "Record race finishes in My Achievements.",
    "CONSISTENCY" to "Keep your training streak going from two weeks to six months.",
    "PLAN" to "Finish 90% or 100% of a plan. Each plan can earn new copies.",
    "SINGLE RUN" to "Cover a target distance in one run, from 5 to 50 km.",
    "YEARLY DISTANCE" to "Run 200 to 1,000 km within a calendar year.",
    "LIFETIME" to "Accumulate 1,000 to 10,000 km across all years.",
    "YEARLY WORKOUTS" to "Log 100 to 300 workouts in a calendar year.",
    "RUNTASTIC" to "Run on consecutive days.",
    "WARRIOR" to "Train on two different days in the week after a race.",
    "COMEBACK" to "Complete five sessions in the week after a break.",
    "SECRET" to "Discover hidden challenges through training and racing."
)

internal fun milestoneWindow(anchor:View,headerY:Float,items:List<Medal>,partial:Boolean,yearly:Boolean) {
    val ctx=anchor.context
    val density=ctx.resources.displayMetrics.density
    fun dp(n:Int)=(n*density+.5f).toInt()
    val font=ctx.resources.getFont(0x7f050000)
    val accent=0xffff932f.toInt()
    val muted=0xffb9b9c3.toInt()
    val cards=items.filter { it.serial>0 }
    val owned=cards.filter { it.count>0 }
    val count="${owned.size} / ${cards.size}"
    fun label(value:String,size:Float,color:Int,display:Boolean=false)=TextView(ctx).apply {
        text=value
        textSize=size
        setTextColor(color)
        if(display) typeface=font
        gravity=Gravity.CENTER_VERTICAL
    }
    val root=FrameLayout(ctx)
    val shell=FrameLayout(ctx).apply {
        setBackgroundColor(0xff1c1c21.toInt())
        clipToOutline=true
        isClickable=true
    }
    val body=LinearLayout(ctx).apply { orientation=LinearLayout.VERTICAL }
    val head=LinearLayout(ctx).apply { gravity=Gravity.CENTER_VERTICAL; setPadding(dp(20),0,dp(6),0) }
    head.addView(label(if(yearly) "MILESTONE HISTORY" else "COLLECTION",22f,Color.WHITE,true),LinearLayout.LayoutParams(0,-2,1f))
    head.addView(label(count,17f,accent,true))
    val close=label("×",24f,Color.WHITE).apply { gravity=Gravity.CENTER;contentDescription="Close" }
    head.addView(close,dp(46),dp(48))
    body.addView(head,-1,dp(60))
    fun column()=LinearLayout(ctx).apply {
        orientation=LinearLayout.VERTICAL
        setPadding(dp(20),0,dp(20),dp(22))
    }
    var list=column()
    fun scrollPage(content:LinearLayout)=ScrollView(ctx).apply {
        isVerticalFadingEdgeEnabled=true
        setFadingEdgeLength(dp(22))
        isVerticalScrollBarEnabled=false
        addView(content)
    }
    fun note(value:String) {
        list.addView(label(value,13f,muted).apply { setPadding(0,0,0,dp(12)) })
    }
    fun row(name:String,value:String,highlight:Boolean=false) {
        val line=LinearLayout(ctx).apply { gravity=Gravity.CENTER_VERTICAL; setPadding(0,dp(10),0,dp(5)) }
        line.addView(label(name,if(highlight) 24f else 17f,if(highlight) accent else Color.WHITE,true),LinearLayout.LayoutParams(0,-2,1f))
        line.addView(label(value,13f,if(highlight) Color.WHITE else accent))
        list.addView(line)
    }
    fun divider()=list.addView(View(ctx).apply { setBackgroundColor(0xff35353c.toInt()) },-1,dp(1))
    if(partial && !yearly) note("Partial history · Some workout records are unavailable.")
    if(yearly) {
        shell.setBackgroundColor(Color.BLACK)
        val rail=LinearLayout(ctx)
        val tabs=HorizontalScrollView(ctx).apply {
            isHorizontalScrollBarEnabled=false
            setPadding(dp(14),0,dp(14),0)
            addView(rail)
        }
        val pages=LinearLayout(ctx)
        val pager=YearPager(ctx,pages)
        body.addView(tabs,-1,dp(54))
        body.addView(pager,LinearLayout.LayoutParams(-1,0,1f))
        pager.selected={ index ->
            for(i in 0 until rail.childCount) {
                val tab=rail.getChildAt(i) as TextView
                tab.isSelected=i==index
                tab.setTextColor(if(tab.isSelected) Color.BLACK else muted)
                tab.background=GradientDrawable().apply {
                    cornerRadius=dp(24).toFloat()
                    setColor(if(tab.isSelected) accent else 0xff202025.toInt())
                }
                if(tab.isSelected) tabs.smoothScrollTo(tab.left+(tab.width-tabs.width)/2,0)
            }
        }
        val recorded=ctx.getSharedPreferences("milestone-celebrations",0)
        val groups=mutableMapOf<Int,MutableList<Medal>>()
        for(m in owned) {
            val years=m.years().ifEmpty {
                listOf(recorded.getInt("year-${m.serial}",0)).filter { it>0 }
            }
            for(i in 0 until m.count) groups.getOrPut(years.getOrElse(i){0}) { mutableListOf() }.add(m)
        }
        if(groups.isEmpty()) groups[java.time.Year.now().value]=mutableListOf()
        for((year,awards) in groups.toSortedMap(reverseOrder())) {
            val index=pages.childCount
            val name=if(year==0) "UNDATED" else year.toString()
            rail.addView(label(name,18f,muted,true).apply {
                gravity=Gravity.CENTER
                setPadding(dp(20),0,dp(20),0)
                setOnClickListener { pager.go(index) }
            },LinearLayout.LayoutParams(-2,dp(46)).apply { marginEnd=dp(8) })
            list=column()
            pages.addView(scrollPage(list),1,-1)
            list.addView(label(awards.size.toString(),64f,Color.WHITE,true))
            note(if(year==0) "Unlocks with no recorded year" else if(awards.isEmpty()) "Your first milestone will appear here." else
                "Unlocked in "+name+"  ·  "+awards.distinctBy { it.serial }.size+" unique cards")
            if(partial) note("Partial history · Some workout records are unavailable.")
            if(year>0 && awards.any { it.years().isEmpty() }) note("Recorded uses the year the app first announced the award.")

            for((m,copies) in awards.groupBy { it.serial }.values.map { it.first() to it.size }) {
                divider()
                row(m.legacyTitle+(if(copies>1) "  ×$copies" else ""),m.metal)
                note(m.category+when(m.family) {
                    "PB" -> "   ·   ${m.result}   ·   ${m.note.substringAfterLast('/').trim()}"
                    "SINGLE RUN" -> "   ·   ${m.note}"
                    else -> if(year!=0 && m.years().isEmpty()) "   ·   Recorded" else ""
                })
            }
        }
        pager.selected(0)
    } else {
        val categories=cards.groupBy { it.category }
        val hidden=categories.values.filter { group -> group.first().secret && group.none { it.count>0 } }.flatten()
        for(group in categories.values.filterNot { it.first() in hidden }+listOf(hidden).filter { it.isNotEmpty() }) {
            val name=if(group===hidden) "SECRET" else group.first().category
            val earned=group.count { it.count>0 }
            divider()
            row(name,"$earned / ${group.size}")
            note(guidance[name].orEmpty())
            val rail=LinearLayout(ctx)
            repeat(group.size) { i ->
                rail.addView(View(ctx).apply { background=GradientDrawable().apply {
                    cornerRadius=dp(2).toFloat()
                    setColor(if(i<earned) accent else 0xff41414a.toInt())
                } },LinearLayout.LayoutParams(0,dp(3),1f).apply { marginEnd=dp(3) })
            }
            list.addView(rail)
            list.addView(View(ctx),-1,dp(14))
        }
    }
    if(!yearly) body.addView(scrollPage(list),LinearLayout.LayoutParams(-1,0,1f))
    shell.addView(body)
    val badge=label(count,17f,accent,true).apply { gravity=Gravity.CENTER }
    shell.addView(badge,FrameLayout.LayoutParams(-1,dp(40),Gravity.TOP))
    val source=IntArray(2)
    anchor.getLocationOnScreen(source)
    var progress=0f
    var closing=false
    val dialog=object:Dialog(ctx,android.R.style.Theme_Material_NoActionBar_Fullscreen) {
        override fun cancel() { close.performClick() }
        override fun onBackPressed() { close.performClick() }
    }
    if(!yearly) shell.outlineProvider=object:ViewOutlineProvider() {
        override fun getOutline(v:View,o:Outline) {
            val inset=((v.width-dp(100))*(1-progress)*.5f).toInt().coerceAtLeast(0)
            val bottom=(dp(40)+(v.height-dp(40))*progress).toInt()
            o.setRoundRect(inset,0,v.width-inset,bottom,dp(20)+dp(8)*progress)
        }
    }
    root.addView(shell,FrameLayout.LayoutParams(-1,-1,Gravity.TOP or Gravity.CENTER_HORIZONTAL).apply {
        if(!yearly) { leftMargin=dp(16); rightMargin=dp(16) }
    })
    val animator=android.animation.ValueAnimator.ofFloat(0f,1f)
    fun animate(open:Boolean) {
        if(yearly) {
            if(open) {
                badge.visibility=View.GONE
                FooterDrag.openSummary { p ->
                    shell.translationY=root.height*(1f-p)
                    root.setBackgroundColor(Color.argb((160*p).toInt(),0,0,0))
                }
            } else if(!FooterDrag.closeSummary { dialog.dismiss() }) dialog.dismiss()
            return
        }
        animator.cancel()
        animator.removeAllUpdateListeners()
        val start=progress
        val end=if(open) 1f else 0f
        animator.duration=if(open) 650L else 390L
        animator.interpolator=android.view.animation.LinearInterpolator()
        animator.addUpdateListener {
            val u=it.animatedFraction
            val response=if(u>=1f) 1f else AwardFlight.spring(u,12f,if(open) .66f else .88f)
            progress=(start+(end-start)*response).coerceAtLeast(0f)
            val p=progress.coerceAtMost(1f)
            val visible=((p-.42f)/.58f).coerceIn(0f,1f)
            shell.pivotY=0f
            shell.pivotX=shell.width*.5f
            shell.scaleX=1f+(progress-p)
            shell.scaleY=shell.scaleX
            body.alpha=visible
            body.translationY=dp(18)*(1-progress)
            badge.alpha= (1-p*3).coerceAtLeast(0f)
            root.setBackgroundColor(Color.argb((175*p).toInt(),0,0,0))
            shell.invalidateOutline()
            if(!open && u>=1f) dialog.dismiss()
        }
        animator.start()
    }
    close.setOnClickListener { if(!closing) { closing=true; animate(false) } }
    root.setOnClickListener { close.performClick() }
    dialog.setOnDismissListener {
        animator.cancel()
        if(yearly) FooterDrag.abandonSummary()
    }
    dialog.setContentView(root)
    dialog.window?.apply { setBackgroundDrawable(ColorDrawable(Color.TRANSPARENT));setWindowAnimations(0);clearFlags(WindowManager.LayoutParams.FLAG_DIM_BEHIND) }
    shell.visibility=View.INVISIBLE
    root.addOnLayoutChangeListener { _,_,_,_,_,_,_,_,_ ->
        if(root.height<=0 || shell.visibility==View.VISIBLE) return@addOnLayoutChangeListener
        root.post {
            if(!dialog.isShowing || closing) return@post
            val at=IntArray(2)
            root.getLocationOnScreen(at)
            val params=shell.layoutParams as FrameLayout.LayoutParams
            params.height=(root.height*(if(yearly) 1f else .5f)).toInt()
            params.topMargin=if(yearly) (root.height-params.height)/2 else (source[1]+headerY-at[1]-dp(20)).toInt().coerceIn(0,root.height-params.height)
            shell.layoutParams=params
            shell.visibility=View.VISIBLE
            animate(true)
        }
    }
    if(yearly) shell.setOnApplyWindowInsetsListener { v,ins ->
        v.setPadding(ins.systemWindowInsetLeft,ins.systemWindowInsetTop,ins.systemWindowInsetRight,ins.systemWindowInsetBottom)
        ins
    }
    dialog.show()
    dialog.window?.setLayout(-1,-1)
}

internal fun drawLocked(c:Canvas,p:Paint,m:Medal) {
    p.color=0xff09090c.toInt()
    c.drawRoundRect(-250f,-340f,250f,340f,53f,53f,p)
    p.color=0xff45454d.toInt()
    p.style=Paint.Style.STROKE
    p.strokeWidth=3f
    c.drawRoundRect(-250f,-340f,250f,340f,53f,53f,p)
    p.strokeWidth=13f
    c.drawArc(-39f,-168f,39f,-63f,180f,180f,false,p)
    p.style=Paint.Style.FILL
    c.drawRoundRect(-61f,-120f,61f,-22f,12f,12f,p)
    p.textSize=37f
    p.color=0xff777780.toInt()
    p.textSize*=minOf(1f,434f/p.measureText(m.category))
    c.drawText(m.category,0f,-240f,p)
    p.textSize=65f
    p.textSize*=minOf(1f,436f/p.measureText(m.legacyTitle))
    p.color=0xffaaaaaf.toInt()
    c.drawText(m.legacyTitle,0f,103f,p)
    p.color=0xff202025.toInt()
    c.drawRoundRect(-221f,201f,221f,301f,22f,22f,p)
    p.color=0xff85858e.toInt()
    p.textSize=38f
    c.drawText(m.metal,0f,266f,p)
}

// Let the vertical list own vertical drags. Snap horizontal movement to one
// year and keep each page's vertical position when switching years.
private class YearPager(ctx:Context,private val pages:LinearLayout):HorizontalScrollView(ctx) {
    var selected:(Int)->Unit={}
    private var page=0
    private var flung=false
    init {
        isHorizontalScrollBarEnabled=false
        overScrollMode=OVER_SCROLL_NEVER
        addView(pages)
    }
    override fun onMeasure(w:Int,h:Int) {
        val span=MeasureSpec.getSize(w)
        for(i in 0 until pages.childCount) {
            val child=pages.getChildAt(i)
            if(child.layoutParams.width!=span) {
                child.layoutParams.width=span
                child.forceLayout()
                pages.forceLayout()
            }
        }
        super.onMeasure(w,h)
    }
    override fun onSizeChanged(w:Int,h:Int,oldw:Int,oldh:Int) {
        super.onSizeChanged(w,h,oldw,oldh)
        scrollTo(page*w,0)
    }
    fun go(to:Int) {
        val next=to.coerceIn(0,pages.childCount-1)
        if(next!=page) {
            page=next
            selected(next)
        }
        smoothScrollTo(page*width,0)
    }
    override fun fling(velocityX:Int) {
        flung=true
        go(page+velocityX.compareTo(0))
    }
    override fun onTouchEvent(event:MotionEvent):Boolean {
        flung=false
        val handled=super.onTouchEvent(event)
        if(event.actionMasked==MotionEvent.ACTION_UP && !flung && width>0)
            go((scrollX+width/2)/width)
        if(event.actionMasked==MotionEvent.ACTION_CANCEL) go(page)
        return handled
    }
}
