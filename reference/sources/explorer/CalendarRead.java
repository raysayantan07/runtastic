package explorer;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: WorkoutCache.kt */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B+\u0012\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u0007\u0010\bJ\u000b\u0010\u000e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u000f\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010\u0010\u001a\u0004\u0018\u00010\u0005HÆ\u0003J-\u0010\u0011\u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0016HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0005HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\f¨\u0006\u0018"}, d2 = {"Lexplorer/CalendarRead;", "", "run", "Lexplorer/Run;", "note", "", "routeNote", "<init>", "(Lexplorer/Run;Ljava/lang/String;Ljava/lang/String;)V", "getRun", "()Lexplorer/Run;", "getNote", "()Ljava/lang/String;", "getRouteNote", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class CalendarRead {
    private final String note;
    private final String routeNote;
    private final Run run;

    public CalendarRead() {
        this(null, null, null, 7, null);
    }

    public static /* synthetic */ CalendarRead copy$default(CalendarRead calendarRead, Run run, String str, String str2, int i, Object obj) {
        if ((i & 1) != 0) {
            run = calendarRead.run;
        }
        if ((i & 2) != 0) {
            str = calendarRead.note;
        }
        if ((i & 4) != 0) {
            str2 = calendarRead.routeNote;
        }
        return calendarRead.copy(run, str, str2);
    }

    /* renamed from: component1, reason: from getter */
    public final Run getRun() {
        return this.run;
    }

    /* renamed from: component2, reason: from getter */
    public final String getNote() {
        return this.note;
    }

    /* renamed from: component3, reason: from getter */
    public final String getRouteNote() {
        return this.routeNote;
    }

    public final CalendarRead copy(Run run, String note, String routeNote) {
        return new CalendarRead(run, note, routeNote);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof CalendarRead)) {
            return false;
        }
        CalendarRead calendarRead = (CalendarRead) other;
        return Intrinsics.areEqual(this.run, calendarRead.run) && Intrinsics.areEqual(this.note, calendarRead.note) && Intrinsics.areEqual(this.routeNote, calendarRead.routeNote);
    }

    public int hashCode() {
        return ((((this.run == null ? 0 : this.run.hashCode()) * 31) + (this.note == null ? 0 : this.note.hashCode())) * 31) + (this.routeNote != null ? this.routeNote.hashCode() : 0);
    }

    public String toString() {
        return "CalendarRead(run=" + this.run + ", note=" + this.note + ", routeNote=" + this.routeNote + ")";
    }

    public CalendarRead(Run run, String note, String routeNote) {
        this.run = run;
        this.note = note;
        this.routeNote = routeNote;
    }

    public /* synthetic */ CalendarRead(Run run, String str, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? null : run, (i & 2) != 0 ? null : str, (i & 4) != 0 ? null : str2);
    }

    public final String getNote() {
        return this.note;
    }

    public final String getRouteNote() {
        return this.routeNote;
    }

    public final Run getRun() {
        return this.run;
    }
}
