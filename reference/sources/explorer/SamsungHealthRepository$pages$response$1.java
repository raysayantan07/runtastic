package explorer;

import com.samsung.android.sdk.health.data.data.HealthDataPoint;
import com.samsung.android.sdk.health.data.request.InstantTimeFilter;
import com.samsung.android.sdk.health.data.request.Ordering;
import com.samsung.android.sdk.health.data.request.ReadDataRequest;
import com.samsung.android.sdk.health.data.response.DataResponse;
import java.time.Instant;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;

/* compiled from: SamsungHealthRepository.kt */
@Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\b\u0010\u0000\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00030\u0002\u0012\u0004\u0012\u00020\u00040\u0001H\n"}, d2 = {"<anonymous>", "Lkotlin/Pair;", "Lcom/samsung/android/sdk/health/data/response/DataResponse;", "Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;", ""}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.SamsungHealthRepository$pages$response$1", f = "SamsungHealthRepository.kt", i = {}, l = {166}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class SamsungHealthRepository$pages$response$1 extends SuspendLambda implements Function1<Continuation<? super Pair<? extends DataResponse<HealthDataPoint>, ? extends Integer>>, Object> {
    final /* synthetic */ ReadDataRequest.DualTimeBuilder<HealthDataPoint> $builder;
    final /* synthetic */ Instant $from;
    final /* synthetic */ String $name;
    final /* synthetic */ Instant $to;
    final /* synthetic */ Ref.ObjectRef<String> $token;
    int label;
    final /* synthetic */ SamsungHealthRepository this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    SamsungHealthRepository$pages$response$1(ReadDataRequest.DualTimeBuilder<HealthDataPoint> dualTimeBuilder, Instant instant, Instant instant2, String str, Ref.ObjectRef<String> objectRef, SamsungHealthRepository samsungHealthRepository, Continuation<? super SamsungHealthRepository$pages$response$1> continuation) {
        super(1, continuation);
        this.$builder = dualTimeBuilder;
        this.$from = instant;
        this.$to = instant2;
        this.$name = str;
        this.$token = objectRef;
        this.this$0 = samsungHealthRepository;
    }

    public final Continuation<Unit> create(Continuation<?> continuation) {
        return new SamsungHealthRepository$pages$response$1(this.$builder, this.$from, this.$to, this.$name, this.$token, this.this$0, continuation);
    }

    public final Object invoke(Continuation<? super Pair<DataResponse<HealthDataPoint>, Integer>> continuation) {
        return create(continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                ReadDataRequest request = this.$builder.setInstantTimeFilter(InstantTimeFilter.Companion.of(this.$from, this.$to, true, false)).setOrdering(Ordering.DESC).setPageSize(Intrinsics.areEqual(this.$name, "Exercise") ? 3 : 100).setPageToken((String) this.$token.element).build();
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
        DataResponse result = (DataResponse) $result;
        return TuplesKt.to(result, Boxing.boxInt(result.getDataList().size()));
    }
}
