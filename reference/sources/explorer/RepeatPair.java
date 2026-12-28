package explorer;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\b\u0082\b\u0018\u00002\u00020\u0001B%\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0006HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0006HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0017HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r"}, d2 = {"Lexplorer/RepeatPair;", "", "work", "Lexplorer/Leg;", "rest", "repeats", "", "<init>", "(Lexplorer/Leg;Lexplorer/Leg;I)V", "getWork", "()Lexplorer/Leg;", "getRest", "getRepeats", "()I", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "toString", ""}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class RepeatPair {
    private final int repeats;
    private final Leg rest;
    private final Leg work;

    public RepeatPair() {
        this(null, null, 0, 7, null);
    }

    public static /* synthetic */ RepeatPair copy$default(RepeatPair repeatPair, Leg leg, Leg leg2, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            leg = repeatPair.work;
        }
        if ((i2 & 2) != 0) {
            leg2 = repeatPair.rest;
        }
        if ((i2 & 4) != 0) {
            i = repeatPair.repeats;
        }
        return repeatPair.copy(leg, leg2, i);
    }

    /* renamed from: component1, reason: from getter */
    public final Leg getWork() {
        return this.work;
    }

    /* renamed from: component2, reason: from getter */
    public final Leg getRest() {
        return this.rest;
    }

    /* renamed from: component3, reason: from getter */
    public final int getRepeats() {
        return this.repeats;
    }

    public final RepeatPair copy(Leg work, Leg rest, int repeats) {
        Intrinsics.checkNotNullParameter(work, "work");
        Intrinsics.checkNotNullParameter(rest, "rest");
        return new RepeatPair(work, rest, repeats);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof RepeatPair)) {
            return false;
        }
        RepeatPair repeatPair = (RepeatPair) other;
        return Intrinsics.areEqual(this.work, repeatPair.work) && Intrinsics.areEqual(this.rest, repeatPair.rest) && this.repeats == repeatPair.repeats;
    }

    public int hashCode() {
        return (((this.work.hashCode() * 31) + this.rest.hashCode()) * 31) + Integer.hashCode(this.repeats);
    }

    public String toString() {
        return "RepeatPair(work=" + this.work + ", rest=" + this.rest + ", repeats=" + this.repeats + ')';
    }

    public RepeatPair(Leg work, Leg rest, int repeats) {
        Intrinsics.checkNotNullParameter(work, "work");
        Intrinsics.checkNotNullParameter(rest, "rest");
        this.work = work;
        this.rest = rest;
        this.repeats = repeats;
    }

    public /* synthetic */ RepeatPair(Leg leg, Leg leg2, int i, int i2, DefaultConstructorMarker defaultConstructorMarker) {
        this((i2 & 1) != 0 ? new Leg("meters", 400) : leg, (i2 & 2) != 0 ? new Leg("seconds", 60) : leg2, (i2 & 4) != 0 ? 1 : i);
    }

    public final int getRepeats() {
        return this.repeats;
    }

    public final Leg getRest() {
        return this.rest;
    }

    public final Leg getWork() {
        return this.work;
    }
}
