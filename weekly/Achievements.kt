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

class WeekSession(val type:Int,minutes:Int,note:String,km:Double,exercises:List<Any>,custom:Boolean,intervals:List<Any>,groups:List<Any>)
class LogDay(val date:java.time.LocalDate,val work:WeekSession,val result:String,actual:Double)
object Achievements {
    @JvmStatic fun raceYear(show:Boolean):Boolean {
        return ShelfFlight.year(show)
    }
    @JvmStatic fun showRaces()=ShelfFlight.races()
    @JvmStatic fun showGallery()=ShelfFlight.gallery()
    @JvmStatic fun raceDeparture(footer:()->Float):()->Float = { footer()-ShelfFlight.offset() }
    private var shelf=java.lang.ref.WeakReference<FoilCard>(null)
    internal fun footerLift(value:Float) {
        shelf.get()?.let {
            it.departure=value
            it.invalidate()
        }
    }
    @JvmStatic fun yearlySummary():Boolean {
        if(achievementSection(-1)!=1) {
            FooterDrag.openSummary()
            return false
        }
        shelf.get()?.takeIf { it.isShown }?.showProgress(true)
        return true
    }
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
        shelf=java.lang.ref.WeakReference(card)
        val (list,partial)=evaluate(view.context,races,days,goals,best,plans,records,breaks)
        card.partial=partial
        if(list!=null) card.records(list)
        card.invalidate()
    }
    private fun evaluate(context:Context,races:List<*>,days:HeatMap,goals:List<RunAim>,best:Int,plans:List<Program>,
                          records:Map<java.time.YearMonth,Map<java.time.LocalDate,List<SessionRef>>>,breaks:List<BreakDays>):Pair<List<Medal>?,Boolean> {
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
            val marks=readAwardRecord(::report) { context.getSharedPreferences("weekly-completion",0).all }
            val completed=plans.mapNotNull { plan ->
                readAwardRecord(::report) {
                    if(marks==null || plan.start.plusDays(plan.length.toLong())>today) null
                    else completion(plan,today,marks,records,breaks) to plan.start.plusDays(plan.length.toLong()-1).year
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
            ProgressArchive.combine(medals(runs,done,races.size,best,completed.map { it.first },TrainingHistory(sessions,runDays,events,breaks,completed.map { it.second })),
                context.getSharedPreferences("earned-cards",0).all)
        }
        return list to partial
    }
    private var host=java.lang.ref.WeakReference<Any>(null)
    @JvmStatic fun rememberScreen(screen:Any,view:View,blocked:Boolean) {
        if(host.get()!==screen) host=java.lang.ref.WeakReference(screen)
        Unlocks.observe(view,blocked)
    }
    internal fun screen()=host.get()
    internal fun visit() {
        val screen=host.get() ?: return
        openAwards(screen)
        val row=sectionsView.get()
        if(row!=null && row.isAttachedToWindow) row.select(1) else ShelfFlight.go(1)
    }
    private var sectionsView=java.lang.ref.WeakReference<Sections>(null)
    @JvmStatic fun current(races:List<*>,days:HeatMap,goals:List<RunAim>,best:Int,plans:List<Program>,
        records:Map<java.time.YearMonth,Map<java.time.LocalDate,List<SessionRef>>>,breaks:List<BreakDays>,context:Context):List<Medal>? {
        val (list,partial)=evaluate(context,races,days,goals,best,plans,records,breaks)
        return if(partial && list?.none { it.count>0 }==true) null else list
    }
    fun progress(context:Context)=backupState(requireNotNull(host.get()),context)

    @JvmStatic fun snapshot(races:List<*>,days:HeatMap,goals:List<RunAim>,best:Int,plans:List<Program>,
                          records:Map<java.time.YearMonth,Map<java.time.LocalDate,List<SessionRef>>>,breaks:List<BreakDays>,journal:List<LogDay>,context:Context):Stores {
        val (cards,partial)=evaluate(context,races,days,goals,best,plans,records,breaks)

        val today=java.time.LocalDate.now()
        val history=history(journal).filter { !it.date.isAfter(today) }.associate {
            it.date.toString() to (if(it.work.type==0) "0:" else "1:")+it.result
        }
        return mapOf("earned-cards" to ProgressArchive.encode(requireNotNull(cards)),"streak-days" to history,
            "snapshot-status" to mapOf("partial" to partial))
    }

    // Use restored evidence only for streak calculations, never create Samsung workouts.
    internal var streaks:android.content.SharedPreferences?=null
    @JvmStatic fun history(live:List<LogDay>):List<LogDay> {
        val stored=streaks?.all ?: return live
        if(stored.isEmpty()) return live
        val days=live.associateBy { it.date }.toMutableMap()
        for((key,value) in stored) {
            val date=java.time.LocalDate.parse(key)
            val result=(value as String).substring(2)
            val current=days[date]
            if(current?.result in listOf("Done","Bonus")) continue
            if(current!=null && result !in listOf("Done","Bonus","Protected") && current.work.type!=0) continue
            if(result=="Pending" && date<java.time.LocalDate.now()) {
                if(current!=null) continue
            }
            val work=WeekSession(if(value[0]=='1') 1 else 0,0,"",0.0,emptyList(),false,emptyList(),emptyList())
            days[date]=LogDay(date,work,if(result=="Pending" && date<java.time.LocalDate.now()) "Missed" else result,0.0)
        }
        return days.values.sortedBy { it.date }
    }
    @JvmStatic fun card():(Context)->View = { FoilCard(it) }
    @JvmStatic fun sections():(Context)->View = { ctx -> Sections(ctx).also { sectionsView=java.lang.ref.WeakReference(it) } }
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
    fun select(index:Int,speed:Float=0f) {
        if(index!=tactile) {
            sectionTick(this)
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
                        sectionTick(this)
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
    var departure=0f
    private val paper=PaperFeedback(this)
    private val motor by lazy { context.getSystemService(android.os.Vibrator::class.java) }
    private val cardTick by lazy { android.os.VibrationEffect.createOneShot(14L,105) }
    private val touchAudio by lazy {
        android.media.AudioAttributes.Builder()
            .setUsage(android.media.AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
            .setContentType(android.media.AudioAttributes.CONTENT_TYPE_SONIFICATION).build()
    }
    private fun flipFeedback(speed:Float) {
        if(isHapticFeedbackEnabled && android.provider.Settings.System.getInt(context.contentResolver,
                android.provider.Settings.System.HAPTIC_FEEDBACK_ENABLED,1)!=0) {
            val pulse=runCatching {
                motor?.takeIf { it.hasVibrator() }?.vibrate(cardTick,touchAudio)
            }.getOrNull()
            if(pulse==null) performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
        }
        if(!groove) paper.flip(speed)
    }
    override fun onAttachedToWindow() {
        super.onAttachedToWindow()
        ShelfFlight.bind(this)
        if(!groove) paper.attach()
        if(!arcane) cache=CardCache(this)
        cards.take(5).forEach { cache?.get(it) }
    }
    private val themes=context.getSharedPreferences("card-theme",0)
    private var arcane=themes.getBoolean("arcane",true)
    private val poster by lazy { Arcane(context) }
    // Reuse three soft fields. Their centres and intensities move on one
    // continuous 36-second cycle driven by the existing card frame clock.
    private val ambient=intArrayOf(0xff9670ec.toInt(),0xff42bec7.toInt(),0xffef858d.toInt()).map { tint ->
        Paint().apply { shader=RadialGradient(0f,0f,1f,tint,tint and 0xffffff,Shader.TileMode.CLAMP) }
    }
    private fun drawAmbient(c:Canvas,now:Long,fade:Float) {
        val spread=ShelfFlight.flight.glow.value.coerceIn(0f,1f)
        if(spread<=0f) return
        c.save()
        c.scale(spread,spread,width*.5f,slotY)
        val phase=((now-epoch)%36_000_000_000L)/36_000_000_000.0*(2*PI)
        for(i in ambient.indices) {
            val angle=phase+i*2*PI/3
            val field=ambient[i]
            field.alpha=((37+13*cos(angle))*fade*1.8*spread).roundToInt()
            c.save()
            val y=slotY+small*(.23f+.39f*sin(angle).toFloat())
            c.translate(width*(.5f+.23f*cos(angle).toFloat()),y)
            c.scale(width*.67f,minOf(small*1.18f,height-y,y))
            c.drawCircle(0f,0f,1f,field)
            c.restore()
        }
        c.restore()
    }
    private val stage=Paint().apply {
        shader=RadialGradient(0f,0f,1f,0xff7574b3.toInt(),0,Shader.TileMode.CLAMP)
    }
    override fun onWindowFocusChanged(hasWindowFocus:Boolean) {
        super.onWindowFocusChanged(hasWindowFocus)
        if(!hasWindowFocus) return
        val mode=themes.getBoolean("groove",false)
        if(mode!=groove) {
            deck.stop(index().toFloat())
            deck.groove=mode
            if(mode) paper.detach() else paper.attach()
            invalidate()
        }
        val next=themes.getBoolean("arcane",true)
        if(next==arcane) return
        arcane=next
        cache?.close()
        cache=if(next) null else CardCache(this)
        invalidate()
    }
    private var cache:CardCache?=null
    private var grid=listOf<Medal>()
    private val spread=FoilMotion.Spring()
    private val inBinder get()=spread.target==1f || spread.value!=0f || spread.speed!=0f
    private var layoutGrid=BinderLayout(1f,1f,0f,0)
    private var scroll=0f
    private val fling=OverScroller(context)
    private var held=false
    private val slop=ViewConfiguration.get(context).scaledTouchSlop
    private val emptySlot=Paint(Paint.ANTI_ALIAS_FLAG).apply { color=0xff18181d.toInt() }
    private val seam=Paint(Paint.ANTI_ALIAS_FLAG).apply {
        color=0xff404046.toInt()
        style=Paint.Style.STROKE
        strokeWidth=dp
        pathEffect=DashPathEffect(floatArrayOf(5*dp,5*dp),0f)
    }
    private val curtain=Paint().apply {
        shader=LinearGradient(0f,0f,26*dp,0f,Color.BLACK,Color.TRANSPARENT,Shader.TileMode.CLAMP)
    }
    private val random=java.util.Random()
    private var flipSlot=-1
    private var flipTime=0L
    private var nextFlip=0L
    private val longPress=Runnable {
        if(dragging || gallery.selected>=0 || pressedCard<0 || grid.isEmpty()) return@Runnable
        held=true
        tracker?.recycle()
        tracker=null
        switchBinder(!inBinder)
    }
    private fun resizeGrid() {
        if(width<=0 || height<=0) return
        layoutGrid=BinderLayout(width.toFloat(),height.toFloat(),headerY+(if(partial) 43 else 25)*dp,grid.size)
        scroll=scroll.coerceIn(0f,layoutGrid.limit)
    }
    override fun onSizeChanged(w:Int,h:Int,ow:Int,oh:Int) {
        super.onSizeChanged(w,h,ow,oh)
        resizeGrid()
    }
    private fun switchBinder(open:Boolean) {
        performHapticFeedback(HapticFeedbackConstants.LONG_PRESS)
        fling.forceFinished(true)
        if(open) {
            resizeGrid()
            val item=cards.getOrNull(index())
            val dest=grid.indexOf(item)
            scroll=layoutGrid.center(if(dest>=0) dest else grid.size/2)
            Achievements.focus(this,true)
            nextFlip=System.nanoTime()+3_000_000_000L
        }
        flipSlot=-1
        spread.target=if(open) 1f else 0f
        last=0L
        postInvalidateOnAnimation()
    }
    private fun drawBinder(c:Canvas,now:Long,fade:Float) {
        val b=layoutGrid
        val amount=spread.value.coerceIn(0f,1f)
        val settled=spread.value==1f && spread.target==1f
        val first=(((scroll-b.inset)/b.row).toInt()-1).coerceAtLeast(0)*3
        val end=min(grid.size,first+3*(ceil((height-b.top)/b.row).toInt()+3))
        if(settled && gallery.selected<0 && fling.isFinished && !dragging && now>=nextFlip && end>first) {
            val candidates=(first until end).filter { grid[it].count>0 &&
                b.y(it,scroll) in (b.top+b.row*.5f)..(height-b.row*.5f) }
            flipSlot=if(candidates.isEmpty()) -1 else candidates[random.nextInt(candidates.size)]
            flipTime=now
            nextFlip=now+3_300_000_000L+random.nextInt(3500)*1_000_000L
        }
        c.save()
        c.clipRect(0f,b.top,width.toFloat(),height.toFloat())
        val center=index()
        val side=if(deck.value>=center) 1 else -1
        // Draw non-stack cells first, then the original seven layers in depth order.
        for(i in first until end) {
            val item=grid[i]
            if(i==gallery.selected && item.count>0) continue
            val j=if(item.count>0) cards.indexOf(item) else -1
            if(j>=0 && abs(j-center)<=3) continue
            drawCell(c,now,i,j,fade)
        }
        for(rank in 6 downTo 0) {
            val j=if(groove) center+3-rank else StackGeometry.layer(center,side,rank)
            if(j !in cards.indices) continue
            val i=grid.indexOf(cards[j])
            if(i>=0 && i==gallery.selected) continue
            if(settled && i !in first until end) continue
            drawCell(c,now,i,j,fade)
        }
        c.restore()
        curtain.alpha=(amount*255).toInt()
        c.save()
        c.translate(0f,b.top)
        c.rotate(90f)
        c.drawRect(0f,-width.toFloat(),26*dp,0f,curtain)
        c.restore()
        c.save()
        c.translate(0f,height.toFloat())
        c.rotate(-90f)
        c.drawRect(0f,0f,26*dp,width.toFloat(),curtain)
        c.restore()
    }
    private fun drawCell(c:Canvas,now:Long,i:Int,j:Int,fade:Float) {
        val b=layoutGrid
        val m=if(i<0) cards[j] else grid[i]
        val p=b.progress(max(i,0),spread.value)
        val u=p.coerceIn(0f,1f)
        val x=if(i<0) width*.5f else b.x(i)
        val y=if(i<0) -b.row else b.y(i,scroll)
        if(m.count==0) {
            emptySlot.alpha=(255*fade*u).toInt()
            seam.alpha=emptySlot.alpha
            val w=b.size*.5f*u
            val h=w*1.36f
            c.drawRoundRect(x-w,y-h,x+w,y+h,w*.2f,w*.2f,emptySlot)
            c.drawRoundRect(x-w,y-h,x+w,y+h,w*.2f,w*.2f,seam)
            return
        }
        val d=deck.distance(j)
        val source=if(!groove && arcane) ArcaneDeck.opacity(d) else (3.45f-abs(d)).coerceIn(0f,1f)
        val alpha=fade*(if(i<0) source*(1-u) else source+(1-source)*u)
        if(alpha<=0f) return
        val arc=sin(PI*p).toFloat()
        val start=width*.5f+offset(d)
        val px=start+(x-start)*p
        val py=stackY(d)+(y-stackY(d))*p-arc*small*.26f
        val size=small*shrink(d)*(1-p)+b.size*p
        if(py+size<b.top || py-size>height) return
        val angle=if(i==flipSlot) ((now-flipTime)*1e-9f/1.15f).coerceIn(0f,1f) else 0f
        val yaw=stackYaw(j,d)*(1-p)+6.283185f*angle*angle*(3-2*angle)
        cy=cos(yaw); sy=sin(yaw); cx=1f; sx=0f
        c.save()
        c.translate(px,py)
        c.rotate(deck.rotation(j,d)*(1-u)+arc*12f*sin(i*2.1f+7f*p)+u*.85f*sin(sweep*12.56637f+i))
        c.scale(size/500,size/500*(if(arcane) 1.11f else 1f))
        art.medal=m
        if(angle>0f && cy<0f) {
            plane(c,4.3f,1)
            plane(c,15f,2)
            if(arcane) plane(c,22f,4)
        } else preview(c,alpha)
        c.restore()
    }
    private fun preview(c:Canvas,alpha:Float) {
        if(arcane) {
            if(alpha<1f) c.saveLayerAlpha(-360f,-435f,360f,435f,(255*alpha).toInt().coerceIn(0,255))
            plane(c,4.3f,1,true)
            plane(c,14f,2,true)
            plane(c,22f,4,true)
            if(alpha<1f) c.restore()
            return
        }
        val image=cache?.get(art.medal)
        if(image!=null) {
            cached=image
            previewAlpha=alpha
            plane(c,4.3f,3,true)
            cached=null
        } else {
            if(alpha<1f) c.saveLayerAlpha(-340f,-430f,340f,430f,(alpha*255).toInt())
            plane(c,4.3f,5,true)
            if(alpha<1f) c.restore()
        }
    }
    private var cached:Bitmap?=null
    private var previewAlpha=1f
    private val gleam=Paint(Paint.ANTI_ALIAS_FLAG).apply {
        shader=LinearGradient(-90f,0f,90f,0f,intArrayOf(0x00ffffff,0xafffffff.toInt(),0x00ffffff),null,Shader.TileMode.CLAMP)
    }
    private val lightMatrix=Matrix()
    private val deck=DeckMotion(themes.getBoolean("groove",false))
    private val groove get()=deck.groove
    private fun pickGroove(x:Float,y:Float):Int {
        for(i in min(index()+3,cards.lastIndex) downTo max(index()-3,0)) {
            val d=deck.distance(i)
            val a=deck.rotation(i,d)*.017453293f
            val dx=x-width*.5f-offset(d)
            val dy=y-stackY(d)
            if(abs(dx*cos(a)+dy*sin(a))<=small*.5f &&
                abs(dy*cos(a)-dx*sin(a))<=small*(if(arcane) .76f else .68f)) return i
        }
        return -1
    }
    var partial=false
    private var all=listOf<Medal>()
    private var cards=listOf<Medal>()
    private var prizeTotal=0
    private var inserting:Medal?=null
    private var insertionTime=0f
    private var destination=-1
    private var launchIndex=0
    private var landing=1f
    private fun advanceInsertion(dt:Float) {
        val incoming=Unlocks.arrival
        if(incoming==null) {
            if(inserting!=null) {
                inserting=null
                destination=-1
                landing=1f
                deck.release(0f,cards.lastIndex)
            }
            return
        }
        if(all.isEmpty() || inBinder || gallery.selected>=0) return
        if(inserting!==incoming) {
            val deckCards=galleryCards(all).toMutableList()
            if(incoming.serial==0) deckCards.add(deckCards.size/2,incoming)
            destination=deckCards.indexOfFirst { if(incoming.serial==0) it===incoming else it.serial==incoming.serial }
            if(destination<0) return
            cards=deckCards
            inserting=incoming
            insertionTime=0f
            landing=0f
            launchIndex=AwardFlight.start(destination,cards.lastIndex)
            deck.stop(launchIndex.toFloat())
            dragging=false
        }
        if(!ShelfFlight.flight.settled || !hasWindowFocus()) return
        insertionTime+=dt
        val spin=AwardFlight.spin(insertionTime)
        deck.stop(launchIndex+(destination-launchIndex)*spin)
        landing=AwardFlight.insert(insertionTime-1.12f)
        if(insertionTime>2.1f) {
            deck.stop(destination.toFloat())
            performHapticFeedback(if(android.os.Build.VERSION.SDK_INT>=30) HapticFeedbackConstants.CONFIRM else HapticFeedbackConstants.VIRTUAL_KEY)
            landing=1f
            inserting=null
            destination=-1
            Unlocks.landed()
        }
    }
    private var pending:List<Medal>?=null
    private val headerY get()=34f*dp
    private val small get()=if(groove) min(width*.3315f,height*.468f) else if(arcane) min(width*.30f,height*.38f) else min(width*.55f,height*.42f)
    private val slotY get()=StackGeometry.center(height.toFloat(),dp)
    private val step get()=max(1f,small*(if(groove) .905f else if(arcane) 1.125f else .76f))
    private var pressedCard=-1
    private var anchor=0f
    private var dragging=false
    private fun limit(x:Float)=x.coerceIn(0f,cards.lastIndex.coerceAtLeast(0).toFloat())
    private fun index()=limit(deck.value).roundToInt()
    fun records(list:List<Medal>) {
        if(gallery.selected>=0 || inserting!=null) { pending=list; return }
        if(list==all) return
        val key=cards.getOrNull(index())?.let { it.family to it.title }
        all=list
        grid=list.map { if(it.count==0) it.locked() else it }
        resizeGrid()
        cards=galleryCards(list)
        val initial=if((groove || arcane) && key==null && cards.size>=3) 1 else cards.indexOfFirst { (it.family to it.title)==key }
        deck.stop(limit(initial.toFloat()))
        invalidate()
    }
    fun closeCard() {
        if(gallery.selected<0 && inBinder) { switchBinder(false); return }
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
        flipSlot=-1
        contentDescription=(if(inBinder) grid[i] else cards[i]).legacyTitle+". Tap to flip."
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
    private val metalGlow=listOf(0xffe67850.toInt(),0xffa5b9ea.toInt(),0xffffc053.toInt()).map {
        PorterDuffColorFilter(it,PorterDuff.Mode.SRC_IN)
    }
    private val rose=LightingColorFilter(0xffffccff.toInt(),0x00660000)
    private val ice=LightingColorFilter(0xffccffff.toInt(),0x00005400)
    private val aura=Paint().apply {
        shader=RadialGradient(0f,0f,520f,intArrayOf(0x994eaaff.toInt(),0x62463598,0x004c33a8),null,Shader.TileMode.CLAMP)
    }
    init {
        isClickable=true
        contentDescription="Milestones. Swipe to browse. Tap the count for locked cards."
    }
    fun showProgress(yearly:Boolean) {
        milestoneWindow(this,headerY,all,partial,yearly)
    }
    override fun performClick():Boolean {
        super.performClick()
        if(gallery.selected<0) {
            if(pressedCard==-2 || cards.isEmpty()) showProgress(false)
            else if(inBinder) { if(pressedCard in grid.indices) openCard(pressedCard) }
            else openCard(pressedCard.takeIf { it in cards.indices }?:index())
        }
        else if(!gallery.closing) motion.flip()
        postInvalidateOnAnimation()
        return true
    }
    override fun onTouchEvent(e:MotionEvent):Boolean {
        if(e.actionMasked==MotionEvent.ACTION_DOWN) held=false
        if(held) return true
        if(inserting!=null || !ShelfFlight.flight.settled || gallery.closing || (inBinder && spread.value!=1f)) return true
        if(gallery.selected<0) {
            when(e.actionMasked) {
                MotionEvent.ACTION_DOWN -> {
                    last=0L
                    fling.forceFinished(true)
                    pressedCard=when {
                        abs(e.y-headerY)<26*dp && abs(e.x-width*.5f)<75*dp -> -2
                        inBinder -> layoutGrid.hit(e.x,e.y,scroll)
                        cards.isEmpty() -> return false
                        groove -> pickGroove(e.x,e.y).takeIf { it>=0 } ?: return false
                        arcane -> ArcaneDeck.pick((e.x-width*.5f)/small,(e.y-slotY)/small,index(),cards.lastIndex)
                            .takeIf { it>=0 } ?: return false
                        abs(e.y-slotY)>small*.71f -> return false
                        e.x<width*.5f-small*.50f -> (index()-1).coerceAtLeast(0)
                        e.x>width*.5f+small*.50f -> (index()+1).coerceAtMost(cards.lastIndex)
                        else -> index()
                    }
                    parent.requestDisallowInterceptTouchEvent(true)
                    startX=e.x
                    startY=e.y
                    deck.grab()
                    anchor=if(inBinder) scroll else deck.value
                    if(pressedCard>=0) postDelayed(longPress,ViewConfiguration.getLongPressTimeout().toLong())
                    tracker=VelocityTracker.obtain().also { it.addMovement(e) }
                }
                MotionEvent.ACTION_MOVE -> {
                    tracker?.addMovement(e)
                    if(hypot(e.x-startX,e.y-startY)>slop) removeCallbacks(longPress)
                    if(inBinder && abs(e.y-startY)>slop) dragging=true
                    if(inBinder && dragging) {
                        scroll=(anchor+startY-e.y).coerceIn(0f,layoutGrid.limit)
                        postInvalidateOnAnimation()
                    } else if(!inBinder && pressedCard>=0 && (dragging || abs(e.x-startX)>slop)) {
                        dragging=true
                        val raw=anchor+(startX-e.x)/step
                        deck.drag(limit(raw)+.19f*tanh(raw-limit(raw)))
                        postInvalidateOnAnimation()
                    }
                }
                MotionEvent.ACTION_UP,MotionEvent.ACTION_CANCEL -> {
                    tracker?.addMovement(e)
                    tracker?.computeCurrentVelocity(1000)
                    removeCallbacks(longPress)
                    val vy=-(tracker?.yVelocity?:0f)
                    val v=(-(tracker?.xVelocity?:0f)/step)
                    tracker?.recycle()
                    tracker=null
                    if(e.actionMasked==MotionEvent.ACTION_UP && !dragging &&
                        hypot(e.x-startX,e.y-startY)<ViewConfiguration.get(context).scaledTouchSlop) performClick()
                    else if(inBinder) {
                        if(dragging && e.actionMasked==MotionEvent.ACTION_UP)
                            fling.fling(0,scroll.roundToInt(),0,vy.toInt(),0,0,0,layoutGrid.limit.toInt())
                    } else {
                        deck.release(if(e.actionMasked==MotionEvent.ACTION_UP) v else 0f,cards.lastIndex)
                    }
                    dragging=false
                    postInvalidateOnAnimation()
                }
            }
            return true
        }
        val w=span.coerceAtLeast(1f)
        if(e.actionMasked==MotionEvent.ACTION_DOWN && (abs(e.x-width/2)>w*.6f || abs(e.y-height/2)>w*.76f)) {
            closeCard()
            return true
        }
        return expandedTouch(this,e,w)
    }
    fun expandedTouch(host:View,e:MotionEvent,w:Float):Boolean {
        when(e.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                host.parent?.requestDisallowInterceptTouchEvent(true)
                startX=e.x
                startY=e.y
                tracker=VelocityTracker.obtain()
                host.performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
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
                if(!cancel && hypot(dx,dy)<ViewConfiguration.get(context).scaledTouchSlop) host.performClick()
            }
        }
        tracker?.addMovement(e)
        host.postInvalidateOnAnimation()
        return true
    }
    override fun onDetachedFromWindow() {
        removeCallbacks(wake)
        paper.detach()
        deckFrame.discardDisplayList()
        removeCallbacks(longPress)
        cache?.close()
        cache=null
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
    private fun stackYaw(i:Int,d:Float)=if(groove) 0f else if(arcane) ArcaneDeck.yaw(d) else hinge.angle(i)+sign(d)*.55f*bend(d)
    private fun stackY(d:Float)=if(groove) slotY+small*3.7f*(1-cos(d*.2443461f)) else if(arcane) slotY+small*.075f*abs(d) else slotY-small*.105f*bend(d)
    private fun offset(d:Float)=small*(if(groove) 3.7f*sin(d*.2443461f) else if(arcane) ArcaneDeck.offset(d) else hinge.offset(d))
    private fun shrink(d:Float)=if(groove) 1f else if(arcane) ArcaneDeck.scale(d) else hinge.scale(d)*(1f-.085f*bend(d))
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
        when {
            art.medal.count==0 -> if(part==1) drawLocked(c,caption,art.medal)
            arcane -> poster.draw(c,art.medal,if(prizeTotal>0) prizeTotal else all.size,part,stack || front,sy*side,sx,sweep)
            part==3 -> {
                cache?.draw(c,cached!!,previewAlpha)
                if(art.standard) art.previewLight(c,sy*side,sweep,previewAlpha)
                else {
                    lightMatrix.setRotate(-23f)
                    lightMatrix.postTranslate(sy*310+100*sin(sweep*6.283f),0f)
                    gleam.shader.setLocalMatrix(lightMatrix)
                    gleam.alpha=(previewAlpha*(if(art.rainbow) 132 else 55)).toInt()
                    c.drawRoundRect(-250f,-340f,250f,340f,53f,53f,gleam)
                }
            }
            part==5 -> {
                // Cache miss. Flatten the emblem into the face on one plane too.
                art.face(c,true,0f,0f,.18f,bake=true)
                art.emblem(c,true,15f,0f,0f)
            }
            part==0 -> art.edge(c,z)
            part==1 -> art.face(c,stack || front,sy*side,sx,sweep)
            else -> art.emblem(c,stack || front,z,sy*side,sx)
        }
        c.restore()
    }
    override fun onDraw(c:Canvas) {
        val entry=ShelfFlight.flight
        val now=System.nanoTime()
        val frame=drawingTime
        val dt=if(last==0L) 1f/120 else ((frame-last)*.001f).coerceIn(0f,.04f)
        last=frame
        val hadBinder=inBinder
        val spreading=spread.advance(dt*.64f,false)
        if(hadBinder && !inBinder) {
            Achievements.focus(this,false)
            deck.release(0f,cards.lastIndex)
        }
        val scrolling=inBinder && fling.computeScrollOffset()
        if(scrolling) scroll=fling.currY.toFloat().coerceIn(0f,layoutGrid.limit)
        val wasClosing=gallery.closing
        val before=index()
        val previousPosition=deck.value
        val previousFace=floor((motion.yaw.value+90f)/180f)
        advanceInsertion(dt)
        if(inserting==null && gallery.selected<0 && pending!=null) {
            pending?.let { records(it) }
            pending=null
        }
        val moving=gallery.step(dt) or motion.tick(dt) or (!inBinder && gallery.selected<0 && deck.advance(dt,dragging,cards.lastIndex))
        if(before!=index()) {
            val direction=if(index()>before) 1 else -1
            for(ahead in 4..6) cards.getOrNull(index()+direction*ahead)?.let { cache?.get(it) }
        }
        if(before!=index()) repeat(abs(before-index())) {
            flipFeedback((deck.value-previousPosition)/dt.coerceAtLeast(.001f))
        }
        if(gallery.selected>=0 && !gallery.closing && previousFace!=floor((motion.yaw.value+90f)/180f))
            flipFeedback(motion.yaw.speed/180f)
        if(wasClosing && gallery.selected<0) {
            if(!inBinder) deck.release(0f,cards.lastIndex)
            pending?.let { records(it) }
            pending=null
            if(!inBinder) Achievements.focus(this,false)
            contentDescription="Milestones. Swipe to browse. Tap the count for locked cards."
        }
        val selected=gallery.selected
        val t=gallery.focus.value
        val fade=(1f-t*1.35f).coerceIn(0f,1f)*(1f-departure)
        sweep=((now-epoch)%8_000_000_000L)/8_000_000_000f
        removeCallbacks(wake)
        if(inserting!=null || moving || dragging || selected>=0 || scrolling || spreading || (inBinder && flipSlot>=0 && now-flipTime<1_200_000_000L)) postInvalidateOnAnimation()
        else postDelayed(wake,50)
        hinge.update(deck.value)
        val center=index()
        if(!arcane && cards.isNotEmpty()) {
            val expanded=if(inBinder) grid.getOrNull(selected) else cards.getOrNull(selected)
            val keep=expanded!=null && expanded.count>0 && expanded.level<3
            val intensity=when {
                inBinder -> if(keep) 1f-fade else 0f
                keep -> 1f
                else -> fade
            }
            if(intensity>0f) drawAmbient(c,now,intensity)
        }
        if(fade>0f) {
            fun label(str:String,y:Float,size:Float,color:Int) {
                caption.textSize=size*dp
                caption.color=color
                caption.alpha=(255*fade).toInt()
                c.drawText(str,width*.5f,y,caption)
            }
            val pop=entry.pill.value.coerceAtLeast(0f)*(1f-departure)
            c.save()
            c.scale(pop,pop,width*.5f,headerY)
            caption.color=0xff232328.toInt()
            caption.alpha=(fade*255).toInt()
            c.drawRoundRect(width*.5f-50*dp,headerY-20*dp,width*.5f+50*dp,headerY+20*dp,24*dp,24*dp,caption)
            label("${all.count { it.count>0 }} / ${all.size}",headerY+6*dp,17f,0xffffac10.toInt())
            if(partial) label("PARTIAL HISTORY",headerY+38*dp,12f,Color.GRAY)
            c.restore()
            if(all.isEmpty()) {
                label("HISTORY UNAVAILABLE",slotY,20f,Color.WHITE)
                return
            }
            if(cards.isEmpty()) {
                label("YOUR FIRST MILESTONE",slotY,23f,Color.WHITE)
                label("TAP THE COUNT TO EXPLORE",slotY+28*dp,13f,Color.GRAY)
                return
            }
            if(inBinder) {
                drawBinder(c,now,fade)
                if(selected>=0) drawFlight(c,selected,t)
                return
            }
            if(arcane) {
                c.save()
                c.translate(width*.5f,slotY)
                val growth=entry.glow.value.coerceIn(0f,1f)
                c.scale(width*.87f*growth,minOf(small*1.43f,slotY,height-slotY)*growth)
                stage.alpha=(255*fade*growth).toInt()
                c.drawCircle(0f,0f,1f,stage)
                c.restore()
            }
            if(c.isHardwareAccelerated && fade>0f && small>0f) {
                // Record once so both passes share the same pose, depth order and foil highlights.
                deckFrame.setPosition(0,0,width,height)
                val frameCanvas=deckFrame.beginRecording()
                try {
                    drawDeck(frameCanvas,center,selected,t,fade,landing,destination)
                } finally {
                    deckFrame.endRecording()
                }
                reflect(c,fade)
                c.drawRenderNode(deckFrame)
            } else drawDeck(c,center,selected,t,fade,landing,destination)
        }
        if(selected>=0 && fade==0f) drawFlight(c,selected,t)
    }
    private val deckFrame=RenderNode("Milestone carousel")
    private val glassMask=Paint(Paint.DITHER_FLAG).apply {
        blendMode=BlendMode.DST_IN
        shader=LinearGradient(0f,0f,0f,1f,intArrayOf(Color.BLACK,0x77000000,0x20000000,0),
            floatArrayOf(0f,.32f,.68f,1f),Shader.TileMode.CLAMP)
    }
    private fun reflect(c:Canvas,fade:Float) {
        val floor=slotY+small*(if(arcane) .85f else .70f)
        val depth=min(small*.36f,height-floor)
        if(depth<=1f) return
        val restore=c.save()
        c.clipRect(0f,floor,width.toFloat(),floor+depth)
        c.saveLayerAlpha(0f,floor,width.toFloat(),floor+depth,(66*fade).roundToInt())
        c.save()
        c.scale(1f,-.84f,0f,floor)
        c.drawRenderNode(deckFrame)
        c.restore()
        c.translate(0f,floor)
        c.scale(width.toFloat(),depth)
        c.drawRect(0f,0f,1f,1f,glassMask)
        c.restoreToCount(restore)
    }
    private fun drawDeck(c:Canvas,center:Int,selected:Int,t:Float,fade:Float,landing:Float,destination:Int) {
        val entry=ShelfFlight.flight
        // Only swap the two lead layers in the clearance around edge-on.
        // Side cards stay opaque so their labels never bleed through.
        val side=if(deck.value>=center) 1 else -1
        for(j in 6 downTo 0) {
            val i=if(groove) center+3-j else StackGeometry.layer(center,side,j)
            if(i !in cards.indices) continue
            // The selected card owns its depth slot even while spinning.
            // Closer cards slide over it as they reappear on Back.
            if(i==selected) {
                drawFlight(c,selected,t)
                continue
            }
            val d=deck.distance(i)
            if(i==destination && landing<=0f) continue
            val path=entry.cards[j].value
            if(path<=0f) continue
            val depth=abs(d)
            val alpha=fade*(if(!groove && arcane) ArcaneDeck.opacity(d) else (3.45f-depth).coerceIn(0f,1f))
            if(alpha<=0f) continue
            c.save()
            if(i==destination) {
                c.translate(-width*1.12f*(1-landing),-small*.13f*sin(PI*landing).toFloat())
            }
            val travel=1f-path
            val arc=if(path==1f) 0f else sin(PI*path).toFloat()
            val lane=sign(d)
            if(departure>0f) {
                val drift=departure*(1f+.07f*j)
                c.translate(width*.52f*lane*drift,-height*(.74f-.15f*depth)*drift)
                c.rotate(lane*18f*drift)
            }
            c.translate(width*1.38f*travel,small*(.12f*travel+(.13f*lane-.13f-.02f*j)*arc))
            c.translate(width*.5f+offset(d)+sign(i.toFloat()-selected)*small*.55f*t,stackY(d)+small*.11f*t)
            c.rotate(deck.rotation(i,d)+(-11f+lane*6f)*arc+if(i==destination) (landing-1)*14f else 0f)
            art.medal=cards[i]
            val scale=small/500*shrink(d)
            c.scale(scale,scale*(if(arcane && art.medal.count!=0) 1.11f else 1f))
            val yaw=stackYaw(i,d)+.36f*arc+if(i==destination) (1-landing)*1.14f else 0f
            cy=cos(yaw); sy=sin(yaw); cx=1f; sx=0f
            if(j<6 && alpha>.1f) shadow(c)
            if(abs(sy)>.15f) {
                plane(c,-4f,0,true)
                plane(c,0f,0,true)
            }
            if(abs(cy)>.012f) {
                preview(c,alpha)
            } else {
                // At exactly 90 degrees the perspective matrix is singular.
                caption.color=0xffedeaf6.toInt()
                c.drawRoundRect(-4f,-337f,4f,337f,4f,4f,caption)
            }
            c.restore()
        }
    }
    private fun drawFlight(c:Canvas,selected:Int,t:Float) {
        c.save()
        art.medal=if(inBinder) grid[selected] else cards[selected]
        val d=deck.distance(selected)
        val raw=if(inBinder) 0f else stackYaw(selected,d)
        val tilt=if(abs(raw)>PI.toFloat()/2) raw-sign(raw)*PI.toFloat() else raw
        val yaw=(motion.yaw.value+gallery.spin.value)*(PI/180).toFloat()+tilt*(1-t)
        val pitch=(motion.pitch.value-13*sin(PI*t).toFloat())*(PI/180).toFloat()
        cy=cos(yaw); sy=sin(yaw); cx=cos(pitch); sx=sin(pitch)
        val size=(if(inBinder) layoutGrid.size else small*shrink(d))*(1-t)+span*t
        val scale=size/500*(1+.045f*motion.lift.value)
        val x=if(inBinder) layoutGrid.x(selected) else width*.5f+offset(d)
        val y=if(inBinder) layoutGrid.y(selected,scroll) else stackY(d)
        c.translate(x+(width*.5f-x)*t+size*motion.x.value,
            y+(height*.5f-y)*t+size*motion.y.value-span*.14f*sin(PI*t).toFloat())
        if(!inBinder) c.rotate(deck.rotation(selected,d)*(1-t))
        c.scale(scale,scale*(if(arcane && art.medal.count!=0) 1.11f else 1f))
        if(inBinder && art.medal.count==0) {
            val opacity=(t/.48f).coerceIn(0f,1f)
            if(opacity>0f) {
                c.saveLayerAlpha(-540f,-650f,540f,650f,(255*opacity).roundToInt())
                shadow(c,140f*t)
                raised(c,t)
                c.restore()
            }
            c.restore()
            return
        }
        shadow(c,140f*t.coerceIn(0f,1f)+25f*motion.lift.value)
        // Back changes the artwork immediately. Only the card transform
        // continues to move, using the same flat face as its destination.
        if(gallery.closing && !arcane && !inBinder) {
            if(abs(cy)>.012f) preview(c,1f) else plane(c,0f,0,true)
            c.restore()
            return
        }
        raised(c,t)
        c.restore()
    }
    fun flipPrize()=motion.flip()
    fun releasePrize() {
        tracker?.recycle()
        tracker=null
    }
    fun prize(c:Canvas,medal:Medal,total:Int,size:Float,entry:Float,time:Float,dt:Float,host:View,feedback:PaperFeedback):Boolean {
        prizeTotal=total
        art.medal=medal
        val previousFace=floor((motion.yaw.value+90f)/180f)
        val moving=motion.tick(dt)
        if(previousFace!=floor((motion.yaw.value+90f)/180f)) {
            host.performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
            feedback.flip(motion.yaw.speed/180f)
        }
        val yaw=entry+motion.yaw.value*(PI/180).toFloat()
        cy=cos(yaw); sy=sin(yaw)
        val pitch=.12f*sin(entry)+motion.pitch.value*(PI/180).toFloat()
        cx=cos(pitch); sx=sin(pitch)
        sweep=(time*.16f)%1f
        c.save()
        c.translate(size*motion.x.value,size*motion.y.value)
        val scale=size/500*(1+.045f*motion.lift.value)
        c.scale(scale,scale*(if(arcane) 1.11f else 1f))
        shadow(c,140f+25f*motion.lift.value)
        if(abs(cy)>.01f) raised(c,1f) else plane(c,0f,0)
        c.restore()
        return moving || motion.held
    }
    private fun raised(c:Canvas,t:Float) {
        aura.alpha=(t.coerceIn(0f,1f)*(if(art.rainbow) 195+60*abs(sy) else 85f)).toInt()
        aura.colorFilter=if(!arcane && art.standard) metalGlow[art.medal.level] else if(art.rainbow || sy>.24f) rose else if(sy<-.24f) ice else null
        if(art.medal.count>0) c.drawCircle(120*sy,-120*sx,520f,aura)
        for(z in -4..4) plane(c,z.toFloat(),0)
        plane(c,4.3f,1)
        if(arcane && art.medal.count>0) {
            plane(c,19f,2)
            plane(c,31f,4)
        } else for(z in 5..15 step 2) plane(c,z.toFloat(),2)
    }
}
