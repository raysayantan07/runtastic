package explorer

import android.app.Dialog
import android.content.Context
import android.graphics.*
import android.graphics.drawable.*
import android.view.*
import android.widget.*

internal fun lockedGallery(ctx:Context,items:List<Medal>) {
    val dialog=Dialog(ctx)
    dialog.requestWindowFeature(Window.FEATURE_NO_TITLE)
    val dm=ctx.resources.displayMetrics
    val dp=dm.density
    val font=ctx.resources.getFont(0x7f050000)
    val sheet=LinearLayout(ctx).apply {
        orientation=LinearLayout.VERTICAL
        background=GradientDrawable().apply { cornerRadius=26*dp;setColor(0xff1d1d22.toInt()) }
    }
    sheet.addView(TextView(ctx).apply {
        text=if(items.isEmpty()) "COLLECTION COMPLETE     ×" else "LOCKED   /   ${items.size}                ×"
        gravity=Gravity.CENTER
        typeface=font
        textSize=21f
        setTextColor(0xffffac10.toInt())
        setOnClickListener { dialog.dismiss() }
    },-1,(65*dp).toInt())
    val grid=LinearLayout(ctx).apply { orientation=LinearLayout.VERTICAL }
    val p=Paint(Paint.ANTI_ALIAS_FLAG).apply { typeface=font;textAlign=Paint.Align.CENTER }
    for(pair in items.chunked(2)) {
        val row=LinearLayout(ctx)
        for(m in pair) row.addView(object:View(ctx) {
            init { contentDescription="Locked. ${m.family} ${m.title}. ${m.metal}" }
            override fun onDraw(c:Canvas) {
                val scale=minOf(width/556f,height/746f)
                c.translate(width*.5f,height*.5f)
                c.scale(scale,scale)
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
                p.textSize*=minOf(1f,434f/p.measureText(m.family))
                c.drawText(m.family,0f,-240f,p)
                p.textSize=65f
                p.textSize*=minOf(1f,436f/p.measureText(m.title))
                p.color=0xffaaaaaf.toInt()
                c.drawText(m.title,0f,103f,p)
                p.color=0xff202025.toInt()
                c.drawRoundRect(-221f,201f,221f,301f,22f,22f,p)
                p.color=0xff85858e.toInt()
                p.textSize=38f
                c.drawText(m.metal,0f,266f,p)
            }
        },LinearLayout.LayoutParams(0,-1,1f))
        row.weightSum=2f
        grid.addView(row,-1,(dm.widthPixels*.60f).toInt())
    }
    sheet.addView(ScrollView(ctx).apply {
        isVerticalFadingEdgeEnabled=true
        setFadingEdgeLength((32*dp).toInt())
        isVerticalScrollBarEnabled=false
        addView(grid)
    },-1,(dm.heightPixels*.65f).toInt())
    dialog.setContentView(sheet)
    dialog.window?.setBackgroundDrawable(ColorDrawable(Color.TRANSPARENT))
    dialog.show()
    dialog.window?.setLayout((dm.widthPixels*.92f).toInt(),-2)
    sheet.scaleX=.9f
    sheet.scaleY=.9f
    sheet.animate().scaleX(1f).scaleY(1f).setDuration(330).setInterpolator(android.view.animation.OvershootInterpolator())
}
