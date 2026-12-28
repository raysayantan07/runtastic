package explorer;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import java.time.Instant;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.ZoneId;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.sync.Mutex;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanHomeKt$PlanCalendar$request$1", f = "PlanHome.kt", i = {1, 2, 3, 3}, l = {240, 241, 246, 249, 256}, m = "invokeSuspend", n = {"cache", "cache", "cache", "manager"}, s = {"L$0", "L$0", "L$0", "L$1"})
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PlanCalendar$request$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ SnapshotStateMap<YearMonth, Boolean> $active;
    final /* synthetic */ Context $app;
    final /* synthetic */ SnapshotStateMap<YearMonth, String> $errors;
    final /* synthetic */ boolean $force;
    final /* synthetic */ Mutex $gate;
    final /* synthetic */ SnapshotStateMap<YearMonth, MonthIndex> $loaded;
    final /* synthetic */ YearMonth $m;
    final /* synthetic */ SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> $records;
    final /* synthetic */ MutableState<LocalDate> $today$delegate;
    final /* synthetic */ ZoneId $zone;
    Object L$0;
    Object L$1;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlanHomeKt$PlanCalendar$request$1(SnapshotStateMap<YearMonth, MonthIndex> snapshotStateMap, YearMonth yearMonth, boolean z, Mutex mutex, Context context, SnapshotStateMap<YearMonth, String> snapshotStateMap2, SnapshotStateMap<YearMonth, Boolean> snapshotStateMap3, SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> snapshotStateMap4, ZoneId zoneId, MutableState<LocalDate> mutableState, Continuation<? super PlanHomeKt$PlanCalendar$request$1> continuation) {
        super(2, continuation);
        this.$loaded = snapshotStateMap;
        this.$m = yearMonth;
        this.$force = z;
        this.$gate = mutex;
        this.$app = context;
        this.$errors = snapshotStateMap2;
        this.$active = snapshotStateMap3;
        this.$records = snapshotStateMap4;
        this.$zone = zoneId;
        this.$today$delegate = mutableState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlanHomeKt$PlanCalendar$request$1(this.$loaded, this.$m, this.$force, this.$gate, this.$app, this.$errors, this.$active, this.$records, this.$zone, this.$today$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:31:0x007d A[Catch: all -> 0x01a1, Exception -> 0x01a4, TryCatch #6 {Exception -> 0x01a4, all -> 0x01a1, blocks: (B:70:0x018c, B:63:0x013b, B:35:0x009e, B:29:0x006f, B:31:0x007d), top: B:88:0x006f }] */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00a4  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00ab A[Catch: all -> 0x0047, Exception -> 0x004a, TRY_ENTER, TryCatch #1 {Exception -> 0x004a, blocks: (B:74:0x019b, B:75:0x01a0, B:14:0x0032, B:17:0x003c, B:40:0x00ab, B:42:0x00ba, B:44:0x00cd, B:47:0x00d7, B:18:0x0042, B:25:0x0051), top: B:86:0x000a }] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x00e7 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:53:0x0103 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:54:0x0104  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x011c A[Catch: all -> 0x0199, TryCatch #3 {all -> 0x0199, blocks: (B:69:0x017f, B:55:0x0108, B:57:0x011c, B:59:0x012e, B:62:0x0136, B:66:0x0148), top: B:87:0x0108 }] */
    /* JADX WARN: Removed duplicated region for block: B:66:0x0148 A[Catch: all -> 0x0199, TRY_ENTER, TryCatch #3 {all -> 0x0199, blocks: (B:69:0x017f, B:55:0x0108, B:57:0x011c, B:59:0x012e, B:62:0x0136, B:66:0x0148), top: B:87:0x0108 }] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r14) throws java.lang.Throwable {
        /*
            Method dump skipped, instructions count: 472
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt$PlanCalendar$request$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    private static final void invokeSuspend$display(SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> snapshotStateMap, YearMonth $m, ZoneId zone, SnapshotStateMap<YearMonth, MonthIndex> snapshotStateMap2, MonthIndex index) {
        Intrinsics.checkNotNull(zone);
        Instant instantNow = Instant.now();
        Intrinsics.checkNotNullExpressionValue(instantNow, "now(...)");
        ((Map) snapshotStateMap).put($m, new CalendarWindow($m, zone, instantNow).days(index.getSessions()));
        ((Map) snapshotStateMap2).put($m, index);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invokeSuspend$lambda$0(Query it) {
        return Unit.INSTANCE;
    }
}
