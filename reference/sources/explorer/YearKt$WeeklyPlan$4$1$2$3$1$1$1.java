package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.runtime.MutableIntState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$WeeklyPlan$4$1$2$3$1$1$1", f = "Year.kt", i = {}, l = {2106}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$WeeklyPlan$4$1$2$3$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableIntState $shake$delegate;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $wiggle;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$WeeklyPlan$4$1$2$3$1$1$1(Animatable<Float, AnimationVector1D> animatable, MutableIntState mutableIntState, Continuation<? super YearKt$WeeklyPlan$4$1$2$3$1$1$1> continuation) {
        super(2, continuation);
        this.$wiggle = animatable;
        this.$shake$delegate = mutableIntState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$WeeklyPlan$4$1$2$3$1$1$1(this.$wiggle, this.$shake$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                if (YearKt$WeeklyPlan$4$1$2.invoke$lambda$96$lambda$95$lambda$32(this.$shake$delegate) > 0) {
                    this.label = 1;
                    if (Animatable.animateTo$default(this.$wiggle, Boxing.boxFloat(0.0f), AnimationSpecKt.spring$default(0.26f, 560.0f, (Object) null, 4, (Object) null), Boxing.boxFloat(24.0f), (Function1) null, (Continuation) this, 8, (Object) null) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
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
