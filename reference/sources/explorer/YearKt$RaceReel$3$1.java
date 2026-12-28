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
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$RaceReel$3$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$RaceReel$3$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Boolean> $adding$delegate;
    final /* synthetic */ RaceBook $book;
    final /* synthetic */ int $end;
    final /* synthetic */ MutableState<Job> $job$delegate;
    final /* synthetic */ MutableFloatState $pos$delegate;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ MutableFloatState $speed$delegate;
    final /* synthetic */ View $view;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$RaceReel$3$1(RaceBook raceBook, MutableState<Boolean> mutableState, CoroutineScope coroutineScope, MutableState<Job> mutableState2, MutableFloatState mutableFloatState, int i, View view, MutableFloatState mutableFloatState2, Continuation<? super YearKt$RaceReel$3$1> continuation) {
        super(2, continuation);
        this.$book = raceBook;
        this.$adding$delegate = mutableState;
        this.$scope = coroutineScope;
        this.$job$delegate = mutableState2;
        this.$pos$delegate = mutableFloatState;
        this.$end = i;
        this.$view = view;
        this.$speed$delegate = mutableFloatState2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$RaceReel$3$1(this.$book, this.$adding$delegate, this.$scope, this.$job$delegate, this.$pos$delegate, this.$end, this.$view, this.$speed$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                if (!this.$book.getOpen() && YearKt.RaceReel$lambda$679(this.$adding$delegate)) {
                    YearKt.RaceReel$lambda$680(this.$adding$delegate, false);
                    YearKt.RaceReel$settle(this.$scope, this.$job$delegate, this.$pos$delegate, this.$end, this.$view, this.$speed$delegate, 0, 0.0f);
                }
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
