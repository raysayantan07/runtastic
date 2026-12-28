package explorer;

import androidx.compose.runtime.MutableState;
import java.io.IOException;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.ZoneId;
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
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lexplorer/MonthIndex;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$YearScreen$10$1$2$index$1", f = "Year.kt", i = {}, l = {390}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$10$1$2$index$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super MonthIndex>, Object> {
    final /* synthetic */ WorkoutCache $cache;
    final /* synthetic */ boolean $manual;
    final /* synthetic */ YearMonth $month;
    final /* synthetic */ SamsungHealthRepository $repo;
    final /* synthetic */ MutableState<LocalDate> $today$delegate;
    final /* synthetic */ ZoneId $zone;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$10$1$2$index$1(WorkoutCache workoutCache, SamsungHealthRepository samsungHealthRepository, YearMonth yearMonth, ZoneId zoneId, boolean z, MutableState<LocalDate> mutableState, Continuation<? super YearKt$YearScreen$10$1$2$index$1> continuation) {
        super(2, continuation);
        this.$cache = workoutCache;
        this.$repo = samsungHealthRepository;
        this.$month = yearMonth;
        this.$zone = zoneId;
        this.$manual = z;
        this.$today$delegate = mutableState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$YearScreen$10$1$2$index$1(this.$cache, this.$repo, this.$month, this.$zone, this.$manual, this.$today$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super MonthIndex> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) throws IOException {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                WorkoutCache workoutCache = this.$cache;
                SamsungHealthRepository samsungHealthRepository = this.$repo;
                YearMonth yearMonth = this.$month;
                LocalDate localDateYearScreen$lambda$6 = YearKt.YearScreen$lambda$6(this.$today$delegate);
                Intrinsics.checkNotNullExpressionValue(localDateYearScreen$lambda$6, "access$YearScreen$lambda$6(...)");
                ZoneId zoneId = this.$zone;
                Intrinsics.checkNotNull(zoneId);
                this.label = 1;
                Object objSyncMonth = YearKt.syncMonth(workoutCache, samsungHealthRepository, yearMonth, localDateYearScreen$lambda$6, zoneId, this.$manual, (Continuation) this);
                if (objSyncMonth == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return objSyncMonth;
            case 1:
                ResultKt.throwOnFailure($result);
                return $result;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
