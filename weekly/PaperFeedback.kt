package explorer

import android.media.AudioAttributes
import android.media.SoundPool
import android.view.HapticFeedbackConstants
import android.view.View
import kotlin.math.*

internal class PaperFeedback(private val view:View) {
    private var pool:SoundPool?=null
    private var sound=0
    fun attach() {
        try {
            val attrs=AudioAttributes.Builder().setUsage(AudioAttributes.USAGE_ASSISTANCE_SONIFICATION)
                .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION).build()
            val player=SoundPool.Builder().setMaxStreams(3).setAudioAttributes(attrs).build()
            pool=player
            view.context.assets.openFd("paper.wav").use { sound=player.load(it,1) }
        } catch(_:java.io.IOException) { detach() }
          catch(_:RuntimeException) { detach() }
    }
    fun detach() {
        pool?.release()
        pool=null
        sound=0
    }
    fun flip(speed:Float) {
        view.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
        if(sound==0 || !view.isSoundEffectsEnabled) return
        val force=sqrt((abs(speed)/12f).coerceIn(0f,1f))
        val gain=.065f+.115f*force
        pool?.play(sound,gain,gain,1,0,.84f+.39f*force)
    }
}
