package explorer;

import android.view.View;
import androidx.compose.foundation.pager.PagerState;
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
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$RaceShelf$2$3$2$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$RaceShelf$2$3$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ RaceBook $book;
    final /* synthetic */ MutableFloatState $direction$delegate;
    final /* synthetic */ int $first;
    final /* synthetic */ MutableState<Integer> $outgoing$delegate;
    final /* synthetic */ PagerState $pager;
    final /* synthetic */ View $view;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$RaceShelf$2$3$2$1(int i, PagerState pagerState, RaceBook raceBook, View view, MutableFloatState mutableFloatState, MutableState<Integer> mutableState, Continuation<? super YearKt$RaceShelf$2$3$2$1> continuation) {
        super(2, continuation);
        this.$first = i;
        this.$pager = pagerState;
        this.$book = raceBook;
        this.$view = view;
        this.$direction$delegate = mutableFloatState;
        this.$outgoing$delegate = mutableState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$RaceShelf$2$3$2$1(this.$first, this.$pager, this.$book, this.$view, this.$direction$delegate, this.$outgoing$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                int selected = this.$first + this.$pager.getCurrentPage();
                if (this.$book.getYear() != selected) {
                    this.$direction$delegate.setFloatValue(selected > this.$book.getYear() ? -1.0f : 1.0f);
                    this.$outgoing$delegate.setValue(Boxing.boxInt(this.$book.getYear()));
                    this.$book.setYear(selected);
                    YearKt.selectionTick(this.$view);
                }
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
