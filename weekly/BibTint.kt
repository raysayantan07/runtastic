package explorer

import android.graphics.Bitmap
import java.util.WeakHashMap

object BibTint {
    // Pass the tint to the reel without retaining posters or reading pixels per frame.
    private val colors = WeakHashMap<Bitmap,Int>()
    @JvmStatic fun resolve(bib:Bitmap?, poster:Bitmap, fallback:Int):Int {
        if(bib==null || bib.isRecycled) return fallback
        val tint = try {
            val w = minOf(96,bib.width)
            val h = minOf(96,bib.height)
            val small = Bitmap.createScaledBitmap(bib,w,h,true)
            val pixels = IntArray(w*h)
            try { small.getPixels(pixels,0,w,0,0,w,h) }
            finally { if(small !== bib) small.recycle() }
            BibColor.pick(pixels,w,h,fallback)
        } catch (_:RuntimeException) { fallback }
        synchronized(colors) { colors[poster] = tint }
        return tint
    }
    @JvmStatic fun lookup(poster:Bitmap):Int = synchronized(colors) { colors[poster] ?: 0 }
}
