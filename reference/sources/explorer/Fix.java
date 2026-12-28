package explorer;

import java.time.Instant;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Model.kt */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\n\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\t\u0010\nJ\u0006\u0010\u0014\u001a\u00020\u0015J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0005HÆ\u0003J\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0011J\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0011JD\u0010\u001b\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010\u001cJ\u0013\u0010\u001d\u001a\u00020\u00152\b\u0010\u001e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001f\u001a\u00020 HÖ\u0001J\t\u0010!\u001a\u00020\"HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0010\u0010\u0011R\u0015\u0010\b\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0013\u0010\u0011¨\u0006#"}, d2 = {"Lexplorer/Fix;", "", "time", "Ljava/time/Instant;", "lat", "", "lon", "altitudeM", "accuracyM", "<init>", "(Ljava/time/Instant;DDLjava/lang/Double;Ljava/lang/Double;)V", "getTime", "()Ljava/time/Instant;", "getLat", "()D", "getLon", "getAltitudeM", "()Ljava/lang/Double;", "Ljava/lang/Double;", "getAccuracyM", "valid", "", "component1", "component2", "component3", "component4", "component5", "copy", "(Ljava/time/Instant;DDLjava/lang/Double;Ljava/lang/Double;)Lexplorer/Fix;", "equals", "other", "hashCode", "", "toString", "", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Fix {
    private final Double accuracyM;
    private final Double altitudeM;
    private final double lat;
    private final double lon;
    private final Instant time;

    public static /* synthetic */ Fix copy$default(Fix fix, Instant instant, double d, double d2, Double d3, Double d4, int i, Object obj) {
        if ((i & 1) != 0) {
            instant = fix.time;
        }
        if ((i & 2) != 0) {
            d = fix.lat;
        }
        if ((i & 4) != 0) {
            d2 = fix.lon;
        }
        if ((i & 8) != 0) {
            d3 = fix.altitudeM;
        }
        if ((i & 16) != 0) {
            d4 = fix.accuracyM;
        }
        double d5 = d2;
        return fix.copy(instant, d, d5, d3, d4);
    }

    /* renamed from: component1, reason: from getter */
    public final Instant getTime() {
        return this.time;
    }

    /* renamed from: component2, reason: from getter */
    public final double getLat() {
        return this.lat;
    }

    /* renamed from: component3, reason: from getter */
    public final double getLon() {
        return this.lon;
    }

    /* renamed from: component4, reason: from getter */
    public final Double getAltitudeM() {
        return this.altitudeM;
    }

    /* renamed from: component5, reason: from getter */
    public final Double getAccuracyM() {
        return this.accuracyM;
    }

    public final Fix copy(Instant time, double lat, double lon, Double altitudeM, Double accuracyM) {
        Intrinsics.checkNotNullParameter(time, "time");
        return new Fix(time, lat, lon, altitudeM, accuracyM);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Fix)) {
            return false;
        }
        Fix fix = (Fix) other;
        return Intrinsics.areEqual(this.time, fix.time) && Double.compare(this.lat, fix.lat) == 0 && Double.compare(this.lon, fix.lon) == 0 && Intrinsics.areEqual(this.altitudeM, fix.altitudeM) && Intrinsics.areEqual(this.accuracyM, fix.accuracyM);
    }

    public int hashCode() {
        return (((((((this.time.hashCode() * 31) + Double.hashCode(this.lat)) * 31) + Double.hashCode(this.lon)) * 31) + (this.altitudeM == null ? 0 : this.altitudeM.hashCode())) * 31) + (this.accuracyM != null ? this.accuracyM.hashCode() : 0);
    }

    public String toString() {
        return "Fix(time=" + this.time + ", lat=" + this.lat + ", lon=" + this.lon + ", altitudeM=" + this.altitudeM + ", accuracyM=" + this.accuracyM + ")";
    }

    public Fix(Instant time, double lat, double lon, Double altitudeM, Double accuracyM) {
        Intrinsics.checkNotNullParameter(time, "time");
        this.time = time;
        this.lat = lat;
        this.lon = lon;
        this.altitudeM = altitudeM;
        this.accuracyM = accuracyM;
    }

    public final Instant getTime() {
        return this.time;
    }

    public final double getLat() {
        return this.lat;
    }

    public final double getLon() {
        return this.lon;
    }

    public final Double getAltitudeM() {
        return this.altitudeM;
    }

    public final Double getAccuracyM() {
        return this.accuracyM;
    }

    public final boolean valid() {
        double d = this.lat;
        if (-90.0d <= d && d <= 90.0d) {
            double d2 = this.lon;
            if (-180.0d <= d2 && d2 <= 180.0d) {
                return true;
            }
        }
        return false;
    }
}
