package explorer

import android.content.Context
import android.content.res.ColorStateList
import android.graphics.Color
import android.graphics.Typeface
import android.widget.Switch

object Morning {
    @JvmStatic fun factory(): (Context) -> Switch = { context ->
        val density = context.resources.displayMetrics.density
        fun dp(n:Int) = (n*density+.5f).toInt()
        Switch(context).apply {
            text = "Morning runs only"
            textSize = 16f
            typeface = Typeface.DEFAULT_BOLD
            setTextColor(Color.WHITE)
            minHeight = dp(52)
            switchPadding = dp(14)
            setPadding(dp(2),dp(4),dp(2),dp(4))
            val states = arrayOf(intArrayOf(android.R.attr.state_checked),intArrayOf())
            thumbTintList = ColorStateList(states,intArrayOf(0xffffd526.toInt(),0xffdedede.toInt()))
            trackTintList = ColorStateList(states,intArrayOf(0xff977a17.toInt(),0xff555555.toInt()))
            tooltipText = "Runs starting before noon, local time"
        }
    }
    @JvmStatic fun update(state:Any, checked:Boolean): (Switch) -> Unit = { toggle ->
        toggle.setOnCheckedChangeListener(null)
        toggle.isChecked = checked
        toggle.setOnCheckedChangeListener { _, value -> setMorning(state,value) }
    }
}
