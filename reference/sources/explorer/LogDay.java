package explorer;

import java.time.LocalDate;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0010\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\t¢\u0006\u0004\b\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0007HÆ\u0003J\t\u0010\u0017\u001a\u00020\tHÆ\u0003J1\u0010\u0018\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\tHÆ\u0001J\u0013\u0010\u0019\u001a\u00020\u001a2\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001c\u001a\u00020\u001dHÖ\u0001J\t\u0010\u001e\u001a\u00020\u0007HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013"}, d2 = {"Lexplorer/LogDay;", "", "date", "Ljava/time/LocalDate;", "work", "Lexplorer/WeekSession;", "result", "", "actual", "", "<init>", "(Ljava/time/LocalDate;Lexplorer/WeekSession;Ljava/lang/String;D)V", "getDate", "()Ljava/time/LocalDate;", "getWork", "()Lexplorer/WeekSession;", "getResult", "()Ljava/lang/String;", "getActual", "()D", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class LogDay {
    private final double actual;
    private final LocalDate date;
    private final String result;
    private final WeekSession work;

    public static /* synthetic */ LogDay copy$default(LogDay logDay, LocalDate localDate, WeekSession weekSession, String str, double d, int i, Object obj) {
        if ((i & 1) != 0) {
            localDate = logDay.date;
        }
        if ((i & 2) != 0) {
            weekSession = logDay.work;
        }
        WeekSession weekSession2 = weekSession;
        if ((i & 4) != 0) {
            str = logDay.result;
        }
        String str2 = str;
        if ((i & 8) != 0) {
            d = logDay.actual;
        }
        return logDay.copy(localDate, weekSession2, str2, d);
    }

    /* renamed from: component1, reason: from getter */
    public final LocalDate getDate() {
        return this.date;
    }

    /* renamed from: component2, reason: from getter */
    public final WeekSession getWork() {
        return this.work;
    }

    /* renamed from: component3, reason: from getter */
    public final String getResult() {
        return this.result;
    }

    /* renamed from: component4, reason: from getter */
    public final double getActual() {
        return this.actual;
    }

    public final LogDay copy(LocalDate date, WeekSession work, String result, double actual) {
        Intrinsics.checkNotNullParameter(date, "date");
        Intrinsics.checkNotNullParameter(work, "work");
        Intrinsics.checkNotNullParameter(result, "result");
        return new LogDay(date, work, result, actual);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof LogDay)) {
            return false;
        }
        LogDay logDay = (LogDay) other;
        return Intrinsics.areEqual(this.date, logDay.date) && Intrinsics.areEqual(this.work, logDay.work) && Intrinsics.areEqual(this.result, logDay.result) && Double.compare(this.actual, logDay.actual) == 0;
    }

    public int hashCode() {
        return (((((this.date.hashCode() * 31) + this.work.hashCode()) * 31) + this.result.hashCode()) * 31) + Double.hashCode(this.actual);
    }

    public String toString() {
        return "LogDay(date=" + this.date + ", work=" + this.work + ", result=" + this.result + ", actual=" + this.actual + ')';
    }

    public LogDay(LocalDate date, WeekSession work, String result, double actual) {
        Intrinsics.checkNotNullParameter(date, "date");
        Intrinsics.checkNotNullParameter(work, "work");
        Intrinsics.checkNotNullParameter(result, "result");
        this.date = date;
        this.work = work;
        this.result = result;
        this.actual = actual;
    }

    public final double getActual() {
        return this.actual;
    }

    public final LocalDate getDate() {
        return this.date;
    }

    public final String getResult() {
        return this.result;
    }

    public final WeekSession getWork() {
        return this.work;
    }
}
