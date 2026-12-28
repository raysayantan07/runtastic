package explorer;

import androidx.compose.runtime.FloatState;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.PrimitiveSnapshotStateKt;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import kotlin.Metadata;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0007\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0007\b\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R+\u0010\u0007\u001a\u00020\u00032\u0006\u0010\u0006\u001a\u00020\u00038F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b\u000b\u0010\f\u001a\u0004\b\b\u0010\t\"\u0004\b\n\u0010\u0005R+\u0010\u000e\u001a\u00020\r2\u0006\u0010\u0006\u001a\u00020\r8F@FX\u0086\u008e\u0002¢\u0006\u0012\n\u0004\b\u0013\u0010\u0014\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012"}, d2 = {"Lexplorer/CardThrow;", "", "start", "", "<init>", "(F)V", "<set-?>", "x", "getX", "()F", "setX", "x$delegate", "Landroidx/compose/runtime/MutableFloatState;", "", "behind", "getBehind", "()Z", "setBehind", "(Z)V", "behind$delegate", "Landroidx/compose/runtime/MutableState;"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class CardThrow {

    /* renamed from: behind$delegate, reason: from kotlin metadata */
    private final MutableState behind = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);

    /* renamed from: x$delegate, reason: from kotlin metadata */
    private final MutableFloatState x;

    public CardThrow(float start) {
        this.x = PrimitiveSnapshotStateKt.mutableFloatStateOf(start);
    }

    public final float getX() {
        FloatState $this$getValue$iv = this.x;
        return $this$getValue$iv.getFloatValue();
    }

    public final void setX(float f) {
        MutableFloatState $this$setValue$iv = this.x;
        $this$setValue$iv.setFloatValue(f);
    }

    public final boolean getBehind() {
        State $this$getValue$iv = this.behind;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    public final void setBehind(boolean z) {
        MutableState $this$setValue$iv = this.behind;
        Object value$iv = Boolean.valueOf(z);
        $this$setValue$iv.setValue(value$iv);
    }
}
