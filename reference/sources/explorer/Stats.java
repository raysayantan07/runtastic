package explorer;

import java.time.Instant;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Model.kt */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0006\n\u0002\b#\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001Be\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\b\u0010\t\u001a\u0004\u0018\u00010\b\u0012\b\u0010\n\u001a\u0004\u0018\u00010\b\u0012\b\u0010\u000b\u001a\u0004\u0018\u00010\b\u0012\b\u0010\f\u001a\u0004\u0018\u00010\b\u0012\u0006\u0010\r\u001a\u00020\u0003\u0012\u0006\u0010\u000e\u001a\u00020\u0003¢\u0006\u0004\b\u000f\u0010\u0010J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u0010\u0010\"\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0017J\u0010\u0010#\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0017J\u0010\u0010$\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0017J\u0010\u0010%\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0017J\u0010\u0010&\u001a\u0004\u0018\u00010\bHÆ\u0003¢\u0006\u0002\u0010\u0017J\t\u0010'\u001a\u00020\u0003HÆ\u0003J\t\u0010(\u001a\u00020\u0003HÆ\u0003J\u0080\u0001\u0010)\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\b2\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\b2\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\b2\b\b\u0002\u0010\r\u001a\u00020\u00032\b\b\u0002\u0010\u000e\u001a\u00020\u0003HÆ\u0001¢\u0006\u0002\u0010*J\u0013\u0010+\u001a\u00020,2\b\u0010-\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010.\u001a\u00020\u0003HÖ\u0001J\t\u0010/\u001a\u000200HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u0014R\u0015\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u0018\u001a\u0004\b\u0016\u0010\u0017R\u0015\u0010\t\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u0018\u001a\u0004\b\u0019\u0010\u0017R\u0015\u0010\n\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u0018\u001a\u0004\b\u001a\u0010\u0017R\u0015\u0010\u000b\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u0018\u001a\u0004\b\u001b\u0010\u0017R\u0015\u0010\f\u001a\u0004\u0018\u00010\b¢\u0006\n\n\u0002\u0010\u0018\u001a\u0004\b\u001c\u0010\u0017R\u0011\u0010\r\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u0012R\u0011\u0010\u000e\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u0012¨\u00061"}, d2 = {"Lexplorer/Stats;", "", "count", "", "first", "Ljava/time/Instant;", "last", "spanSec", "", "minSec", "maxSec", "averageSec", "medianSec", "gapsOver5s", "duplicates", "<init>", "(ILjava/time/Instant;Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;II)V", "getCount", "()I", "getFirst", "()Ljava/time/Instant;", "getLast", "getSpanSec", "()Ljava/lang/Double;", "Ljava/lang/Double;", "getMinSec", "getMaxSec", "getAverageSec", "getMedianSec", "getGapsOver5s", "getDuplicates", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "copy", "(ILjava/time/Instant;Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;II)Lexplorer/Stats;", "equals", "", "other", "hashCode", "toString", "", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Stats {
    private final Double averageSec;
    private final int count;
    private final int duplicates;
    private final Instant first;
    private final int gapsOver5s;
    private final Instant last;
    private final Double maxSec;
    private final Double medianSec;
    private final Double minSec;
    private final Double spanSec;

    public static /* synthetic */ Stats copy$default(Stats stats, int i, Instant instant, Instant instant2, Double d, Double d2, Double d3, Double d4, Double d5, int i2, int i3, int i4, Object obj) {
        if ((i4 & 1) != 0) {
            i = stats.count;
        }
        if ((i4 & 2) != 0) {
            instant = stats.first;
        }
        if ((i4 & 4) != 0) {
            instant2 = stats.last;
        }
        if ((i4 & 8) != 0) {
            d = stats.spanSec;
        }
        if ((i4 & 16) != 0) {
            d2 = stats.minSec;
        }
        if ((i4 & 32) != 0) {
            d3 = stats.maxSec;
        }
        if ((i4 & 64) != 0) {
            d4 = stats.averageSec;
        }
        if ((i4 & 128) != 0) {
            d5 = stats.medianSec;
        }
        if ((i4 & 256) != 0) {
            i2 = stats.gapsOver5s;
        }
        if ((i4 & 512) != 0) {
            i3 = stats.duplicates;
        }
        int i5 = i2;
        int i6 = i3;
        Double d6 = d4;
        Double d7 = d5;
        Double d8 = d2;
        Double d9 = d3;
        return stats.copy(i, instant, instant2, d, d8, d9, d6, d7, i5, i6);
    }

    /* renamed from: component1, reason: from getter */
    public final int getCount() {
        return this.count;
    }

    /* renamed from: component10, reason: from getter */
    public final int getDuplicates() {
        return this.duplicates;
    }

    /* renamed from: component2, reason: from getter */
    public final Instant getFirst() {
        return this.first;
    }

    /* renamed from: component3, reason: from getter */
    public final Instant getLast() {
        return this.last;
    }

    /* renamed from: component4, reason: from getter */
    public final Double getSpanSec() {
        return this.spanSec;
    }

    /* renamed from: component5, reason: from getter */
    public final Double getMinSec() {
        return this.minSec;
    }

    /* renamed from: component6, reason: from getter */
    public final Double getMaxSec() {
        return this.maxSec;
    }

    /* renamed from: component7, reason: from getter */
    public final Double getAverageSec() {
        return this.averageSec;
    }

    /* renamed from: component8, reason: from getter */
    public final Double getMedianSec() {
        return this.medianSec;
    }

    /* renamed from: component9, reason: from getter */
    public final int getGapsOver5s() {
        return this.gapsOver5s;
    }

    public final Stats copy(int count, Instant first, Instant last, Double spanSec, Double minSec, Double maxSec, Double averageSec, Double medianSec, int gapsOver5s, int duplicates) {
        return new Stats(count, first, last, spanSec, minSec, maxSec, averageSec, medianSec, gapsOver5s, duplicates);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Stats)) {
            return false;
        }
        Stats stats = (Stats) other;
        return this.count == stats.count && Intrinsics.areEqual(this.first, stats.first) && Intrinsics.areEqual(this.last, stats.last) && Intrinsics.areEqual(this.spanSec, stats.spanSec) && Intrinsics.areEqual(this.minSec, stats.minSec) && Intrinsics.areEqual(this.maxSec, stats.maxSec) && Intrinsics.areEqual(this.averageSec, stats.averageSec) && Intrinsics.areEqual(this.medianSec, stats.medianSec) && this.gapsOver5s == stats.gapsOver5s && this.duplicates == stats.duplicates;
    }

    public int hashCode() {
        return (((((((((((((((((Integer.hashCode(this.count) * 31) + (this.first == null ? 0 : this.first.hashCode())) * 31) + (this.last == null ? 0 : this.last.hashCode())) * 31) + (this.spanSec == null ? 0 : this.spanSec.hashCode())) * 31) + (this.minSec == null ? 0 : this.minSec.hashCode())) * 31) + (this.maxSec == null ? 0 : this.maxSec.hashCode())) * 31) + (this.averageSec == null ? 0 : this.averageSec.hashCode())) * 31) + (this.medianSec != null ? this.medianSec.hashCode() : 0)) * 31) + Integer.hashCode(this.gapsOver5s)) * 31) + Integer.hashCode(this.duplicates);
    }

    public String toString() {
        return "Stats(count=" + this.count + ", first=" + this.first + ", last=" + this.last + ", spanSec=" + this.spanSec + ", minSec=" + this.minSec + ", maxSec=" + this.maxSec + ", averageSec=" + this.averageSec + ", medianSec=" + this.medianSec + ", gapsOver5s=" + this.gapsOver5s + ", duplicates=" + this.duplicates + ")";
    }

    public Stats(int count, Instant first, Instant last, Double spanSec, Double minSec, Double maxSec, Double averageSec, Double medianSec, int gapsOver5s, int duplicates) {
        this.count = count;
        this.first = first;
        this.last = last;
        this.spanSec = spanSec;
        this.minSec = minSec;
        this.maxSec = maxSec;
        this.averageSec = averageSec;
        this.medianSec = medianSec;
        this.gapsOver5s = gapsOver5s;
        this.duplicates = duplicates;
    }

    public final int getCount() {
        return this.count;
    }

    public final Instant getFirst() {
        return this.first;
    }

    public final Instant getLast() {
        return this.last;
    }

    public final Double getSpanSec() {
        return this.spanSec;
    }

    public final Double getMinSec() {
        return this.minSec;
    }

    public final Double getMaxSec() {
        return this.maxSec;
    }

    public final Double getAverageSec() {
        return this.averageSec;
    }

    public final Double getMedianSec() {
        return this.medianSec;
    }

    public final int getGapsOver5s() {
        return this.gapsOver5s;
    }

    public final int getDuplicates() {
        return this.duplicates;
    }
}
