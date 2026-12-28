package explorer;

import com.samsung.android.sdk.health.data.data.HealthDataPoint;
import com.samsung.android.sdk.health.data.request.DataTypes;
import com.samsung.android.sdk.health.data.request.LocalDateFilter;
import com.samsung.android.sdk.health.data.request.Ordering;
import com.samsung.android.sdk.health.data.request.ReadDataRequest;
import com.samsung.android.sdk.health.data.response.DataResponse;
import java.time.LocalDate;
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
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Ref;

/* compiled from: SamsungHealthRepository.kt */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\b\u0010\u0000\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0002\u0012\u0004\u0012\u00020\u00030\u0001H\n"}, d2 = {"<anonymous>", "Lkotlin/Pair;", "Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;", ""}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.SamsungHealthRepository$energy$e$search$2", f = "SamsungHealthRepository.kt", i = {}, l = {284}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class SamsungHealthRepository$energy$e$search$2 extends SuspendLambda implements Function1<Continuation<? super Pair<? extends HealthDataPoint, ? extends Integer>>, Object> {
    final /* synthetic */ LocalDate $exclusiveEnd;
    final /* synthetic */ LocalDate $first;
    final /* synthetic */ Ref.ObjectRef<String> $phase;
    int label;
    final /* synthetic */ SamsungHealthRepository this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    SamsungHealthRepository$energy$e$search$2(Ref.ObjectRef<String> objectRef, LocalDate localDate, LocalDate localDate2, SamsungHealthRepository samsungHealthRepository, Continuation<? super SamsungHealthRepository$energy$e$search$2> continuation) {
        super(1, continuation);
        this.$phase = objectRef;
        this.$first = localDate;
        this.$exclusiveEnd = localDate2;
        this.this$0 = samsungHealthRepository;
    }

    public final Continuation<Unit> create(Continuation<?> continuation) {
        return new SamsungHealthRepository$energy$e$search$2(this.$phase, this.$first, this.$exclusiveEnd, this.this$0, continuation);
    }

    public final Object invoke(Continuation<? super Pair<HealthDataPoint, Integer>> continuation) {
        return create(continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                this.$phase.element = "build date request";
                ReadDataRequest request = DataTypes.ENERGY_SCORE.getReadDataRequestBuilder().setLocalDateFilter(LocalDateFilter.Companion.of(this.$first, this.$exclusiveEnd)).setOrdering(Ordering.DESC).setPageSize(1).build();
                this.$phase.element = "readData";
                this.label = 1;
                Object data = this.this$0.store.readData(request, (Continuation) this);
                if (data != coroutine_suspended) {
                    $result = data;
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
        return TuplesKt.to(CollectionsKt.firstOrNull(list), Boxing.boxInt(list.size()));
    }
}
