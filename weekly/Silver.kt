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
    lateinit var medal:Medal
    val rainbow get()=medal.level>=3 || medal.family=="RACES"
    private val tints=listOf(
        intArrayOf(0xff995b3b.toInt(),0xffffd7ac.toInt(),0xffc48156.toInt()),
        intArrayOf(0xff9199ac.toInt(),0xfff6fcff.toInt(),0xffc4cbdb.toInt()),
        intArrayOf(0xffc68924.toInt(),0xfffff7c1.toInt(),0xffedb142.toInt())
    ).map { LinearGradient(-220f,-200f,220f,280f,it,null,Shader.TileMode.MIRROR) }
    private val spectrum=LinearGradient(-210f,-296f,214f,284f,intArrayOf(
        0xff1c60ff.toInt(),0xff65fcff.toInt(),0xffb652ff.toInt(),0xffff169a.toInt(),
        0xffff8029.toInt(),0xffffed28.toInt(),0xff39ff93.toInt(),0xff00eafa.toInt(),0xff5c39ff.toInt()
    ),null,Shader.TileMode.MIRROR)
    private val glow=RadialGradient(0f,0f,235f,intArrayOf(0xeeffffff.toInt(),0x86ffdb65.toInt(),0x00ff2080),null,Shader.TileMode.CLAMP)
    private val fibers=run {
        val texture=Bitmap.createBitmap(256,256,Bitmap.Config.ARGB_8888)
        val paper=Canvas(texture)
        val random=java.util.Random(5)
        val pen=Paint(Paint.ANTI_ALIAS_FLAG)
        repeat(3200) {
            val x=random.nextFloat()*256
            val y=random.nextFloat()*256
            pen.color=if(random.nextBoolean()) 0x28ffffff else 0x13453159
            pen.strokeWidth=.35f+random.nextFloat()
            paper.drawLine(x,y,x+random.nextFloat()*9-4,y+random.nextFloat()*6-3,pen)
        }
        BitmapShader(texture,Shader.TileMode.REPEAT,Shader.TileMode.REPEAT)
    }
    private val outline=Path().apply { addRoundRect(panel,53f,53f,Path.Direction.CW) }
    // All visible cards share the same foil phase. Build each row once per frame.
    private val dots=Array(44) { FloatArray(140) }
    private val waveSin=DoubleArray(70) { sin((it*10-350)*.009) }
    private val waveCos=DoubleArray(70) { cos((it*10-350)*.009) }
    private var dotTime=-1f
    private fun currents(c:Canvas,time:Float) {
        c.save()
        c.clipPath(outline)
        val phase=time*2*PI
        val dot=paint(Color.WHITE)
        dot.strokeCap=Paint.Cap.ROUND
        for(row in -5..38) {
            val points=dots[row+5]
            val strength=(.5+.5*cos(row*.43-phase*2)).pow(3)
            dot.color=if(row%3==0) 0xff7562ca.toInt() else Color.WHITE
            dot.alpha=(32+strength*147).toInt()
            dot.strokeWidth=(1.6+strength*2.4).toFloat()
            if(time!=dotTime) {
                val offset=(time*8%1)*10f
                val base=-340+row*20+sin(row*.35+phase)*12
                val angle=phase+row*.12+offset*.009
                val a=38*cos(angle)
                val b=38*sin(angle)
                for(i in 0..69) {
                    val x=i*10f-350+offset
                    points[i*2]=x
                    points[i*2+1]=(base+x*.16+a*waveSin[i]+b*waveCos[i]).toFloat()
                }
            }
            c.drawPoints(points,dot)
        }
        dotTime=time
        dot.strokeCap=Paint.Cap.BUTT
        c.restore()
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
        p.textSize*=minOf(1f,423f/p.measureText(s))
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
        if(rainbow) {
            val phase=sweep*2*PI
            shift.setRotate(x*54f+18*sin(phase).toFloat()+12f)
            shift.postTranslate(x*380+95*sin(phase).toFloat(),y*350+65*cos(phase).toFloat())
            spectrum.setLocalMatrix(shift)
            c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,spectrum))
            shift.setTranslate(-x*320+205*cos(phase).toFloat(),270*sin(phase).toFloat()-250*y)
            glow.setLocalMatrix(shift)
            c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,glow))
            c.drawRoundRect(panel,53f,53f,paint(0x94ffffff.toInt(),beam))
        } else {
            c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,foil))
            c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,beam))
            c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,fibers))
            currents(c,sweep)
        }
        val metal=tints[if(medal.level==4) 2 else if(medal.level==3) 1 else medal.level]
        shift.setRotate(x*35f+y*15f)
        shift.postTranslate(x*310f,y*330f)
        metal.setLocalMatrix(shift)
        c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,metal).apply {
            alpha=if(medal.level==3) 88 else if(rainbow) 146 else 189
        })
        c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,grain))
        c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,bevel,3f))
        c.drawRoundRect(-247f,-337f,247f,337f,50f,50f,paint(0x9affffff.toInt(),null,1.5f))
        if(front) {
            c.save()
            c.translate(0f,-72f)
            arc(c,medal.title,true)
            arc(c,medal.family,false)
            c.restore()
        } else {
            text(c,medal.family,0f,-145f,23f,.43f)
            text(c,medal.result,0f,48f,151f,-.025f)
            c.drawLine(-170f,83f,170f,83f,paint(ink,null,1.3f))
            text(c,medal.note,0f,125f,18f,.17f)
        }
        val dark=0xe72b3048.toInt()
        c.drawRoundRect(-222f,192f,222f,245f,18f,18f,paint(dark))
        c.drawRoundRect(-222f,249f,222f,300f,18f,18f,p)
        text(c,medal.metal,0f,227f,21f,.18f,Color.WHITE)
        text(c,"RUNTASTIC",-146f,281f,15f,.24f,Color.WHITE)
        text(c,"NO. "+medal.serial,156f,281f,15f,.21f,Color.WHITE)
        if(medal.count>1) {
            c.drawRoundRect(115f,-321f,222f,-261f,28f,28f,paint(dark))
            text(c,"×"+medal.count,168f,-278f,32f,0f,Color.WHITE)
        }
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
        if(rainbow) c.drawPath(star,paint(0x99ffffff.toInt(),spectrum))
        c.drawPath(star,paint(0xaaffffff.toInt(),beam))
        c.drawPath(star,paint(Color.WHITE,bevel,5f))
        c.drawPath(star,paint(0xeeffffff.toInt(),null,1.8f))
    }
}
