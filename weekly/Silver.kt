package explorer

import android.content.Context
import android.graphics.*
import kotlin.math.*

internal class Silver(context:Context) {
    private val ink=0xff242438.toInt()
    private val font=context.resources.getFont(0x7f050000)
    private val p=Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
    private val panel=RectF(-250f,-340f,250f,340f)
    private val shift=Matrix()
    private val foil=LinearGradient(-300f,-340f,235f,300f,
        intArrayOf(0xff777ee1.toInt(),0xffd8c8ff.toInt(),0xfff2fbff.toInt(),0xffc2caf4.toInt(),
            0xfff4dafa.toInt(),0xfff9faff.toInt(),0xffb3f6fc.toInt(),0xffffedc8.toInt(),
            0xffffcdf0.toInt(),0xffcac9ff.toInt(),0xff87b9fa.toInt()),floatArrayOf(0f,.14f,.26f,.37f,.46f,.54f,.63f,.685f,.735f,.82f,1f),Shader.TileMode.MIRROR)
    private val beam=LinearGradient(-140f,0f,140f,90f,
        intArrayOf(0x0017beff,0x5829fcef,0xacffffff.toInt(),0x75ffa6f3,0x00ffffff),
        floatArrayOf(0f,.28f,.49f,.68f,1f),Shader.TileMode.MIRROR)
    private val silver=LinearGradient(-125f,-130f,100f,180f,
        intArrayOf(0xff939ddd.toInt(),Color.WHITE,0xffcecafa.toInt(),0xffffe2fc.toInt(),Color.WHITE,0xff95eeff.toInt(),0xff8a80c6.toInt()),null,Shader.TileMode.MIRROR)
    private val bevel=LinearGradient(-100f,-170f,150f,120f,
        intArrayOf(Color.WHITE,0xff7274ae.toInt(),0xffedcaff.toInt(),0xff545689.toInt(),Color.WHITE,0xff678ecc.toInt()),null,Shader.TileMode.MIRROR)
    private val grain=run {
        val random=java.util.Random(30)
        val pixels=IntArray(128*128) { Color.argb(random.nextInt(24),55,48,88) }
        BitmapShader(Bitmap.createBitmap(pixels,128,128,Bitmap.Config.ARGB_8888),Shader.TileMode.REPEAT,Shader.TileMode.REPEAT)
    }
    // Precompute a feathered strip of tiny silver flakes. Only its transform
    // and brightness change during the sweep, with transparent clamped edges.
    private val flakes=run {
        val random=java.util.Random(145)
        val pixels=IntArray(256*256) { index ->
            val t=(index%256)/255f
            val envelope=sin(PI*t).pow(3).toFloat()
            val glint=random.nextFloat()
            val color=when {
                glint>.965f -> 0xfaffffff.toInt()
                glint>.70f -> 0xa0d5faff.toInt()
                glint<.20f -> 0x644c4287
                else -> 0x44fff5ff
            }
            Color.argb((Color.alpha(color)*envelope).toInt(),Color.red(color),Color.green(color),Color.blue(color))
        }
        BitmapShader(Bitmap.createBitmap(pixels,256,256,Bitmap.Config.ARGB_8888),
            Shader.TileMode.CLAMP,Shader.TileMode.REPEAT)
    }
    private val star=Path().apply {
        moveTo(-6f,-190f)
        quadTo(0f,-209f,6f,-190f)
        cubicTo(25f,-55f,56f,-22f,159f,-6f)
        quadTo(179f,0f,159f,6f)
        cubicTo(56f,22f,25f,55f,6f,190f)
        quadTo(0f,209f,-6f,190f)
        cubicTo(-25f,55f,-56f,22f,-159f,6f)
        quadTo(-179f,0f,-159f,-6f)
        cubicTo(-56f,-22f,-25f,-55f,-6f,-190f)
        close()
    }
    private fun paint(color:Int,shader:Shader?=null,stroke:Float=0f):Paint {
        p.color=color
        p.shader=shader
        p.style=if(stroke>0) Paint.Style.STROKE else Paint.Style.FILL
        p.strokeWidth=stroke
        return p
    }
    private fun text(c:Canvas,s:String,x:Float,y:Float,size:Float,spacing:Float=0f,color:Int=ink) {
        paint(color)
        p.typeface=font
        p.textAlign=Paint.Align.CENTER
        p.textSize=size
        p.letterSpacing=spacing
        c.drawText(s,x,y,p)
    }
    private fun arc(c:Canvas,s:String,upper:Boolean) {
        for(i in s.indices) {
            c.save()
            c.rotate((i-(s.length-1)*.5f)*(if(upper) 11f else -10f))
            text(c,s[i].toString(),0f,if(upper) -169f else 195f,32f)
            c.restore()
        }
    }
    fun edge(c:Canvas,z:Float) {
        c.drawRoundRect(panel,53f,53f,paint(if(z in -1f..1f) 0xff858aac.toInt() else Color.WHITE,if(z in -1f..1f) null else bevel))
    }
    fun face(c:Canvas,front:Boolean,x:Float,y:Float,sweep:Float) {
        shift.setRotate(x*27+y*18)
        shift.postTranslate(260*x,360*y)
        foil.setLocalMatrix(shift)
        shift.setRotate(-16f+32*y)
        shift.postTranslate(-410*x+180*y,180*y)
        beam.setLocalMatrix(shift)
        c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,foil))
        c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,beam))
        c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,grain))
        if(sweep>0f && sweep<1f) {
            shift.setTranslate(-128f,-sweep*180f)
            shift.postRotate(21f)
            shift.postTranslate(-500f+sweep*1000f,0f)
            flakes.setLocalMatrix(shift)
            val shimmer=paint(Color.WHITE,flakes)
            shimmer.alpha=(255f*minOf(1f,sweep*4f,(1-sweep)*3.4f)).toInt()
            c.drawRoundRect(panel,53f,53f,shimmer)
        }
        c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,bevel,3f))
        c.drawRoundRect(-247f,-337f,247f,337f,50f,50f,paint(0x9affffff.toInt(),null,1.5f))
        if(front) {
            c.save()
            c.translate(0f,-72f)
            arc(c,"SUB 30  •  5K",true)
            arc(c,"MILESTONE",false)
            c.restore()
        } else {
            text(c,"TIME TARGET",0f,-145f,23f,.43f)
            text(c,"30:00",0f,48f,151f,-.025f)
            c.drawLine(-170f,83f,170f,83f,paint(ink,null,1.3f))
            text(c,"5 KM   /   UNDER 6:00 PER KM",0f,125f,18f,.17f)
        }
        val dark=0xe72b3048.toInt()
        c.drawRoundRect(-222f,192f,-142f,245f,18f,18f,paint(dark))
        c.drawRoundRect(-138f,192f,138f,245f,18f,18f,p)
        c.drawRoundRect(142f,192f,222f,245f,18f,18f,p)
        c.drawRoundRect(-222f,249f,222f,300f,18f,18f,p)
        text(c,"5K",-182f,227f,21f,.08f,Color.WHITE)
        text(c,"SUB 30",0f,227f,21f,.18f,Color.WHITE)
        text(c,"01",182f,227f,21f,.1f,Color.WHITE)
        c.drawLine(-115f,218f,-57f,218f,paint(Color.WHITE,null,1f))
        c.drawLine(57f,218f,115f,218f,p)
        text(c,"RUNTASTIC",-146f,281f,15f,.24f,Color.WHITE)
        text(c,"SPD–001",156f,281f,15f,.21f,Color.WHITE)
    }
    fun emblem(c:Canvas,front:Boolean,z:Float,x:Float,y:Float) {
        c.translate(0f,if(front) -72f else -237f)
        if(front) c.scale(.77f,.77f) else c.scale(.23f,.23f)
        c.rotate(22f)
        c.translate((15-z)*1.3f,(15-z)*.77f)
        if(z==5f) {
            c.save()
            c.translate(4f-x*6,8f+y*8)
            c.drawPath(star,paint(0x45312a59))
            c.restore()
        }
        if(z<15f) {
            c.drawPath(star,paint(Color.WHITE,bevel))
            return
        }
        shift.setTranslate(x*300f,y*280f)
        silver.setLocalMatrix(shift)
        c.drawPath(star,paint(Color.WHITE,silver))
        c.drawPath(star,paint(0xaaffffff.toInt(),beam))
        c.drawPath(star,paint(Color.WHITE,bevel,5f))
        c.drawPath(star,paint(0xeeffffff.toInt(),null,1.8f))
    }
}
