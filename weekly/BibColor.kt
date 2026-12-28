package explorer

import kotlin.math.*

// Group neighboring hues across shadows and highlights. The central number
// panel carries more weight than the sponsor logos at the paper's edges.
object BibColor {
    fun pick(pixels:IntArray,w:Int,h:Int,fallback:Int):Int {
        val n = 36
        val votes = DoubleArray(n)
        val red = DoubleArray(n)
        val green = DoubleArray(n)
        val blue = DoubleArray(n)
        var neutral = 0.0
        var mass = 0.0
        for(i in pixels.indices) {
            val c = pixels[i]
            if(c ushr 24 < 160) continue
            val x = (i%w+.5)/w-.5
            val y = (i/w+.5)/h-.5
            val weight = 1.0+2.0*(1-4*x*x)*(1-4*y*y)
            val r = c ushr 16 and 255
            val g = c ushr 8 and 255
            val b = c and 255
            val high = maxOf(r,g,b)
            val range = high-minOf(r,g,b)
            mass += weight
            neutral += weight*(.3*r+.59*g+.11*b)
            if(high<45 || range<24 || range<high*.16) continue
            val hue = when(high) {
                r -> (g-b).toDouble()/range
                g -> 2.0+(b-r).toDouble()/range
                else -> 4.0+(r-g).toDouble()/range
            }
            val bin = (round(hue*6).toInt()+n)%n
            val v = weight*(.45+.55*range/high)
            votes[bin]+=v
            red[bin]+=r*v
            green[bin]+=g*v
            blue[bin]+=b*v
        }
        if(mass==0.0) return fallback
        fun total(a:DoubleArray,k:Int) = a[k]+.8*(a[(k+n-1)%n]+a[(k+1)%n])+
            .35*(a[(k+n-2)%n]+a[(k+2)%n])
        var best = 0
        for(k in 1 until n) if(total(votes,k)>total(votes,best)) best=k
        val score = total(votes,best)
        if(score < mass*.025) {
            val gray = (neutral/mass).roundToInt().coerceIn(65,153)
            return -0x1000000 or (gray*0x010101)
        }
        fun channel(a:DoubleArray) = (total(a,best)/score).roundToInt().coerceIn(0,255)
        return -0x1000000 or (channel(red) shl 16) or (channel(green) shl 8) or channel(blue)
    }
}
