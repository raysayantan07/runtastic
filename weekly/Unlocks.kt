package explorer

import android.app.Activity
import android.app.Dialog
import android.content.*
import android.graphics.*
import android.graphics.drawable.GradientDrawable
import android.os.*
import android.view.*
import android.widget.*
import java.lang.ref.WeakReference
import kotlin.math.*

internal object Unlocks {
    private val ui=Handler(Looper.getMainLooper())
    private var root=WeakReference<View>(null)
    private var blocked=true
    private var presenting=false
    private var scanning=false
    private var dirty=false
    private var queued=false
    var arrival:Medal?=null
        private set
    private val focus=ViewTreeObserver.OnWindowFocusChangeListener { if(it) schedule() }
    private val changes=SharedPreferences.OnSharedPreferenceChangeListener { _,_ -> schedule() }
    fun observe(view:View,busy:Boolean) {
        if(root.get()!==view) {
            root=WeakReference(view)
            view.viewTreeObserver.addOnWindowFocusChangeListener(focus)
            for(name in listOf("running-goals","weekly-completion","run-distances","week-plan","calendar-overrides","earned-cards"))
                view.context.getSharedPreferences(name,0).registerOnSharedPreferenceChangeListener(changes)
        }
        blocked=busy
        schedule()
    }
    private fun schedule() {
        dirty=true
        if(queued || presenting || scanning || blocked || arrival!=null) return
        queued=true
        ui.postDelayed({ queued=false; scan() },1400)
    }
    private fun scan() {
        val view=root.get() ?: return
        if(blocked || presenting || arrival!=null || !view.hasWindowFocus() || !view.isShown) return
        if(Achievements.focused()) { schedule(); return }
        val screen=Achievements.screen() ?: return
        val ctx=view.context.applicationContext
        dirty=false
        scanning=true
        Thread {
            val list=runCatching { screenCards(screen,ctx) }.getOrNull()
            ui.post {
                scanning=false
                if(dirty) schedule()
                if(list==null || blocked || presenting || view!==root.get() || !view.hasWindowFocus() || Achievements.focused()) return@post
                val prefs=ctx.getSharedPreferences("milestone-celebrations",0)
                val fresh=newlyEarned(list,prefs.all)
                if(!prefs.contains("initialized")) {
                    val edit=prefs.edit().putBoolean("initialized",true)
                    fresh.forEach { edit.putInt(it.serial.toString(),it.count) }
                    edit.apply()
                    return@post
                }
                val medal=fresh.firstOrNull() ?: return@post
                val activity=generateSequence(view.context) { (it as? ContextWrapper)?.baseContext }
                    .filterIsInstance<Activity>().firstOrNull() ?: return@post
                show(activity,medal,list.size) {
                    val edit=prefs.edit().putInt(medal.serial.toString(),medal.count)
                    if(medal.family=="GOALS" || medal.family=="CONSISTENCY") {
                        edit.putInt("year-${medal.serial}",java.time.LocalDate.now().year)
                    }
                    edit.apply()
                }
            }
        }.start()
    }
    fun preview(activity:Activity) {
        val tier=kotlin.random.Random.nextInt(5)
        val limit=listOf(40,35,30,27,25)[tier]
        show(activity,Medal("SUB $limit • 5K","PB",tier,1,"${limit-1}:18","5K   /   SAMPLE DATA",0),0) {}
    }
    fun landed() { arrival=null; schedule() }
    private fun show(activity:Activity,card:Medal,total:Int,shown:()->Unit) {
        if(presenting || activity.isFinishing || activity.isDestroyed) return
        presenting=true
        val decor=activity.window.decorView
        val scale=min(1f,1080f/max(1,decor.width))
        val capture=Bitmap.createBitmap(max(1,(decor.width*scale).toInt()),max(1,(decor.height*scale).toInt()),Bitmap.Config.ARGB_8888)
        fun launch(image:Bitmap?) {
            if(activity.isDestroyed || activity.isFinishing || !decor.hasWindowFocus()) {
                presenting=false
                schedule()
                return
            }
            val dialog=Dialog(activity,android.R.style.Theme_Material_NoActionBar_Fullscreen)
            val stage=Reveal(activity,card,total,image)
            dialog.setContentView(stage)
            dialog.window?.apply {
                setWindowAnimations(0)
                setLayout(-1,-1)
                navigationBarColor=Color.BLACK
            }
            dialog.setOnDismissListener {
                presenting=false
                if(arrival==null) schedule()
            }
            stage.button.setOnClickListener {
                arrival=card
                dialog.dismiss()
                if(activity is Settings) activity.finish()
                Achievements.visit()
                ui.postDelayed({ if(arrival===card) landed() },9000)
            }
            dialog.show()
            shown()
        }
        try {
            PixelCopy.request(activity.window,capture,{ result -> launch(if(result==PixelCopy.SUCCESS) capture else null) },ui)
        } catch(_:IllegalArgumentException) { launch(null) }
    }
}

private class Reveal(ctx:Context,private val medal:Medal,private val total:Int,private var screen:Bitmap?):FrameLayout(ctx) {
    private val dp=resources.displayMetrics.density
    private val card=FoilCard(ctx)
    private val pen=Paint(Paint.FILTER_BITMAP_FLAG)
    private val from=Rect()
    private val to=RectF()
    // Split at dark gutters so labels and card edges travel together.
    private val cuts=floatArrayOf(0f,.18f,.69f,.81f,1f).also { cuts ->
        screen?.let { image ->
            for(i in 1..3) {
                val target=(image.height*cuts[i]).toInt()
                var lowest=Float.MAX_VALUE
                val range=(image.height*.055f).toInt()
                for(y in target-range..target+range step 3) {
                    var cost=abs(y-target)*.7f
                    for(x in 0 until image.width step 18) {
                        val color=image.getPixel(x,y)
                        cost+=max(Color.red(color),max(Color.green(color),Color.blue(color)))
                    }
                    if(cost<lowest) { lowest=cost; cuts[i]=y.toFloat()/image.height }
                }
            }
        }
    }
    private var start=0L
    private var landed=false
    private val footer=LinearLayout(ctx).apply {
        orientation=LinearLayout.VERTICAL
        gravity=Gravity.CENTER
        alpha=0f
    }
    val button=TextView(ctx).apply {
        text="VIEW MILESTONES"
        typeface=resources.getFont(0x7f050000)
        textSize=18f
        gravity=Gravity.CENTER
        setTextColor(Color.BLACK)
        background=GradientDrawable().apply { cornerRadius=30*dp; setColor(0xffff751f.toInt()) }
        setPadding((26*dp).toInt(),0,(26*dp).toInt(),0)
        minHeight=(50*dp).toInt()
        isEnabled=false
    }
    init {
        setBackgroundColor(Color.BLACK)
        setWillNotDraw(false)
        fun line(value:String,size:Float,bold:Boolean)=TextView(ctx).apply {
            text=value
            textSize=size
            gravity=Gravity.CENTER
            setTextColor(if(bold) Color.WHITE else 0xffc5c3cb.toInt())
            if(bold) typeface=resources.getFont(0x7f050000)
        }
        footer.addView(line("New Milestone unlocked",16f,false))
        val name=if(medal.legacyTitle.endsWith(medal.category)) medal.legacyTitle
            else medal.legacyTitle+"  ·  "+medal.category
        footer.addView(line(name,25f,true))
        footer.addView(button,LinearLayout.LayoutParams(-2,-2).apply { topMargin=(15*dp).toInt() })
        addView(footer,LayoutParams(-1,-2,Gravity.BOTTOM).apply { bottomMargin=(32*dp).toInt() })
        if(medal.serial==0) addView(line("SAMPLE   /   "+medal.metal,14f,false).apply { this.alpha=0f
            animate().alpha(1f).setStartDelay(750).start()
        },LayoutParams(-1,-2,Gravity.TOP).apply { topMargin=(26*dp).toInt() })
    }
    private val paper=PaperFeedback(this)
    private var lastTime=0f
    private var centerY=0f
    private var span=0f
    private var active=false
    private val lights=intArrayOf(0xff783aff.toInt(),0xff5bd9ff.toInt(),0xffdc47fc.toInt(),0xff574aff.toInt()).map { color ->
        Paint(Paint.DITHER_FLAG).apply {
            shader=RadialGradient(0f,0f,1f,intArrayOf(color,(color and 0xffffff) or 0x78000000,color and 0xffffff),
                floatArrayOf(0f,.46f,1f),Shader.TileMode.CLAMP)
        }
    }
    private fun illuminate(c:Canvas,t:Float) {
        val fade=((t-.36f)/.85f).coerceIn(0f,1f)
        val radius=min(width*.86f,height*.54f)
        for(i in lights.indices) {
            val phase=t*.39f+i*1.571f
            val paint=lights[i]
            paint.alpha=(fade*(148+35*sin(phase+t*.22f))).toInt()
            c.save()
            c.translate(width*.5f+span*.42f*cos(phase),centerY+span*.62f*sin(phase))
            c.scale(radius,radius*1.12f)
            c.drawCircle(0f,0f,1f,paint)
            c.restore()
        }
    }
    override fun onAttachedToWindow() {
        super.onAttachedToWindow()
        paper.attach()
    }
    override fun onDetachedFromWindow() {
        paper.detach()
        card.releasePrize()
        super.onDetachedFromWindow()
    }
    override fun performClick():Boolean {
        super.performClick()
        card.flipPrize()
        postInvalidateOnAnimation()
        return true
    }
    override fun onTouchEvent(e:MotionEvent):Boolean {
        if(e.actionMasked==MotionEvent.ACTION_DOWN && (lastTime<1.85f || span<=0f ||
            abs(e.x-width*.5f)>span*.6f || abs(e.y-centerY)>span*.76f)) return false
        return card.expandedTouch(this,e,span.coerceAtLeast(1f))
    }
    override fun onDraw(c:Canvas) {
        val now=System.nanoTime()
        if(start==0L) start=now
        val t=(now-start)*1e-9f
        if(t>.72f) screen=null
        screen?.let { bmp ->
            for(i in 0..3) {
                val top=cuts[i]
                val end=cuts[i+1]
                val p=AwardFlight.spring(t-i*.032f,10.5f,.78f)
                from.set(0,(top*bmp.height).roundToInt(),bmp.width,(end*bmp.height).roundToInt())
                to.set(0f,top*height,width.toFloat(),end*height)
                when(i) {
                    0 -> to.offset(0f,-p*height*.25f)
                    1 -> to.offset(-p*width*1.1f,0f)
                    2 -> to.offset(p*width*1.1f,0f)
                    else -> to.offset(0f,p*height*.25f)
                }
                c.drawBitmap(bmp,from,to,pen)
            }
        }
        val dt=t-lastTime
        lastTime=t
        val lift=min(height*.075f,footer.top*.12f)
        val top=footer.top-lift
        val y=min(height*.425f,top*.59f)
        val size=min(width*.66f,max(0f,min(top-y-12*dp,y-48*dp)*1.10f))
        centerY=y
        span=size
        if(t>.36f) {
            illuminate(c,t)
            val drop=AwardFlight.drop(t)
            c.save()
            c.translate(width*.5f,y-(1-drop)*(y+size))
            c.rotate((drop-1)*10)
            active=card.prize(c,medal,total,size,AwardFlight.yaw(t),t,dt,this,paper)
            c.restore()
        }
        if(!landed && t>1.21f) {
            landed=true
            performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
        }
        val rise=AwardFlight.spring(t-1.43f,9f,.8f)
        footer.alpha=rise.coerceIn(0f,1f)
        footer.translationY=(1-rise)*66*dp-lift
        button.isEnabled=t>1.85f
        if(active || t<2.8f) postInvalidateOnAnimation() else postInvalidateDelayed(32)
    }
}
