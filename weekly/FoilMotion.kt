package explorer

import kotlin.math.*

/** Angles in degrees, translation in card widths. */
class FoilMotion {
    class Spring(var value:Float=0f) {
        var speed=0f
        var target=value
        fun advance(dt:Float,held:Boolean):Boolean {
            val k=if(held) 52f else 16f
            val drag=if(held) 1.9f else 1.46f
            val steps=ceil(dt*240).toInt().coerceAtLeast(1)
            val h=dt/steps
            repeat(steps) {
                speed+=(k*k*(target-value)-drag*k*speed)*h
                value+=speed*h
            }
            if(abs(value-target)<.0005f && abs(speed)<.01f) {
                value=target
                speed=0f
                return false
            }
            return true
        }
    }
    val yaw=Spring()
    val pitch=Spring()
    val x=Spring()
    val y=Spring()
    val lift=Spring()
    private val axes=arrayOf(yaw,pitch,x,y,lift)
    private var origin=0f
    private var home=0f
    var held=false
        private set
    fun grab() {
        held=true
        origin=yaw.value
        home=round(origin/180f)*180f
        lift.target=1f
    }
    fun drag(dx:Float,dy:Float) {
        yaw.target=(origin+dx*180).coerceIn(home-180,home+180)
        pitch.target=(-dy*86).coerceIn(-37f,37f)
        x.target=.14f*tanh(dx*2)
        y.target=.16f*tanh(dy*3)
    }
    fun release(vx:Float=0f,cancel:Boolean=false) {
        held=false
        val delta=yaw.target-home
        yaw.target=if(!cancel && abs(delta)>90) home+sign(delta)*180 else home
        yaw.speed=(yaw.speed*.35f+vx*55f).coerceIn(-400f,400f)
        pitch.target=0f
        lift.target=0f
        x.target=0f
        y.target=0f
    }
    fun flip() { yaw.target+=180f }
    fun tick(dt:Float):Boolean {
        var moving=false
        for(axis in axes) moving=axis.advance(dt.coerceIn(0f,.05f),held) || moving
        return moving
    }
}

// A single signed coordinate gives only one row ownership of the tab strip.
class SectionMotion {
    val spring=FoilMotion.Spring()
    fun target(page:Int) = when(page) {
        0, 1 -> -1f // Weekly and Yearly share Training’s section row.
        3 -> 1f
        else -> 0f
    }
    fun amount(position:Float,achievements:Boolean):Float {
        val directed=if(achievements) position else -position
        return ((directed-.12f)/.88f).coerceIn(0f,1.16f)
    }
}

class GalleryMotion {
    val focus=FoilMotion.Spring()
    val spin=FoilMotion.Spring()
    var selected=-1
        private set
    val closing get()=selected>=0 && focus.target==0f
    fun open(index:Int) {
        selected=index
        focus.target=1f
        spin.value=0f
        spin.speed=if(index==0) -350f else 350f
        spin.target=0f
    }
    fun close(yaw:Float,speed:Float) {
        if(selected<0 || closing) return
        focus.target=0f
        spin.value+=yaw
        spin.speed+=speed.coerceIn(-420f,420f)
        val dir=if(kotlin.math.abs(speed)>60) sign(speed) else if(selected==0) -1f else 1f
        spin.target=360f*(round(spin.value/360)+dir)
    }
    fun step(dt:Float):Boolean {
        val moving=focus.advance(dt,false) or spin.advance(dt*.81f,false)
        // An angular spring measured in degrees otherwise spends extra frames
        // chasing a fraction of a pixel after the position spring has settled.
        if(closing && focus.value==0f && focus.speed==0f &&
            abs(spin.value-spin.target)<.1f && abs(spin.speed)<3f) {
            selected=-1
            spin.value=0f
            spin.speed=0f
            spin.target=0f
            return false
        }
        return moving
    }
}

fun subThirty(meters:Double?,seconds:Double?) =
    meters!=null && meters.isFinite() && meters>=5000 && seconds!=null && seconds>0 && seconds<1800

// Position and velocity are measured in card slots and slots per second.
class DeckMotion(var groove:Boolean=false) {

    // Sample the drive along the fan. A card keeps its own spring when
    // crossing the centre or reversing, so changing leaders never jumps.
    private class Follower(var position:Float) {
        var velocity=0f
        var recoil=0f
        var recoilSpeed=0f
        var angle=0f
        var angularSpeed=0f

        fun step(goal:Float,h:Float,rank:Float):Boolean {
            val damping=1.9f-.22f*rank
            val acceleration=46f*46f*(goal-position)-damping*46f*velocity
            velocity+=h*acceleration
            position+=h*velocity
            // Carry a little momentum past the neighbour as the drive brakes.
            val brake=if(acceleration*velocity<0f) -acceleration.coerceIn(-40f,40f) else 0f
            recoilSpeed+=h*(brake*rank*.29f-225f*recoil-12f*recoilSpeed)
            recoil+=h*recoilSpeed
            angularSpeed+=h*(acceleration.coerceIn(-180f,180f)*7f-360f*angle-15f*angularSpeed)
            angle+=h*angularSpeed
            return abs(recoil)>.0005f || abs(recoilSpeed)>.01f || abs(position-goal)>.0005f || abs(velocity)>.01f ||
                abs(angle)>.015f || abs(angularSpeed)>.1f
        }
    }
    private var followers=emptyArray<Follower>()
    private val history=FloatArray(64)
    private var cursor=0
    private var direction=0f
    private var interval=0f
    fun distance(i:Int)=i-(if(groove) followers.getOrNull(i)?.let { it.position+it.recoil } ?: value else value)
    fun rotation(i:Int,d:Float)=if(groove) 14f*d+(followers.getOrNull(i)?.angle ?: 0f) else 0f
    fun grab() {
        if(!groove) stop() else {
            snap.target=value
            snap.speed=0f
        }
    }

    private fun grooveStep(dt:Float,held:Boolean,last:Int):Boolean {
        if(followers.isEmpty() && value==snap.target && snap.speed==0f) return false
        if(followers.size!=last+1) followers=Array(last+1) { Follower(value) }
        val intent=snap.target-value
        if(direction==0f || held && abs(intent)>.04f || intent*direction<-.28f)
            direction=sign(intent)
        var active=false
        val n=ceil(dt*240).toInt().coerceAtLeast(1)
        val h=dt/n
        repeat(n) {
            val rate=if(held) 22f else 12f
            val acceleration=rate*rate*(snap.target-value)-rate*(if(held) 1.95f else 1.48f)*snap.speed
            snap.speed+=h*acceleration
            snap.value+=h*snap.speed
            // Fixed time samples keep the neighbour delay independent of refresh rate.
            interval+=h
            while(interval>=.004f) {
                interval-=.004f
                cursor=(cursor+1) and 63
                history[cursor]=value-snap.speed*interval
            }
            for(i in followers.indices) {
                val rank=(3f+direction*(i-value)).coerceIn(0f,4.5f)
                // Shorten the delay during fast travel to keep the fan together.
                // Up to 44 ms per neighbour at the 4 ms sampling interval.
                val lag=rank*11f/(1f+.075f*abs(snap.speed))
                val whole=lag.toInt()
                val recent=history[(cursor-whole) and 63]
                val older=history[(cursor-whole-1) and 63]
                active=followers[i].step(recent+(older-recent)*(lag-whole),h,rank) || active
            }
        }
        if(active || history.any { abs(it-snap.target)>.0005f } || abs(value-snap.target)>.0005f || abs(snap.speed)>.01f) return true
        stop(snap.target)
        return false
    }

    private val snap=FoilMotion.Spring()
    val value get()=snap.value
    private var coast=false
    fun stop(at:Float=value) {
        followers=emptyArray()
        history.fill(at)
        interval=0f
        direction=0f
        snap.value=at
        snap.target=at
        snap.speed=0f
        coast=false
    }
    fun drag(at:Float) { snap.target=at }
    fun release(v:Float,last:Int) {
        val end=last.coerceAtLeast(0).toFloat()
        if(groove) {
            // Project momentum in card widths, preserving drag velocity on release.
            val impulse=v.coerceIn(-24f,24f)
            snap.target=round((snap.target+impulse*.235f).coerceIn(0f,end))
            snap.speed=(snap.speed*.7f+impulse*.3f).coerceIn(-12f,12f)
            return
        }
        snap.speed=v.coerceIn(-36f,36f)
        coast=end>0 && abs(v)>2.2f && value in 0f..end
        snap.target=round((snap.target+v*.12f).coerceIn(0f,end))
    }
    fun advance(dt:Float,held:Boolean,last:Int):Boolean {
        if(groove) return grooveStep(dt,held,last)
        if(!coast) return snap.advance(dt,held)
        val end=last.coerceAtLeast(0).toFloat()
        // Keep the same coasting distance but give each flip at least five
        // rendered frames, even after a very fast fling on a slower display.
        val travel=min(dt,min(12f*dt,.2f)/abs(snap.speed))
        val decay=exp(-3.35f*travel)
        snap.value+=snap.speed*(1-decay)/3.35f
        snap.speed*=decay
        if(value !in 0f..end || abs(snap.speed)<2.2f) {
            coast=false
            snap.target=round((value+snap.speed*.12f).coerceIn(0f,end))
            if(value !in 0f..end) {
                snap.value=snap.target+.24f*tanh((value-snap.target)/.24f)
                snap.speed=snap.speed.coerceIn(-6f,6f)
            }
        }
        return true
    }
}

// Keep both surfaces mounted while their paths overlap.
class ShelfMotion(initial:Int) {
    var target=initial
        private set
    private var active=true
    var races=initial==0
        private set
    var gallery=initial==1
        private set
    fun footer(visible:Boolean) {
        if(active==visible) return
        active=visible
        elapsed=0f
    }
    private var away=if(initial==0) 0f else 1f
    private var velocity=0f
    val departure get()=(away/.86f).coerceIn(0f,1f)
    val cards=Array(7) { FoilMotion.Spring(initial.toFloat()) }
    val pill=FoilMotion.Spring(initial.toFloat())
    val glow=FoilMotion.Spring(initial.toFloat())
    private var elapsed=0f

    var settled=true
        private set
    fun go(dest:Int) {
        if(target==dest) return
        target=dest
        elapsed=0f
        settled=false
        if(dest==1) gallery=true else races=true
    }
    // Closed-form damped spring with YearScreen's exact footer specs and cutoff.
    private fun race(dt:Float):Boolean {
        val out=target==1
        val k=if(out) 12f else 125f
        val damping=if(out) .9f else .86f
        val decay=damping*sqrt(k)
        val w=sqrt(k-decay*decay)
        val f=exp(-decay*dt)
        val c=cos(w*dt)
        val s=sin(w*dt)/w
        val delta=away-target
        away=target+f*(delta*c+(velocity+decay*delta)*s)
        velocity=f*(velocity*c-(decay*velocity+k*delta)*s)
        if(out && departure==1f) {
            away=1f
            velocity=0f
            races=false
            return false
        }
        if(!out && abs(away)<.001f && abs(velocity)<.05f) {
            away=0f
            velocity=0f
            return false
        }
        return true
    }
    fun step(dt:Float):Boolean {
        val racing=races && race(dt)
        val enter=target==1 && active
        val goal=if(enter) 1f else 0f
        // Give the lead race card room, then launch while it is still visible.
        if(!enter || departure>=.32f) elapsed+=dt
        var moving=false
        for(i in cards.indices) {
            val card=cards[i]
            val rank=if(enter) i else 6-i
            if(elapsed>rank*.028f || card.speed!=0f) card.target=goal
            val speed=if(enter) 1.10f-.043f*i else 1.38f-.032f*rank
            if(card.advance(dt*speed,false) || card.value!=goal) moving=true
        }
        if(!enter || elapsed>.105f || pill.speed!=0f) pill.target=goal
        moving=pill.advance(dt*1.25f,false) || pill.value!=goal || moving
        settled=!moving && !racing
        glow.target=if(enter && elapsed>0f) 1f else 0f
        val lighting=glow.advance(dt*(if(enter) .48f else 1.6f),false)
        if(target==0 && !moving && glow.value<.005f) gallery=false
        return !settled || lighting
    }
}
// Remember which card left the center for this interval. Reversing a drag
// unwinds that same hinge instead of transferring the flip to the other card.
class DeckHinge {
    private var interval=0
    private var origin=0
    private var position=0f
    fun update(x:Float) {
        val low=floor(x).toInt()
        if(low!=interval || position==low.toFloat() || position==low+1f) {
            origin=if(x>=position) low else low+1
            interval=low
        }
        position=x
    }
    fun angle(index:Int):Float {
        if(index!=origin) return 0f
        val d=index-position
        val u=abs(d).coerceAtMost(1f)
        // Slow through edge-on without a full stop. The two eased halves
        // keep the faces clear for 20% of a slot, even during a fling.
        val half=2f*min(u,1f-u)
        val arc=.5f*half*half*(3-2*half)
        val flip=if(u<.5f) arc else 1f-arc
        return sign(d)*(.92f*flip+.08f*u*u*(3-2*u))*PI.toFloat()
    }
    fun offset(d:Float):Float {
        val u=abs(d)
        // A smooth stack near the center, closely spaced tabs at the edges.
        val a=u.coerceAtMost(1f)
        val tail=(u-1).coerceAtLeast(0f)
        return sign(d)*(.66f*a*a*(3-2*a)+.19f*(1-exp(-1.8f*tail*tail)))
    }
    fun scale(d:Float)=1f-.045f*min(d*d,1f)-.06f*(abs(d)-1).coerceIn(0f,2f)
}

object StackGeometry {
    // The view ends immediately above the 52 dp section row.
    fun center(height:Float,dp:Float)=(34f*dp+height+26f*dp)*.5f

    fun layer(center:Int,side:Int,rank:Int)=
        center+side*(if(rank%2==0) -rank/2 else (rank+1)/2)

    // Project each corner along the light direction onto the card below.
    // Raise the plane just enough for its lowest edge to clear the receiver.
    fun elevation(x:Float,y:Float,sy:Float,cx:Float,sx:Float,lift:Float):Float {
        val slope=sy*cx
        return 24f+lift+250f*abs(slope)+340f*abs(sx)-x*slope+y*sx
    }
}

class BinderLayout(val w:Float,val h:Float,val top:Float,val count:Int) {
    val pitch=w/3.2f
    val size=pitch*.92f
    val row=size*1.36f+pitch*.10f
    val inset=(h-top)*.075f
    val limit=(((count+2)/3)*row+2*inset-(h-top)).coerceAtLeast(0f)
    fun x(i:Int)=w*.5f+(i%3-1)*pitch
    fun y(i:Int,scroll:Float)=top+inset+(i/3+.5f)*row-scroll
    fun center(i:Int)=(y(i,0f)-(top+h)*.5f).coerceIn(0f,limit)
    fun hit(px:Float,py:Float,scroll:Float):Int {
        if(py<top || py>h) return -1
        val r=floor((py-top-inset+scroll)/row).toInt()
        val col=((px-w*.5f)/pitch).roundToInt()+1
        val i=r*3+col
        return if(i in 0 until count && col in 0..2 && abs(px-x(i))<size*.5f && abs(py-y(i,scroll))<size*.68f) i else -1
    }
    fun progress(i:Int,t:Float):Float {
        val lag=(i%3)*.055f+(i/3%4)*.025f
        return t-lag*4f*t*(1-t)
    }
}

object ArcaneDeck {
    fun offset(d:Float)=d*1.125f
    fun yaw(d:Float)=-.74f*d.coerceIn(-1f,1f)
    fun scale(d:Float)=1f-.105f*min(d*d,1f)
    fun opacity(d:Float)=(2f-abs(d)).coerceIn(0f,1f)
    fun pick(x:Float,y:Float,at:Int,last:Int):Int {
        val n=if(abs(x)<.55f) 0 else sign(x).toInt()
        if(abs(y)>.78f || abs(x)>1.55f || (n!=0 && abs(x)<.74f)) return -1
        return (at+n).takeIf { it in 0..last } ?: -1
    }
}

// Unit step response of a damped oscillator, sampled by elapsed time.
object AwardFlight {
    fun spring(seconds:Float,frequency:Float,damping:Float):Float {
        if(seconds<=0f) return 0f
        val decay=frequency*damping
        val w=frequency*sqrt(1f-damping*damping)
        return 1f-exp(-decay*seconds)*(cos(w*seconds)+decay/w*sin(w*seconds))
    }
    fun drop(t:Float)=spring(t-.36f,6.3f,.72f)
    fun yaw(t:Float):Float {
        val x=((t-.36f)/1.86f).coerceIn(0f,1f)
        return -6.2831853f*(1-x)*(1-x)*(1+1.35f*x)
    }
    fun insert(t:Float)=spring(t,10f,.76f)
    fun start(index:Int,last:Int)=if(index>=last-index) max(0,index-7) else min(last,index+7)
    fun spin(t:Float):Float {
        val x=(t/1.12f).coerceIn(0f,1f)
        return x*x*(3-2*x)
    }
}

class FooterMotion {
    companion object {
        fun panelState(page:Int,state:Float)=if(page in 0..2) state else 0f
        fun side(offset:Float):Float {
            val t=abs(offset).coerceAtMost(1f)
            return t*t*(3f-2f*t)
        }
    }
    var progress=0f
        private set
    private var peak=0f
    fun start(value:Float) {
        progress=value.coerceIn(0f,1f)
        peak=progress
    }
    fun move(delta:Float) {
        progress=(progress+delta).coerceIn(0f,1f)
        if(progress>peak || delta>0 && peak-progress>.12f) peak=progress
    }
    fun destination(velocityY:Float,initial:Boolean,cancel:Boolean)=when {
        cancel -> initial
        velocityY>500f -> false
        velocityY< -500f -> true
        peak-progress>.12f -> false
        else -> progress>=.5f
    }
}

// A frame can cross several cards. Space requests so a second pulse cannot
// immediately replace the first one in Android's vibration service.
internal class CardTicks {
    private var pending=0
    private var nextAt=0L

    fun crossed(from:Int,to:Int) { pending+=abs(to-from) }
    fun clear() { pending=0; nextAt=0L }

    // Returns the delay until the next pending tick, or -1 when drained.
    fun drain(now:Long,pulse:()->Unit):Long {
        if(pending==0) return -1L
        if(now<nextAt) return nextAt-now
        pending--
        nextAt=now+40L
        pulse()
        return if(pending==0) -1L else 40L
    }
}
