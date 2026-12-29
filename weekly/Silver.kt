package explorer

import android.content.Context
import android.graphics.*
import kotlin.math.*

internal class Silver(context:Context) {
    private val secretMetal get()=medal.secret && medal.level in 0..2 && medal.count>0
    private val ink get()=if(secretMetal) Color.WHITE else 0xff242438.toInt()
    private val rays=Array(3) { level -> lazy { SecretFoil.shader(level) } }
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
    private val grain=run {
        val random=java.util.Random(30)
        val pixels=IntArray(128*128) { Color.argb(random.nextInt(24),55,48,88) }
        BitmapShader(Bitmap.createBitmap(pixels,128,128,Bitmap.Config.ARGB_8888),Shader.TileMode.REPEAT,Shader.TileMode.REPEAT)
    }
    lateinit var medal:Medal
    val rainbow get()=medal.level>=3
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
        if((rainbow || secretMetal) && color==ink) {
            p.style=Paint.Style.STROKE
            p.strokeWidth=if(size>80f) 3f else 1.8f
            p.color=if(secretMetal) 0xff151224.toInt() else 0x85ffffff.toInt()
            c.drawText(s,x,y,p)
            paint(color)
        }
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
    // The three base metals also tint the relief and the cut edges.
    private val metalIndex get()=when(medal.level) { 3->1; 4->2; else->medal.level }
    private val relief=listOf(
        intArrayOf(0xff65301c.toInt(),0xffd58654.toInt(),0xffffe3bf.toInt(),0xffad5632.toInt(),0xfff9b774.toInt()),
        intArrayOf(0xff566478.toInt(),0xffbdcee6.toInt(),Color.WHITE,0xff8294ab.toInt(),0xffeefaff.toInt()),
        intArrayOf(0xff996016.toInt(),0xfff4bb36.toInt(),0xfffffbd6.toInt(),0xffcc8417.toInt(),0xffffdb68.toInt())
    ).map { LinearGradient(-100f,-115f,130f,85f,it,null,Shader.TileMode.MIRROR) }
    private val ribbon=Path().apply {
        moveTo(-124f,-166f);lineTo(-41f,-166f);lineTo(31f,-38f);lineTo(-48f,-14f);close()
        moveTo(124f,-166f);lineTo(41f,-166f);lineTo(-31f,-38f);lineTo(48f,-14f);close()
    }
    private val disc=Path().apply { addCircle(0f,61f,112f,Path.Direction.CW) }
    private val frames=Array(5) { level -> Path().apply {
        if(level==1) addRoundRect(-234f,-324f,234f,324f,38f,38f,Path.Direction.CW)
        if(level>=2) for(inset in listOf(11f,19f)) {
            val w=250-inset
            val h=340-inset
            val r=27f // Translate nested corners together to preserve the rail gap.
            moveTo(-w+r,-h); lineTo(w-r,-h); quadTo(w-r,-h+r,w,-h+r)
            lineTo(w,h-r); quadTo(w-r,h-r,w-r,h)
            lineTo(-w+r,h); quadTo(-w+r,h-r,-w,h-r)
            lineTo(-w,-h+r); quadTo(-w+r,-h+r,-w+r,-h); close()
        }
        if(level>=3) {
            // Interlaced engraving follows the four rails.
            for(s in listOf(-1,1)) for(axis in 0..1) {
                val reach=if(axis==0) 280 else 190
                val edge=if(axis==0) 235 else 325
                for(k in -reach until reach step 10) {
                    val bump=if(level==4 || k%20==0) 4f else -4f
                    if(axis==0) {
                        moveTo(s*edge.toFloat(),k.toFloat())
                        quadTo(s*(edge+bump*2),k+5f,s*edge.toFloat(),k+10f)
                        if(level==4) { moveTo(s*(edge-4f),k+5f);lineTo(s*(edge+4f),k+5f) }
                    } else {
                        moveTo(k.toFloat(),s*edge.toFloat())
                        quadTo(k+5f,s*(edge+bump*2),k+10f,s*edge.toFloat())
                        if(level==4) { moveTo(k+5f,s*(edge-4f));lineTo(k+5f,s*(edge+4f)) }
                    }
                }
            }
            for(i in listOf(-1,1)) for(j in listOf(-1,1)) {
                val a=i*217f
                val b=j*307f
                moveTo(a,b-10);lineTo(a+8,b);lineTo(a,b+10);lineTo(a-8,b);close()
                if(level==4) addCircle(a,b,13f,Path.Direction.CW)
            }
        }
    } }
    private val glint=LinearGradient(-76f,0f,76f,0f,intArrayOf(0x00ffffff,0x5537faff,
        0xddffffff.toInt(),0x77ffd0fd,0x00ffffff),null,Shader.TileMode.CLAMP)
    private val liquid=listOf("silver","gold").map { name ->
        val bitmap=context.assets.open("liquid-$name.webp").use { BitmapFactory.decodeStream(it) }
        BitmapShader(bitmap,Shader.TileMode.MIRROR,Shader.TileMode.MIRROR)
    }
    private val plates=listOf(
        intArrayOf(0xffa5b3ca.toInt(),0xfff9fdff.toInt(),0xffbcc9d9.toInt(),0xffedf5ff.toInt(),0xff97a8c2.toInt()),
        intArrayOf(0xffd49827.toInt(),0xfffff2ad.toInt(),0xfff9c24a.toInt(),0xffffdf82.toInt(),0xffde9d2b.toInt())
    ).map { LinearGradient(-232f,190f,205f,306f,it,null,Shader.TileMode.MIRROR) }
    private fun finish(c:Canvas,x:Float,y:Float,sweep:Float) {
        val level=medal.level
        if(level==0) return
        if(rainbow) {
            val light=sin(sweep*2*PI).toFloat()
            shift.setRotate(-31f+14f*x)
            shift.postTranslate(400f*x+185f*light,260f*y)
            glint.setLocalMatrix(shift)
            c.drawRoundRect(panel,53f,53f,paint(0xaaffffff.toInt(),glint))
            val flash=(abs(x)*.85f+abs(y)*.45f).coerceAtMost(1f)
            for(k in 1..4) {
                val edge=paint(Color.WHITE,spectrum,4f+k*(5f+flash*5f))
                edge.alpha=((6+flash*13)*(5-k)).toInt()
                c.drawRoundRect(panel,53f,53f,edge)
            }
            c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,glint,7f))
        }
        val frame=frames[level]
        c.drawPath(frame,paint(0x78271c2e,null,if(level>=3) 2f else 3f))
        c.save()
        c.translate(.6f,1.1f)
        c.drawPath(frame,paint(0xdfffffff.toInt(),if(rainbow) glint else null,1.4f))
        c.restore()
    }
    fun edge(c:Canvas,z:Float) {
        c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,relief[metalIndex]))
    }
    fun face(c:Canvas,front:Boolean,x:Float,y:Float,sweep:Float) {
        shift.setRotate(x*27+y*18)
        shift.postTranslate(260*x,360*y)
        foil.setLocalMatrix(shift)
        shift.setRotate(-16f+32*y)
        shift.postTranslate(-410*x+180*y,180*y)
        beam.setLocalMatrix(shift)
        if(secretMetal) {
            val field=rays[medal.level].value
            val drift=sin(sweep*2*PI).toFloat()
            shift.setTranslate(-320f,-404f)
            shift.postRotate(x*6f+drift*2f)
            shift.postTranslate(28f*x,25f*y-22f)
            field.setLocalMatrix(shift)
            c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,field))
            shift.setRotate(-26f+18f*y)
            shift.postTranslate(380f*x+210f*drift,240f*y)
            glint.setLocalMatrix(shift)
            c.drawRoundRect(panel,53f,53f,paint(0x72ffffff,glint))
            c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,glint,6f))
        } else if(rainbow) {
            val phase=sweep*2*PI
            val flow=liquid[medal.level-3]
            val drift=sin(phase).toFloat()
            val rise=cos(phase).toFloat()
            shift.setTranslate(-384f,-512f)
            shift.postScale(.80f,.80f)
            shift.postRotate(5f*drift+9f*x-5f*y)
            shift.postTranslate(62f*x+15f*drift,52f*y+18f*rise)
            flow.setLocalMatrix(shift)
            c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,flow))
            shift.setRotate(x*48f+16*drift)
            shift.postTranslate(x*380+95*drift,y*350+65*rise)
            spectrum.setLocalMatrix(shift)
            shift.setTranslate(-x*320+205*rise,270*drift-250*y)
            glow.setLocalMatrix(shift)
            c.drawRoundRect(panel,53f,53f,paint(0x95ffffff.toInt(),glow))
            c.drawRoundRect(panel,53f,53f,paint(0x55ffffff,beam))
        } else {
            c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,foil))
            c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,beam))
            c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,fibers))
            currents(c,sweep)
        }
        val metal=tints[metalIndex]
        shift.setRotate(x*35f+y*15f)
        shift.postTranslate(x*310f,y*330f)
        metal.setLocalMatrix(shift)
        c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,metal).apply {
            alpha=if(secretMetal) 42 else if(rainbow) 38 else 222
        })
        c.drawRoundRect(panel,53f,53f,paint(Color.WHITE,grain))
        finish(c,x,y,sweep)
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
        val plate=if(rainbow) plates[medal.level-3] else null
        if(plate!=null) {
            shift.setTranslate(150*x-55*y,0f)
            plate.setLocalMatrix(shift)
        }
        val lettering=if(rainbow) 0xff141525.toInt() else Color.WHITE
        c.drawRoundRect(-222f,192f,222f,245f,18f,18f,paint(if(rainbow) Color.WHITE else dark,plate))
        c.drawRoundRect(-222f,249f,222f,300f,18f,18f,p)
        if(rainbow) {
            c.drawRoundRect(-222f,192f,222f,245f,18f,18f,paint(0x94241d31.toInt(),null,1.6f))
            c.drawRoundRect(-222f,249f,222f,300f,18f,18f,p)
        }
        text(c,medal.metal,0f,227f,21f,.18f,lettering)
        text(c,"RUNTASTIC",-146f,281f,15f,.24f,lettering)
        text(c,if(medal.serial==0) "DEMO" else "NO. "+medal.serial,156f,281f,15f,.21f,lettering)
        if(medal.count>1) {
            c.drawRoundRect(115f,-321f,222f,-261f,28f,28f,paint(dark))
            text(c,"×"+medal.count,168f,-278f,32f,0f,Color.WHITE)
        }
    }
    fun emblem(c:Canvas,front:Boolean,z:Float,x:Float,y:Float) {
        c.translate(0f,if(front) -72f else -237f)
        if(front) c.scale(.77f,.77f) else c.scale(.23f,.23f)
        val race=medal.family=="RACES"
        if(!race) c.rotate(22f)
        c.translate((15-z)*1.3f,(15-z)*.77f)
        val icon=if(race) disc else star
        val alloy=relief[metalIndex]
        shift.setRotate(x*30f-y*20f)
        shift.postTranslate(x*240f,y*210f)
        alloy.setLocalMatrix(shift)
        if(z==5f) {
            c.save()
            c.translate(4f-x*6,8f+y*8)
            c.drawPath(icon,paint(0x45312a59))
            c.restore()
        }
        if(race) {
            c.drawPath(ribbon,paint(Color.WHITE,alloy))
            c.drawPath(ribbon,paint(0x90282030.toInt(),null,3f))
        }
        c.drawPath(icon,paint(Color.WHITE,alloy))
        if(z<15f) return
        if(rainbow) {
            c.drawPath(icon,paint(0x85ffffff.toInt(),spectrum))
            c.drawPath(icon,paint(Color.WHITE,glint))
        }
        c.drawPath(icon,paint(0x63231c32,null,6f))
        c.drawPath(icon,paint(0xeeffffff.toInt(),null,2f))
        if(race) {
            c.drawCircle(0f,61f,94f,paint(0x8f382730.toInt(),null,4f))
            c.drawCircle(0f,61f,89f,paint(0xadffffff.toInt(),null,2f))
            text(c,medal.title.substringBefore(' '),0f,103f,99f,0f,0xcb302336.toInt())
        }
    }
}
