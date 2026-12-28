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
@DebugMetadata(c = "explorer.YearKt$PlanLibrary$1$1", f = "Year.kt", i = {}, l = {2590, 2592}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$PlanLibrary$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Animatable<Float, AnimationVector1D> $flight;
    final /* synthetic */ MutableIntState $focus$delegate;
    final /* synthetic */ int $slot;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$PlanLibrary$1$1(int i, Animatable<Float, AnimationVector1D> animatable, MutableIntState mutableIntState, Continuation<? super YearKt$PlanLibrary$1$1> continuation) {
        super(2, continuation);
        this.$slot = i;
        this.$flight = animatable;
        this.$focus$delegate = mutableIntState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$PlanLibrary$1$1(this.$slot, this.$flight, this.$focus$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                if (this.$slot < 0) {
                    if (YearKt.PlanLibrary$lambda$321(this.$focus$delegate) >= 0) {
                        this.label = 2;
                        if (Animatable.animateTo$default(this.$flight, Boxing.boxFloat(0.0f), AnimationSpecKt.spring(0.61f, 148.0f, Boxing.boxFloat(0.001f)), (Object) null, (Function1) null, (Continuation) this, 12, (Object) null) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        this.$focus$delegate.setIntValue(-1);
                    }
                } else {
                    this.$focus$delegate.setIntValue(this.$slot);
                    this.label = 1;
                    if (Animatable.animateTo$default(this.$flight, Boxing.boxFloat(1.0f), AnimationSpecKt.spring(0.71f, 108.0f, Boxing.boxFloat(0.001f)), Boxing.boxFloat(-1.6f), (Function1) null, (Continuation) this, 8, (Object) null) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
                return Unit.INSTANCE;
            case 1:
                ResultKt.throwOnFailure($result);
                return Unit.INSTANCE;
            case 2:
                ResultKt.throwOnFailure($result);
                this.$focus$delegate.setIntValue(-1);
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
