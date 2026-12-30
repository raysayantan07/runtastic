package explorer

import android.os.SystemClock
import android.view.HapticFeedbackConstants
import android.view.View

internal class CardHaptics(private val host:View):Runnable {
    private val ticks=CardTicks()
    private var scheduled=false

    fun crossed(from:Int,to:Int) {
        if(from==to) return
        ticks.crossed(from,to)
        if(!scheduled) scheduled=host.post(this)
    }

    override fun run() {
        scheduled=false
        if(!host.isShown || !host.hasWindowFocus()) return clear()
        val delay=ticks.drain(SystemClock.uptimeMillis()) { pulse(host) }
        if(delay>=0L) scheduled=host.postDelayed(this,delay)
    }

    fun clear() {
        host.removeCallbacks(this)
        scheduled=false
        ticks.clear()
    }

    companion object {
        fun pulse(view:View) {
            // Use the attached window, independent of the embedded Compose
            // AndroidView's feedback flag. Android applies user touch settings.
            val window=view.rootView
            if(!window.performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY))
                sectionTick(window)
        }
    }
}
