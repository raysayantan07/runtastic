@file:JvmName("TicketBridge")
package explorer
// Compile-only declarations. The actual adapter lives in TicketBridge.smali.
import android.view.View
import java.time.LocalDate
external fun source(page:Any):Int
external fun view(page:Any):View
external fun tap(page:Any, index:Int)
external fun edit(page:Any, index:Int, date:LocalDate)
external fun decorate(mod:Any, layer:(Any)->Unit, selected:Boolean, click:()->Unit, hold:(()->Unit)?):Any
external fun transform(layer:Any, alpha:Float, rotation:Float)
external fun angle():Any
external fun readAngle(state:Any):Float
external fun writeAngle(state:Any, value:Float)
external fun observe(mod:Any, positioned:(Any)->Unit):Any
external fun center(coords:Any):Long
external fun overlay(mod:Any, draw:(Any)->Unit):Any
external fun content(scope:Any):android.graphics.Canvas
external fun extent(scope:Any):Long
external fun setMorning(state:Any, value:Boolean)
external fun distanceRevision(changed:Boolean)
external fun displayYear():Int
external fun selectYear(year:Int)
external fun summaryMap(values:HeatMap):Any
external fun surface(scope:Any):android.graphics.Canvas
external fun density(scope:Any):Float
external fun bounds(coords:Any):FloatArray
external fun finishDay(state:Any)
external fun screenOrigin(coords:Any):Long
external fun translateLayer(layer:Any,x:Float,y:Float)
external fun dialogHost(parent:Any):android.view.Window?
external fun dayLayer(mod:Any,update:(Any)->Unit):Any
external fun dayScale(layer:Any,x:Float,y:Float)
external fun updateUri(context:android.content.Context,file:java.io.File):android.net.Uri
external fun achievementSection(value:Int):Int
external fun completion(plan:Program,today:LocalDate,marks:Map<String,*>,records:Map<*,*>,breaks:List<*>):Pair<Int,Int>
external fun layerWidth(layer:Any):Float
external fun sectionTick(view:android.view.View)

external fun backupState(screen:Any,context:android.content.Context):Stores
external fun openAwards(screen:Any)
external fun screenCards(screen:Any,context:android.content.Context):List<Medal>?

external fun weekDraft(page:Any):List<WeekSession>
external fun replaceDraft(page:Any,days:List<WeekSession>)
external fun workoutTypes():List<String>
external fun multiButton(composer:Any, factory:(android.content.Context)->View,update:(View)->Unit)
external fun multiFields(composer:Any,item:WeekSession,types:List<String>,choose:(Int)->Unit,change:(WeekSession)->Unit,note:(String)->Unit)
external fun updatePlanDay(day:Int,draft:Any,selected:Any?,item:WeekSession)
external fun updateWeekDay(state:Any,item:WeekSession)
external fun acceptsWorkout(type:Int,sport:String,title:String?):Boolean
external fun dayPanel(mod:Any,composer:Any,factory:(android.content.Context)->View,update:(View)->Unit,close:()->Unit)
external fun openSession(callback:Any,date:LocalDate,records:List<SessionRef>,left:Float,top:Float,right:Float,bottom:Float)
external fun strengthView(context:android.content.Context,content:(Any,Int)->Unit):View
external fun drawSet(number:Int,circuit:Circuit,composer:Any)
external fun openDayPlan(state:Any,slot:Int)
external fun editStandalone(page:Any,index:Int,date:LocalDate,days:List<WeekSession>)
external fun dayColor(index:Int):Int
external fun drawDay(index:Int,press:Any,composer:Any)
