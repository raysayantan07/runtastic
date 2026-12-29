package explorer

import android.content.Context
import android.graphics.*
import kotlin.math.*

// Share immutable grain maps between the preview worker and the live renderer.
// Shader matrices and paints belong to one renderer only.
internal class LegacyFinish(context:Context) {
    companion object {
        private val names=listOf("bronze","silver","gold")
        private val maps=arrayOfNulls<Bitmap>(3)
        @Synchronized private fun map(ctx:Context,tier:Int):Bitmap {
            return maps[tier] ?: ctx.assets.open("legacy-${names[tier]}.jpg").use {
                requireNotNull(BitmapFactory.decodeStream(it)).also { b -> maps[tier]=b }
            }
        }
    }
    private val sheets=Array(3) { level -> lazy { map(context,level) } }
    private val matrix=Matrix()
    private val pen=Paint(Paint.FILTER_BITMAP_FLAG or Paint.ANTI_ALIAS_FLAG)
    private val panel=RectF(-250f,-340f,250f,340f)
    private val mask=Path().apply { addRoundRect(panel,53f,53f,Path.Direction.CW) }
    private val reflection=RadialGradient(0f,0f,148f,0xfffff7dd.toInt(),0x00fff7dd,Shader.TileMode.CLAMP)
    private fun prism(vararg colors:Long)=LinearGradient(-67f,0f,67f,0f,
        colors.map { it.toInt() }.toIntArray(),null,Shader.TileMode.CLAMP)
    private val ice=prism(0x0040ffed,0x4272faeb,0xdb6effee,0xb03dd6ff,0x937368fa,0x00a253ff)
    private val lilac=prism(0x006b51fd,0x70603bff,0xc599aaff,0xb9eaa1ff,0x78ffbaf1,0x00ffbd92)
    private val pearl=prism(0x00ffe1a8,0x48ffbb92,0xfefeffb4,0xa9fff8fa,0x6af8b3ff,0x00a3daff)
    fun surface(c:Canvas,level:Int) {
        c.save()
        c.clipPath(mask)
        pen.shader=null
        pen.alpha=255
        c.drawBitmap(sheets[level].value,null,panel,pen)
        c.restore()
    }
    private fun shine(c:Canvas,shader:Shader,angle:Float,shift:Float,alpha:Float) {
        matrix.setRotate(angle)
        matrix.postTranslate(shift,0f)
        shader.setLocalMatrix(matrix)
        pen.shader=shader
        pen.alpha=alpha.toInt().coerceIn(0,255)
        c.drawRoundRect(panel,53f,53f,pen)
    }
    fun light(c:Canvas,level:Int,x:Float,y:Float,time:Float,opacity:Float) {
        val drift=sin(time*6.283185f)
        val shift=x*235f-y*125f+drift*29f
        val angle=-40f+8f*y+4f*x
        val flash=opacity*(.76f+.24f*abs(sin(x*5f+y*3f+time*6.283185f)))
        when(level) {
            0 -> {
                matrix.setScale(1.48f,.65f)
                matrix.postRotate(-43f)
                matrix.postTranslate(shift*.42f,-61f+110f*y)
                reflection.setLocalMatrix(matrix)
                pen.shader=reflection
                pen.alpha=(flash*152).toInt().coerceIn(0,255)
                c.drawRoundRect(panel,53f,53f,pen)
            }
            1 -> {
                shine(c,ice,angle,-215f+shift,flash*227)
                shine(c,lilac,angle,113f+shift,flash*207)
                shine(c,pearl,angle,397f+shift,flash*188)
            }
            2 -> {
                shine(c,ice,39f+9*y,shift-178f,flash*77)
                shine(c,lilac,53f-6*x,shift+151f,flash*85)
                shine(c,pearl,-32f+8*x,248f-shift,flash*111)
            }
        }
    }
}
