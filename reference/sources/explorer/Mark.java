package explorer;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Workout.kt */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0015\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u0012\b\b\u0002\u0010\b\u001a\u00020\u0007¢\u0006\u0004\b\t\u0010\nJ\u0006\u0010\u0012\u001a\u00020\u0000J\u0006\u0010\u0013\u001a\u00020\u0000J\u0006\u0010\u0014\u001a\u00020\u0000J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0005HÆ\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0007HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0007HÆ\u0003J3\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00072\b\b\u0002\u0010\b\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u001a\u001a\u00020\u00052\b\u0010\u001b\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001c\u001a\u00020\u001dHÖ\u0001J\t\u0010\u001e\u001a\u00020\u0007HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\b\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0010¨\u0006\u001f"}, d2 = {"Lexplorer/Mark;", "", "kind", "Lexplorer/ActivityKind;", "filled", "", "plan", "", "note", "<init>", "(Lexplorer/ActivityKind;ZLjava/lang/String;Ljava/lang/String;)V", "getKind", "()Lexplorer/ActivityKind;", "getFilled", "()Z", "getPlan", "()Ljava/lang/String;", "getNote", "cycle", "asPlan", "toggle", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "", "toString", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Mark {
    private final boolean filled;
    private final ActivityKind kind;
    private final String note;
    private final String plan;

    public static /* synthetic */ Mark copy$default(Mark mark, ActivityKind activityKind, boolean z, String str, String str2, int i, Object obj) {
        if ((i & 1) != 0) {
            activityKind = mark.kind;
        }
        if ((i & 2) != 0) {
            z = mark.filled;
        }
        if ((i & 4) != 0) {
            str = mark.plan;
        }
        if ((i & 8) != 0) {
            str2 = mark.note;
        }
        return mark.copy(activityKind, z, str, str2);
    }

    /* renamed from: component1, reason: from getter */
    public final ActivityKind getKind() {
        return this.kind;
    }

    /* renamed from: component2, reason: from getter */
    public final boolean getFilled() {
        return this.filled;
    }

    /* renamed from: component3, reason: from getter */
    public final String getPlan() {
        return this.plan;
    }

    /* renamed from: component4, reason: from getter */
    public final String getNote() {
        return this.note;
    }

    public final Mark copy(ActivityKind kind, boolean filled, String plan, String note) {
        Intrinsics.checkNotNullParameter(kind, "kind");
        Intrinsics.checkNotNullParameter(note, "note");
        return new Mark(kind, filled, plan, note);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Mark)) {
            return false;
        }
        Mark mark = (Mark) other;
        return this.kind == mark.kind && this.filled == mark.filled && Intrinsics.areEqual(this.plan, mark.plan) && Intrinsics.areEqual(this.note, mark.note);
    }

    public int hashCode() {
        return (((((this.kind.hashCode() * 31) + Boolean.hashCode(this.filled)) * 31) + (this.plan == null ? 0 : this.plan.hashCode())) * 31) + this.note.hashCode();
    }

    public String toString() {
        return "Mark(kind=" + this.kind + ", filled=" + this.filled + ", plan=" + this.plan + ", note=" + this.note + ")";
    }

    public Mark(ActivityKind kind, boolean filled, String plan, String note) {
        Intrinsics.checkNotNullParameter(kind, "kind");
        Intrinsics.checkNotNullParameter(note, "note");
        this.kind = kind;
        this.filled = filled;
        this.plan = plan;
        this.note = note;
    }

    public /* synthetic */ Mark(ActivityKind activityKind, boolean z, String str, String str2, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(activityKind, z, (i & 4) != 0 ? null : str, (i & 8) != 0 ? "" : str2);
    }

    public final boolean getFilled() {
        return this.filled;
    }

    public final ActivityKind getKind() {
        return this.kind;
    }

    public final String getNote() {
        return this.note;
    }

    public final String getPlan() {
        return this.plan;
    }

    public final Mark cycle() {
        return new Mark((ActivityKind) ActivityKind.getEntries().get((this.kind.ordinal() + 1) % ActivityKind.getEntries().size()), false, null, null, 12, null);
    }

    public final Mark asPlan() {
        String label;
        if (this.kind == ActivityKind.Rest) {
            label = null;
        } else {
            label = this.plan;
            if (label == null) {
                label = this.kind.getLabel();
            }
        }
        return copy$default(this, null, false, label, null, 11, null);
    }

    public final Mark toggle() {
        return copy$default(this, null, !this.filled, null, null, 13, null);
    }
}
