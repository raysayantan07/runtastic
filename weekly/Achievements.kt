package explorer

import android.content.Context
import android.graphics.*
import android.view.*
import android.widget.*
import kotlin.math.*

// Compile-only projections of existing models.
class Finish(val day:String?,val start:java.time.Instant?,val category:String?,val km:Double)
class Program(val start:java.time.LocalDate,val length:Int)
class RunAim(val sample:Boolean) {
    external fun measure(runs:List<Effort>):List<Any>
    external fun progress(history:List<Any>):Double
}

object Achievements {
    @JvmStatic fun raceSlide()=ShelfFlight.offset()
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
    @JvmStatic fun update(races:List<*>,days:HeatMap,goals:List<RunAim>,best:Int,plans:List<Program>,
                          records:Map<java.time.YearMonth,Map<java.time.LocalDate,List<SessionRef>>>,breaks:List<BreakDays>):(View)->Unit = { view ->
        val card=view as FoilCard
        var partial=false
        fun report(e:Throwable) {
            partial=true
            // Keep health values and identifiers out of logs.
            android.util.Log.w("Milestones",e.javaClass.simpleName+" at "+e.stackTrace.firstOrNull())
        }
        val list=readAwardRecord(::report) {
            val today=java.time.LocalDate.now()
            val efforts=mutableListOf<Effort>()
            val runs=mutableListOf<ResultRun>()
            for(month in days.values) for((date,day) in month) {
                readAwardRecord(::report) {
                    for(e in day.efforts) if(e is Effort) {
                        val km=DistanceEdit.raceKm(e.start,(e.meters?:0.0)/1000)
                        if(!km.isFinite() || km<0) continue
                        efforts.add(e)
                        runs.add(ResultRun(date,e.start,km,e.seconds))
                    }
                }
            }
            val done=goals.count { goal ->
                readAwardRecord(::report) { !goal.sample && goal.progress(goal.measure(efforts))>=1.0 }==true
            }
            val marks=readAwardRecord(::report) { view.context.getSharedPreferences("weekly-completion",0).all }
            val completed=plans.mapNotNull { plan ->
                readAwardRecord(::report) {
                    if(marks==null || plan.start.plusDays(plan.length.toLong())>today) null
                    else completion(plan,today,marks,records,breaks)
                }
            }
            val sessions=mutableMapOf<java.time.LocalDate,Int>()
            val runDays=mutableSetOf<java.time.LocalDate>()
            for(month in YearData.heat(days,records).values) for((date,day) in month) {
                if(date>today) continue
                if(day.runCount>0) runDays.add(date)
                sessions[date]=maxOf(day.runCount,day.efforts.size)+day.refs.count { it.type=="OTHER" }
            }
            val events=races.filterIsInstance<Finish>().mapNotNull { race ->
                val date=race.day?.let { runCatching { java.time.LocalDate.parse(it) }.getOrNull() }
                    ?:race.start?.atZone(java.time.ZoneId.systemDefault())?.toLocalDate() ?:return@mapNotNull null
                RaceDay(date,raceClass(race.category,DistanceEdit.raceKm(race.start,race.km))?:"OTHER")
            }
            medals(runs,done,races.size,best,completed,TrainingHistory(sessions,runDays,events,breaks))
        }
        card.partial=partial
        if(list!=null) card.records(list)
        card.invalidate()
    }
    @JvmStatic fun card():(Context)->View = { FoilCard(it) }
    @JvmStatic fun sections():(Context)->View = { Sections(it) }
}

private class Sections(ctx:Context):LinearLayout(ctx) {
    private val dp=resources.displayMetrics.density
    private val line=Paint(Paint.ANTI_ALIAS_FLAG).apply { color=0xffff6500.toInt() }
    private var selected=achievementSection(-1)
    private val colors=android.animation.ArgbEvaluator()
    private val tab=FoilMotion.Spring(selected.toFloat())
    private val pos get()=tab.value
    private var down=0f
    private var start=0f
    private var tactile=selected
    private var tracking=false
    private var velocity:VelocityTracker?=null
    private var lastFrame=0L
    private val tick=object:Choreographer.FrameCallback {
        override fun doFrame(time:Long) {
            val dt=if(lastFrame==0L) 0f else ((time-lastFrame)*1e-9f).coerceIn(0f,.04f)
            lastFrame=time
            val moving=tab.advance(dt,false)
            styleTabs()
            if(moving) Choreographer.getInstance().postFrameCallback(this)
        }
    }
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
            setTextColor(colors.evaluate(strength,0xff858585.toInt(),0xffffac10.toInt()) as Int)
        }
    }
    private fun select(index:Int,speed:Float=0f) {
        if(index!=tactile) {
            performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
            tactile=index
        }
        selected=index
        tab.target=index.toFloat()
        tab.speed=speed.coerceIn(-6f,6f)
        lastFrame=0L
        Choreographer.getInstance().removeFrameCallback(tick)
        Choreographer.getInstance().postFrameCallback(tick)
        ShelfFlight.go(index)
    }
    override fun onDetachedFromWindow() {
        Choreographer.getInstance().removeFrameCallback(tick)
        velocity?.recycle()
        velocity=null
        super.onDetachedFromWindow()
    }
    override fun dispatchTouchEvent(e:MotionEvent):Boolean {
        when(e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                parent.requestDisallowInterceptTouchEvent(true)
                down=e.x
                start=pos
                tracking=false
                velocity?.recycle()
                velocity=VelocityTracker.obtain()
            }
            MotionEvent.ACTION_MOVE -> {
                if(!tracking && abs(e.x-down)>ViewConfiguration.get(context).scaledTouchSlop) {
                    tracking=true
                    Choreographer.getInstance().removeFrameCallback(tick)
                    val cancel=MotionEvent.obtain(e)
                    cancel.action=MotionEvent.ACTION_CANCEL
                    super.dispatchTouchEvent(cancel)
                    cancel.recycle()
                }
                if(tracking) {
                    val raw=start+(down-e.x)/(108*dp)
                    val edge=raw.coerceIn(0f,1f)
                    tab.value=edge+.14f*tanh(raw-edge)
                    if((tactile==0 && raw>.53f) || (tactile==1 && raw<.47f)) {
                        tactile=1-tactile
                        performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
                    }
                    styleTabs()
                }
            }
            MotionEvent.ACTION_UP,MotionEvent.ACTION_CANCEL -> {
                velocity?.addMovement(e)
                velocity?.computeCurrentVelocity(1000)
                val v=-(velocity?.xVelocity?:0f)/(108*dp)
                velocity?.recycle()
                velocity=null
                if(tracking) {
                    if(e.actionMasked==MotionEvent.ACTION_CANCEL) select(selected)
                    else select((pos+v*.14f).roundToInt().coerceIn(0,1),v)
                    return true
                }
            }
        }
        velocity?.addMovement(e)
        if(!tracking) super.dispatchTouchEvent(e)
        return true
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
    private val paper=PaperFeedback(this)
    private fun flipFeedback(speed:Float) {
        if(!performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY))
            performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
        paper.flip(speed)
    }
    override fun onAttachedToWindow() {
        super.onAttachedToWindow()
        paper.attach()
    }
    private val deck=DeckMotion()
    var partial=false
    private var all=listOf<Medal>()
    private var cards=listOf<Medal>()
    private var pending:List<Medal>?=null
    private val headerY get()=34f*dp
    private val small get()=min(width*.55f,height*.42f)
    private val slotY get()=StackGeometry.center(height.toFloat(),dp)
    private val step get()=max(1f,small*.76f)
    private var pressedCard=-1
    private var anchor=0f
    private var dragging=false
    private fun limit(x:Float)=x.coerceIn(0f,cards.lastIndex.coerceAtLeast(0).toFloat())
    private fun index()=limit(deck.value).roundToInt()
    fun records(list:List<Medal>) {
        if(gallery.selected>=0) { pending=list; return }
        if(list==all) return
        val key=cards.getOrNull(index())?.let { it.family to it.title }
        all=list
        cards=galleryCards(list)
        deck.stop(limit(cards.indexOfFirst { (it.family to it.title)==key }.toFloat()))
        invalidate()
    }
    fun closeCard() {
        if(gallery.selected<0 || gallery.closing) return
        performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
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
        contentDescription=cards[i].title+". Tap to flip."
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
        contentDescription="Milestones. Swipe to browse. Tap the count for locked cards."
        ShelfFlight.bind(this)
    }
    override fun performClick():Boolean {
        super.performClick()
        if(gallery.selected<0) {
            if(pressedCard==-2 || cards.isEmpty()) lockedGallery(context,all.filter { it.count==0 }.map { it.locked() })
            else openCard(pressedCard.takeIf { it in cards.indices }?:index())
        }
        else if(!gallery.closing) motion.flip()
        postInvalidateOnAnimation()
        return true
    }
    override fun onTouchEvent(e:MotionEvent):Boolean {
        if(gallery.closing) return true
        if(gallery.selected<0) {
            when(e.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    pressedCard=when {
                        abs(e.y-headerY)<26*dp && abs(e.x-width*.5f)<75*dp -> -2
                        cards.isEmpty() || abs(e.y-slotY)>small*.71f -> return false
                        e.x<width*.5f-small*.50f -> (index()-1).coerceAtLeast(0)
                        e.x>width*.5f+small*.50f -> (index()+1).coerceAtMost(cards.lastIndex)
                        else -> index()
                    }
                    parent.requestDisallowInterceptTouchEvent(true)
                    startX=e.x
                    startY=e.y
                    deck.stop()
                    anchor=deck.value
                    tracker=VelocityTracker.obtain().also { it.addMovement(e) }
                }
                MotionEvent.ACTION_MOVE -> {
                    tracker?.addMovement(e)
                    if(pressedCard>=0 && abs(e.x-startX)>ViewConfiguration.get(context).scaledTouchSlop) {
                        dragging=true
                        val raw=anchor+(startX-e.x)/step
                        deck.drag(limit(raw)+.19f*tanh(raw-limit(raw)))
                        postInvalidateOnAnimation()
                    }
                }
                MotionEvent.ACTION_UP,MotionEvent.ACTION_CANCEL -> {
                    tracker?.addMovement(e)
                    tracker?.computeCurrentVelocity(1000)
                    val v=(-(tracker?.xVelocity?:0f)/step)
                    tracker?.recycle()
                    tracker=null
                    if(e.actionMasked==MotionEvent.ACTION_UP && !dragging &&
                        hypot(e.x-startX,e.y-startY)<ViewConfiguration.get(context).scaledTouchSlop) performClick()
                    else {
                        deck.release(if(e.actionMasked==MotionEvent.ACTION_UP) v else 0f,cards.lastIndex)
                    }
                    dragging=false
                    postInvalidateOnAnimation()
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
                performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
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
        paper.detach()
        tracker?.recycle()
        tracker=null
        Achievements.focus(this,false)
        super.onDetachedFromWindow()
    }
    // Blur once on a software canvas. Only the projection changes per frame.
    private val shadowMask=Bitmap.createBitmap(308,398,Bitmap.Config.ARGB_8888).also {
        val pen=Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color=Color.BLACK
            maskFilter=BlurMaskFilter(15f,BlurMaskFilter.Blur.NORMAL)
        }
        Canvas(it).drawRoundRect(29f,29f,279f,369f,26.5f,26.5f,pen)
    }
    private val shadowBounds=RectF(-308f,-398f,308f,398f)
    private val shade=Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
    private fun shadow(c:Canvas,lift:Float=0f) {
        for(i in 0..6 step 2) {
            val x=points[i]
            val y=points[i+1]
            val h=StackGeometry.elevation(x,y,sy,cx,sx,lift)
            projected[i]=x*cy+.105f*h
            projected[i+1]=y*cx+x*sy*sx+.21f*h
        }
        if(!matrix.setPolyToPoly(points,0,projected,0,4)) return
        shade.alpha=((64f-24f*abs(sy))/(1f+lift*.012f)).toInt()
        c.save()
        c.concat(matrix)
        c.drawBitmap(shadowMask,null,shadowBounds,shade)
        c.restore()
    }
    private val hinge=DeckHinge()
    // Recede into an arc beyond the two cards exchanging depth.
    private fun bend(d:Float):Float {
        val u=((abs(d)-.6f)/1.6f).coerceIn(0f,1f)
        return u*u*(3-2*u)
    }
    private fun stackYaw(i:Int,d:Float)=hinge.angle(i)+sign(d)*.55f*bend(d)
    private fun stackY(d:Float)=slotY-small*.105f*bend(d)
    private fun offset(d:Float)=small*hinge.offset(d)
    private fun shrink(d:Float)=hinge.scale(d)*(1f-.085f*bend(d))
    private var cy=1f
    private var sy=0f
    private var cx=1f
    private var sx=0f
    // Rotate a plane at local depth z, then perspective-project its four vertices.
    private fun plane(c:Canvas,z:Float,part:Int,stack:Boolean=false) {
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
            1 -> art.face(c,stack || front,sy*side,sx,sweep)
            else -> art.emblem(c,stack || front,z,sy*side,sx)
        }
        c.restore()
    }
    override fun onDraw(c:Canvas) {
        val now=System.nanoTime()
        val dt=((now-last)*1e-9f).coerceIn(0f,.04f)
        last=now
        val wasClosing=gallery.closing
        val before=index()
        val previousPosition=deck.value
        val previousFace=floor((motion.yaw.value+90f)/180f)
        val moving=gallery.step(dt) or motion.tick(dt) or (gallery.selected<0 && deck.advance(dt,dragging,cards.lastIndex))
        if(before!=index()) repeat(abs(before-index())) {
            flipFeedback((deck.value-previousPosition)/dt.coerceAtLeast(.001f))
        }
        if(gallery.selected>=0 && !gallery.closing && previousFace!=floor((motion.yaw.value+90f)/180f))
            flipFeedback(motion.yaw.speed/180f)
        if(wasClosing && gallery.selected<0) {
            deck.release(0f,cards.lastIndex)
            pending?.let { records(it) }
            pending=null
            Achievements.focus(this,false)
            contentDescription="Milestones. Swipe to browse. Tap the count for locked cards."
        }
        val selected=gallery.selected
        val t=gallery.focus.value
        val fade=(1f-t*1.35f).coerceIn(0f,1f)
        sweep=((now-epoch)%8_000_000_000L)/8_000_000_000f
        removeCallbacks(wake)
        if(moving || dragging || selected>=0) postInvalidateOnAnimation()
        else postDelayed(wake,50)
        hinge.update(deck.value)
        val center=index()
        if(fade>0f) {
            fun label(str:String,y:Float,size:Float,color:Int) {
                caption.textSize=size*dp
                caption.color=color
                caption.alpha=(255*fade).toInt()
                c.drawText(str,width*.5f,y,caption)
            }
            caption.color=0xff232328.toInt()
            caption.alpha=(fade*255).toInt()
            c.drawRoundRect(width*.5f-50*dp,headerY-20*dp,width*.5f+50*dp,headerY+20*dp,24*dp,24*dp,caption)
            label("${all.count { it.count>0 }} / ${all.size}   ⌄",headerY+6*dp,17f,0xffffac10.toInt())
            if(partial) label("PARTIAL HISTORY",headerY+38*dp,12f,Color.GRAY)
            if(all.isEmpty()) {
                label("HISTORY UNAVAILABLE",slotY,20f,Color.WHITE)
                return
            }
            if(cards.isEmpty()) {
                label("YOUR FIRST MILESTONE",slotY,23f,Color.WHITE)
                label("TAP THE COUNT TO EXPLORE",slotY+28*dp,13f,Color.GRAY)
                return
            }
            // Only swap the two lead layers in the clearance around edge-on.
            // Side cards stay opaque so their labels never bleed through.
            val side=if(deck.value>=center) 1 else -1
            for(j in 6 downTo 0) {
                val i=StackGeometry.layer(center,side,j)
                if(i !in cards.indices) continue
                // The selected card owns its depth slot even while spinning.
                // Closer cards slide over it as they reappear on Back.
                if(i==selected) {
                    drawFlight(c,selected,t)
                    continue
                }
                val d=i-deck.value
                val depth=abs(d)
                val alpha=fade*(3.45f-depth).coerceIn(0f,1f)
                if(alpha<=0f) continue
                c.save()
                c.translate(width*.5f+offset(d)+sign(i.toFloat()-selected)*small*.55f*t,stackY(d)+small*.11f*t)
                val scale=small/500*shrink(d)
                c.scale(scale,scale)
                val yaw=stackYaw(i,d)
                cy=cos(yaw); sy=sin(yaw); cx=1f; sx=0f
                art.medal=cards[i]
                if(alpha<1f) c.saveLayerAlpha(-340f,-430f,340f,430f,(alpha*255).toInt())
                if(j<6) shadow(c)
                if(abs(sy)>.15f) {
                    plane(c,-4f,0,true)
                    plane(c,0f,0,true)
                }
                if(abs(cy)>.012f) {
                    plane(c,4.3f,1,true)
                    plane(c,15f,2,true)
                } else {
                    // At exactly 90 degrees the perspective matrix is singular.
                    caption.color=0xffedeaf6.toInt()
                    c.drawRoundRect(-4f,-337f,4f,337f,4f,4f,caption)
                }
                if(alpha<1f) c.restore()
                c.restore()
            }
        }
        if(selected>=0 && fade==0f) drawFlight(c,selected,t)
    }
    private fun drawFlight(c:Canvas,selected:Int,t:Float) {
        c.save()
        art.medal=cards[selected]
        val d=selected-deck.value
        val raw=stackYaw(selected,d)
        val tilt=if(abs(raw)>PI.toFloat()/2) raw-sign(raw)*PI.toFloat() else raw
        val yaw=(motion.yaw.value+gallery.spin.value)*(PI/180).toFloat()+tilt*(1-t)
        val pitch=(motion.pitch.value-13*sin(PI*t).toFloat())*(PI/180).toFloat()
        cy=cos(yaw); sy=sin(yaw); cx=cos(pitch); sx=sin(pitch)
        val size=small*shrink(d)*(1-t)+span*t
        val scale=size/500*(1+.045f*motion.lift.value)
        val x=width*.5f+offset(d)
        c.translate(x+(width*.5f-x)*t+size*motion.x.value,
            stackY(d)+(height*.5f-stackY(d))*t+size*motion.y.value-span*.14f*sin(PI*t).toFloat())
        c.scale(scale,scale)
        shadow(c,140f*t.coerceIn(0f,1f)+25f*motion.lift.value)
        aura.alpha=(t.coerceIn(0f,1f)*(if(art.rainbow) 195+60*abs(sy) else 85f)).toInt()
        aura.colorFilter=if(art.rainbow || sy>.24f) rose else if(sy<-.24f) ice else null
        c.drawCircle(120*sy,-120*sx,520f,aura)
        for(z in -4..4) plane(c,z.toFloat(),0)
        plane(c,4.3f,1)
        for(z in 5..15 step 2) plane(c,z.toFloat(),2)
        c.restore()
    }
}
