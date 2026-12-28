package explorer;

import androidx.compose.animation.core.AnimationSpec;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.SuspendAnimationKt;
import androidx.compose.runtime.MutableFloatState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanHomeKt$PlanHome$settle$1", f = "PlanHome.kt", i = {}, l = {59}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PlanHome$settle$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableFloatState $fraction$delegate;
    final /* synthetic */ boolean $open;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlanHomeKt$PlanHome$settle$1(boolean z, MutableFloatState mutableFloatState, Continuation<? super PlanHomeKt$PlanHome$settle$1> continuation) {
        super(2, continuation);
        this.$open = z;
        this.$fraction$delegate = mutableFloatState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlanHomeKt$PlanHome$settle$1(this.$open, this.$fraction$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                float fPlanHome_Iv8Zu3U$lambda$5 = PlanHomeKt.PlanHome_Iv8Zu3U$lambda$5(this.$fraction$delegate);
                float f = this.$open ? 1.0f : 0.0f;
                AnimationSpec animationSpecSpring$default = AnimationSpecKt.spring$default(0.94f, 390.0f, (Object) null, 4, (Object) null);
                final MutableFloatState mutableFloatState = this.$fraction$delegate;
                this.label = 1;
                if (SuspendAnimationKt.animate$default(fPlanHome_Iv8Zu3U$lambda$5, f, 0.0f, animationSpecSpring$default, new Function2() { // from class: explorer.PlanHomeKt$PlanHome$settle$1$$ExternalSyntheticLambda0
                    public final Object invoke(Object obj, Object obj2) {
                        return PlanHomeKt$PlanHome$settle$1.invokeSuspend$lambda$0(mutableFloatState, ((Float) obj).floatValue(), ((Float) obj2).floatValue());
                    }
                }, (Continuation) this, 4, (Object) null) == coroutine_suspended) {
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

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invokeSuspend$lambda$0(MutableFloatState $fraction$delegate, float value, float f) {
        $fraction$delegate.setFloatValue(RangesKt.coerceIn(value, 0.0f, 1.0f));
        return Unit.INSTANCE;
    }
}
