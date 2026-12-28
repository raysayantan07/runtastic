package explorer;

import java.time.YearMonth;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lexplorer/MonthIndex;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$YearScreen$10$1$index$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$10$1$index$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super MonthIndex>, Object> {
    final /* synthetic */ WorkoutCache $cache;
    final /* synthetic */ YearMonth $month;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$10$1$index$1(WorkoutCache workoutCache, YearMonth yearMonth, Continuation<? super YearKt$YearScreen$10$1$index$1> continuation) {
        super(2, continuation);
        this.$cache = workoutCache;
        this.$month = yearMonth;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$YearScreen$10$1$index$1(this.$cache, this.$month, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super MonthIndex> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                WorkoutCache workoutCache = this.$cache;
                YearMonth yearMonth = this.$month;
                Intrinsics.checkNotNull(yearMonth);
                return workoutCache.load(yearMonth);
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
