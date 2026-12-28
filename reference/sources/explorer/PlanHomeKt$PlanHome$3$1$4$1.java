package explorer;

import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function3;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "speed", ""}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanHomeKt$PlanHome$3$1$4$1", f = "PlanHome.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PlanHome$3$1$4$1 extends SuspendLambda implements Function3<CoroutineScope, Float, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Boolean> $expanded$delegate;
    final /* synthetic */ MutableFloatState $fraction$delegate;
    final /* synthetic */ MutableState<Job> $motion$delegate;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ float $travel;
    /* synthetic */ float F$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlanHomeKt$PlanHome$3$1$4$1(float f, MutableFloatState mutableFloatState, CoroutineScope coroutineScope, MutableState<Job> mutableState, MutableState<Boolean> mutableState2, Continuation<? super PlanHomeKt$PlanHome$3$1$4$1> continuation) {
        super(3, continuation);
        this.$travel = f;
        this.$fraction$delegate = mutableFloatState;
        this.$scope = coroutineScope;
        this.$motion$delegate = mutableState;
        this.$expanded$delegate = mutableState2;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        return invoke((CoroutineScope) obj, ((Number) obj2).floatValue(), (Continuation<? super Unit>) obj3);
    }

    public final Object invoke(CoroutineScope coroutineScope, float f, Continuation<? super Unit> continuation) {
        PlanHomeKt$PlanHome$3$1$4$1 planHomeKt$PlanHome$3$1$4$1 = new PlanHomeKt$PlanHome$3$1$4$1(this.$travel, this.$fraction$delegate, this.$scope, this.$motion$delegate, this.$expanded$delegate, continuation);
        planHomeKt$PlanHome$3$1$4$1.F$0 = f;
        return planHomeKt$PlanHome$3$1$4$1.invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                float speed = this.F$0;
                CoroutineScope coroutineScope = this.$scope;
                MutableState<Job> mutableState = this.$motion$delegate;
                MutableState<Boolean> mutableState2 = this.$expanded$delegate;
                MutableFloatState mutableFloatState = this.$fraction$delegate;
                boolean z = true;
                if (Math.abs(speed) > this.$travel * 0.8f) {
                    if (speed >= 0.0f) {
                        z = false;
                    }
                } else if (PlanHomeKt.PlanHome_Iv8Zu3U$lambda$5(this.$fraction$delegate) <= 0.5f) {
                    z = false;
                }
                PlanHomeKt.PlanHome_Iv8Zu3U$settle(coroutineScope, mutableState, mutableState2, mutableFloatState, z);
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
