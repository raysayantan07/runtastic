package explorer

import android.graphics.*
import kotlin.math.*

// Shared immutable textures. Only the light and viewing transform change per frame.
internal object SecretFoil {
    private val sheets=Array(3) { level -> lazy { make(level) } }
    fun shader(level:Int)=BitmapShader(sheets[level].value,Shader.TileMode.MIRROR,Shader.TileMode.MIRROR)

    private fun make(level:Int):Bitmap {
        val metal=intArrayOf(0xffff9959.toInt(),0xffc9e4ff.toInt(),0xffffd24c.toInt())[level]
        val base=intArrayOf(0xff733420.toInt(),0xff526480.toInt(),0xff926017.toInt())[level]
        val sheet=Bitmap.createBitmap(640,860,Bitmap.Config.ARGB_8888)
        val c=Canvas(sheet)
        c.translate(320f,404f)
        val p=Paint(Paint.ANTI_ALIAS_FLAG)
        p.shader=LinearGradient(-220f,-400f,200f,400f,intArrayOf(base,0xff101329.toInt(),base,
            0xff171224.toInt(),base),null,Shader.TileMode.CLAMP)
        c.drawPaint(p)
        p.style=Paint.Style.STROKE
        val random=java.util.Random(439)
        for(i in 0 until 23) {
            c.save()
            c.rotate(i*360f/23+random.nextFloat()*12)
            val bend=random.nextFloat()*170-85
            val peak=90f+random.nextFloat()*310
            val path=Path().apply {
                moveTo(0f,0f)
                cubicTo(120f,bend,155f,-bend,260f,bend*.6f)
                cubicTo(410f,bend*2,430f,-bend,610f,0f)
            }
            // Offset cyan and rose fringes surround a narrow white reflection.
            fun ribbon(offset:Float,width:Float,color:Int,strength:Int) {
                p.shader=RadialGradient(peak,0f,310f,color,color and 0xffffff,Shader.TileMode.CLAMP)
                p.alpha=strength
                p.strokeWidth=width
                c.translate(0f,offset)
                c.drawPath(path,p)
                c.translate(0f,-offset)
            }
            for(k in 6 downTo 1) {
                ribbon(0f,k*14f,metal,12)
                ribbon(-7f,k*5f,0xff55ddff.toInt(),17)
                ribbon(7f,k*5f,0xffff83b8.toInt(),17)
            }
            ribbon(0f,10f,metal,145)
            ribbon(0f,4f,Color.WHITE,195)
            ribbon(0f,1.4f,Color.WHITE,245)
            c.restore()
        }
        p.alpha=255
        p.shader=RadialGradient(0f,0f,160f,intArrayOf(Color.WHITE,0x997e91ff.toInt(),0x001e2860),floatArrayOf(0f,.24f,1f),Shader.TileMode.CLAMP)
        c.drawPaint(p)
        sheet.prepareToDraw()
        return sheet
    }
}
