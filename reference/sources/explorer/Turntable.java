package explorer;

import kotlin.Metadata;
import kotlin.ranges.RangesKt;

/* compiled from: Runner.kt */
@Metadata(d1 = {"\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0006\n\u0002\b\u000e\n\u0002\u0010\u0002\n\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u000e\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0005R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0006\u0010\u0007\"\u0004\b\b\u0010\tR\u001a\u0010\n\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000b\u0010\u0007\"\u0004\b\f\u0010\tR\u001a\u0010\r\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u000e\u0010\u0007\"\u0004\b\u000f\u0010\tR\u001a\u0010\u0010\u001a\u00020\u0005X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0011\u0010\u0007\"\u0004\b\u0012\u0010\t¨\u0006\u0016"}, d2 = {"Lexplorer/Turntable;", "", "<init>", "()V", "angle", "", "getAngle", "()D", "setAngle", "(D)V", "tilt", "getTilt", "setTilt", "velocity", "getVelocity", "setVelocity", "pitchSpeed", "getPitchSpeed", "setPitchSpeed", "step", "", "dt", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final class Turntable {
    private double angle;
    private double pitchSpeed;
    private double tilt = 0.167d;
    private double velocity;

    public final double getAngle() {
        return this.angle;
    }

    public final void setAngle(double d) {
        this.angle = d;
    }

    public final double getTilt() {
        return this.tilt;
    }

    public final void setTilt(double d) {
        this.tilt = d;
    }

    public final double getVelocity() {
        return this.velocity;
    }

    public final void setVelocity(double d) {
        this.velocity = d;
    }

    public final double getPitchSpeed() {
        return this.pitchSpeed;
    }

    public final void setPitchSpeed(double d) {
        this.pitchSpeed = d;
    }

    public final void step(double dt) {
        double drag = Math.exp((-3.8d) * dt);
        this.angle += (this.velocity * (1 - drag)) / 3.8d;
        this.velocity *= drag;
        double x = this.tilt - 0.167d;
        double d = 10;
        double k = this.pitchSpeed + (d * x);
        double damp = Math.exp((-10) * dt);
        this.tilt = RangesKt.coerceIn((((k * dt) + x) * damp) + 0.167d, 0.05d, 0.84d);
        this.pitchSpeed = (this.pitchSpeed - ((d * k) * dt)) * damp;
    }
}
