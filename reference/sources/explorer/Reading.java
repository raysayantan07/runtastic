package explorer;

import java.time.Instant;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Model.kt */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0015\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B=\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u000eJ\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u000eJ\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u000eJ\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003HÆ\u0003JH\u0010\u0018\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0003HÆ\u0001¢\u0006\u0002\u0010\u0019J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\u001eHÖ\u0001J\t\u0010\u001f\u001a\u00020 HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u000f\u001a\u0004\b\r\u0010\u000eR\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u000f\u001a\u0004\b\u0010\u0010\u000eR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u000f\u001a\u0004\b\u0011\u0010\u000eR\u0013\u0010\b\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\f¨\u0006!"}, d2 = {"Lexplorer/Reading;", "", "time", "Ljava/time/Instant;", "value", "", "low", "high", "end", "<init>", "(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/time/Instant;)V", "getTime", "()Ljava/time/Instant;", "getValue", "()Ljava/lang/Double;", "Ljava/lang/Double;", "getLow", "getHigh", "getEnd", "component1", "component2", "component3", "component4", "component5", "copy", "(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/time/Instant;)Lexplorer/Reading;", "equals", "", "other", "hashCode", "", "toString", "", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Reading {
    private final Instant end;
    private final Double high;
    private final Double low;
    private final Instant time;
    private final Double value;

    public static /* synthetic */ Reading copy$default(Reading reading, Instant instant, Double d, Double d2, Double d3, Instant instant2, int i, Object obj) {
        if ((i & 1) != 0) {
            instant = reading.time;
        }
        if ((i & 2) != 0) {
            d = reading.value;
        }
        if ((i & 4) != 0) {
            d2 = reading.low;
        }
        if ((i & 8) != 0) {
            d3 = reading.high;
        }
        if ((i & 16) != 0) {
            instant2 = reading.end;
        }
        Instant instant3 = instant2;
        Double d4 = d2;
        return reading.copy(instant, d, d4, d3, instant3);
    }

    /* renamed from: component1, reason: from getter */
    public final Instant getTime() {
        return this.time;
    }

    /* renamed from: component2, reason: from getter */
    public final Double getValue() {
        return this.value;
    }

    /* renamed from: component3, reason: from getter */
    public final Double getLow() {
        return this.low;
    }

    /* renamed from: component4, reason: from getter */
    public final Double getHigh() {
        return this.high;
    }

    /* renamed from: component5, reason: from getter */
    public final Instant getEnd() {
        return this.end;
    }

    public final Reading copy(Instant time, Double value, Double low, Double high, Instant end) {
        Intrinsics.checkNotNullParameter(time, "time");
        return new Reading(time, value, low, high, end);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Reading)) {
            return false;
        }
        Reading reading = (Reading) other;
        return Intrinsics.areEqual(this.time, reading.time) && Intrinsics.areEqual(this.value, reading.value) && Intrinsics.areEqual(this.low, reading.low) && Intrinsics.areEqual(this.high, reading.high) && Intrinsics.areEqual(this.end, reading.end);
    }

    public int hashCode() {
        return (((((((this.time.hashCode() * 31) + (this.value == null ? 0 : this.value.hashCode())) * 31) + (this.low == null ? 0 : this.low.hashCode())) * 31) + (this.high == null ? 0 : this.high.hashCode())) * 31) + (this.end != null ? this.end.hashCode() : 0);
    }

    public String toString() {
        return "Reading(time=" + this.time + ", value=" + this.value + ", low=" + this.low + ", high=" + this.high + ", end=" + this.end + ")";
    }

    public Reading(Instant time, Double value, Double low, Double high, Instant end) {
        Intrinsics.checkNotNullParameter(time, "time");
        this.time = time;
        this.value = value;
        this.low = low;
        this.high = high;
        this.end = end;
    }

    public /* synthetic */ Reading(Instant instant, Double d, Double d2, Double d3, Instant instant2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(instant, d, (i & 4) != 0 ? null : d2, (i & 8) != 0 ? null : d3, (i & 16) != 0 ? null : instant2);
    }

    public final Instant getTime() {
        return this.time;
    }

    public final Double getValue() {
        return this.value;
    }

    public final Double getLow() {
        return this.low;
    }

    public final Double getHigh() {
        return this.high;
    }

    public final Instant getEnd() {
        return this.end;
    }
}
