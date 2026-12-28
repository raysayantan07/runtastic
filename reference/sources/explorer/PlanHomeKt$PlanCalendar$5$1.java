package explorer;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.ZoneId;
import java.util.List;
import java.util.Map;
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
import kotlinx.coroutines.sync.Mutex;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanHomeKt$PlanCalendar$5$1", f = "PlanHome.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PlanCalendar$5$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ SnapshotStateMap<YearMonth, Boolean> $active;
    final /* synthetic */ Context $app;
    final /* synthetic */ SnapshotStateMap<YearMonth, String> $errors;
    final /* synthetic */ Mutex $gate;
    final /* synthetic */ SnapshotStateMap<YearMonth, MonthIndex> $loaded;
    final /* synthetic */ YearMonth $month;
    final /* synthetic */ boolean $open;
    final /* synthetic */ PreviewState $previews;
    final /* synthetic */ SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> $records;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ MutableState<LocalDate> $today$delegate;
    final /* synthetic */ ZoneId $zone;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlanHomeKt$PlanCalendar$5$1(boolean z, PreviewState previewState, YearMonth yearMonth, MutableState<LocalDate> mutableState, SnapshotStateMap<YearMonth, Boolean> snapshotStateMap, SnapshotStateMap<YearMonth, MonthIndex> snapshotStateMap2, SnapshotStateMap<YearMonth, String> snapshotStateMap3, CoroutineScope coroutineScope, Mutex mutex, Context context, SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> snapshotStateMap4, ZoneId zoneId, Continuation<? super PlanHomeKt$PlanCalendar$5$1> continuation) {
        super(2, continuation);
        this.$open = z;
        this.$previews = previewState;
        this.$month = yearMonth;
        this.$today$delegate = mutableState;
        this.$active = snapshotStateMap;
        this.$loaded = snapshotStateMap2;
        this.$errors = snapshotStateMap3;
        this.$scope = coroutineScope;
        this.$gate = mutex;
        this.$app = context;
        this.$records = snapshotStateMap4;
        this.$zone = zoneId;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlanHomeKt$PlanCalendar$5$1(this.$open, this.$previews, this.$month, this.$today$delegate, this.$active, this.$loaded, this.$errors, this.$scope, this.$gate, this.$app, this.$records, this.$zone, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                if (!this.$open) {
                    this.$previews.setTarget(null);
                }
                this.$today$delegate.setValue(LocalDate.now());
                YearMonth yearMonth = this.$month;
                Intrinsics.checkNotNull(yearMonth);
                YearMonth yearMonthFrom = YearMonth.from(PlanHomeKt.PlanCalendar_942rkJo$lambda$42(this.$today$delegate));
                Intrinsics.checkNotNullExpressionValue(yearMonthFrom, "from(...)");
                Iterable<YearMonth> iterablePrefetchMonths = WorkoutCacheKt.prefetchMonths(yearMonth, yearMonthFrom);
                SnapshotStateMap<YearMonth, Boolean> snapshotStateMap = this.$active;
                SnapshotStateMap<YearMonth, MonthIndex> snapshotStateMap2 = this.$loaded;
                SnapshotStateMap<YearMonth, String> snapshotStateMap3 = this.$errors;
                CoroutineScope coroutineScope = this.$scope;
                MutableState<LocalDate> mutableState = this.$today$delegate;
                Mutex mutex = this.$gate;
                Context context = this.$app;
                SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> snapshotStateMap4 = this.$records;
                ZoneId zoneId = this.$zone;
                for (YearMonth yearMonth2 : iterablePrefetchMonths) {
                    Intrinsics.checkNotNull(yearMonth2);
                    PlanHomeKt.PlanCalendar_942rkJo$request(snapshotStateMap, snapshotStateMap2, snapshotStateMap3, coroutineScope, mutableState, mutex, context, snapshotStateMap4, zoneId, yearMonth2, (1024 & 1024) != 0 ? false : false);
                }
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
