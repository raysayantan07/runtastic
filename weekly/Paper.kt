package explorer
import android.graphics.*
import java.time.LocalDate
import java.time.format.DateTimeFormatter
import java.util.Locale
import kotlin.math.*

object Paper {
    private val format = DateTimeFormatter.ofPattern("MMM d", Locale.US)
    private val face = Typeface.create("sans-serif-condensed", Typeface.BOLD)
    @JvmStatic fun art(mod:Any, date:LocalDate, title:String, progress:Float):Any {
        if(progress <= .45f) return mod
        val t = ((progress-.45f)/.55f).coerceIn(0f,1f)
        val day = date.format(format).uppercase(Locale.US)
        val parts = if('\n' in title) title.lines() else title.uppercase(Locale.US).split('·',limit=2).map { it.trim() }.filter { it.isNotBlank() }
        val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            typeface = face
            textAlign = Paint.Align.CENTER
            letterSpacing = .035f
        }
        return overlay(mod) { scope ->
            val c = content(scope)
            val size = extent(scope)
            val w = Float.fromBits((size shr 32).toInt())
            val h = Float.fromBits(size.toInt())
            if(w > 0 && h > 0) {
                val unit = 1.5f * min(h*.073f,w*.042f)
                paint.textSize = unit
                val pad = unit*.56f
                val gap = unit*.39f
                val labels = parts.ifEmpty { listOf("REST") }
                val widths = labels.map { paint.measureText(it) + pad*2 }
                val total = widths.sum()+gap*(labels.size-1)
                val scale = min(1f, w*.91f/total)
                fun tape(text:String, x:Float,y:Float,width:Float,tilt:Float, paper:Int,ink:Int) {
                    val save = c.save()
                    c.translate(x,y+(1-t)*unit)
                    c.rotate(tilt)
                    val half = width*.5f
                    val edge = unit*.78f
                    paint.color = Color.BLACK
                    paint.alpha = (48*t).toInt()
                    c.drawRect(-half+unit*.07f,-edge+unit*.11f,half+unit*.07f,edge+unit*.11f,paint)
                    paint.color = paper
                    paint.alpha = (255*t).toInt()
                    c.drawRect(-half,-edge,half,edge,paint)
                    paint.color = ink
                    paint.alpha = (255*t).toInt()
                    c.drawText(text,0f,-(paint.ascent()+paint.descent())*.5f,paint)
                    c.restoreToCount(save)
                }
                tape(day,w*.5f,h-unit*3.05f,paint.measureText(day)+pad*2,-3.5f,0xfffff8e6.toInt(),0xff151318.toInt())
                var left = (w-total*scale)/2
                paint.textSize = unit*scale
                labels.forEachIndexed { i,label ->
                    val width = widths[i]*scale
                    tape(label,left+width/2,h-unit*1.2f,width,if(i==0) 1.6f else -2.4f,0xff16151a.toInt(),0xfffff8e6.toInt())
                    left += width+gap*scale
                }
            }
        }
    }
}
