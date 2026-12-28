package explorer;

import java.time.LocalDate;
import java.time.chrono.ChronoLocalDate;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\b\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0010\b\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006¢\u0006\u0004\b\u0007\u0010\bJ\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0003J\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\t\u0010\u0013\u001a\u00020\u0006HÆ\u0003J)\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u0006HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u000f2\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r"}, d2 = {"Lexplorer/BreakDays;", "", "from", "Ljava/time/LocalDate;", "until", "reason", "", "<init>", "(Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/lang/String;)V", "getFrom", "()Ljava/time/LocalDate;", "getUntil", "getReason", "()Ljava/lang/String;", "covers", "", "day", "component1", "component2", "component3", "copy", "equals", "other", "hashCode", "", "toString"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class BreakDays {
    private final LocalDate from;
    private final String reason;
    private final LocalDate until;

    public static /* synthetic */ BreakDays copy$default(BreakDays breakDays, LocalDate localDate, LocalDate localDate2, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            localDate = breakDays.from;
        }
        if ((i & 2) != 0) {
            localDate2 = breakDays.until;
        }
        if ((i & 4) != 0) {
            str = breakDays.reason;
        }
        return breakDays.copy(localDate, localDate2, str);
    }

    /* renamed from: component1, reason: from getter */
    public final LocalDate getFrom() {
        return this.from;
    }

    /* renamed from: component2, reason: from getter */
    public final LocalDate getUntil() {
        return this.until;
    }

    /* renamed from: component3, reason: from getter */
    public final String getReason() {
        return this.reason;
    }

    public final BreakDays copy(LocalDate from, LocalDate until, String reason) {
        Intrinsics.checkNotNullParameter(from, "from");
        Intrinsics.checkNotNullParameter(reason, "reason");
        return new BreakDays(from, until, reason);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof BreakDays)) {
            return false;
        }
        BreakDays breakDays = (BreakDays) other;
        return Intrinsics.areEqual(this.from, breakDays.from) && Intrinsics.areEqual(this.until, breakDays.until) && Intrinsics.areEqual(this.reason, breakDays.reason);
    }

    public int hashCode() {
        return (((this.from.hashCode() * 31) + (this.until == null ? 0 : this.until.hashCode())) * 31) + this.reason.hashCode();
    }

    public String toString() {
        return "BreakDays(from=" + this.from + ", until=" + this.until + ", reason=" + this.reason + ')';
    }

    public BreakDays(LocalDate from, LocalDate until, String reason) {
        Intrinsics.checkNotNullParameter(from, "from");
        Intrinsics.checkNotNullParameter(reason, "reason");
        this.from = from;
        this.until = until;
        this.reason = reason;
    }

    public final LocalDate getFrom() {
        return this.from;
    }

    public final String getReason() {
        return this.reason;
    }

    public final LocalDate getUntil() {
        return this.until;
    }

    public final boolean covers(LocalDate day) {
        Intrinsics.checkNotNullParameter(day, "day");
        return day.compareTo((ChronoLocalDate) this.from) >= 0 && (this.until == null || day.compareTo((ChronoLocalDate) this.until) <= 0);
    }
}
