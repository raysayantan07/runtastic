package explorer

import android.content.Context
import android.graphics.*
import android.graphics.drawable.GradientDrawable
import android.view.*
import android.widget.*
import java.time.LocalDate
import java.time.format.DateTimeFormatter
import java.util.Locale
import kotlin.math.*

private val navy=0xff102035.toInt()
private val orange=0xffff751f.toInt()
internal fun modernFace(weight:Int)=Typeface.create(Typeface.DEFAULT,weight,false)
private fun View.dp(n:Int)=(resources.displayMetrics.density*n).roundToInt()
private fun View.rounded(color:Int,r:Int)=GradientDrawable().apply {
    cornerRadius=dp(r).toFloat()
    setColor(color)
}
private fun View.type(value:String,size:Int,bold:Boolean=false)=TextView(context).apply {
    text=value
    textSize=size.toFloat()
    typeface=modernFace(if(bold) 600 else 450)
    letterSpacing=-.025f
    setTextColor(navy)
    includeFontPadding=false
}

internal class ModernDay(ctx:Context,val date:LocalDate,index:Int):FrameLayout(ctx) {
    var home:RectF?=null
    private val anchor=RectF()
    private val stack=LinearLayout(ctx).apply { orientation=LinearLayout.VERTICAL; clipChildren=false }
    private val paper=LinearLayout(ctx).apply {
        orientation=LinearLayout.VERTICAL
        background=rounded(Color.WHITE,30)
        clipToOutline=true
        elevation=dp(5).toFloat()
    }
    private val play=object:View(ctx) {
        val icon=Paint(Paint.ANTI_ALIAS_FLAG).apply { color=Color.BLACK }
        val path=Path()
        init {
            contentDescription="Play workout"
            background=rounded(orange,50)
            elevation=dp(3).toFloat()
        }
        override fun onDraw(c:Canvas) {
            val r=width*.19f
            c.translate(width*.54f,height*.5f)
            path.rewind()
            path.moveTo(-r,-1.2f*r); path.lineTo(r,0f); path.lineTo(-r,1.2f*r); path.close()
            icon.pathEffect=CornerPathEffect(r*.25f)
            c.drawPath(path,icon)
        }
    }
    private val headerFade=View(ctx).apply {
        background=GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM,
            intArrayOf(0x00ffffff,0x14ffffff,0x99ffffff.toInt(),Color.WHITE))
    }
    fun setReturning(returning:Boolean) {
        headerFade.visibility=if(returning) INVISIBLE else VISIBLE
    }
    private val artwork=FrameLayout(ctx).apply {
        val press=angle()
        background=rounded(dayColor(index),30)
        clipToOutline=true
        contentDescription=date.dayOfWeek.toString()
        addView(strengthView(ctx) { composer,_ -> drawDay(index,press,composer) },-1,-1)
        addView(headerFade,-1,-1)
    }
    private val rail=SetRail(ctx)
    private val footer=LinearLayout(ctx).apply { gravity=Gravity.CENTER }
    private val edit=ImageView(ctx).apply {
        contentDescription="Modify workout"
        background=rounded(Color.BLACK,15)
        setImageResource(android.R.drawable.ic_menu_edit)
        setColorFilter(orange)
        scaleType=ImageView.ScaleType.FIT_CENTER
        setPadding(dp(11),dp(11),dp(11),dp(11))
        elevation=dp(3).toFloat()
    }
    private val exit=type("×",30).apply {
        gravity=Gravity.CENTER
        contentDescription="Close workout"
        background=rounded(Color.WHITE,32)
    }
    private val complete=type("COMPLETE",13,true).apply {
        gravity=Gravity.CENTER
        typeface=Typeface.create("sans-serif-condensed",Typeface.BOLD)
        letterSpacing=.045f
        setBackgroundColor(0xffc5ff45.toInt())
        setTextColor(Color.BLACK)
        rotation=3f
        visibility=GONE
        setAutoSizeTextTypeUniformWithConfiguration(10,13,1,android.util.TypedValue.COMPLEX_UNIT_SP)
    }
    private val panel=WorkoutPages.Panel(ctx,rail).apply {
        onCompletion={ checked -> complete.visibility=if(checked) VISIBLE else GONE }
    }
    private val small=resources.configuration.screenHeightDp<530
    private val header=FrameLayout(ctx).apply {
        val size=dp(48)
        addView(type(date.format(DateTimeFormatter.ofPattern("MMM d",Locale.US)).uppercase(),13,true).apply {
            gravity=Gravity.CENTER
            letterSpacing=.04f
            setBackgroundColor(Color.BLACK)
            setTextColor(Color.WHITE)
            rotation=-4f
            typeface=Typeface.create("sans-serif-condensed",Typeface.BOLD)
            setAutoSizeTextTypeUniformWithConfiguration(10,13,1,android.util.TypedValue.COMPLEX_UNIT_SP)
        },LayoutParams(dp(70),dp(32),Gravity.END or Gravity.BOTTOM).apply {
            marginEnd=dp(16); bottomMargin=dp(9)
        })
        addView(complete,LayoutParams(dp(86),dp(26),Gravity.END or Gravity.BOTTOM).apply {
            marginEnd=dp(18); bottomMargin=dp(44)
        })
        addView(edit,LayoutParams(size,size,Gravity.START or Gravity.TOP).apply {
            marginStart=dp(14); topMargin=dp(if(small) 6 else 10)
        })
        addView(play,LayoutParams(size,size,Gravity.START or Gravity.TOP).apply {
            marginStart=dp(24)+size; topMargin=dp(if(small) 6 else 10)
        })
    }
    init {
        clipChildren=false
        paper.isClickable=true
        addView(stack,-1,-1)
        artwork.addView(header,-1,-1)
        paper.addView(panel,LinearLayout.LayoutParams(-1,0,1f))
        stack.addView(paper,LinearLayout.LayoutParams(-1,0,1f).apply { gravity=Gravity.CENTER_HORIZONTAL })
        stack.addView(rail,-1,dp(if(small) 92 else 150))
        footer.addView(exit,dp(48),dp(48))
        stack.addView(footer,-1,dp(52))
        addView(artwork,LayoutParams(-1,-1,Gravity.CENTER_HORIZONTAL or Gravity.TOP))
    }
    fun bind(day:WeekSession,actions:DayActions,matches:List<SessionRef>,record:Any) {
        actions.bind(edit,play,exit)
        panel.controls=actions
        panel.bind(day,matches,date,record)
        actions.select(DayWorkouts.members(day)[panel.index])
    }
    override fun onMeasure(w:Int,h:Int) {
        val width=minOf(MeasureSpec.getSize(w),dp(560))
        val height=minOf((MeasureSpec.getSize(h)*.94f).roundToInt(),dp(820))
        val cardWidth=maxOf((width*.83f).roundToInt(),minOf(width,dp(268)))
        val inset=minOf((cardWidth*.09f).roundToInt(),maxOf(0,(cardWidth-dp(244))/2))
        val minArt=dp(if(complete.visibility==VISIBLE) 76 else 60)
        var artHeight=(height*.205f).roundToInt().coerceIn(minArt,dp(164))
        val bottom=dp(if(small) 6 else 16)
        var railHeight=minOf((width*.39f).toInt()+dp(36),(height*.265f).toInt())
        if(rail.visibility==VISIBLE) {
            val desired=panel.fullHeight(cardWidth-2*inset)+bottom
            val room=height-dp(52)-desired
            railHeight=(room-artHeight).coerceIn(minOf(dp(80),railHeight),railHeight)
            artHeight=(room-railHeight).coerceIn(minArt,artHeight)
        }
        paper.layoutParams.width=cardWidth
        artwork.layoutParams.width=cardWidth
        artwork.layoutParams.height=artHeight
        paper.setPadding(inset,artHeight,inset,bottom)
        rail.layoutParams.height=railHeight
        super.onMeasure(MeasureSpec.makeMeasureSpec(width,MeasureSpec.EXACTLY),MeasureSpec.makeMeasureSpec(height,MeasureSpec.EXACTLY))
    }
    override fun onLayout(changed:Boolean,l:Int,t:Int,r:Int,b:Int) {
        super.onLayout(changed,l,t,r,b)
        val pos=IntArray(2)
        getLocationOnScreen(pos)
        val x=pos[0]+artwork.left.toFloat()
        val y=pos[1]+artwork.top.toFloat()
        anchor.set(x,y,x+artwork.width,y+artwork.height)
        Expanded.mount(this,date,anchor)
    }
    fun travel(p:Float,s:Float) {
        val q=1-p
        val box=home ?: anchor
        val bend=sin(p*PI).toFloat()
        artwork.translationX=q*(box.centerX()-anchor.centerX())+dp(24)*bend
        artwork.translationY=q*(box.centerY()-anchor.centerY())-dp(18)*bend
        artwork.scaleX=1+q*(box.width()/anchor.width().coerceAtLeast(1f)-1)
        artwork.scaleY=1+q*(box.height()/anchor.height().coerceAtLeast(1f)-1)
        artwork.rotation=-6*bend
        header.alpha=unfold(p)
        paper.alpha=unfold(p)
        paper.translationY=dp(72)*q
        paper.scaleX=.89f+.11f*p
        paper.scaleY=paper.scaleX
        play.scaleX=s.coerceAtLeast(0f)
        play.scaleY=play.scaleX
        rail.alpha=unfold(s)
        rail.translationX=(1-s)*width*.6f
        rail.rotation=5*(1-s)
        footer.alpha=rail.alpha
        footer.translationY=dp(100)*(1-s)
    }
}

// The selected set owns one block in the same scrollable workout details as notes and links.
internal class SetBlock(ctx:Context,val workout:WeekSession):LinearLayout(ctx) {
    val groups=workout.groups.filterIsInstance<Circuit>()+
        workout.exercises.filterIsInstance<Exercise>().map { Circuit(1,0,listOf(it)) }
    private val titleFace by lazy { Typeface.createFromAsset(context.assets,"GridBreak.ttf") }
    private var measuredFor=-1
    private var tallest=0
    fun tallestHeight(width:Int):Int {
        if(width!=measuredFor) {
            val probe=SetBlock(context,workout)
            tallest=groups.indices.maxOfOrNull {
                if(it!=0) probe.show(it,false)
                probe.measure(MeasureSpec.makeMeasureSpec(width,MeasureSpec.EXACTLY),0)
                probe.measuredHeight
            } ?: measuredHeight
            measuredFor=width
        }
        return tallest
    }
    var selected=0
    init { orientation=VERTICAL; setPadding(0,0,0,dp(6)); show(0,false) }
    fun show(i:Int,animate:Boolean) {
        selected=i
        removeAllViews()
        val g=groups.getOrNull(i)
        addView(type(workoutTypes()[workout.type].uppercase(Locale.US),34,true).apply {
            letterSpacing=0f
            typeface=titleFace
        })
        val detail=if(g==null) workout.duration() else
            "${i+1}/${groups.size} sets  •  ${g.rounds} "+(if(g.rounds==1) "round" else "rounds")+
                (if(g.restSeconds>0) "  •  ${g.restSeconds}s rest" else "")
        addView(type(detail,13).apply { setTextColor(0xff526475.toInt()); setPadding(0,dp(4),0,dp(10)) })
        for((k,e) in g?.moves.orEmpty().withIndex()) {
            addView(View(context).apply { setBackgroundColor(0xffe2e9ed.toInt()) },-1,dp(1))
            val row=LinearLayout(context).apply { gravity=Gravity.CENTER_VERTICAL; minimumHeight=dp(46) }
            row.addView(type((k+1).toString().padStart(2,'0'),12,true).apply { setTextColor(0xff56717d.toInt()) },dp(24),-2)
            row.addView(type(e.name,15,true).apply { setPadding(0,dp(6),dp(6),dp(6)) },LayoutParams(0,-2,1f))
            val amount=(if(e.sets>1) "${e.sets} × " else "")+e.reps
            row.addView(type(amount,13,true).apply {
                maxWidth=dp(152)
                gravity=Gravity.CENTER
                setPadding(dp(10),dp(7),dp(10),dp(7))
                background=rounded(0xffffefe4.toInt(),18)
            })
            addView(row,-1,-2)
            if(animate) {
                row.translationY=dp(14).toFloat()
                row.alpha=0f
                row.animate().translationY(0f).alpha(1f).setStartDelay(minOf(5,k)*28L)
                    .setDuration(320).setInterpolator(android.view.animation.OvershootInterpolator(1.55f)).start()
            }
        }
    }
}

internal class SetRail(ctx:Context):View(ctx),Choreographer.FrameCallback {
    private val spring=DaySpring(13.5,21.0)
    private var block:SetBlock?=null
    private var count=1
    private var goal=0
    private var last=0L
    private val paint=Paint(Paint.ANTI_ALIAS_FLAG)
    private val path=Path()
    private val bold=modernFace(850)
    private val pitch get()=width*.63f
    private var tracker:VelocityTracker?=null
    private var down=0f
    private var start=0.0
    private var dragged=false
    init { visibility=GONE; isFocusable=true; isClickable=true }
    fun bind(view:SetBlock?) {
        if(block===view) return
        stop()
        block=view
        count=max(1,view?.groups?.size ?: 0)
        visibility=if(view?.groups.isNullOrEmpty()) GONE else VISIBLE
        goal=view?.selected ?: 0
        spring.finish(goal.toDouble())
        describe()
        invalidate()
    }
    private fun describe() {
        contentDescription="Set ${goal+1} of $count"
        importantForAccessibility=IMPORTANT_FOR_ACCESSIBILITY_YES
    }
    override fun onInitializeAccessibilityNodeInfo(info:android.view.accessibility.AccessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(info)
        info.isScrollable=count>1
        if(goal>0) info.addAction(android.view.accessibility.AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD)
        if(goal<count-1) info.addAction(android.view.accessibility.AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD)
    }
    override fun performAccessibilityAction(action:Int,args:android.os.Bundle?):Boolean {
        when(action) {
            android.view.accessibility.AccessibilityNodeInfo.ACTION_SCROLL_FORWARD -> settle(goal+1,0.0)
            android.view.accessibility.AccessibilityNodeInfo.ACTION_SCROLL_BACKWARD -> settle(goal-1,0.0)
            else -> return super.performAccessibilityAction(action,args)
        }
        return true
    }
    private fun stop() {
        Choreographer.getInstance().removeFrameCallback(this)
        last=0L
        tracker?.recycle()
        tracker=null
    }
    override fun onDetachedFromWindow() { stop(); super.onDetachedFromWindow() }
    private fun settle(n:Int,speed:Double) {
        stop()
        val dest=n.coerceIn(0,count-1)
        if(dest!=goal) {
            goal=dest
            sectionTick(this)
            describe()
            block?.let {
                (it.parent.parent as? ScrollView)?.scrollTo(0,0)
                it.show(goal,true)
            }
        }
        spring.launch(speed.coerceIn(-5.0,5.0))
        Choreographer.getInstance().postFrameCallback(this)
    }
    override fun doFrame(time:Long) {
        if(last!=0L) spring.advance(((time-last)*1e-9).coerceIn(0.0,.04),goal.toDouble())
        last=time
        if(!spring.settled(goal.toDouble()) && android.animation.ValueAnimator.areAnimatorsEnabled())
            Choreographer.getInstance().postFrameCallback(this)
        else spring.finish(goal.toDouble())
        invalidate()
    }
    override fun onTouchEvent(e:MotionEvent):Boolean {
        if(count<=1 || pitch<=0) return false
        when(e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                stop()
                tracker=VelocityTracker.obtain().also { it.addMovement(e) }
                start=spring.position
                down=e.x
                dragged=false
                parent.requestDisallowInterceptTouchEvent(true)
            }
            MotionEvent.ACTION_MOVE -> {
                tracker?.addMovement(e)
                val delta=down-e.x
                if(abs(delta)>ViewConfiguration.get(context).scaledTouchSlop) dragged=true
                val pos=start+delta/pitch
                val bound=pos.coerceIn(0.0,count-1.0)
                spring.finish(bound+(pos-bound)*.22)
                invalidate()
            }
            MotionEvent.ACTION_UP -> {
                tracker?.addMovement(e)
                tracker?.computeCurrentVelocity(1000)
                val speed=-(tracker?.xVelocity ?: 0f).toDouble()/pitch
                if(dragged) settle(setDestination(spring.position,speed,count),speed)
                else settle(goal+when { e.x<width*.26f -> -1; e.x>width*.74f -> 1; else -> 0 },0.0)
            }
            MotionEvent.ACTION_CANCEL -> settle(goal,0.0)
        }
        return true
    }
    override fun onDraw(c:Canvas) {
        val w=width.toFloat()
        val h=height.toFloat()
        val cy=h*.45f
        val rh=h*.39f
        val rw=w*.26f
        val r=min(dp(38).toFloat(),rh*.54f)
        val pos=spring.position.toFloat()
        for(i in max(0,pos.toInt()-2)..min(count-1,pos.toInt()+2)) {
            val diff=i-pos
            val scale=1-.075f*abs(diff).coerceAtMost(1f)
            val save=c.save()
            c.translate(w/2+diff*pitch,cy+abs(diff)*h*.035f)
            c.scale(scale,scale)
            c.rotate(diff*3f+(spring.velocity*.38).toFloat().coerceIn(-4f,4f))
            paint.shader=LinearGradient(-rw,-rh,rw,rh,0xffff914b.toInt(),orange,Shader.TileMode.CLAMP)
            c.drawRoundRect(-rw,-rh,rw,rh,r,r,paint)
            paint.shader=null
            paint.color=navy
            paint.style=Paint.Style.STROKE
            paint.strokeWidth=dp(2).toFloat()
            paint.strokeJoin=Paint.Join.ROUND
            val a=rh*.36f
            val top=-rh*.77f
            path.rewind()
            path.moveTo(0f,top); path.lineTo(a,top+a*.68f); path.lineTo(0f,top+a*1.36f); path.lineTo(-a,top+a*.68f); path.close()
            path.moveTo(-a,top+a*1.22f); path.lineTo(0f,top+a*1.9f); path.lineTo(a,top+a*1.22f)
            c.drawPath(path,paint)
            paint.style=Paint.Style.FILL
            paint.typeface=bold
            paint.letterSpacing=-.045f
            paint.textAlign=Paint.Align.CENTER
            paint.textSize=min(dp(25).toFloat(),rh*.64f)
            c.drawText("Set ${i+1}",0f,rh*.62f,paint)
            c.restoreToCount(save)
        }
        for(dir in listOf(-1,1)) {
            if(goal+dir !in 0 until count) continue
            val x=w*.5f+dir*w*.315f
            paint.color=0xd51c3246.toInt()
            c.drawRoundRect(x-w*.043f,cy-rh,x+w*.043f,cy+rh,r,r,paint)
            paint.color=Color.WHITE
            paint.textSize=dp(20).toFloat()
            c.drawText(if(dir<0) "‹" else "›",x,cy-(paint.ascent()+paint.descent())/2,paint)
        }
        val gap=min(dp(12).toFloat(),w/(count+1))
        for(i in 0 until count) {
            paint.color=if(i==goal) orange else 0x66ffffff
            c.drawCircle(w*.5f+(i-(count-1)*.5f)*gap,h*.925f,dp(2).toFloat(),paint)
        }
    }
}

// Draw the halo inside the row's bounds so scrolling never clips its edges.
internal class LinkedGlow(private val density:Float):android.graphics.drawable.Drawable() {
    private val brush=Paint(Paint.ANTI_ALIAS_FLAG)
    private val matrix=Matrix()
    private val spring=DaySpring(2.2,2.6)
    private var last=0L
    private var elapsed=0.0
    private val tick=Runnable { invalidateSelf() }
    private val halo=RadialGradient(0f,0f,1f,0xa09fea19.toInt(),0x009fea19,Shader.TileMode.CLAMP)
    private val lime=LinearGradient(0f,0f,1f,0f,
        intArrayOf(0xffa5ef31.toInt(),0xffdcff62.toInt(),0xffb4fa36.toInt()),null,Shader.TileMode.MIRROR)
    override fun draw(canvas:Canvas) {
        val now=android.os.SystemClock.uptimeMillis()
        val dt=(now-last).coerceIn(0L,50L)*.001
        last=now
        if(android.animation.ValueAnimator.areAnimatorsEnabled()) {
            elapsed+=dt
            spring.advance(dt,if(elapsed%6<3) 1.0 else 0.0)
            scheduleSelf(tick,now+32)
        }
        val x=spring.position.toFloat()
        val w=bounds.width().toFloat()
        val h=bounds.height().toFloat()
        val pad=6*density
        if(w<=2*pad || h<=2*pad) return
        val save=canvas.save()
        canvas.translate(bounds.left.toFloat(),bounds.top.toFloat())
        matrix.setScale(w*.48f,h*.54f)
        matrix.postTranslate(w*(.21f+.58f*x),h*.5f)
        halo.setLocalMatrix(matrix)
        brush.shader=halo
        for(i in 1..6) {
            val d=i*density
            brush.alpha=24+i*8
            canvas.drawRoundRect(d,d,w-d,h-d,h,h,brush)
        }
        matrix.setScale(w*.85f,h)
        matrix.postTranslate(w*(x*.65f-.38f),0f)
        lime.setLocalMatrix(matrix)
        brush.shader=lime
        brush.alpha=255
        canvas.drawRoundRect(pad,pad,w-pad,h-pad,h,h,brush)
        canvas.restoreToCount(save)
    }
    override fun setAlpha(alpha:Int) {}
    override fun setColorFilter(filter:ColorFilter?) { brush.colorFilter=filter }
    override fun getOpacity()=PixelFormat.TRANSLUCENT
}
