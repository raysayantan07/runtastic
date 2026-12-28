package explorer;

import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.ranges.RangesKt;

/* compiled from: Runner.kt */
@Metadata(d1 = {"\u0000$\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\b\n\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\b\u0004\u001a\u0010\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0002\u001a\u0010\u0010\t\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0002\u001a\u0010\u0010\n\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\bH\u0002\u001a\u0018\u0010\u000b\u001a\u00020\u00062\u0006\u0010\f\u001a\u00020\u00012\u0006\u0010\r\u001a\u00020\u0006H\u0002\u001a \u0010\u000e\u001a\u00020\u00012\u0006\u0010\u000f\u001a\u00020\b2\u0006\u0010\u0010\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\bH\u0002\u001a*\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0014\u0012\u0004\u0012\u00020\u00060\u00132\u0006\u0010\u0015\u001a\u00020\b2\u0006\u0010\u0016\u001a\u00020\b2\u0006\u0010\u0017\u001a\u00020\b\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0018"}, d2 = {"X", "Lexplorer/Vector3;", "Y", "Z", "zero", "yaw", "Lexplorer/Frame;", "a", "", "roll", "pitch", "pivot", "at", "r", "anchor", "x", "y", "z", "pose", "", "", "time", "angle", "tilt", "core"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final class RunnerKt {
    private static final Vector3 X = new Vector3(1.0d, 0.0d, 0.0d);
    private static final Vector3 Y = new Vector3(0.0d, 1.0d, 0.0d);
    private static final Vector3 Z = new Vector3(0.0d, 0.0d, 1.0d);
    private static final Vector3 zero = X.times(0.0d);

    private static final Frame yaw(double a) {
        return new Frame(X.times(Math.cos(a)).minus(Z.times(Math.sin(a))), Y, X.times(Math.sin(a)).plus(Z.times(Math.cos(a))), null, 8, null);
    }

    private static final Frame roll(double a) {
        return new Frame(X.times(Math.cos(a)).plus(Y.times(Math.sin(a))), Y.times(Math.cos(a)).minus(X.times(Math.sin(a))), null, null, 12, null);
    }

    private static final Frame pitch(double a) {
        return new Frame(X, Y.times(Math.cos(a)).plus(Z.times(Math.sin(a))), Z.times(Math.cos(a)).minus(Y.times(Math.sin(a))), null, 8, null);
    }

    private static final Frame pivot(Vector3 at, Frame r) {
        DefaultConstructorMarker defaultConstructorMarker = null;
        return new Frame(null, null, null, at, 7, defaultConstructorMarker).times(r).times(new Frame(defaultConstructorMarker, null, null, at.times(-1.0d), 7, null));
    }

    private static final Vector3 anchor(double x, double y, double z) {
        double d = 100;
        return pitch(-0.167d).at(new Vector3((x - 625) / d, (456 - y) / d, (z - 54) / d));
    }

    public static final Map<String, Frame> pose(double time, double angle, double tilt) {
        Frame island = pitch(tilt).times(yaw(angle));
        double wave = Math.sin(2.55d * time);
        Frame runner = island.times(new Frame(null, null, null, Y.times(wave * 0.042d), 7, null));
        Frame lean = runner.times(pivot(anchor(635.0d, 371.0d, 0.0d), roll(Math.sin(1.275d * time) * 0.009d)));
        Frame face = lean.times(pivot(anchor(680.0d, 232.0d, 6.0d), yaw(Math.sin(1.52d * time) * 0.04d).times(roll(0.014d * wave))));
        double d = 1;
        double blink = RangesKt.coerceIn(d - (Math.abs((time % 4.85d) - 3.37d) / 0.125d), 0.0d, 1.0d);
        return MapsKt.mapOf(new Pair[]{TuplesKt.to("base", island), TuplesKt.to("body", lean), TuplesKt.to("head", face), TuplesKt.to("eyes", face.times(pivot(anchor(696.0d, 150.0d, 52.0d), new Frame(null, Y.times(d - (0.94d * blink)), null, null, 13, null)))), TuplesKt.to("tail", face.times(pivot(anchor(620.0d, 88.0d, -10.0d), roll(Math.sin(3.6d * time) * 0.091d)))), TuplesKt.to("left", lean.times(pivot(anchor(605.0d, 247.0d, -12.0d), roll((-0.04d) * wave)))), TuplesKt.to("right", lean.times(pivot(anchor(710.0d, 279.0d, -11.0d), roll(0.042d * wave)))), TuplesKt.to("leg", runner.times(pivot(anchor(598.0d, 404.0d, 38.0d), roll(0.03d * wave)))), TuplesKt.to("backleg", runner.times(pivot(anchor(662.0d, 401.0d, -38.0d), roll((-0.056d) * wave))))});
    }
}
