package explorer;

import android.view.View;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import java.time.LocalDate;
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
@Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "velocity", ""}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$YearScreen$13$1$13$2$7$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$13$1$13$2$7$1 extends SuspendLambda implements Function3<CoroutineScope, Float, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableFloatState $cursor$delegate;
    final /* synthetic */ MutableIntState $departing$delegate;
    final /* synthetic */ MutableIntState $page$delegate;
    final /* synthetic */ float $pageWidth;
    final /* synthetic */ MutableState<Job> $periodJob$delegate;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ MutableState<LocalDate> $today$delegate;
    final /* synthetic */ View $view;
    /* synthetic */ float F$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$13$1$13$2$7$1(float f, MutableFloatState mutableFloatState, CoroutineScope coroutineScope, MutableState<Job> mutableState, MutableState<LocalDate> mutableState2, MutableIntState mutableIntState, MutableIntState mutableIntState2, View view, Continuation<? super YearKt$YearScreen$13$1$13$2$7$1> continuation) {
        super(3, continuation);
        this.$pageWidth = f;
        this.$cursor$delegate = mutableFloatState;
        this.$scope = coroutineScope;
        this.$periodJob$delegate = mutableState;
        this.$today$delegate = mutableState2;
        this.$page$delegate = mutableIntState;
        this.$departing$delegate = mutableIntState2;
        this.$view = view;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        return invoke((CoroutineScope) obj, ((Number) obj2).floatValue(), (Continuation<? super Unit>) obj3);
    }

    public final Object invoke(CoroutineScope coroutineScope, float f, Continuation<? super Unit> continuation) {
        YearKt$YearScreen$13$1$13$2$7$1 yearKt$YearScreen$13$1$13$2$7$1 = new YearKt$YearScreen$13$1$13$2$7$1(this.$pageWidth, this.$cursor$delegate, this.$scope, this.$periodJob$delegate, this.$today$delegate, this.$page$delegate, this.$departing$delegate, this.$view, continuation);
        yearKt$YearScreen$13$1$13$2$7$1.F$0 = f;
        return yearKt$YearScreen$13$1$13$2$7$1.invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                float velocity = this.F$0;
                float v = (-velocity) / this.$pageWidth;
                YearKt$YearScreen$13$1.invoke$lambda$115$movePeriod(this.$scope, this.$periodJob$delegate, this.$today$delegate, this.$page$delegate, this.$departing$delegate, this.$cursor$delegate, this.$view, MathKt.roundToInt(YearKt$YearScreen$13$1.invoke$lambda$25(this.$cursor$delegate) + (RangesKt.coerceIn(v, -3.5f, 3.5f) * 0.16f)), v);
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
