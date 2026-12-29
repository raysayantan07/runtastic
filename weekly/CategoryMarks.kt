package explorer

import android.graphics.Matrix
import android.graphics.Path
import android.graphics.RectF

// Paths are built once per renderer. Keep the cutouts open through every relief layer.
internal class CategoryMarks {
    private fun mark(span:Float, draw:Path.()->Unit)=Path().apply {
        draw()
        val bounds=RectF()
        computeBounds(bounds,true)
        val scale=span/maxOf(bounds.width(),bounds.height())
        transform(Matrix().apply {
            setTranslate(-bounds.centerX(),-bounds.centerY())
            postScale(scale,scale)
        })
    }
    private val road=mark(306f) {
        moveTo(0f,0f);lineTo(304f,0f);lineTo(304f,171f)
        lineTo(152f,19f);lineTo(0f,171f);close()
        moveTo(114f,77f);lineTo(146f,77f);lineTo(124f,311f);lineTo(1f,311f);close()
        moveTo(159f,77f);lineTo(192f,77f);lineTo(304f,311f);lineTo(181f,311f);close()
    }
    private val distance=mark(350f) {
        moveTo(85f,40f);lineTo(190f,1f);quadTo(196f,-1f,197f,5f)
        lineTo(215f,80f);quadTo(217f,88f,209f,85f)
        lineTo(85f,49f);quadTo(77f,45f,85f,40f);close()
        moveTo(49f,74f);quadTo(50f,67f,57f,70f);lineTo(160f,109f)
        quadTo(167f,114f,160f,119f);lineTo(42f,172f)
        quadTo(34f,175f,35f,166f);close()
        moveTo(91f,199f);lineTo(219f,132f);quadTo(225f,130f,226f,136f)
        lineTo(262f,291f);quadTo(263f,300f,255f,296f)
        lineTo(91f,209f);quadTo(83f,204f,91f,199f);close()
        moveTo(25f,239f);quadTo(26f,231f,33f,236f);lineTo(219f,351f)
        quadTo(226f,358f,217f,360f);lineTo(6f,405f)
        quadTo(-1f,407f,0f,400f);close()
    }
    private val lifetime=mark(338f) {
        fillType=Path.FillType.EVEN_ODD
        moveTo(0f,-258f);lineTo(224f,-129f);lineTo(224f,129f)
        lineTo(0f,258f);lineTo(-224f,129f);lineTo(-224f,-129f);close()
        moveTo(0f,-171f)
        cubicTo(14f,-78f,35f,-54f,129f,-42f)
        cubicTo(42f,-31f,13f,-1f,8f,67f)
        lineTo(0f,258f);lineTo(-8f,67f)
        cubicTo(-13f,-1f,-42f,-31f,-129f,-42f)
        cubicTo(-35f,-54f,-14f,-78f,0f,-171f);close()
    }
    private val workouts=mark(380f) {
        addCircle(0f,-92f,43f,Path.Direction.CW)
        moveTo(-170f,-135f);lineTo(-98f,-135f);lineTo(-159f,-32f)
        lineTo(-49f,-32f);lineTo(0f,57f);lineTo(49f,-32f)
        lineTo(159f,-32f);lineTo(98f,-135f);lineTo(170f,-135f)
        lineTo(222f,-45f);cubicTo(243f,-10f,217f,28f,184f,28f)
        lineTo(89f,28f);lineTo(32f,136f);lineTo(-32f,136f)
        lineTo(-89f,28f);lineTo(-184f,28f)
        cubicTo(-217f,28f,-243f,-10f,-222f,-45f);close()
    }
    private val runtastic=mark(294f) {
        moveTo(0f,0f);lineTo(24f,0f);lineTo(24f,10f);lineTo(14f,10f)
        lineTo(24f,14f);lineTo(24f,24f);lineTo(14f,24f);lineTo(10f,14f)
        lineTo(10f,24f);lineTo(0f,24f);lineTo(0f,8f);lineTo(10f,4f)
        lineTo(0f,4f);close()
    }
    fun get(family:String):Path?=when(family) {
        "SINGLE RUN" -> road
        "YEARLY DISTANCE" -> distance
        "LIFETIME" -> lifetime
        "YEARLY WORKOUTS" -> workouts
        "RUNTASTIC" -> runtastic
        else -> null
    }
}
