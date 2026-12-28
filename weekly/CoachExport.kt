package explorer

import android.app.Activity
import android.content.Intent
import android.os.Bundle
import android.widget.*
import java.time.ZoneId
import java.time.format.DateTimeFormatter

class CoachExport:Activity() {
    override fun onCreate(state:Bundle?) {
        super.onCreate(state)
        if(state!=null) return
        val pick=Intent(Intent.ACTION_CREATE_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type="text/plain"
            putExtra(Intent.EXTRA_TITLE,intent.getStringExtra("name"))
        }
        try { startActivityForResult(pick,1) } catch(e:Exception) { done(false) }
    }
    private fun done(saved:Boolean) {
        Toast.makeText(this,if(saved) "Workout saved. Attach the text file to your coach chat." else "Could not save workout. Try a different folder.",Toast.LENGTH_LONG).show()
        finish()
    }
    override fun onActivityResult(code:Int,result:Int,data:Intent?) {
        super.onActivityResult(code,result,data)
        val uri=data?.data
        if(result!=RESULT_OK || uri==null) { finish(); return }
        val report=intent.getStringExtra("report") ?: return done(false)
        Thread {
            val ok=runCatching {
                requireNotNull(contentResolver.openOutputStream(uri,"wt")).bufferedWriter(Charsets.UTF_8).use { it.write(report) }
            }.isSuccess
            runOnUiThread { done(ok) }
        }.start()
    }
    companion object {
        fun save(button:TextView,run:Run,corrected:Double?) {
            button.isEnabled=false
            Thread {
                val result=runCatching { CoachReport.render(run,corrected) }
                button.post {
                    button.isEnabled=true
                    if(button.isAttachedToWindow) try {
                        val stamp=run.start.atZone(ZoneId.systemDefault()).format(DateTimeFormatter.ofPattern("uuuu-MM-dd-HHmmss"))
                        button.context.startActivity(Intent(button.context,CoachExport::class.java)
                            .putExtra("name","Runtastic-$stamp.txt").putExtra("report",result.getOrThrow()))
                    } catch(e:Exception) {
                        Toast.makeText(button.context,"Could not export this workout",Toast.LENGTH_LONG).show()
                    }
                }
            }.start()
        }
    }
}
