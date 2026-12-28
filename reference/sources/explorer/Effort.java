package explorer;

import java.io.Serializable;
import java.time.Instant;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u001e\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\b\u0082\b\u0018\u00002\u00020\u0001BU\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u000b\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\f\u0010\rJ\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0011J\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0011J\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0011J\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0011J\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0011J\u0010\u0010\u001f\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0011J\u0010\u0010 \u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0011Jl\u0010!\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u0005HÆ\u0001¢\u0006\u0002\u0010\"J\u0013\u0010#\u001a\u00020$2\b\u0010%\u001a\u0004\u0018\u00010&HÖ\u0003J\t\u0010'\u001a\u00020(HÖ\u0001J\t\u0010)\u001a\u00020*HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0010\u0010\u0011R\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0013\u0010\u0011R\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0014\u0010\u0011R\u0015\u0010\b\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0015\u0010\u0011R\u0015\u0010\t\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0016\u0010\u0011R\u0015\u0010\n\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0017\u0010\u0011R\u0015\u0010\u000b\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0012\u001a\u0004\b\u0018\u0010\u0011"}, d2 = {"Lexplorer/Effort;", "Ljava/io/Serializable;", "start", "Ljava/time/Instant;", "seconds", "", "meters", "hr", "peak", "vo", "cadence", "kcal", "<init>", "(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)V", "getStart", "()Ljava/time/Instant;", "getSeconds", "()Ljava/lang/Double;", "Ljava/lang/Double;", "getMeters", "getHr", "getPeak", "getVo", "getCadence", "getKcal", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)Lexplorer/Effort;", "equals", "", "other", "", "hashCode", "", "toString", ""}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class Effort implements Serializable {
    private final Double cadence;
    private final Double hr;
    private final Double kcal;
    private final Double meters;
    private final Double peak;
    private final Double seconds;
    private final Instant start;
    private final Double vo;

    /* renamed from: component1, reason: from getter */
    public final Instant getStart() {
        return this.start;
    }

    /* renamed from: component2, reason: from getter */
    public final Double getSeconds() {
        return this.seconds;
    }

    /* renamed from: component3, reason: from getter */
    public final Double getMeters() {
        return this.meters;
    }

    /* renamed from: component4, reason: from getter */
    public final Double getHr() {
        return this.hr;
    }

    /* renamed from: component5, reason: from getter */
    public final Double getPeak() {
        return this.peak;
    }

    /* renamed from: component6, reason: from getter */
    public final Double getVo() {
        return this.vo;
    }

    /* renamed from: component7, reason: from getter */
    public final Double getCadence() {
        return this.cadence;
    }

    /* renamed from: component8, reason: from getter */
    public final Double getKcal() {
        return this.kcal;
    }

    public final Effort copy(Instant start, Double seconds, Double meters, Double hr, Double peak, Double vo, Double cadence, Double kcal) {
        Intrinsics.checkNotNullParameter(start, "start");
        return new Effort(start, seconds, meters, hr, peak, vo, cadence, kcal);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Effort)) {
            return false;
        }
        Effort effort = (Effort) other;
        return Intrinsics.areEqual(this.start, effort.start) && Intrinsics.areEqual(this.seconds, effort.seconds) && Intrinsics.areEqual(this.meters, effort.meters) && Intrinsics.areEqual(this.hr, effort.hr) && Intrinsics.areEqual(this.peak, effort.peak) && Intrinsics.areEqual(this.vo, effort.vo) && Intrinsics.areEqual(this.cadence, effort.cadence) && Intrinsics.areEqual(this.kcal, effort.kcal);
    }

    public int hashCode() {
        return (((((((((((((this.start.hashCode() * 31) + (this.seconds == null ? 0 : this.seconds.hashCode())) * 31) + (this.meters == null ? 0 : this.meters.hashCode())) * 31) + (this.hr == null ? 0 : this.hr.hashCode())) * 31) + (this.peak == null ? 0 : this.peak.hashCode())) * 31) + (this.vo == null ? 0 : this.vo.hashCode())) * 31) + (this.cadence == null ? 0 : this.cadence.hashCode())) * 31) + (this.kcal != null ? this.kcal.hashCode() : 0);
    }

    public String toString() {
        return "Effort(start=" + this.start + ", seconds=" + this.seconds + ", meters=" + this.meters + ", hr=" + this.hr + ", peak=" + this.peak + ", vo=" + this.vo + ", cadence=" + this.cadence + ", kcal=" + this.kcal + ')';
    }

    public Effort(Instant start, Double seconds, Double meters, Double hr, Double peak, Double vo, Double cadence, Double kcal) {
        Intrinsics.checkNotNullParameter(start, "start");
        this.start = start;
        this.seconds = seconds;
        this.meters = meters;
        this.hr = hr;
        this.peak = peak;
        this.vo = vo;
        this.cadence = cadence;
        this.kcal = kcal;
    }

    public final Double getCadence() {
        return this.cadence;
    }

    public final Double getHr() {
        return this.hr;
    }

    public final Double getKcal() {
        return this.kcal;
    }

    public final Double getMeters() {
        return this.meters;
    }

    public final Double getPeak() {
        return this.peak;
    }

    public final Double getSeconds() {
        return this.seconds;
    }

    public final Instant getStart() {
        return this.start;
    }

    public final Double getVo() {
        return this.vo;
    }
}
