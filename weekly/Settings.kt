package explorer

import android.app.Activity
import android.content.Intent
import android.graphics.*
import android.graphics.drawable.GradientDrawable
import android.net.Uri
import android.os.Bundle
import android.view.*
import android.widget.*
import java.io.*
import java.time.*
import java.util.zip.*
import org.json.*

class Settings : Activity() {
    companion object {
        private const val PLAN = 501
        private const val RACES = 502
        private const val GOLD = 0xffffd526.toInt()
        @JvmStatic fun gear(): (android.content.Context)->View = { ctx ->
            object:View(ctx) {
                init { contentDescription="Settings" }
                private val paint=Paint(Paint.ANTI_ALIAS_FLAG).apply {
                    color=Color.WHITE
                    style=Paint.Style.STROKE
                    strokeWidth=2.1f
                    strokeJoin=Paint.Join.ROUND
                }
                private val cog=Path().apply {
                    for(i in 0..7) for(j in 0..3) {
                        val a=Math.toRadians(i*45.0+listOf(-16,-10,10,16)[j])
                        val r=if(j==1 || j==2) 13 else 10
                        val x=(r*Math.cos(a)).toFloat()
                        val y=(r*Math.sin(a)).toFloat()
                        if(i+j==0) moveTo(x,y) else lineTo(x,y)
                    }
                    close()
                    addCircle(0f,0f,4f,Path.Direction.CW)
                }
                override fun onMeasure(w:Int,h:Int) {
                    val size=(64*resources.displayMetrics.density).toInt()
                    setMeasuredDimension(resolveSize(size,w),resolveSize(size,h))
                }
                override fun onDraw(canvas:Canvas) {
                    canvas.translate(width/2f,height/2f)
                    val scale=minOf(width,height)/32f
                    canvas.scale(scale,scale)
                    canvas.drawPath(cog,paint)
                }
            }
        }
        @JvmStatic fun open(view:View, target:Int) {
            if(target != -1 && target != 3) return
            val ctx = view.context
            view.performHapticFeedback(HapticFeedbackConstants.VIRTUAL_KEY)
            ctx.startActivity(Intent(ctx, Settings::class.java).putExtra("left",target == -1))
        }
    }
    private val display by lazy { resources.getFont(0x7f050000) }
    private val buttons = mutableListOf<TextView>()
    private lateinit var status:TextView
    private var writing = false
    private fun dp(n:Int) = (n*resources.displayMetrics.density+.5f).toInt()
    private fun shape(color:Int,r:Int) = GradientDrawable().apply {
        setColor(color)
        cornerRadius = dp(r).toFloat()
    }
    private fun label(s:String,size:Int,color:Int=Color.WHITE,headline:Boolean=false) = TextView(this).apply {
        text = s
        textSize = size.toFloat()
        setTextColor(color)
        if(headline) typeface = this@Settings.display
        includeFontPadding = false
        setLineSpacing(0f,1.08f)
    }
    private fun LinearLayout.add(v:View,gap:Int=0,wide:Boolean=true) {
        addView(v,LinearLayout.LayoutParams(if(wide) -1 else -2,-2).apply { topMargin = dp(gap) })
    }
    private fun column() = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }
    override fun onCreate(state:Bundle?) {
        super.onCreate(state)
        window.statusBarColor = Color.BLACK
        window.navigationBarColor = Color.BLACK
        val page = column().apply { setPadding(dp(22),dp(12),dp(22),dp(38)) }
        val scroll = ScrollView(this).apply {
            setBackgroundColor(Color.BLACK)
            setOnApplyWindowInsetsListener { v, inset ->
                if(android.os.Build.VERSION.SDK_INT < 30) { v.setPadding(inset.systemWindowInsetLeft,inset.systemWindowInsetTop,inset.systemWindowInsetRight,inset.systemWindowInsetBottom); return@setOnApplyWindowInsetsListener inset }
                val bars = inset.getInsets(WindowInsets.Type.systemBars() or WindowInsets.Type.displayCutout())
                v.setPadding(bars.left,bars.top,bars.right,bars.bottom)
                inset
            }
            addView(page)
        }
        page.add(label("‹   BACK",16,GOLD,true).apply {
            gravity = Gravity.CENTER_VERTICAL
            minHeight = dp(48)
            minWidth = dp(88)
            setOnClickListener { if(!writing) finish() }
        },wide=false)
        page.add(label("SETTINGS",46,Color.WHITE,true),12)
        page.add(label("DATA BACKUPS",16,GOLD,true),24)
        fun card(code:Int,title:String,body:String) {
            val panel = column().apply {
                background = shape(0xff1b1b1d.toInt(),22)
                setPadding(dp(19),dp(18),dp(19),dp(18))
            }
            panel.add(label(title,25,Color.WHITE,true))
            panel.add(label(body,15,0xffccccce.toInt()),8)
            val save = label("BACK UP",17,Color.BLACK,true).apply {
                gravity = Gravity.CENTER
                minHeight = dp(48)
                background = shape(GOLD,40)
                contentDescription = "Back up "+title.lowercase()
                setOnClickListener { choose(code) }
            }
            buttons.add(save)
            panel.add(save,16)
            val applyBackup=label("APPLY BACKUP",17,GOLD,true).apply {
                gravity=Gravity.CENTER
                minHeight=dp(48)
                background=shape(Color.TRANSPARENT,40).apply { setStroke(dp(1),GOLD) }
                contentDescription="Apply backup for "+title.lowercase()
                setOnClickListener { choose(code+100) }
            }
            buttons.add(applyBackup)
            panel.add(applyBackup,10)
            page.add(panel,14)
        }
        card(PLAN,"WORKOUT PLANS","Saved plans, schedule changes, breaks and completion marks.")
        card(RACES,"MY RACES","Race details, finish times, bibs and saved race photos.")
        status = label("Choose where to save each ZIP. Backups are unencrypted, so keep them somewhere private.",14,0xffb6b6ba.toInt()).apply {
            accessibilityLiveRegion = View.ACCESSIBILITY_LIVE_REGION_POLITE
        }
        page.add(status,18)
        setContentView(scroll)
        if(state==null) {
            page.translationX = resources.displayMetrics.widthPixels*(if(intent.getBooleanExtra("left",false)) -1f else 1f)
            page.animate().translationX(0f).setDuration(300).start()
        }
    }
    private fun choose(code:Int) {
        if(writing) return
        val name = if(code==PLAN) "workout-plans" else "my-races"
        val pick = Intent(if(code>RACES) Intent.ACTION_OPEN_DOCUMENT else Intent.ACTION_CREATE_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "application/zip"
            if(code<=RACES) putExtra(Intent.EXTRA_TITLE,"Runtastic-$name-${LocalDate.now()}.zip")
        }
        try { startActivityForResult(pick,code) }
        catch (_:android.content.ActivityNotFoundException) { status.text="No file picker available." }
    }
    override fun onActivityResult(code:Int,result:Int,data:Intent?) {
        super.onActivityResult(code,result,data)
        if(code !in listOf(PLAN,RACES,PLAN+100,RACES+100)) return
        val dest = data?.data
        if(result!=RESULT_OK || dest==null) { status.text="Backup canceled."; return }
        if(code>RACES) {
            val category=if(code==PLAN+100) "workout plans and completion marks" else "races and race photos"
            android.app.AlertDialog.Builder(this)
                .setTitle("Apply backup?")
                .setMessage("This replaces all current $category. Only use a ZIP you trust. Back up your current data first if you want to keep it.")
                .setNegativeButton("Cancel",null)
                .setPositiveButton("Replace") { _,_ -> runJob(dest,code) }.show()
        } else runJob(dest,code)
    }
    override fun onBackPressed() { if(!writing) super.onBackPressed() }
    private fun runJob(dest:Uri,code:Int) {
        val restoring=code>RACES
        writing=true
        buttons.forEach { it.isEnabled=false; it.alpha=.5f }
        status.text=if(restoring) "Checking and applying backup…" else "Saving backup…"
        Thread {
            var refresh=false
            val message = try {
                if(restoring) {
                    requireNotNull(contentResolver.openInputStream(dest)).use {
                        Restore.apply(it,code==PLAN+100,filesDir,::saveStores)
                    }
                    refresh=true
                    "Backup applied."
                } else {
                export(dest,code)
                if(code==PLAN) "Workout plan backup saved." else "My Races backup saved."
                }
            } catch (_:Exception) {
                if(restoring) "Couldn’t apply backup. Check the ZIP category, file contents and free space." else
                "Backup failed. Discard any incomplete ZIP and try another location."
            }
            runOnUiThread {
                writing=false
                if(refresh) {
                    Toast.makeText(applicationContext,message,Toast.LENGTH_SHORT).show()
                    startActivity(Intent().setClassName(this,"explorer.MainActivity")
                        .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TASK))
                } else if(!isDestroyed && !isFinishing) {
                    buttons.forEach { it.isEnabled=true; it.alpha=1f }
                    status.text=message
                } else Toast.makeText(applicationContext,message,Toast.LENGTH_LONG).show()
            }
        }.start()
    }
    private fun saveStores(next:Stores) {
        val before=next.keys.associateWith { getSharedPreferences(it,MODE_PRIVATE).all }
        fun write(name:String,values:Map<String,*>) {
            val edit=getSharedPreferences(name,MODE_PRIVATE).edit().clear()
            for((key,value) in values) when(value) {
                is String -> edit.putString(key,value)
                is Int -> edit.putInt(key,value)
                is Long -> edit.putLong(key,value)
                is Float -> edit.putFloat(key,value)
                is Boolean -> edit.putBoolean(key,value)
                is Set<*> -> edit.putStringSet(key,value.filterIsInstance<String>().toSet())
                else -> throw IOException()
            }
            check(edit.commit())
        }
        try { next.forEach { (name,values) -> write(name,values) } }
        catch(e:Exception) {
            before.forEach { (name,values) -> runCatching { write(name,values) } }
            throw e
        }
    }
    private fun export(dest:Uri,code:Int) {
        Backup.write(code==PLAN,filesDir,{ getSharedPreferences(it,MODE_PRIVATE).all }) {
            contentResolver.openOutputStream(dest,"wt") ?: throw IOException()
        }
    }
}
