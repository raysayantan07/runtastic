package explorer

import android.graphics.*
import android.view.View
import java.util.concurrent.Executors

// One worker owns its paints and shaders. The view only sees completed images.
internal class CardCache(private val view:View) {
    private val images=android.util.LruCache<Medal,Bitmap>(24)
    private val pending=mutableSetOf<Medal>()
    private val worker=Executors.newSingleThreadExecutor()
    private val art by lazy { Silver(view.context.applicationContext) }
    private val bounds=RectF(-260f,-350f,260f,350f)
    private val paint=Paint(Paint.FILTER_BITMAP_FLAG or Paint.ANTI_ALIAS_FLAG)
    fun get(m:Medal):Bitmap? {
        images.get(m)?.let { return it }
        if(!worker.isShutdown && pending.add(m)) worker.execute {
            if(worker.isShutdown) return@execute
            val image=Bitmap.createBitmap(364,490,Bitmap.Config.ARGB_8888)
            val canvas=Canvas(image)
            canvas.translate(182f,245f)
            canvas.scale(.7f,.7f)
            art.medal=m
            art.face(canvas,true,0f,0f,.18f,bake=true)
            art.emblem(canvas,true,15f,0f,0f)
            image.prepareToDraw()
            view.post {
                pending.remove(m)
                if(!worker.isShutdown) {
                    images.put(m,image)
                    view.invalidate()
                }
            }
        }
        return null
    }
    fun draw(canvas:Canvas,image:Bitmap,alpha:Float) {
        paint.alpha=(255*alpha.coerceIn(0f,1f)).toInt()
        canvas.drawBitmap(image,null,bounds,paint)
    }
    fun close() {
        worker.shutdownNow()
        images.evictAll()
    }
}
