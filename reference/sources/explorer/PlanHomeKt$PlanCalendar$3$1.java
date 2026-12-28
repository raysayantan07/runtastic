package explorer;

import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import java.time.LocalDate;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanHomeKt$PlanCalendar$3$1", f = "PlanHome.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PlanCalendar$3$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ SnapshotStateMap<LocalDate, Mark> $draft;
    final /* synthetic */ MutableState<Boolean> $editing$delegate;
    final /* synthetic */ MutableState<String> $feedback$delegate;
    final /* synthetic */ MutableState<LocalDate> $first$delegate;
    final /* synthetic */ boolean $open;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlanHomeKt$PlanCalendar$3$1(boolean z, SnapshotStateMap<LocalDate, Mark> snapshotStateMap, MutableState<LocalDate> mutableState, MutableState<Boolean> mutableState2, MutableState<String> mutableState3, Continuation<? super PlanHomeKt$PlanCalendar$3$1> continuation) {
        super(2, continuation);
        this.$open = z;
        this.$draft = snapshotStateMap;
        this.$first$delegate = mutableState;
        this.$editing$delegate = mutableState2;
        this.$feedback$delegate = mutableState3;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlanHomeKt$PlanCalendar$3$1(this.$open, this.$draft, this.$first$delegate, this.$editing$delegate, this.$feedback$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                if (!this.$open) {
                    PlanHomeKt.PlanCalendar_942rkJo$reset(this.$draft, this.$first$delegate, this.$editing$delegate, this.$feedback$delegate);
                }
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
