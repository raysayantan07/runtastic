package explorer;

import com.samsung.android.sdk.health.data.data.AggregatedData;
import com.samsung.android.sdk.health.data.request.AggregateRequest;
import com.samsung.android.sdk.health.data.response.DataResponse;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;

/* compiled from: SamsungHealthRepository.kt */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0010\b\u0010\u0000\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0002\u0012\u0004\u0012\u00020\u00030\u0001H\n"}, d2 = {"<anonymous>", "Lkotlin/Pair;", "", ""}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.SamsungHealthRepository$aggregate$value$1", f = "SamsungHealthRepository.kt", i = {}, l = {205}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class SamsungHealthRepository$aggregate$value$1 extends SuspendLambda implements Function1<Continuation<? super Pair<? extends Object, ? extends Integer>>, Object> {
    final /* synthetic */ Function0<AggregateRequest<?>> $op;
    int label;
    final /* synthetic */ SamsungHealthRepository this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    SamsungHealthRepository$aggregate$value$1(SamsungHealthRepository samsungHealthRepository, Function0<? extends AggregateRequest<?>> function0, Continuation<? super SamsungHealthRepository$aggregate$value$1> continuation) {
        super(1, continuation);
        this.this$0 = samsungHealthRepository;
        this.$op = function0;
    }

    public final Continuation<Unit> create(Continuation<?> continuation) {
        return new SamsungHealthRepository$aggregate$value$1(this.this$0, this.$op, continuation);
    }

    public final Object invoke(Continuation<? super Pair<? extends Object, Integer>> continuation) {
        return create(continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                this.label = 1;
                Object objAggregateData = this.this$0.store.aggregateData((AggregateRequest) this.$op.invoke(), (Continuation) this);
                if (objAggregateData != coroutine_suspended) {
                    $result = objAggregateData;
                    break;
                } else {
                    return coroutine_suspended;
                }
            case 1:
                ResultKt.throwOnFailure($result);
                break;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        List list = ((DataResponse) $result).getDataList();
        AggregatedData aggregatedData = (AggregatedData) CollectionsKt.lastOrNull(list);
        return TuplesKt.to(aggregatedData != null ? aggregatedData.getValue() : null, Boxing.boxInt(list.size()));
    }
}
