package explorer;

import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: SamsungHealthRepository.kt */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lexplorer/Metric;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.SamsungHealthRepository$refresh$2$run$1", f = "SamsungHealthRepository.kt", i = {}, l = {583}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class SamsungHealthRepository$refresh$2$run$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends Metric>>, Object> {
    final /* synthetic */ Function2<String, Panel, Unit> $emit;
    final /* synthetic */ boolean $outdoor;
    int label;
    final /* synthetic */ SamsungHealthRepository this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    SamsungHealthRepository$refresh$2$run$1(SamsungHealthRepository samsungHealthRepository, boolean z, Function2<? super String, ? super Panel, Unit> function2, Continuation<? super SamsungHealthRepository$refresh$2$run$1> continuation) {
        super(2, continuation);
        this.this$0 = samsungHealthRepository;
        this.$outdoor = z;
        this.$emit = function2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new SamsungHealthRepository$refresh$2$run$1(this.this$0, this.$outdoor, this.$emit, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<Metric>> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                this.label = 1;
                Object objExercise = this.this$0.exercise(this.$outdoor, this.$emit, (Continuation) this);
                return objExercise == coroutine_suspended ? coroutine_suspended : objExercise;
            case 1:
                ResultKt.throwOnFailure($result);
                return $result;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
