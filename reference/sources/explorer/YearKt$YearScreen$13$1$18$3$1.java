package explorer;

import android.view.View;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function3;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "speed", ""}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$YearScreen$13$1$18$3$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$13$1$18$3$1 extends SuspendLambda implements Function3<CoroutineScope, Float, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Job> $movement$delegate;
    final /* synthetic */ MutableFloatState $position$delegate;
    final /* synthetic */ PreviewState $previews;
    final /* synthetic */ MutableIntState $primary$delegate;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ float $stride;
    final /* synthetic */ View $view;
    /* synthetic */ float F$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$13$1$18$3$1(float f, MutableFloatState mutableFloatState, MutableIntState mutableIntState, PreviewState previewState, CoroutineScope coroutineScope, MutableState<Job> mutableState, View view, Continuation<? super YearKt$YearScreen$13$1$18$3$1> continuation) {
        super(3, continuation);
        this.$stride = f;
        this.$position$delegate = mutableFloatState;
        this.$primary$delegate = mutableIntState;
        this.$previews = previewState;
        this.$scope = coroutineScope;
        this.$movement$delegate = mutableState;
        this.$view = view;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        return invoke((CoroutineScope) obj, ((Number) obj2).floatValue(), (Continuation<? super Unit>) obj3);
    }

    public final Object invoke(CoroutineScope coroutineScope, float f, Continuation<? super Unit> continuation) {
        YearKt$YearScreen$13$1$18$3$1 yearKt$YearScreen$13$1$18$3$1 = new YearKt$YearScreen$13$1$18$3$1(this.$stride, this.$position$delegate, this.$primary$delegate, this.$previews, this.$scope, this.$movement$delegate, this.$view, continuation);
        yearKt$YearScreen$13$1$18$3$1.F$0 = f;
        return yearKt$YearScreen$13$1$18$3$1.invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                float speed = this.F$0;
                float v = (-speed) / this.$stride;
                YearKt.YearScreen$glide(this.$previews, this.$scope, this.$movement$delegate, this.$primary$delegate, this.$position$delegate, this.$view, RangesKt.coerceIn(MathKt.roundToInt(YearKt.YearScreen$lambda$93(this.$position$delegate) + (RangesKt.coerceIn(v, -4.0f, 4.0f) * 0.14f)), YearKt.YearScreen$lambda$87(this.$primary$delegate) - 1, YearKt.YearScreen$lambda$87(this.$primary$delegate) + 1), v);
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
