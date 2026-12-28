package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.animation.core.EasingKt;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableState;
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
@DebugMetadata(c = "explorer.YearKt$RaceShelf$2$4$1$1", f = "Year.kt", i = {}, l = {4003, 4006}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$RaceShelf$2$4$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableFloatState $direction$delegate;
    final /* synthetic */ boolean $leaving;
    final /* synthetic */ MutableState<Integer> $outgoing$delegate;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $slide;
    final /* synthetic */ int $year;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$RaceShelf$2$4$1$1(boolean z, Animatable<Float, AnimationVector1D> animatable, int i, MutableFloatState mutableFloatState, MutableState<Integer> mutableState, Continuation<? super YearKt$RaceShelf$2$4$1$1> continuation) {
        super(2, continuation);
        this.$leaving = z;
        this.$slide = animatable;
        this.$year = i;
        this.$direction$delegate = mutableFloatState;
        this.$outgoing$delegate = mutableState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$RaceShelf$2$4$1$1(this.$leaving, this.$slide, this.$year, this.$direction$delegate, this.$outgoing$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object $result2;
        Integer numRaceShelf_uFdPcIQ$lambda$634;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                if (this.$leaving) {
                    this.label = 1;
                    if (Animatable.animateTo$default(this.$slide, Boxing.boxFloat(YearKt.RaceShelf_uFdPcIQ$lambda$631(this.$direction$delegate) * 0.85f), AnimationSpecKt.tween$default(195, 0, EasingKt.getLinearOutSlowInEasing(), 2, (Object) null), (Object) null, (Function1) null, (Continuation) this, 12, (Object) null) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    $result2 = $result;
                    numRaceShelf_uFdPcIQ$lambda$634 = YearKt.RaceShelf_uFdPcIQ$lambda$634(this.$outgoing$delegate);
                    int i = this.$year;
                    if (numRaceShelf_uFdPcIQ$lambda$634 != null && numRaceShelf_uFdPcIQ$lambda$634.intValue() == i) {
                        this.$outgoing$delegate.setValue(null);
                    }
                    return Unit.INSTANCE;
                }
                if (!(((Number) this.$slide.getValue()).floatValue() == 0.0f)) {
                    this.label = 2;
                    if (Animatable.animateTo$default(this.$slide, Boxing.boxFloat(0.0f), AnimationSpecKt.tween$default(245, 0, EasingKt.getLinearOutSlowInEasing(), 2, (Object) null), (Object) null, (Function1) null, (Continuation) this, 12, (Object) null) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    $result2 = $result;
                }
                return Unit.INSTANCE;
            case 1:
                $result2 = $result;
                ResultKt.throwOnFailure($result2);
                numRaceShelf_uFdPcIQ$lambda$634 = YearKt.RaceShelf_uFdPcIQ$lambda$634(this.$outgoing$delegate);
                int i2 = this.$year;
                if (numRaceShelf_uFdPcIQ$lambda$634 != null) {
                    this.$outgoing$delegate.setValue(null);
                    break;
                }
                return Unit.INSTANCE;
            case 2:
                $result2 = $result;
                ResultKt.throwOnFailure($result2);
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
