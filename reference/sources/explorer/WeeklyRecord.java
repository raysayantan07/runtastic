package explorer;

import androidx.compose.ui.geometry.Rect;
import java.time.LocalDate;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\b\u0082\b\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0006\u0010\u0007\u001a\u00020\b¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0012\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005HÆ\u0003J\t\u0010\u0013\u001a\u00020\bHÆ\u0003J-\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u000e\b\u0002\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u00052\b\b\u0002\u0010\u0007\u001a\u00020\bHÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010"}, d2 = {"Lexplorer/WeeklyRecord;", "", "day", "Ljava/time/LocalDate;", "refs", "", "Lexplorer/SessionRef;", "bounds", "Landroidx/compose/ui/geometry/Rect;", "<init>", "(Ljava/time/LocalDate;Ljava/util/List;Landroidx/compose/ui/geometry/Rect;)V", "getDay", "()Ljava/time/LocalDate;", "getRefs", "()Ljava/util/List;", "getBounds", "()Landroidx/compose/ui/geometry/Rect;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", ""}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class WeeklyRecord {
    private final Rect bounds;
    private final LocalDate day;
    private final List<SessionRef> refs;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ WeeklyRecord copy$default(WeeklyRecord weeklyRecord, LocalDate localDate, List list, Rect rect, int i, Object obj) {
        if ((i & 1) != 0) {
            localDate = weeklyRecord.day;
        }
        if ((i & 2) != 0) {
            list = weeklyRecord.refs;
        }
        if ((i & 4) != 0) {
            rect = weeklyRecord.bounds;
        }
        return weeklyRecord.copy(localDate, list, rect);
    }

    /* renamed from: component1, reason: from getter */
    public final LocalDate getDay() {
        return this.day;
    }

    public final List<SessionRef> component2() {
        return this.refs;
    }

    /* renamed from: component3, reason: from getter */
    public final Rect getBounds() {
        return this.bounds;
    }

    public final WeeklyRecord copy(LocalDate day, List<SessionRef> refs, Rect bounds) {
        Intrinsics.checkNotNullParameter(day, "day");
        Intrinsics.checkNotNullParameter(refs, "refs");
        Intrinsics.checkNotNullParameter(bounds, "bounds");
        return new WeeklyRecord(day, refs, bounds);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof WeeklyRecord)) {
            return false;
        }
        WeeklyRecord weeklyRecord = (WeeklyRecord) other;
        return Intrinsics.areEqual(this.day, weeklyRecord.day) && Intrinsics.areEqual(this.refs, weeklyRecord.refs) && Intrinsics.areEqual(this.bounds, weeklyRecord.bounds);
    }

    public int hashCode() {
        return (((this.day.hashCode() * 31) + this.refs.hashCode()) * 31) + this.bounds.hashCode();
    }

    public String toString() {
        return "WeeklyRecord(day=" + this.day + ", refs=" + this.refs + ", bounds=" + this.bounds + ')';
    }

    public WeeklyRecord(LocalDate day, List<SessionRef> list, Rect bounds) {
        Intrinsics.checkNotNullParameter(day, "day");
        Intrinsics.checkNotNullParameter(list, "refs");
        Intrinsics.checkNotNullParameter(bounds, "bounds");
        this.day = day;
        this.refs = list;
        this.bounds = bounds;
    }

    public final Rect getBounds() {
        return this.bounds;
    }

    public final LocalDate getDay() {
        return this.day;
    }

    public final List<SessionRef> getRefs() {
        return this.refs;
    }
}
