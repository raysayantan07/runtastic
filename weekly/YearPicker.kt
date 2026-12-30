package explorer
import android.content.Context
import android.graphics.*
import android.graphics.drawable.*
import android.view.*
import android.widget.*
import java.time.*

object YearPicker {
    private const val orange=0xffffac10.toInt()
    private const val lime=0xffbaff20.toInt()
    private val today get()=LocalDate.now()
    private var cached=emptyList<YearMonth>()
    @JvmStatic fun months():List<YearMonth> {
        val y=displayYear()
        val now=today
        val last=if(y==now.year) now.monthValue else 12
        if(cached.size!=last || cached.first().year!=y) cached=YearData.months(now,y)
        return cached
    }
    @JvmStatic fun count()=months().size
    @JvmStatic fun mark(mod:Any,date:LocalDate,days:HeatMap):Any {
        val mode=YearData.mark(date,days,displayYear())
        if(mode==0) return mod
        val paint=Paint(Paint.ANTI_ALIAS_FLAG)
        return overlay(mod) { scope ->
            val size=extent(scope)
            val w=Float.fromBits((size shr 32).toInt())
            val h=Float.fromBits(size.toInt())
            val canvas=content(scope)
            val save=canvas.save()
            canvas.clipRect(0f,0f,w,h)
            if(mode==3 || mode==4) {
                paint.color=if(mode==4) 0xff414146.toInt() else 0xffff6914.toInt()
                paint.strokeWidth=w*.045f
                for(i in -8..8) {
                    val x=i*w/7f
                    canvas.drawLine(x,h,x+w,0f,paint)
                }
            } else {
                paint.color=lime
                canvas.drawRect(0f,if(mode==1) 0f else h*.76f,w,h,paint)
            }
            canvas.restoreToCount(save)
        }
    }
    private fun View.dp(n:Int)=(n*resources.displayMetrics.density+.5f).toInt()
    private fun pill(color:Int)=GradientDrawable().apply { setColor(color); cornerRadius=200f }
    private fun spring(view:View,from:Float) {
        view.scaleX=from
        view.scaleY=from
        val response=android.animation.TimeInterpolator { t ->
            val x=t.toDouble()*10
            (1-Math.exp(-.63*x)*(Math.cos(1.25*x)+.504*Math.sin(1.25*x))).toFloat()
        }
        view.animate().scaleX(1f).scaleY(1f).setDuration(470).setInterpolator(response).start()
    }
    @JvmStatic fun headerFactory():(Context)->View = { ctx ->
        LinearLayout(ctx).apply {
            gravity=Gravity.CENTER_VERTICAL
            addView(FrameLayout(ctx).apply {
                background=pill(0xff202024.toInt())
                addView(TextView(ctx).apply {
                    text="↻"
                    gravity=Gravity.CENTER
                    textSize=25f
                    includeFontPadding=false
                    setTextColor(lime)
                },FrameLayout.LayoutParams(-1,-1))
                addView(ProgressBar(ctx).apply {
                    indeterminateTintList=android.content.res.ColorStateList.valueOf(lime)
                },FrameLayout.LayoutParams(dp(22),dp(22),Gravity.CENTER))
            },LinearLayout.LayoutParams(dp(44),dp(44)).apply { marginEnd=dp(6) })
            addView(factory()(ctx))
        }
    }
    @JvmStatic fun header(y:Int,refresh:()->Unit,enabled:Boolean,busy:Boolean):(View)->Unit = { view ->
        val row=view as LinearLayout
        val button=row.getChildAt(0) as FrameLayout
        button.getChildAt(0).visibility=if(busy) View.GONE else View.VISIBLE
        button.getChildAt(1).visibility=if(busy) View.VISIBLE else View.GONE
        button.contentDescription=if(busy) "Syncing workouts" else "Refresh $y from Samsung Health"
        button.isEnabled=enabled
        button.setOnClickListener {
            it.isEnabled=false
            it.performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
            refresh()
        }
        bind(false,y,null)(row.getChildAt(1))
    }
    @JvmStatic fun factory():(Context)->View = { ctx ->
        TextView(ctx).apply {
            gravity=Gravity.CENTER
            minHeight=dp(44)
            minWidth=dp(80)
            setPadding(dp(8),0,dp(8),0)
        }
    }
    @JvmStatic fun bind(tab:Boolean,y:Int,action:(()->Unit)?):(View)->Unit = { v ->
        val label=v as TextView
        label.apply {
            text="$y  ▾"
            contentDescription="Select training year, $y"
            typeface=if(tab) resources.getFont(0x7f050000) else Typeface.DEFAULT_BOLD
            textSize=if(tab) 22f else 15f
            setTextColor(if(tab) orange else Color.WHITE)
            if(!tab) background=pill(0xff202024.toInt())
            setOnClickListener {
                action?.invoke()
                popup(label,y)
            }
        }
    }
    private fun popup(anchor:View,y:Int) {
        val ctx=anchor.context
        val list=LinearLayout(ctx).apply {
            orientation=LinearLayout.VERTICAL
            setPadding(dp(6),dp(6),dp(6),dp(6))
        }
        val scroll=ScrollView(ctx).apply {
            background=pill(0xff242428.toInt()).apply { cornerRadius=dp(21).toFloat() }
            clipToOutline=true
            addView(list)
        }
        val popup=PopupWindow(scroll,anchor.dp(128),anchor.dp(252),true).apply {
            setBackgroundDrawable(ColorDrawable(Color.TRANSPARENT))
            isOutsideTouchable=true
            elevation=anchor.dp(10).toFloat()
            animationStyle=0
        }
        val current=today.year
        for(year in current downTo 2012) list.addView(TextView(ctx).apply {
            text=year.toString()
            gravity=Gravity.CENTER
            typeface=Typeface.DEFAULT_BOLD
            textSize=17f
            setTextColor(if(year==y) Color.BLACK else Color.WHITE)
            if(year==y) background=pill(orange)
            setOnClickListener {
                popup.dismiss()
                anchor.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
                selectYear(year)
                spring(anchor,.84f)
            }
        },-1,anchor.dp(48))
        spring(anchor,.9f)
        popup.showAsDropDown(anchor,(anchor.width-popup.width)/2,anchor.dp(4))
        scroll.pivotY=0f
        scroll.pivotX=popup.width*.5f
        scroll.post { scroll.scrollTo(0,anchor.dp(48)*(current-y-2).coerceAtLeast(0)) }
        spring(scroll,.68f)
    }
}
