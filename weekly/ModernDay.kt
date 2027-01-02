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

// The set deck spans the viewport. All other content stays inside this sheet.
internal fun View.dayInset(width:Int)=maxOf((width-dp(448))/2,
    minOf((width*.10f).roundToInt(),maxOf(dp(14),(width-dp(268))/2)))

internal class ModernDay(ctx:Context,val date:LocalDate,index:Int):FrameLayout(ctx) {
    var home:RectF?=null
    private val anchor=RectF()
    private val stack=LinearLayout(ctx).apply { orientation=LinearLayout.VERTICAL; clipChildren=false }
    private val paper=LinearLayout(ctx).apply { orientation=LinearLayout.VERTICAL }
    private val sheet=View(ctx).apply {
        background=rounded(Color.WHITE,30)
        clipToOutline=true
        isClickable=true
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
        tapeSurface(0xffc5ff45.toInt())
        setTextColor(Color.BLACK)
        rotation=3f
        visibility=GONE
        setAutoSizeTextTypeUniformWithConfiguration(10,13,1,android.util.TypedValue.COMPLEX_UNIT_SP)
    }
    private val panel=WorkoutPages.Panel(ctx,modern=true).apply {
        onCompletion={ checked -> complete.visibility=if(checked) VISIBLE else GONE }
    }
    private val small=resources.configuration.screenHeightDp<530
    private val header=FrameLayout(ctx).apply {
        val size=dp(48)
        addView(type(date.format(DateTimeFormatter.ofPattern("MMM d",Locale.US)).uppercase(),13,true).apply {
            gravity=Gravity.CENTER
            letterSpacing=.04f
            tapeSurface(Color.BLACK)
            setTextColor(Color.WHITE)
            rotation=-4f
            typeface=Typeface.create("sans-serif-condensed",Typeface.BOLD)
            setAutoSizeTextTypeUniformWithConfiguration(10,13,1,android.util.TypedValue.COMPLEX_UNIT_SP)
        },LayoutParams(dp(70),dp(32),Gravity.END or Gravity.BOTTOM).apply {
            marginEnd=dp(16); bottomMargin=dp(28)
        })
        addView(complete,LayoutParams(dp(86),dp(26),Gravity.END or Gravity.BOTTOM).apply {
            marginEnd=dp(18); bottomMargin=dp(63)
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
        addView(sheet,LayoutParams(-1,-1,Gravity.CENTER_HORIZONTAL or Gravity.TOP))
        addView(artwork,LayoutParams(-1,-1,Gravity.CENTER_HORIZONTAL or Gravity.TOP))
        artwork.addView(header,-1,-1)
        paper.addView(panel,LinearLayout.LayoutParams(-1,0,1f))
        stack.addView(paper,LinearLayout.LayoutParams(-1,0,1f).apply { gravity=Gravity.CENTER_HORIZONTAL })
        footer.addView(exit,dp(48),dp(48))
        stack.addView(footer,-1,dp(58))
        addView(stack,-1,-1)
    }
    fun bind(day:WeekSession,actions:DayActions,matches:List<SessionRef>,record:Any) {
        actions.bind(edit,play,exit)
        panel.controls=actions
        panel.bind(day,matches,date,record)
        actions.select(DayWorkouts.members(day)[panel.index])
    }
    override fun onMeasure(w:Int,h:Int) {
        val width=MeasureSpec.getSize(w)
        val height=minOf((MeasureSpec.getSize(h)*.94f).roundToInt(),dp(820))
        val cardWidth=width-2*dayInset(width)
        val minArt=dp(if(complete.visibility==VISIBLE) 96 else 78)
        val overlap=dp(20)
        val bottom=dp(8)
        val content=panel.fullHeight(width)
        val available=height-dp(58)
        val artHeight=(height*.205f).roundToInt().coerceIn(minArt,dp(164))
            .coerceAtMost(maxOf(minArt,available-content-bottom+overlap))
        val body=minOf(available,artHeight-overlap+content+bottom)
        val top=minOf((height-body)/2,available-body)
        (stack.layoutParams as LayoutParams).apply { topMargin=top; this.height=body+dp(58) }
        (sheet.layoutParams as LayoutParams).apply { topMargin=top; this.width=cardWidth; this.height=body }
        (artwork.layoutParams as LayoutParams).apply { topMargin=top; this.width=cardWidth; this.height=artHeight }
        paper.setPadding(0,artHeight-overlap,0,bottom)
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
    fun travel(p:Float,reveal:DayReveal) {
        val q=1-p
        val box=home ?: anchor
        val bend=sin(p*PI).toFloat()
        artwork.translationX=q*(box.centerX()-anchor.centerX())+dp(24)*bend
        artwork.translationY=q*(box.centerY()-anchor.centerY())-dp(18)*bend
        artwork.scaleX=1+q*(box.width()/anchor.width().coerceAtLeast(1f)-1)
        artwork.scaleY=1+q*(box.height()/anchor.height().coerceAtLeast(1f)-1)
        artwork.rotation=-6*bend
        val expansion=reveal.expansion
        val details=reveal.details
        headerFade.alpha=unfold(expansion)
        header.alpha=unfold(expansion)
        play.scaleX=expansion
        play.scaleY=expansion

        // Pin the top edge to the moving poster. The sheet grows downwards
        // from the poster height and can overshoot its resting height.
        val extension=(sheet.height-artwork.height)*expansion
        sheet.pivotY=0f
        sheet.translationX=artwork.translationX
        sheet.translationY=artwork.translationY
        sheet.scaleX=artwork.scaleX
        sheet.scaleY=(artwork.height*artwork.scaleY+extension)/sheet.height.coerceAtLeast(1)
        sheet.alpha=(expansion*8).coerceIn(0f,1f)
        paper.alpha=details.coerceIn(0f,1f)
        paper.clipBounds=if(expansion>=1f) null else Rect(0,0,paper.width,
            (artwork.height+extension).roundToInt())
        panel.animateDetails(details)
        footer.alpha=unfold(details)
        footer.translationY=extension-(sheet.height-artwork.height)+dp(12)*(1-details)
        footer.scaleX=details
        footer.scaleY=details
    }
}

internal fun TextView.tapeSurface(color:Int) {
    // Keep transparent texels outside the strip. Otherwise the rotated
    // texture ends exactly at the opaque edge and filtering cannot smooth it.
    val rim=dp(2)
    val pads=intArrayOf(paddingLeft,paddingTop,paddingRight,paddingBottom)
    background=android.graphics.drawable.InsetDrawable(rounded(color,1),rim)
    setPadding(pads[0],pads[1],pads[2],pads[3])
    elevation=dp(2).toFloat()
    paint.isSubpixelText=true
    setLayerType(View.LAYER_TYPE_HARDWARE,Paint(Paint.FILTER_BITMAP_FLAG))
}

// Each line has its own tape. Alternate expanded and condensed letters.
private const val TAPE_SLOPE=.071f
internal class WorkoutTape(ctx:Context,name:String,size:Int,private val centered:Boolean=false):View(ctx) {
    private val boundsH=Rect()
    private val ink=Paint(Paint.ANTI_ALIAS_FLAG).apply {
        typeface=modernFace(950)
        textSize=size*resources.displayMetrics.scaledDensity
        getTextBounds("H",0,1,boundsH)
    }
    private val cap=boundsH.height().coerceAtLeast(1).toFloat()
    private val text=name.uppercase(Locale.US)
    private val lines=mutableListOf<String>()
    private val gap=dp(4).toFloat()
    private val strip=Paint(Paint.ANTI_ALIAS_FLAG).apply {
        color=Color.BLACK
        setShadowLayer(gap*.65f,0f,gap*.45f,0x48000000)
    }
    init {
        contentDescription=name
        // Cache the rotated, antialiased strip and its soft shadow between frames.
        setLayerType(LAYER_TYPE_SOFTWARE,Paint(Paint.FILTER_BITMAP_FLAG))
        ink.isSubpixelText=true
    }
    private fun advance(c:Char,i:Int):Float=when {
        c==' ' -> cap*.28f
        c in "IJ" -> cap*.27f
        i%2==0 -> cap*1.18f
        else -> cap*.50f
    }
    private fun span(line:String)=line.indices.sumOf { advance(line[it],it).toDouble() }.toFloat()
    override fun onMeasure(w:Int,h:Int) {
        val width=MeasureSpec.getSize(w)
        val room=(width-3*gap).coerceAtLeast(1f)
        lines.clear()
        var line=""
        for(word in text.split(' ')) {
            val next=if(line.isEmpty()) word else "$line $word"
            if(line.isNotEmpty() && span(next)>room) { lines.add(line); line=word }
            else line=next
        }
        lines.add(line)
        setMeasuredDimension(width,ceil(lines.size*(cap+gap)+width*TAPE_SLOPE+gap*2).toInt())
    }
    override fun onDraw(c:Canvas) {
        val save=c.save()
        c.translate(gap*.5f,width*TAPE_SLOPE+gap*.5f)
        c.rotate(-4f)
        for(line in lines) {
            val row=c.save()
            val length=span(line).coerceAtLeast(1f)
            if(centered) c.translate(max(0f,(width-3*gap-length)/2),0f)
            c.scale(min(1f,(width-3*gap).coerceAtLeast(1f)/length),1f)
            c.drawRoundRect(0f,0f,length+gap*2,cap+gap*.5f,gap*.18f,gap*.18f,strip)
            ink.color=0xfff4e1c1.toInt()
            c.translate(gap,gap*.25f+cap)
            for(i in line.indices) {
                val dx=advance(line[i],i)
                ink.getTextBounds(line,i,i+1,boundsH)
                val glyph=c.save()
                c.scale(dx*.985f/boundsH.width().coerceAtLeast(1),1f)
                c.drawText(line,i,i+1,-boundsH.left.toFloat(),0f,ink)
                c.restoreToCount(glyph)
                c.translate(dx,0f)
            }
            c.restoreToCount(row)
            c.translate(0f,cap+gap)
        }
        c.restoreToCount(save)
    }
}

internal class SetBlock(ctx:Context,val workout:WeekSession,saved:Int):LinearLayout(ctx) {
    private val groups=workout.groups.filterIsInstance<Circuit>()+
        workout.exercises.filterIsInstance<Exercise>().map { Circuit(1,0,listOf(it)) }
    private val deck=SetDeck(ctx,saved.coerceIn(0,max(0,groups.lastIndex)))
    val selected get()=deck.goal
    init {
        orientation=VERTICAL
        addView(type(workout.duration().uppercase(Locale.US),13,true).apply {
            tapeSurface(Color.BLACK)
            setTextColor(Color.WHITE)
            typeface=Typeface.create("sans-serif-condensed",Typeface.BOLD)
            rotation=-4f
            setPadding(dp(9),dp(3),dp(9),dp(3))
        },LayoutParams(-2,-2).apply { topMargin=dp(4) })
        addView(WorkoutTape(ctx,workoutTypes()[workout.type],39),LayoutParams(-1,-2))
        if(groups.isNotEmpty()) {
            groups.indices.forEach { deck.addView(card(it),FrameLayout.LayoutParams(-1,-2,Gravity.CENTER)) }
            addView(deck,-1,-2)
        }
    }
    override fun onMeasure(w:Int,h:Int) {
        val side=dayInset(MeasureSpec.getSize(w))+dp(18)
        for(i in 0..1) {
            val lp=getChildAt(i).layoutParams as LayoutParams
            lp.leftMargin=side
            lp.rightMargin=side
            // Cancel the transparent rise of the angled title at the left edge.
            if(i==0) lp.bottomMargin=dp(2)-((MeasureSpec.getSize(w)-2*side)*TAPE_SLOPE).roundToInt()
        }
        super.onMeasure(w,h)
    }
    private fun card(i:Int)=LinearLayout(context).apply {
        orientation=VERTICAL
        elevation=dp(3).toFloat()
        setPadding(dp(10),dp(11),dp(10),dp(8))
        background=rounded(0xfff7f8fa.toInt(),18).apply { setStroke(dp(1),0xffe2e5eb.toInt()) }
        val g=groups.getOrNull(i)
        val detail=if(g==null) workout.duration() else
            "${i+1}/${groups.size} sets  •  ${g.rounds} "+(if(g.rounds==1) "round" else "rounds")+
                (if(g.restSeconds>0) "  •  ${g.restSeconds}s rest" else "")
        addView(type(detail,13).apply { setTextColor(0xff526475.toInt()); setPadding(0,dp(4),0,dp(10)) })
        for((k,e) in g?.moves.orEmpty().withIndex()) {
            addView(View(context).apply { setBackgroundColor(0xffe2e9ed.toInt()) },-1,dp(1))
            val row=LinearLayout(context).apply { gravity=Gravity.CENTER_VERTICAL; minimumHeight=dp(49) }
            row.addView(type((k+1).toString().padStart(2,'0'),12,true).apply { setTextColor(0xff56717d.toInt()) },dp(24),-2)
            row.addView(type(e.name,15,true).apply { setPadding(0,dp(6),dp(6),dp(6)) },LinearLayout.LayoutParams(0,-2,1f))
            val amount=(if(e.sets>1) "${e.sets} × " else "")+e.reps
            row.addView(type(amount,13,true).apply {
                maxWidth=min(dp(152), (resources.displayMetrics.widthPixels*.30f).toInt())
                gravity=Gravity.CENTER
                setPadding(dp(7),dp(7),dp(7),dp(7))
                background=rounded(0xffffefe4.toInt(),18)
            })
            addView(row,-1,-2)
        }
    }
}

private class SetDeck(ctx:Context,initial:Int):FrameLayout(ctx),Choreographer.FrameCallback {
    private val spring=DaySpring(12.0,19.0).apply { finish(initial.toDouble()) }
    private val count get()=childCount
    var goal=initial
        private set
    private var last=0L
    private val preview get()=minOf(dayInset(width)*.76f,dp(42).toFloat())
    private val pitch get()=width*.5f+getChildAt(0).width*.43f-preview
    private var tracker:VelocityTracker?=null
    private var down=0f
    private var downY=0f
    private var start=0.0
    private var dragged=false
    init {
        isFocusable=true
        // Keep the moving cards' shadows inside the deck's drawing bounds.
        setPadding(0,dp(3),0,dp(6))
        clipToPadding=false
    }
    override fun onMeasure(w:Int,h:Int) {
        val inset=dayInset(MeasureSpec.getSize(w))+dp(12)
        for(i in 0 until count) {
            val lp=getChildAt(i).layoutParams as LayoutParams
            lp.leftMargin=inset
            lp.rightMargin=inset
        }
        super.onMeasure(w,h)
    }
    override fun onLayout(changed:Boolean,l:Int,t:Int,r:Int,b:Int) {
        super.onLayout(changed,l,t,r,b)
        describe()
        positionCards()
    }
    private fun positionCards() {
        for(i in 0 until count) {
            val card=getChildAt(i)
            val offset=i-spring.position.toFloat()
            val edge=abs(offset).coerceAtMost(1f)
            card.translationX=offset*pitch
            card.scaleX=1f-.14f*edge
            card.scaleY=card.scaleX
            card.alpha=1f-.16f*edge
            card.importantForAccessibility=if(i==goal) IMPORTANT_FOR_ACCESSIBILITY_AUTO else IMPORTANT_FOR_ACCESSIBILITY_NO_HIDE_DESCENDANTS
        }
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
        positionCards()
    }
    override fun onTouchEvent(e:MotionEvent):Boolean {
        if(count<=1 || pitch<=0) return false
        when(e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                stop()
                tracker=VelocityTracker.obtain().also { it.addMovement(e) }
                start=spring.position
                downY=e.y
                down=e.x
                dragged=false
                parent.requestDisallowInterceptTouchEvent(true)
            }
            MotionEvent.ACTION_MOVE -> {
                tracker?.addMovement(e)
                val delta=down-e.x
                if(!dragged) {
                    val dy=abs(e.y-downY)
                    if(max(dy,abs(delta))<ViewConfiguration.get(context).scaledTouchSlop) return true
                    if(dy>abs(delta)) {
                        parent.requestDisallowInterceptTouchEvent(false)
                        settle(goal,0.0)
                        return true
                    }
                    dragged=true
                }
                val pos=start+delta/pitch
                val bound=pos.coerceIn(0.0,count-1.0)
                spring.finish(bound+(pos-bound)*.22)
                positionCards()
            }
            MotionEvent.ACTION_UP -> {
                tracker?.addMovement(e)
                tracker?.computeCurrentVelocity(1000)
                val speed=-(tracker?.xVelocity ?: 0f).toDouble()/pitch
                if(dragged) settle(setDestination(spring.position,speed,count),speed)
                else settle(goal+when { e.x<preview -> -1; e.x>width-preview -> 1; else -> 0 },0.0)
            }
            MotionEvent.ACTION_CANCEL -> settle(goal,0.0)
        }
        return true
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
