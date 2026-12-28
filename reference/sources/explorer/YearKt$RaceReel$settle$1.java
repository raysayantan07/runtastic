package explorer;

import android.view.View;
import androidx.compose.animation.core.AnimationSpec;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.SuspendAnimationKt;
import androidx.compose.runtime.MutableFloatState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$RaceReel$settle$1", f = "Year.kt", i = {}, l = {4044}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$RaceReel$settle$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ int $end;
    final /* synthetic */ MutableFloatState $pos$delegate;
    final /* synthetic */ MutableFloatState $speed$delegate;
    final /* synthetic */ int $target;
    final /* synthetic */ float $v;
    final /* synthetic */ View $view;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$RaceReel$settle$1(int i, float f, MutableFloatState mutableFloatState, int i2, View view, MutableFloatState mutableFloatState2, Continuation<? super YearKt$RaceReel$settle$1> continuation) {
        super(2, continuation);
        this.$target = i;
        this.$v = f;
        this.$pos$delegate = mutableFloatState;
        this.$end = i2;
        this.$view = view;
        this.$speed$delegate = mutableFloatState2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$RaceReel$settle$1(this.$target, this.$v, this.$pos$delegate, this.$end, this.$view, this.$speed$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                float fRaceReel$lambda$660 = YearKt.RaceReel$lambda$660(this.$pos$delegate);
                float f = this.$target;
                float f2 = this.$v;
                AnimationSpec animationSpecSpring = AnimationSpecKt.spring(0.78f, 115.0f, Boxing.boxFloat(0.001f));
                final int i = this.$end;
                final View view = this.$view;
                final MutableFloatState mutableFloatState = this.$pos$delegate;
                final MutableFloatState mutableFloatState2 = this.$speed$delegate;
                this.label = 1;
                if (SuspendAnimationKt.animate(fRaceReel$lambda$660, f, f2, animationSpecSpring, new Function2<Float, Float, Unit>() { // from class: explorer.YearKt$RaceReel$settle$1.1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(2);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                        invoke(((Number) p1).floatValue(), ((Number) p2).floatValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(float x, float velocity) {
                        YearKt.RaceReel$move$668(i, view, mutableFloatState, mutableFloatState2, x, velocity);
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
        this.$pos$delegate.setFloatValue(this.$target);
        this.$speed$delegate.setFloatValue(0.0f);
        return Unit.INSTANCE;
    }
}
