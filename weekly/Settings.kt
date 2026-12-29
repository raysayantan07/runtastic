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
        private const val DISTANCES = 503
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
        val title=LinearLayout(this).apply {
            gravity=Gravity.CENTER_VERTICAL
            addView(label("SETTINGS",46,Color.WHITE,true),LinearLayout.LayoutParams(0,-2,1f))
        }
        val badge=label("●  UPDATE",14,GOLD,true).apply {
            visibility=View.GONE
            gravity=Gravity.CENTER
            minHeight=dp(48)
            minWidth=dp(98)
            contentDescription="Update available. Go to Software Update."
        }
        title.addView(badge)
        page.add(title,12)
        page.add(label("MILESTONE CARD THEME",16,GOLD,true),24)
        val themes=getSharedPreferences("card-theme",MODE_PRIVATE)
        val row=LinearLayout(this).apply {
            background=shape(0xff1c1c22.toInt(),30)
            setPadding(dp(4),dp(4),dp(4),dp(4))
        }
        val choices=listOf(label("ARCANE",19,Color.WHITE,true),label("LEGACY",19,Color.WHITE,true))
        fun select(arcane:Boolean) {
            choices.forEachIndexed { i,v ->
                v.isSelected=(i==0)==arcane
                v.background=shape(if(v.isSelected) GOLD else Color.TRANSPARENT,28)
                v.setTextColor(if(v.isSelected) Color.BLACK else Color.WHITE)
            }
        }
        choices.forEachIndexed { i,v ->
            v.gravity=Gravity.CENTER
            v.setOnClickListener {
                themes.edit().putBoolean("arcane",i==0).apply()
                select(i==0)
                it.performHapticFeedback(HapticFeedbackConstants.CLOCK_TICK)
            }
            row.addView(v,LinearLayout.LayoutParams(0,dp(48),1f))
        }
        select(themes.getBoolean("arcane",true))
        page.add(row,10)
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
        card(DISTANCES,"DISTANCE EDITS","Corrected distances and workout start times. Restore after clearing app data or changing phones.")
        status = label("Choose where to save each ZIP. Backups are unencrypted, so keep them somewhere private.",14,0xffb6b6ba.toInt()).apply {
            accessibilityLiveRegion = View.ACCESSIBILITY_LIVE_REGION_POLITE
        }
        page.add(status,18)
        software(page,badge,scroll)
        setContentView(scroll)
        if(state==null) {
            page.translationX = resources.displayMetrics.widthPixels*(if(intent.getBooleanExtra("left",false)) -1f else 1f)
            page.animate().translationX(0f).setDuration(300).start()
        }
    }
    private var transfer:Updates.Download?=null
    private var awaiting:ReleaseInfo?=null
    private var visible=false
    private lateinit var redraw:()->Unit
    private lateinit var message:TextView
    private fun mb(bytes:Long)=String.format(java.util.Locale.US,"%.1f MB",bytes/1048576.0)
    private fun stamp(ms:Long)=if(ms==0L) "Never" else java.text.DateFormat.getDateTimeInstance(
        java.text.DateFormat.MEDIUM,java.text.DateFormat.SHORT).format(java.util.Date(ms))
    private fun software(page:LinearLayout,badge:TextView,scroll:ScrollView) {
        val prefs=Updates.prefs(this)
        val installed=Updates.installed(this)
        val panel=column().apply {
            background=shape(0xff1b1b1d.toInt(),22)
            setPadding(dp(19),dp(18),dp(19),dp(18))
        }
        fun action(title:String,primary:Boolean=false)=label(title,17,if(primary) Color.BLACK else GOLD,true).apply {
            minHeight=dp(48)
            gravity=Gravity.CENTER
            background=if(primary) shape(GOLD,40) else shape(Color.TRANSPARENT,40).apply { setStroke(dp(1),GOLD) }
        }
        val heading=label("SOFTWARE UPDATE",25,Color.WHITE,true)
        val summary=label("",15,0xffccccce.toInt())
        val availability=label("",17,GOLD,true)
        val check=action("CHECK FOR UPDATES")
        val toggle=Switch(this).apply {
            text="Automatic checks"
            textSize=16f
            minHeight=dp(48)
            setTextColor(Color.WHITE)
            isChecked=prefs.getBoolean("auto",true)
            thumbTintList=android.content.res.ColorStateList(arrayOf(intArrayOf(android.R.attr.state_checked),intArrayOf()),intArrayOf(GOLD,Color.GRAY))
            setOnCheckedChangeListener { _,enabled -> prefs.edit().putBoolean("auto",enabled).apply() }
        }
        val notes=label("",15,0xffdfdfe1.toInt()).apply { visibility=View.GONE }
        val expand=action("VIEW RELEASE NOTES")
        val install=action("DOWNLOAD AND INSTALL",true)
        val bar=ProgressBar(this,null,android.R.attr.progressBarStyleHorizontal).apply {
            progressTintList=android.content.res.ColorStateList.valueOf(GOLD)
            visibility=View.GONE
        }
        message=label("",14,Color.WHITE).apply { accessibilityLiveRegion=View.ACCESSIBILITY_LIVE_REGION_POLITE }
        panel.add(heading)
        panel.add(availability,10)
        panel.add(summary,8)
        panel.add(toggle,8)
        panel.add(check,8)
        panel.add(expand,10)
        panel.add(notes,12)
        panel.add(install,10)
        panel.add(bar,12)
        panel.add(message,6)
        page.add(panel,22)
        badge.setOnClickListener { scroll.smoothScrollTo(0,panel.top) }
        expand.setOnClickListener {
            val open=notes.visibility!=View.VISIBLE
            android.transition.TransitionManager.beginDelayedTransition(panel,android.transition.AutoTransition().setDuration(180))
            notes.visibility=if(open) View.VISIBLE else View.GONE
            expand.text=if(open) "HIDE RELEASE NOTES" else "VIEW RELEASE NOTES"
        }
        check.setOnClickListener {
            message.text=""
            Updates.check(this,true)
            redraw()
        }
        redraw={
            val r=Updates.latest(this)
            val newer=r!=null && r.code>installed.longVersionCode
            val retry=prefs.getLong("retry",0)
            val error=prefs.getString("error",null)
            val busy=Updates.busy()
            if(newer && badge.visibility!=View.VISIBLE) {
                badge.alpha=0f
                badge.visibility=View.VISIBLE
                badge.animate().alpha(1f).setDuration(180).start()
            } else if(!newer) badge.visibility=View.GONE
            heading.setTextColor(if(newer) GOLD else Color.WHITE)
            availability.text=when {
                busy -> "CHECKING…"
                newer -> "UPDATE AVAILABLE"
                error!=null -> "CHECK FAILED"
                r!=null -> "UP TO DATE"
                prefs.contains("checked") -> "NO RELEASE AVAILABLE"
                else -> "READY TO CHECK"
            }
            summary.text=buildString {
                appendLine("Installed   ${installed.versionName}")
                appendLine("Latest   ${r?.version ?: "—"}")
                append("Last checked   "+stamp(prefs.getLong("checked",0)))
                if(r!=null) append("\n${r.date}   ·   ${mb(r.size)}")
                if(error!=null) append("\n$error")
                if(retry>System.currentTimeMillis()) append("\nRetry after "+stamp(retry))
            }
            check.isEnabled=!busy && transfer==null
            check.alpha=if(check.isEnabled) 1f else .5f
            notes.text=r?.notes.orEmpty()
            expand.visibility=if(r==null) View.GONE else View.VISIBLE
            if(r==null) notes.visibility=View.GONE
            install.visibility=if(newer || transfer!=null) View.VISIBLE else View.GONE
            install.text=if(transfer==null) "DOWNLOAD AND INSTALL" else "CANCEL DOWNLOAD"
            bar.visibility=if(transfer==null) View.GONE else View.VISIBLE
            install.setOnClickListener {
                val active=transfer
                if(active!=null) {
                    active.cancel()
                    message.text="Canceling…"
                } else if(r!=null && newer) {
                    val job=Updates.Download(r)
                    transfer=job
                    bar.progress=0
                    message.text="Preparing download…"
                    redraw()
                    Thread {
                        val result=runCatching {
                            job.fetch(applicationContext) { bytes ->
                                val pct=(bytes*100/r.size).toInt()
                                runOnUiThread {
                                    if(transfer===job && !job.cancelled) {
                                        bar.progress=pct
                                        message.text=if(pct==100) "Verifying APK…" else "$pct%   ·   ${mb(bytes)} / ${mb(r.size)}"
                                    }
                                }
                            }
                        }
                        runOnUiThread {
                            if(!isDestroyed && !isFinishing) {
                                transfer=null
                                redraw()
                                val failure=result.exceptionOrNull()
                                when {
                                    job.cancelled -> message.text="Download canceled."
                                    failure is IllegalArgumentException || failure is IllegalStateException -> message.text=failure.message
                                    failure!=null -> message.text="Download interrupted. Check storage and connection, then retry."
                                    !visible -> message.text="Verified. Tap Download and Install to continue."
                                    else -> installVerified(r,result.getOrThrow())
                                }
                            }
                        }
                    }.start()
                }
            }
        }
        Updates.listen(redraw)
        redraw()
    }
    private fun installVerified(r:ReleaseInfo,file:File) {
        if(!packageManager.canRequestPackageInstalls()) {
            android.app.AlertDialog.Builder(this).setTitle("Allow Runtastic updates?")
                .setMessage("Android requires permission to install this verified GitHub release. Enable Allow from this source for Runtastic. Android will still ask you to confirm the update.")
                .setNegativeButton("Cancel",null)
                .setPositiveButton("Open settings") { _,_ ->
                    awaiting=r
                    try { startActivityForResult(Intent(android.provider.Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                        Uri.parse("package:$packageName")),701) }
                    catch(e:Exception) { awaiting=null; message.text="Open Android Settings › Install unknown apps › Runtastic." }
                }.show()
            return
        }
        try {
            val uri=updateUri(this,file)
            val intent=Intent(Intent.ACTION_INSTALL_PACKAGE,uri).apply {
                addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
                putExtra(Intent.EXTRA_RETURN_RESULT,true)
            }
            message.text="Confirm the update in Android."
            startActivityForResult(intent,702)
        } catch(e:Exception) { message.text="Android could not open the installer. Retry the update." }
    }
    override fun onResume() {
        super.onResume()
        visible=true
        if(::redraw.isInitialized) redraw()
    }
    override fun onPause() { visible=false; super.onPause() }
    override fun onDestroy() {
        transfer?.cancel()
        if(::redraw.isInitialized) Updates.forget(redraw)
        super.onDestroy()
    }
    private fun choose(code:Int) {
        if(writing) return
        val name = when(code) { PLAN -> "workout-plans"; DISTANCES -> "distance-edits"; else -> "my-races" }
        val pick = Intent(if(code>DISTANCES) Intent.ACTION_OPEN_DOCUMENT else Intent.ACTION_CREATE_DOCUMENT).apply {
            addCategory(Intent.CATEGORY_OPENABLE)
            type = "application/zip"
            if(code<=DISTANCES) putExtra(Intent.EXTRA_TITLE,"Runtastic-$name-${LocalDate.now()}.zip")
        }
        try { startActivityForResult(pick,code) }
        catch (_:android.content.ActivityNotFoundException) { status.text="No file picker available." }
    }
    override fun onActivityResult(code:Int,result:Int,data:Intent?) {
        super.onActivityResult(code,result,data)
        if(code==702) {
            message.text=if(result==RESULT_OK) "Update installed." else "Installation canceled or declined. Your existing app is unchanged."
            return
        }
        if(code==701) {
            val r=awaiting
            awaiting=null
            if(!packageManager.canRequestPackageInstalls()) message.text="Installation permission denied. You can retry later."
            else if(r==null) message.text="Permission granted. Tap Download and Install again."
            else {
                val file=File(Updates.folder(this),"${r.code}.apk")
                message.text="Checking saved APK…"
                Thread {
                    val ok=runCatching { Updates.verify(applicationContext,r,file) }.isSuccess
                    runOnUiThread {
                        if(!isDestroyed && !isFinishing) {
                            if(ok && visible) installVerified(r,file)
                            else message.text="Tap Download and Install again to retry."
                        }
                    }
                }.start()
            }
            return
        }
        if(code !in listOf(PLAN,RACES,DISTANCES,PLAN+100,RACES+100,DISTANCES+100)) return
        val dest = data?.data
        if(result!=RESULT_OK || dest==null) { status.text="Backup canceled."; return }
        if(code>DISTANCES) {
            if(code==DISTANCES+100) {
                android.app.AlertDialog.Builder(this)
                    .setTitle("Restore distance edits?")
                    .setMessage("Add missing corrections from this ZIP. Existing edits take priority. Only use a backup you trust.")
                    .setNegativeButton("Cancel",null)
                    .setPositiveButton("Merge") { _,_ -> runJob(dest,code) }.show()
                return
            }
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
        val restoring=code>DISTANCES
        writing=true
        buttons.forEach { it.isEnabled=false; it.alpha=.5f }
        status.text=if(restoring) "Checking and applying backup…" else "Saving backup…"
        Thread {
            var refresh=false
            val message = try {
                if(code==DISTANCES || code==DISTANCES+100) {
                    val store=getSharedPreferences("run-distances",MODE_PRIVATE)
                    if(restoring) {
                        val added=requireNotNull(contentResolver.openInputStream(dest)).use {
                            DistanceArchive.merge(it,store.all)
                        }
                        if(added.isNotEmpty()) {
                            saveStores(mapOf("run-distances" to (store.all+added)))
                            refresh=true
                        }
                        "Restored ${added.size} distance edits. Existing edits kept."
                    } else {
                        requireNotNull(contentResolver.openOutputStream(dest,"wt")).use {
                            DistanceArchive.write(it,store.all)
                        }
                        "Distance edits backup saved."
                    }
                } else if(restoring) {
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
