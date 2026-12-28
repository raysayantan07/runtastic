package explorer;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0015\n\u0002\u0010\b\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\u0005¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0005HÆ\u0003J;\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00052\b\b\u0002\u0010\t\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u001a\u001a\u00020\u00032\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001c\u001a\u00020\u001dHÖ\u0001J\t\u0010\u001e\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000fR\u0011\u0010\t\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u000f"}, d2 = {"Lexplorer/RaceKm;", "", "full", "", "km", "", "pace", "", "hr", "cadence", "<init>", "(ZLjava/lang/String;DLjava/lang/String;Ljava/lang/String;)V", "getFull", "()Z", "getKm", "()Ljava/lang/String;", "getPace", "()D", "getHr", "getCadence", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "other", "hashCode", "", "toString"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class RaceKm {
    private final String cadence;
    private final boolean full;
    private final String hr;
    private final String km;
    private final double pace;

    public static /* synthetic */ RaceKm copy$default(RaceKm raceKm, boolean z, String str, double d, String str2, String str3, int i, Object obj) {
        if ((i & 1) != 0) {
            z = raceKm.full;
        }
        if ((i & 2) != 0) {
            str = raceKm.km;
        }
        String str4 = str;
        if ((i & 4) != 0) {
            d = raceKm.pace;
        }
        double d2 = d;
        if ((i & 8) != 0) {
            str2 = raceKm.hr;
        }
        String str5 = str2;
        if ((i & 16) != 0) {
            str3 = raceKm.cadence;
        }
        return raceKm.copy(z, str4, d2, str5, str3);
    }

    /* renamed from: component1, reason: from getter */
    public final boolean getFull() {
        return this.full;
    }

    /* renamed from: component2, reason: from getter */
    public final String getKm() {
        return this.km;
    }

    /* renamed from: component3, reason: from getter */
    public final double getPace() {
        return this.pace;
    }

    /* renamed from: component4, reason: from getter */
    public final String getHr() {
        return this.hr;
    }

    /* renamed from: component5, reason: from getter */
    public final String getCadence() {
        return this.cadence;
    }

    public final RaceKm copy(boolean full, String km, double pace, String hr, String cadence) {
        Intrinsics.checkNotNullParameter(km, "km");
        Intrinsics.checkNotNullParameter(hr, "hr");
        Intrinsics.checkNotNullParameter(cadence, "cadence");
        return new RaceKm(full, km, pace, hr, cadence);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof RaceKm)) {
            return false;
        }
        RaceKm raceKm = (RaceKm) other;
        return this.full == raceKm.full && Intrinsics.areEqual(this.km, raceKm.km) && Double.compare(this.pace, raceKm.pace) == 0 && Intrinsics.areEqual(this.hr, raceKm.hr) && Intrinsics.areEqual(this.cadence, raceKm.cadence);
    }

    public int hashCode() {
        return (((((((Boolean.hashCode(this.full) * 31) + this.km.hashCode()) * 31) + Double.hashCode(this.pace)) * 31) + this.hr.hashCode()) * 31) + this.cadence.hashCode();
    }

    public String toString() {
        return "RaceKm(full=" + this.full + ", km=" + this.km + ", pace=" + this.pace + ", hr=" + this.hr + ", cadence=" + this.cadence + ')';
    }

    public RaceKm(boolean full, String km, double pace, String hr, String cadence) {
        Intrinsics.checkNotNullParameter(km, "km");
        Intrinsics.checkNotNullParameter(hr, "hr");
        Intrinsics.checkNotNullParameter(cadence, "cadence");
        this.full = full;
        this.km = km;
        this.pace = pace;
        this.hr = hr;
        this.cadence = cadence;
    }

    public final String getCadence() {
        return this.cadence;
    }

    public final boolean getFull() {
        return this.full;
    }

    public final String getHr() {
        return this.hr;
    }

    public final String getKm() {
        return this.km;
    }

    public final double getPace() {
        return this.pace;
    }
}
