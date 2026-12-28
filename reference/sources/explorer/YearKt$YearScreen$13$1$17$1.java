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
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "speed", ""}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$YearScreen$13$1$17$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$13$1$17$1 extends SuspendLambda implements Function3<CoroutineScope, Float, Continuation<? super Unit>, Object> {
    final /* synthetic */ int $active;
    final /* synthetic */ GoalBook $book;
    final /* synthetic */ MutableFloatState $drag;
    final /* synthetic */ MutableState<Boolean> $expanded$delegate;
    final /* synthetic */ MutableFloatState $kick$delegate;
    final /* synthetic */ RaceBook $races;
    final /* synthetic */ float $threshold;
    final /* synthetic */ View $view;
    /* synthetic */ float F$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$13$1$17$1(float f, MutableFloatState mutableFloatState, int i, RaceBook raceBook, GoalBook goalBook, View view, MutableFloatState mutableFloatState2, MutableState<Boolean> mutableState, Continuation<? super YearKt$YearScreen$13$1$17$1> continuation) {
        super(3, continuation);
        this.$threshold = f;
        this.$drag = mutableFloatState;
        this.$active = i;
        this.$races = raceBook;
        this.$book = goalBook;
        this.$view = view;
        this.$kick$delegate = mutableFloatState2;
        this.$expanded$delegate = mutableState;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        return invoke((CoroutineScope) obj, ((Number) obj2).floatValue(), (Continuation<? super Unit>) obj3);
    }

    public final Object invoke(CoroutineScope coroutineScope, float f, Continuation<? super Unit> continuation) {
        YearKt$YearScreen$13$1$17$1 yearKt$YearScreen$13$1$17$1 = new YearKt$YearScreen$13$1$17$1(this.$threshold, this.$drag, this.$active, this.$races, this.$book, this.$view, this.$kick$delegate, this.$expanded$delegate, continuation);
        yearKt$YearScreen$13$1$17$1.F$0 = f;
        return yearKt$YearScreen$13$1$17$1.invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                float speed = this.F$0;
                this.$kick$delegate.setFloatValue(RangesKt.coerceIn(((-speed) / this.$threshold) / 18, -4.0f, 4.0f));
                if (speed < -500.0f || this.$drag.getFloatValue() < (-this.$threshold)) {
                    if (this.$active == 3) {
                        this.$races.setSummary(true);
                    } else if (this.$active == 2 && this.$book.getItems().isEmpty()) {
                        this.$book.open(-1);
                    } else {
                        if (!YearKt.YearScreen$lambda$99(this.$expanded$delegate)) {
                            YearKt.actionTap(this.$view);
                        }
                        YearKt.YearScreen$lambda$100(this.$expanded$delegate, true);
                    }
                } else if (speed > 500.0f || this.$drag.getFloatValue() > this.$threshold) {
                    YearKt.YearScreen$lambda$100(this.$expanded$delegate, false);
                }
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
