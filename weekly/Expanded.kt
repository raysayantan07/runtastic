package explorer
import android.content.Context
import android.graphics.*
import android.view.*
import android.widget.*

class Matched(val items:List<Any>,val modifier:Any):AbstractList<Any>() {
    override val size get()=items.size
    override fun get(index:Int)=items[index]
}

object Expanded {
    private val slots=linkedMapOf<java.time.LocalDate,RectF>()
    private fun rect(coords:Any):RectF {
        val a=bounds(coords)
        val origin=screenOrigin(coords)
        val x=Float.fromBits((origin ushr 32).toInt())
        val y=Float.fromBits(origin.toInt())
        val box=RectF(a[0],a[1],a[2],a[3])
        if(x.isFinite() && y.isFinite()) box.offsetTo(x,y)
        return box
    }
    private var interval=1.0/60
    @JvmStatic fun attach(host:View) {
        host.addOnLayoutChangeListener { v,_,_,_,_,_,_,_,_ ->
            val hz=v.display?.refreshRate ?: 60f
            interval=1.0/hz.coerceIn(30f,240f)
            val bars=v.rootWindowInsets ?: return@addOnLayoutChangeListener
            val pos=IntArray(2)
            v.getLocationInWindow(pos)
            val top=(bars.systemWindowInsetTop-pos[1]).coerceAtLeast(0)
            val bottom=(bars.systemWindowInsetBottom-(v.rootView.height-pos[1]-v.height)).coerceAtLeast(0)
            if(v.paddingTop!=top || v.paddingBottom!=bottom) v.setPadding(0,top,0,bottom)
        }
    }
    private class Flight:Choreographer.FrameCallback {
        val progress=angle()
        val spread=angle()
        private val poster=DaySpring(16.5,19.0)
        private val neighbors=DaySpring(13.5,21.0)
        private val clock=Choreographer.getInstance()
        private var last=0L
        private var running=false
        private var pending:Any?=null
        var started=false
        var target=RectF()
        var header=0f
        var modern:java.lang.ref.WeakReference<ModernDay>?=null
        private var recorded=false
        fun measured(box:RectF) {
            target=box
            if(recorded && !started && !box.isEmpty) travel()
        }
        fun recorded() {
            recorded=true
            if(!started && !target.isEmpty) travel()
        }
        fun cancel() {
            clock.removeFrameCallback(this)
            pending=null
            running=false
        }
        fun travel(state:Any?=null) {
            if(pending!=null) return
            started=true
            pending=state
            if(!running) {
                last=0L
                running=true
                clock.postFrameCallback(this)
            }
        }
        override fun doFrame(time:Long) {
            val goal=if(pending==null) 1.0 else 0.0
            val scale=if(android.os.Build.VERSION.SDK_INT>=33)
                android.animation.ValueAnimator.getDurationScale().toDouble() else 1.0
            if(scale<=0 || !android.animation.ValueAnimator.areAnimatorsEnabled()) {
                poster.finish(goal)
                neighbors.finish(goal)
            } else if(last!=0L) {
                val elapsed=(time-last).coerceAtLeast(0L)*1e-9
                val dt=(if(pending==null) openingStep(elapsed,interval) else elapsed)/scale
                poster.advance(dt,goal)
                neighbors.advance(dt,goal)
            }
            last=time
            running=!(poster.settled(goal) && neighbors.settled(goal))
            if(!running) {
                poster.finish(goal)
                neighbors.finish(goal)
            }
            writeAngle(progress,poster.position.toFloat())
            modern?.get()?.travel(poster.position.toFloat(),neighbors.position.toFloat())
            writeAngle(spread,neighbors.position.toFloat())
            if(running) clock.postFrameCallback(this)
            else pending?.let { pending=null; finishDay(it) }
        }
    }
    private var flight=Flight()
    @JvmStatic fun begin() {
        flight.cancel()
        flight=Flight()
    }
    internal fun mount(day:ModernDay,date:java.time.LocalDate,pill:RectF) {
        val f=flight
        f.modern=java.lang.ref.WeakReference(day)
        day.home=slots[date]
        f.header=pill.height()
        f.measured(pill)
        f.recorded()
        day.travel(readAngle(f.progress),readAngle(f.spread))
    }
    @JvmStatic fun dismiss(state:Any) {
        if(!flight.started) finishDay(state) else flight.travel(state)
    }
    @JvmStatic fun shift(base:(Any)->Unit,dx:Float,dy:Float,index:Int):(Any)->Unit {
        if(dx==0f && dy==0f) return base
        val f=flight
        return { layer ->
            base(layer)
            val p=readAngle(f.spread)
            val pixels=p*density(layer)
            translateLayer(layer,dx*pixels,dy*pixels)
            transform(layer,1f-.66f*p.coerceIn(0f,1f),if(index%2==0) 3*p else -3*p)
        }
    }
    @JvmStatic fun backdrop(mod:Any):Any {
        val f=flight
        val sky=Paint()
        var lastSize=0L
        return overlay(mod) { scope ->
            val progress=readAngle(f.progress).coerceIn(0f,1f)
            val size=extent(scope)
            if(f.modern?.get()!=null && size!=0L) {
                if(lastSize!=size) {
                    lastSize=size
                    val width=Float.fromBits((size shr 32).toInt())
                    val height=Float.fromBits(size.toInt())
                    sky.shader=RadialGradient(width*.7f,height*.86f,maxOf(width,height,1f)*.86f,
                        intArrayOf(0xff6283a3.toInt(),0xff2c4060.toInt(),0xff0b1421.toInt()),
                        floatArrayOf(0f,.44f,1f),Shader.TileMode.CLAMP)
                }
                sky.alpha=(progress*250).toInt()
                surface(scope).drawPaint(sky)
            } else surface(scope).drawColor((progress*140).toInt() shl 24)
            content(scope)
        }
    }
    @JvmStatic fun tile(mod:Any,date:java.time.LocalDate,selected:Boolean):Any {
        if(selected) {
            val f=flight
            val home=slots[date]
            return dayLayer(mod) { layer ->
                val p=readAngle(f.progress)
                val opacity=1f-detailOpacity(p)
                transform(layer,opacity,0f)
                val dest=f.target
                if(home!=null && !dest.isEmpty && opacity>0f && f.header>0f) {
                    val dw=dest.width()-home.width()
                    val dh=f.header-home.height()
                    translateLayer(layer,p*(dest.left-home.left+dw*.5f),p*(dest.top-home.top+dh*.5f))
                    dayScale(layer,1+p*dw/home.width(),1+p*dh/home.height())
                }
            }
        }
        return observe(mod) {
            val box=rect(it)
            if(!box.isEmpty) slots[date]=box
            if(slots.size>42) slots.remove(slots.keys.first())
        }
    }
    @JvmStatic fun motion(mod:Any,date:java.time.LocalDate,art:Float):Any {
        val f=flight
        val source=slots[date]
        val measured=observe(mod) { f.measured(rect(it)) }
        // Keep the expensive poster and exercise list in a separate display list.
        // Only the transform and reveal clip change during flight.
        val moving=overlay(measured) { scope ->
            val p=readAngle(f.progress)
            val target=f.target
            val head=(art*density(scope)).coerceAtLeast(1f)
            f.header=head
            if(!f.started || source==null || target.isEmpty || p==1f) {
                content(scope)
            } else if(detailOpacity(p)>0f) {
                val c=surface(scope)
                val save=c.save()
                val q=1-p
                c.translate((source.left-target.left)*q,(source.top-target.top)*q)
                c.scale(p+q*source.width()/target.width(),p+q*source.height()/head)
                if(p<1f) c.clipRect(0f,0f,target.width(),head+(target.height()-head)*unfold(p))
                try { content(scope) } finally { c.restoreToCount(save) }
            }
        }
        // Record the full layer at rest before starting the same springs used for dismissal.
        // A nonzero alpha below half an 8-bit step avoids Compose skipping the initial draw.
        val cached=dayLayer(moving) { layer ->
            val p=readAngle(f.progress)
            val alpha=when {
                !f.started -> .001f
                source==null -> 1f
                else -> detailOpacity(p)
            }
            transform(layer,alpha,0f)
        }
        return overlay(cached) { scope ->
            content(scope)
            if(!f.started) f.recorded()
        }
    }
    @JvmStatic fun card(mod:Any,paper:Long):Any {
        val paint=Paint(Paint.ANTI_ALIAS_FLAG).apply { color=(paper ushr 32).toInt() }
        return overlay(mod) { scope ->
            val packed=extent(scope)
            val w=Float.fromBits((packed ushr 32).toInt())
            val h=Float.fromBits(packed.toInt())
            val d=density(scope)
            val r=22*d
            surface(scope).drawRoundRect(0f,0f,w,h-58*d,r,r,paint)
            content(scope)
        }
    }
    @JvmStatic fun factory():(Context)->View = { ctx ->
        val d=ctx.resources.displayMetrics.density
        val size=(48*d+.5f).toInt()
        LinearLayout(ctx).apply {
            gravity=Gravity.CENTER
            setPadding(0,(10*d+.5f).toInt(),0,0)
            for(i in 0..2) {
                val icon=object:View(ctx) {
                    val paint=Paint(Paint.ANTI_ALIAS_FLAG)
                    init { contentDescription=listOf("Modify workout","Play workout","Close workout")[i] }
                    override fun onDraw(c:Canvas) {
                        c.translate(width*.5f,height*.5f)
                        c.scale(d,d)
                        paint.color=when(i) { 0->0xff42df88.toInt(); 1->0xffff404b.toInt(); else->0xff3485ff.toInt() }
                        c.drawCircle(0f,0f,if(i==1) 24f else 21f,paint)
                        paint.color=if(i==0) Color.BLACK else Color.WHITE
                        paint.strokeCap=Paint.Cap.ROUND
                        paint.strokeWidth=2.7f
                        when(i) {
                            0 -> {
                                c.rotate(-45f)
                                c.drawRect(-7f,-2.8f,7f,2.8f,paint)
                                c.drawRoundRect(8f,-2.8f,11f,2.8f,1f,1f,paint)
                                c.drawPath(Path().apply { moveTo(-8f,-2.8f); lineTo(-12f,0f); lineTo(-8f,2.8f); close() },paint)
                            }
                            1 -> c.drawPath(Path().apply { moveTo(-6f,-10f); lineTo(10f,0f); lineTo(-6f,10f); close() },paint)
                            else -> {
                                c.drawLine(-6f,-6f,6f,6f,paint)
                                c.drawLine(-6f,6f,6f,-6f,paint)
                            }
                        }
                    }
                }
                addView(icon,LinearLayout.LayoutParams(size,size).apply {
                    leftMargin=(10*d).toInt()
                    rightMargin=leftMargin
                })
            }
        }
    }
    @JvmStatic fun bind(action:()->Unit):(View)->Unit = { v ->
        val row=v as LinearLayout
        if(action is DayActions) action.bind(row)
        else {
            row.getChildAt(0).visibility=View.GONE
            row.getChildAt(1).visibility=View.GONE
            row.getChildAt(2).setOnClickListener { action() }
        }
    }
}
