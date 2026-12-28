package explorer;

import kotlin.Metadata;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0013\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\b\u0082\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J;\u0010\u0015\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u00032\b\b\u0002\u0010\u0007\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0016\u001a\u00020\u00172\b\u0010\u0018\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÖ\u0001J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000bR\u0011\u0010\u0007\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000b"}, d2 = {"Lexplorer/Consistency;", "", "now", "", "best", "totalDays", "missed", "comeback", "<init>", "(IIIII)V", "getNow", "()I", "getBest", "getTotalDays", "getMissed", "getComeback", "component1", "component2", "component3", "component4", "component5", "copy", "equals", "", "other", "hashCode", "toString", ""}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class Consistency {
    private final int best;
    private final int comeback;
    private final int missed;
    private final int now;
    private final int totalDays;

    public static /* synthetic */ Consistency copy$default(Consistency consistency, int i, int i2, int i3, int i4, int i5, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            i = consistency.now;
        }
        if ((i6 & 2) != 0) {
            i2 = consistency.best;
        }
        int i7 = i2;
        if ((i6 & 4) != 0) {
            i3 = consistency.totalDays;
        }
        int i8 = i3;
        if ((i6 & 8) != 0) {
            i4 = consistency.missed;
        }
        int i9 = i4;
        if ((i6 & 16) != 0) {
            i5 = consistency.comeback;
        }
        return consistency.copy(i, i7, i8, i9, i5);
    }

    /* renamed from: component1, reason: from getter */
    public final int getNow() {
        return this.now;
    }

    /* renamed from: component2, reason: from getter */
    public final int getBest() {
        return this.best;
    }

    /* renamed from: component3, reason: from getter */
    public final int getTotalDays() {
        return this.totalDays;
    }

    /* renamed from: component4, reason: from getter */
    public final int getMissed() {
        return this.missed;
    }

    /* renamed from: component5, reason: from getter */
    public final int getComeback() {
        return this.comeback;
    }

    public final Consistency copy(int now, int best, int totalDays, int missed, int comeback) {
        return new Consistency(now, best, totalDays, missed, comeback);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Consistency)) {
            return false;
        }
        Consistency consistency = (Consistency) other;
        return this.now == consistency.now && this.best == consistency.best && this.totalDays == consistency.totalDays && this.missed == consistency.missed && this.comeback == consistency.comeback;
    }

    public int hashCode() {
        return (((((((Integer.hashCode(this.now) * 31) + Integer.hashCode(this.best)) * 31) + Integer.hashCode(this.totalDays)) * 31) + Integer.hashCode(this.missed)) * 31) + Integer.hashCode(this.comeback);
    }

    public String toString() {
        return "Consistency(now=" + this.now + ", best=" + this.best + ", totalDays=" + this.totalDays + ", missed=" + this.missed + ", comeback=" + this.comeback + ')';
    }

    public Consistency(int now, int best, int totalDays, int missed, int comeback) {
        this.now = now;
        this.best = best;
        this.totalDays = totalDays;
        this.missed = missed;
        this.comeback = comeback;
    }

    public final int getBest() {
        return this.best;
    }

    public final int getComeback() {
        return this.comeback;
    }

    public final int getMissed() {
        return this.missed;
    }

    public final int getNow() {
        return this.now;
    }

    public final int getTotalDays() {
        return this.totalDays;
    }
}
