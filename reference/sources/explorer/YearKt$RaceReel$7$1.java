package explorer;

import android.view.View;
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
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "px", ""}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$RaceReel$7$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$RaceReel$7$1 extends SuspendLambda implements Function3<CoroutineScope, Float, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Boolean> $adding$delegate;
    final /* synthetic */ RaceBook $book;
    final /* synthetic */ int $end;
    final /* synthetic */ MutableState<Job> $job$delegate;
    final /* synthetic */ MutableFloatState $pos$delegate;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ MutableFloatState $speed$delegate;
    final /* synthetic */ float $stride;
    final /* synthetic */ View $view;
    /* synthetic */ float F$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$RaceReel$7$1(RaceBook raceBook, float f, int i, MutableState<Boolean> mutableState, MutableFloatState mutableFloatState, CoroutineScope coroutineScope, MutableState<Job> mutableState2, View view, MutableFloatState mutableFloatState2, Continuation<? super YearKt$RaceReel$7$1> continuation) {
        super(3, continuation);
        this.$book = raceBook;
        this.$stride = f;
        this.$end = i;
        this.$adding$delegate = mutableState;
        this.$pos$delegate = mutableFloatState;
        this.$scope = coroutineScope;
        this.$job$delegate = mutableState2;
        this.$view = view;
        this.$speed$delegate = mutableFloatState2;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        return invoke((CoroutineScope) obj, ((Number) obj2).floatValue(), (Continuation<? super Unit>) obj3);
    }

    public final Object invoke(CoroutineScope coroutineScope, float f, Continuation<? super Unit> continuation) {
        YearKt$RaceReel$7$1 yearKt$RaceReel$7$1 = new YearKt$RaceReel$7$1(this.$book, this.$stride, this.$end, this.$adding$delegate, this.$pos$delegate, this.$scope, this.$job$delegate, this.$view, this.$speed$delegate, continuation);
        yearKt$RaceReel$7$1.F$0 = f;
        return yearKt$RaceReel$7$1.invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                float px = this.F$0;
                if (YearKt.RaceReel$lambda$679(this.$adding$delegate) || this.$book.getOpen()) {
                    return Unit.INSTANCE;
                }
                float v = RangesKt.coerceIn((-px) / this.$stride, -5.0f, 5.0f);
                YearKt.RaceReel$settle(this.$scope, this.$job$delegate, this.$pos$delegate, this.$end, this.$view, this.$speed$delegate, RangesKt.coerceIn(MathKt.roundToInt(YearKt.RaceReel$lambda$660(this.$pos$delegate) + (0.19f * v)), 0, this.$end), v);
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
