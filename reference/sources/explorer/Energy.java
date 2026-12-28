package explorer;

import java.time.Instant;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Model.kt */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B+\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\u0010\u0010\u0013\u001a\u0004\u0018\u00010\u0003HÆ\u0003¢\u0006\u0002\u0010\fJ\t\u0010\u0014\u001a\u00020\u0005HÆ\u0003J\u000b\u0010\u0015\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\t\u0010\u0016\u001a\u00020\bHÆ\u0003J:\u0010\u0017\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001¢\u0006\u0002\u0010\u0018J\u0013\u0010\u0019\u001a\u00020\u001a2\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001c\u001a\u00020\u001dHÖ\u0001J\t\u0010\u001e\u001a\u00020\u001fHÖ\u0001R\u0015\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\n\n\u0002\u0010\r\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012¨\u0006 "}, d2 = {"Lexplorer/Energy;", "", "value", "", "time", "Ljava/time/Instant;", "end", "origin", "Lexplorer/Origin;", "<init>", "(Ljava/lang/Double;Ljava/time/Instant;Ljava/time/Instant;Lexplorer/Origin;)V", "getValue", "()Ljava/lang/Double;", "Ljava/lang/Double;", "getTime", "()Ljava/time/Instant;", "getEnd", "getOrigin", "()Lexplorer/Origin;", "component1", "component2", "component3", "component4", "copy", "(Ljava/lang/Double;Ljava/time/Instant;Ljava/time/Instant;Lexplorer/Origin;)Lexplorer/Energy;", "equals", "", "other", "hashCode", "", "toString", "", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Energy {
    private final Instant end;
    private final Origin origin;
    private final Instant time;
    private final Double value;

    public static /* synthetic */ Energy copy$default(Energy energy, Double d, Instant instant, Instant instant2, Origin origin, int i, Object obj) {
        if ((i & 1) != 0) {
            d = energy.value;
        }
        if ((i & 2) != 0) {
            instant = energy.time;
        }
        if ((i & 4) != 0) {
            instant2 = energy.end;
        }
        if ((i & 8) != 0) {
            origin = energy.origin;
        }
        return energy.copy(d, instant, instant2, origin);
    }

    /* renamed from: component1, reason: from getter */
    public final Double getValue() {
        return this.value;
    }

    /* renamed from: component2, reason: from getter */
    public final Instant getTime() {
        return this.time;
    }

    /* renamed from: component3, reason: from getter */
    public final Instant getEnd() {
        return this.end;
    }

    /* renamed from: component4, reason: from getter */
    public final Origin getOrigin() {
        return this.origin;
    }

    public final Energy copy(Double value, Instant time, Instant end, Origin origin) {
        Intrinsics.checkNotNullParameter(time, "time");
        Intrinsics.checkNotNullParameter(origin, "origin");
        return new Energy(value, time, end, origin);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Energy)) {
            return false;
        }
        Energy energy = (Energy) other;
        return Intrinsics.areEqual(this.value, energy.value) && Intrinsics.areEqual(this.time, energy.time) && Intrinsics.areEqual(this.end, energy.end) && Intrinsics.areEqual(this.origin, energy.origin);
    }

    public int hashCode() {
        return ((((((this.value == null ? 0 : this.value.hashCode()) * 31) + this.time.hashCode()) * 31) + (this.end != null ? this.end.hashCode() : 0)) * 31) + this.origin.hashCode();
    }

    public String toString() {
        return "Energy(value=" + this.value + ", time=" + this.time + ", end=" + this.end + ", origin=" + this.origin + ")";
    }

    public Energy(Double value, Instant time, Instant end, Origin origin) {
        Intrinsics.checkNotNullParameter(time, "time");
        Intrinsics.checkNotNullParameter(origin, "origin");
        this.value = value;
        this.time = time;
        this.end = end;
        this.origin = origin;
    }

    public final Instant getEnd() {
        return this.end;
    }

    public final Origin getOrigin() {
        return this.origin;
    }

    public final Instant getTime() {
        return this.time;
    }

    public final Double getValue() {
        return this.value;
    }
}
