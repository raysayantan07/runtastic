package explorer;

import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.ui.geometry.Rect;
import java.time.LocalDate;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0005\b\u0002\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003R/\u0010\u0006\u001a\u0004\u0018\u00010\u00052\b\u0010\u0004\u001a\u0004\u0018\u00010\u00058F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b\u000b\u0010\f\u001a\u0004\b\u0007\u0010\b\"\u0004\b\t\u0010\nR/\u0010\u000e\u001a\u0004\u0018\u00010\r2\b\u0010\u0004\u001a\u0004\u0018\u00010\r8F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b\u0013\u0010\f\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012R\u001c\u0010\u0014\u001a\u0004\u0018\u00010\rX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0015\u0010\u0010\"\u0004\b\u0016\u0010\u0012R\u001a\u0010\u0017\u001a\u00020\u0018X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\u0019\u0010\u001a\"\u0004\b\u001b\u0010\u001c¨\u0006\u001d"}, d2 = {"Lexplorer/PreviewState;", "", "<init>", "()V", "<set-?>", "Lexplorer/PreviewTarget;", "target", "getTarget", "()Lexplorer/PreviewTarget;", "setTarget", "(Lexplorer/PreviewTarget;)V", "target$delegate", "Landroidx/compose/runtime/MutableState;", "Ljava/time/LocalDate;", "visibleDate", "getVisibleDate", "()Ljava/time/LocalDate;", "setVisibleDate", "(Ljava/time/LocalDate;)V", "visibleDate$delegate", "previous", "getPrevious", "setPrevious", "bounds", "Landroidx/compose/ui/geometry/Rect;", "getBounds", "()Landroidx/compose/ui/geometry/Rect;", "setBounds", "(Landroidx/compose/ui/geometry/Rect;)V", "app_debug"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
final class PreviewState {
    private LocalDate previous;

    /* renamed from: target$delegate, reason: from kotlin metadata */
    private final MutableState target = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);

    /* renamed from: visibleDate$delegate, reason: from kotlin metadata */
    private final MutableState visibleDate = SnapshotStateKt.mutableStateOf$default((Object) null, (SnapshotMutationPolicy) null, 2, (Object) null);
    private Rect bounds = Rect.Companion.getZero();

    public final PreviewTarget getTarget() {
        return (PreviewTarget) this.target.getValue();
    }

    public final void setTarget(PreviewTarget previewTarget) {
        this.target.setValue(previewTarget);
    }

    public final LocalDate getVisibleDate() {
        return (LocalDate) this.visibleDate.getValue();
    }

    public final void setVisibleDate(LocalDate localDate) {
        this.visibleDate.setValue(localDate);
    }

    public final LocalDate getPrevious() {
        return this.previous;
    }

    public final void setPrevious(LocalDate localDate) {
        this.previous = localDate;
    }

    public final Rect getBounds() {
        return this.bounds;
    }

    public final void setBounds(Rect rect) {
        Intrinsics.checkNotNullParameter(rect, "<set-?>");
        this.bounds = rect;
    }
}
