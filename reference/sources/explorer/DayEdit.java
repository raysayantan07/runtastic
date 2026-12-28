package explorer;

import java.time.LocalDate;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\b\u0082\b\u0018\u00002\u00020\u0001B+\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007¢\u0006\u0004\b\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0005HÆ\u0003J\u0015\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007HÆ\u0003J3\u0010\u0014\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\u0014\b\u0002\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007HÆ\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\b\u0010\u0017\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0018\u001a\u00020\u0019HÖ\u0001J\t\u0010\u001a\u001a\u00020\u001bHÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u001d\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\b0\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010"}, d2 = {"Lexplorer/DayEdit;", "", "date", "Ljava/time/LocalDate;", "initial", "Lexplorer/WeekSession;", "accept", "Lkotlin/Function1;", "", "<init>", "(Ljava/time/LocalDate;Lexplorer/WeekSession;Lkotlin/jvm/functions/Function1;)V", "getDate", "()Ljava/time/LocalDate;", "getInitial", "()Lexplorer/WeekSession;", "getAccept", "()Lkotlin/jvm/functions/Function1;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", ""}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class DayEdit {
    private final Function1<WeekSession, Unit> accept;
    private final LocalDate date;
    private final WeekSession initial;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ DayEdit copy$default(DayEdit dayEdit, LocalDate localDate, WeekSession weekSession, Function1 function1, int i, Object obj) {
        if ((i & 1) != 0) {
            localDate = dayEdit.date;
        }
        if ((i & 2) != 0) {
            weekSession = dayEdit.initial;
        }
        if ((i & 4) != 0) {
            function1 = dayEdit.accept;
        }
        return dayEdit.copy(localDate, weekSession, function1);
    }

    /* renamed from: component1, reason: from getter */
    public final LocalDate getDate() {
        return this.date;
    }

    /* renamed from: component2, reason: from getter */
    public final WeekSession getInitial() {
        return this.initial;
    }

    public final Function1<WeekSession, Unit> component3() {
        return this.accept;
    }

    public final DayEdit copy(LocalDate date, WeekSession initial, Function1<? super WeekSession, Unit> accept) {
        Intrinsics.checkNotNullParameter(date, "date");
        Intrinsics.checkNotNullParameter(initial, "initial");
        Intrinsics.checkNotNullParameter(accept, "accept");
        return new DayEdit(date, initial, accept);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof DayEdit)) {
            return false;
        }
        DayEdit dayEdit = (DayEdit) other;
        return Intrinsics.areEqual(this.date, dayEdit.date) && Intrinsics.areEqual(this.initial, dayEdit.initial) && Intrinsics.areEqual(this.accept, dayEdit.accept);
    }

    public int hashCode() {
        return (((this.date.hashCode() * 31) + this.initial.hashCode()) * 31) + this.accept.hashCode();
    }

    public String toString() {
        return "DayEdit(date=" + this.date + ", initial=" + this.initial + ", accept=" + this.accept + ')';
    }

    /* JADX WARN: Multi-variable type inference failed */
    public DayEdit(LocalDate date, WeekSession initial, Function1<? super WeekSession, Unit> function1) {
        Intrinsics.checkNotNullParameter(date, "date");
        Intrinsics.checkNotNullParameter(initial, "initial");
        Intrinsics.checkNotNullParameter(function1, "accept");
        this.date = date;
        this.initial = initial;
        this.accept = function1;
    }

    public final Function1<WeekSession, Unit> getAccept() {
        return this.accept;
    }

    public final LocalDate getDate() {
        return this.date;
    }

    public final WeekSession getInitial() {
        return this.initial;
    }
}
