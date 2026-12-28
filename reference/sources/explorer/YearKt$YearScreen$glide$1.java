package explorer;

import android.view.View;
import androidx.compose.animation.core.AnimationSpec;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.SuspendAnimationKt;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableIntState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$YearScreen$glide$1", f = "Year.kt", i = {}, l = {295}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$glide$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableFloatState $position$delegate;
    final /* synthetic */ MutableIntState $primary$delegate;
    final /* synthetic */ float $velocity;
    final /* synthetic */ View $view;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$glide$1(float f, MutableFloatState mutableFloatState, MutableIntState mutableIntState, View view, Continuation<? super YearKt$YearScreen$glide$1> continuation) {
        super(2, continuation);
        this.$velocity = f;
        this.$position$delegate = mutableFloatState;
        this.$primary$delegate = mutableIntState;
        this.$view = view;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$YearScreen$glide$1(this.$velocity, this.$position$delegate, this.$primary$delegate, this.$view, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                float fYearScreen$lambda$93 = YearKt.YearScreen$lambda$93(this.$position$delegate);
                float fYearScreen$lambda$87 = YearKt.YearScreen$lambda$87(this.$primary$delegate);
                float fCoerceIn = RangesKt.coerceIn(this.$velocity, -5.0f, 5.0f);
                AnimationSpec animationSpecSpring = AnimationSpecKt.spring(0.63f, 210.0f, Boxing.boxFloat(5.0E-4f));
                final View view = this.$view;
                final MutableFloatState mutableFloatState = this.$position$delegate;
                this.label = 1;
                if (SuspendAnimationKt.animate(fYearScreen$lambda$93, fYearScreen$lambda$87, fCoerceIn, animationSpecSpring, new Function2<Float, Float, Unit>() { // from class: explorer.YearKt$YearScreen$glide$1.1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(2);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                        invoke(((Number) p1).floatValue(), ((Number) p2).floatValue());
                        return Unit.INSTANCE;
                    }

                    public final void invoke(float value, float f) {
                        YearKt.YearScreen$trackHeader(view, mutableFloatState, value);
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
        return Unit.INSTANCE;
    }
}
