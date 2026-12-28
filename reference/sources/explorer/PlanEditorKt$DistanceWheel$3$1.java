package explorer;

import androidx.compose.foundation.pager.PagerState;
import androidx.compose.runtime.SnapshotStateKt;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;

/* compiled from: PlanEditor.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanEditorKt$DistanceWheel$3$1", f = "PlanEditor.kt", i = {}, l = {116}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class PlanEditorKt$DistanceWheel$3$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ List<String> $choices;
    final /* synthetic */ PagerState $pager;
    final /* synthetic */ Function1<String, Unit> $select;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    PlanEditorKt$DistanceWheel$3$1(PagerState pagerState, Function1<? super String, Unit> function1, List<String> list, Continuation<? super PlanEditorKt$DistanceWheel$3$1> continuation) {
        super(2, continuation);
        this.$pager = pagerState;
        this.$select = function1;
        this.$choices = list;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlanEditorKt$DistanceWheel$3$1(this.$pager, this.$select, this.$choices, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                final PagerState pagerState = this.$pager;
                Flow flowSnapshotFlow = SnapshotStateKt.snapshotFlow(new Function0() { // from class: explorer.PlanEditorKt$DistanceWheel$3$1$$ExternalSyntheticLambda0
                    public final Object invoke() {
                        return Integer.valueOf(pagerState.getCurrentPage());
                    }
                });
                final Function1<String, Unit> function1 = this.$select;
                final List<String> list = this.$choices;
                this.label = 1;
                if (flowSnapshotFlow.collect(new FlowCollector() { // from class: explorer.PlanEditorKt$DistanceWheel$3$1.2
                    public final Object emit(int it, Continuation<? super Unit> continuation) {
                        Function1<String, Unit> function12 = function1;
                        String str = list.get(it);
                        Intrinsics.checkNotNullExpressionValue(str, "get(...)");
                        function12.invoke(str);
                        return Unit.INSTANCE;
                    }

                    public /* bridge */ /* synthetic */ Object emit(Object value, Continuation $completion) {
                        return emit(((Number) value).intValue(), (Continuation<? super Unit>) $completion);
                    }
                }, (Continuation) this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                break;
            case 1:
                ResultKt.throwOnFailure($result);
                break;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        return Unit.INSTANCE;
    }
}
