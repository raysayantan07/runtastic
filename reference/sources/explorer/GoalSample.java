package explorer;

import kotlin.Metadata;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0006\n\u0002\b\n\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\t\u0010\f\u001a\u00020\u0003HÆ\u0003J\t\u0010\r\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u000e\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u000f\u001a\u00020\u00102\b\u0010\u0011\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0012\u001a\u00020\u0013HÖ\u0001J\t\u0010\u0014\u001a\u00020\u0015HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000b"}, d2 = {"Lexplorer/GoalSample;", "", "time", "", "value", "", "<init>", "(JD)V", "getTime", "()J", "getValue", "()D", "component1", "component2", "copy", "equals", "", "other", "hashCode", "", "toString", ""}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class GoalSample {
    private final long time;
    private final double value;

    public static /* synthetic */ GoalSample copy$default(GoalSample goalSample, long j, double d, int i, Object obj) {
        if ((i & 1) != 0) {
            j = goalSample.time;
        }
        if ((i & 2) != 0) {
            d = goalSample.value;
        }
        return goalSample.copy(j, d);
    }

    /* renamed from: component1, reason: from getter */
    public final long getTime() {
        return this.time;
    }

    /* renamed from: component2, reason: from getter */
    public final double getValue() {
        return this.value;
    }

    public final GoalSample copy(long time, double value) {
        return new GoalSample(time, value);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof GoalSample)) {
            return false;
        }
        GoalSample goalSample = (GoalSample) other;
        return this.time == goalSample.time && Double.compare(this.value, goalSample.value) == 0;
    }

    public int hashCode() {
        return (Long.hashCode(this.time) * 31) + Double.hashCode(this.value);
    }

    public String toString() {
        return "GoalSample(time=" + this.time + ", value=" + this.value + ')';
    }

    public GoalSample(long time, double value) {
        this.time = time;
        this.value = value;
    }

    public final long getTime() {
        return this.time;
    }

    public final double getValue() {
        return this.value;
    }
}
