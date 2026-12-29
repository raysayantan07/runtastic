package explorer

import android.graphics.*
import android.content.Context
import kotlin.math.*

internal class Arcane(ctx:Context) {
    private val clamp=Shader.TileMode.CLAMP
    private val runner=ctx.assets.open("arcane.png").use { BitmapFactory.decodeStream(it) }
    private val pen=Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
    private val bold=Typeface.create("sans-serif-black",Typeface.NORMAL)
    private val body=RectF(-250f,-340f,250f,340f)
    private val outline=Path().apply { addRoundRect(body,24f,24f,Path.Direction.CW) }
    private val athlete=RectF()
    private val matrix=Matrix()
    private val base=0xff10101a.toInt()
    private val tint=Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG).apply {
        colorFilter=PorterDuffColorFilter(0x82050814.toInt(),PorterDuff.Mode.SRC_IN)
    }
    private val mist=RadialGradient(0f,0f,1f,Color.WHITE,0x00ffffff,clamp)
    private val beam=LinearGradient(-86f,0f,86f,0f,intArrayOf(0,0x24ffd8aa,0x7dffffff,0x20bceaff,0),null,clamp)
    private val fade=LinearGradient(0f,-22f,0f,248f,intArrayOf(0x0010101a,0x6010101a,base),null,clamp)
    private val texture=BitmapShader(Bitmap.createBitmap(128,128,Bitmap.Config.ARGB_8888).apply {
        val r=java.util.Random(38)
        for(i in 0..127) for(j in 0..127) setPixel(i,j,Color.argb(r.nextInt(32),255,255,255))
    },Shader.TileMode.REPEAT,Shader.TileMode.REPEAT)
    private val stripes=mapOf(
        "PB" to (0xfffe238b to 0xff52fff2), "GOALS" to (0xff8460ff to 0xffffb2fd),
        "RACES" to (0xffff5920 to 0xffffcc38), "CONSISTENCY" to (0xff93ff36 to 0xff18cccf),
        "PLAN" to (0xff6d92ff to 0xffccfdff), "SINGLE RUN" to (0xfffe344e to 0xfffb54cb),
        "YEARLY DISTANCE" to (0xff43ccff to 0xffb2ff68), "YEARLY WORKOUTS" to (0xffff9d22 to 0xffff55b8),
        "LIFETIME" to (0xffb764ff to 0xff69fff0), "RUNTASTIC" to (0xffff4160 to 0xfffdc532),
        "WARRIOR" to (0xfffa7929 to 0xfffa39bd), "COMEBACK" to (0xff34e898 to 0xff92aaff)
    ).mapValues { (_,v)-> LinearGradient(0f,-340f,0f,340f,v.first.toInt(),v.second.toInt(),clamp) }
    private val metals=listOf(
        intArrayOf(0xff722d1d.toInt(),0xffffb17a.toInt(),0xffb4522c.toInt()),
        intArrayOf(0xff434e66.toInt(),0xffeffaff.toInt(),0xff8494b6.toInt()),
        intArrayOf(0xff904515.toInt(),0xffffe78d.toInt(),0xffe68a12.toInt()),
        intArrayOf(0xff495daa.toInt(),0xfff4ffff.toInt(),0xff7adeff.toInt(),0xffeda6ff.toInt(),0xff677299.toInt()),
        intArrayOf(0xff973255.toInt(),0xfffff4ae.toInt(),0xffffbb26.toInt(),0xffff84b1.toInt(),0xffba491a.toInt()))
    private val fields=metals.map { LinearGradient(-285f,-285f,200f,170f,it,null,Shader.TileMode.MIRROR) }
    private val foil=metals.map { LinearGradient(-265f,175f,165f,288f,intArrayOf(it[1],it[2],Color.WHITE,it[1]),null,clamp) }
    private val labels=mutableMapOf<Medal,ArcaneLabel>()
    private fun paint(color:Int,shader:Shader?=null,width:Float=0f):Paint {
        pen.color=color
        pen.shader=shader
        pen.style=if(width==0f) Paint.Style.FILL else Paint.Style.STROKE
        pen.strokeWidth=width
        return pen
    }
    private fun text(c:Canvas,s:String,x:Float,y:Float,size:Float,w:Float,col:Int,slant:Boolean=false,shader:Shader?=null) {
        paint(col,shader)
        pen.typeface=bold
        pen.textSize=size
        pen.textSkewX=if(slant) -.18f else 0f
        pen.textScaleX=1f
        pen.textScaleX=min(1f,w/max(1f,pen.measureText(s)))
        c.drawText(s,x,y,pen)
    }
    private fun spark(c:Canvas,x:Float,y:Float,w:Float,h:Float,a:Int) {
        c.save()
        c.translate(x,y)
        c.scale(w,h)
        paint(Color.WHITE,mist).alpha=a
        c.drawCircle(0f,0f,1f,pen)
        c.restore()
    }
    fun draw(c:Canvas,m:Medal,total:Int,part:Int,front:Boolean,x:Float,y:Float,time:Float) {
        val level=m.level
        val raised=level>=2
        val color=metals[level][1]
        val label=labels.getOrPut(m){ ArcaneLabel(m,total) }
        val wave=sin(time*6.283f)
        if(part==0) {
            c.drawRoundRect(body,24f,24f,paint(base))
            c.drawRoundRect(body,24f,24f,paint(0x56ffffff,fields[level],2f))
            return
        }
        if(part==1) {
            matrix.setTranslate(x*135f+wave*37f,y*120f)
            fields[level].setLocalMatrix(matrix)
            c.save()
            c.clipPath(outline)
            c.drawPaint(paint(Color.WHITE,fields[level]))
            c.drawPaint(paint(Color.WHITE,texture))
            for(i in -32..32) c.drawLine(-250f,i*21f,250f,i*21f-330f,paint(0x16ffffff,null,2f))
            c.drawPaint(paint(Color.WHITE,fade))
            if(!front) c.drawPaint(paint(0xbd090913.toInt()))
            c.restore()
            c.drawRoundRect(body,24f,24f,paint(0x72ffffff,null,2f))
            return
        }
        if(part==2 && front) {
            athlete.set(if(raised) -278f else -246f,if(raised) -370f else -334f,174f,205f)
            c.save()
            if(!raised) c.clipPath(outline)
            c.translate(9f-x*13,11f-y*12)
            c.drawBitmap(runner,null,athlete,tint)
            c.restore()
            c.drawBitmap(runner,null,athlete,paint(Color.WHITE))
            c.drawRect(-250f,-22f,186f,247f,paint(Color.WHITE,fade))
            return
        }
        if(part!=4) return
        if(front) {
            val left=if(raised) -285f else -230f
            text(c,m.metal,left+12,143f,17f,350f,Color.WHITE,true)
            text(c,label.title,left+4,232f,97f,144f-left,0xbf060713.toInt(),true)
            text(c,label.title,left,225f,97f,144f-left,Color.WHITE,true,foil[level])
            c.drawLine(-225f,244f,166f,244f,paint(0x65ffffff,null,1f))
            text(c,m.result,-220f,282f,37f,380f,color,true)
            text(c,label.note,-220f,318f,25f,380f,color)
        } else {
            text(c,m.metal,-220f,-265f,24f,365f,color,true)
            text(c,label.title,-222f,-128f,68f,371f,Color.WHITE,true)
            text(c,m.result,-224f,28f,112f,374f,color,true)
            c.drawLine(-220f,62f,145f,62f,paint(color,null,2f))
            text(c,label.note,-220f,117f,35f,380f,Color.WHITE)
            text(c,"RUNTASTIC",-220f,295f,25f,350f,color,true)
        }
        c.save()
        c.clipPath(outline)
        c.drawRect(176f,-340f,250f,340f,paint(Color.WHITE,stripes[m.family]?:stripes.getValue("PB")))
        c.rotate(90f)
        for(i in 0..2) c.drawRect(-318f+i*12,-231f,-311f+i*12,-195f,paint(base))
        c.drawLine(-271f,-213f,-241f,-213f,paint(base,null,3f))
        text(c,label.strip,-225f,-202f,32f,300f,base,true)
        text(c,label.serial,94f,-206f,18f,153f,base,true)
        c.drawCircle(285f,-213f,20f,paint(base,null,7f))
        c.drawCircle(285f,-213f,9f,paint(base))
        c.restore()
        matrix.setRotate(-24f+y*18)
        matrix.postTranslate(390*x+265*wave,280*y)
        beam.setLocalMatrix(matrix)
        c.drawRoundRect(body,24f,24f,paint(0x85ffffff.toInt(),beam))
        val light=(170+75*wave).toInt()
        spark(c,-207f,-338f,102f,7f,light)
        spark(c,-207f,-338f,34f,29f,light)
        spark(c,175f,338f,77f,8f,255-light/2)
    }
}
