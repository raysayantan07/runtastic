package explorer;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\u0007\n\u0002\u0010\u000b\n\u0002\b\n\b\u0082\b\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\u0006\u0010\u0010\u001a\u00020\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0005HÆ\u0003J\u001d\u0010\u0013\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u0005HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\r2\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0005HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\f\u001a\u00020\r8F¢\u0006\u0006\u001a\u0004\b\u000e\u0010\u000f"}, d2 = {"Lexplorer/Leg;", "", "unit", "", "value", "", "<init>", "(Ljava/lang/String;I)V", "getUnit", "()Ljava/lang/String;", "getValue", "()I", "time", "", "getTime", "()Z", "label", "component1", "component2", "copy", "equals", "other", "hashCode", "toString"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class Leg {
    private final String unit;
    private final int value;

    public static /* synthetic */ Leg copy$default(Leg leg, String str, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            str = leg.unit;
        }
        if ((i2 & 2) != 0) {
            i = leg.value;
        }
        return leg.copy(str, i);
    }

    /* renamed from: component1, reason: from getter */
    public final String getUnit() {
        return this.unit;
    }

    /* renamed from: component2, reason: from getter */
    public final int getValue() {
        return this.value;
    }

    public final Leg copy(String unit, int value) {
        Intrinsics.checkNotNullParameter(unit, "unit");
        return new Leg(unit, value);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Leg)) {
            return false;
        }
        Leg leg = (Leg) other;
        return Intrinsics.areEqual(this.unit, leg.unit) && this.value == leg.value;
    }

    public int hashCode() {
        return (this.unit.hashCode() * 31) + Integer.hashCode(this.value);
    }

    public String toString() {
        return "Leg(unit=" + this.unit + ", value=" + this.value + ')';
    }

    public Leg(String unit, int value) {
        Intrinsics.checkNotNullParameter(unit, "unit");
        this.unit = unit;
        this.value = value;
    }

    public final String getUnit() {
        return this.unit;
    }

    public final int getValue() {
        return this.value;
    }

    public final boolean getTime() {
        return Intrinsics.areEqual(this.unit, "seconds");
    }

    public final String label() {
        StringBuilder sbAppend;
        String str;
        if (getTime()) {
            sbAppend = new StringBuilder().append(this.value);
            str = " sec";
        } else {
            sbAppend = new StringBuilder().append(this.value);
            str = " m";
        }
        return sbAppend.append(str).toString();
    }
}
