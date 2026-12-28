package explorer;

import android.content.Context;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$YearScreen$10$1", f = "Year.kt", i = {0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 5, 5, 5, 5, 5, 5, 5, 6, 6, 6, 6, 6, 6}, l = {350, 356, 368, 369, 378, 389, 392}, m = "invokeSuspend", n = {"$this$LaunchedEffect", "folder", "zone", "manual", "$this$LaunchedEffect", "folder", "zone", "cache", "pending", "manual", "$this$LaunchedEffect", "folder", "zone", "cache", "pending", "month", "manual", "$this$LaunchedEffect", "folder", "zone", "cache", "pending", "month", "index", "manual", "folder", "zone", "cache", "pending", "failures", "manager", "manual", "folder", "zone", "cache", "failures", "repo", "month", "manual", "folder", "zone", "cache", "failures", "repo", "manual"}, s = {"L$0", "L$1", "L$2", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$6", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$6", "L$7", "I$0", "L$0", "L$1", "L$2", "L$3", "L$4", "L$11", "I$0", "L$0", "L$1", "L$2", "L$3", "L$9", "L$11", "I$0", "L$0", "L$1", "L$2", "L$3", "L$9", "I$0"})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$10$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $app;
    final /* synthetic */ MutableState<Boolean> $busy$delegate;
    final /* synthetic */ MutableState<Boolean> $connected$delegate;
    final /* synthetic */ MutableIntState $lastRetry$delegate;
    final /* synthetic */ SnapshotStateMap<YearMonth, Map<LocalDate, DayRuns>> $loaded;
    final /* synthetic */ List<YearMonth> $months;
    final /* synthetic */ SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> $recordings;
    final /* synthetic */ MutableIntState $retry$delegate;
    final /* synthetic */ MutableState<String> $status$delegate;
    final /* synthetic */ MutableState<LocalDate> $today$delegate;
    int I$0;
    private /* synthetic */ Object L$0;
    Object L$1;
    Object L$10;
    Object L$11;
    Object L$2;
    Object L$3;
    Object L$4;
    Object L$5;
    Object L$6;
    Object L$7;
    Object L$8;
    Object L$9;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$10$1(Context context, List<YearMonth> list, SnapshotStateMap<YearMonth, Map<LocalDate, DayRuns>> snapshotStateMap, MutableIntState mutableIntState, MutableIntState mutableIntState2, MutableState<Boolean> mutableState, SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> snapshotStateMap2, MutableState<LocalDate> mutableState2, MutableState<Boolean> mutableState3, MutableState<String> mutableState4, Continuation<? super YearKt$YearScreen$10$1> continuation) {
        super(2, continuation);
        this.$app = context;
        this.$months = list;
        this.$loaded = snapshotStateMap;
        this.$retry$delegate = mutableIntState;
        this.$lastRetry$delegate = mutableIntState2;
        this.$busy$delegate = mutableState;
        this.$recordings = snapshotStateMap2;
        this.$today$delegate = mutableState2;
        this.$connected$delegate = mutableState3;
        this.$status$delegate = mutableState4;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> yearKt$YearScreen$10$1 = new YearKt$YearScreen$10$1(this.$app, this.$months, this.$loaded, this.$retry$delegate, this.$lastRetry$delegate, this.$busy$delegate, this.$recordings, this.$today$delegate, this.$connected$delegate, this.$status$delegate, continuation);
        yearKt$YearScreen$10$1.L$0 = obj;
        return yearKt$YearScreen$10$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Can't wrap try/catch for region: R(10:111|190|187|114|(1:116)(1:117)|118|119|191|120|121) */
    /* JADX WARN: Can't wrap try/catch for region: R(13:111|112|190|113|187|114|(1:116)(1:117)|118|119|191|120|121|(1:123)(4:124|196|125|(1:127)(5:128|129|204|109|(7:152|153|154|172|(1:174)(1:175)|176|177)(0)))) */
    /* JADX WARN: Can't wrap try/catch for region: R(5:67|68|181|69|(1:71)(7:72|73|194|77|(2:(2:80|(0))|84)|219|(1:52))) */
    /* JADX WARN: Can't wrap try/catch for region: R(7:72|73|194|77|(2:(2:80|(0))|84)|219|(1:52)) */
    /* JADX WARN: Code restructure failed: missing block: B:135:0x0588, code lost:
    
        r2 = r19;
     */
    /* JADX WARN: Code restructure failed: missing block: B:137:0x058c, code lost:
    
        r2 = r19;
        r10 = r20;
     */
    /* JADX WARN: Code restructure failed: missing block: B:138:0x0590, code lost:
    
        r20 = r7;
        r0 = r9;
        r7 = r34;
        r9 = r35;
     */
    /* JADX WARN: Code restructure failed: missing block: B:75:0x0339, code lost:
    
        r14 = r3;
        r3 = r4;
        r4 = r5;
        r5 = r15;
        r11 = r21;
        r8 = r22;
        r15 = r23;
        r13 = r24;
        r6 = r25;
     */
    /* JADX WARN: Code restructure failed: missing block: B:93:0x03b7, code lost:
    
        kotlin.jvm.internal.Intrinsics.checkNotNull(r5);
        r13.add(r5);
     */
    /* JADX WARN: Code restructure failed: missing block: B:94:0x03bf, code lost:
    
        r0 = move-exception;
     */
    /* JADX WARN: Code restructure failed: missing block: B:95:0x03c0, code lost:
    
        throw r0;
     */
    /* JADX WARN: Not initialized variable reg: 10, insn: 0x0185: MOVE (r8 I:??[OBJECT, ARRAY] A[D('cache' explorer.WorkoutCache)]) = (r10 I:??[OBJECT, ARRAY] A[D('folder' java.io.File)]), block:B:34:0x0182 */
    /* JADX WARN: Not initialized variable reg: 7, insn: 0x0182: MOVE (r13 I:??[OBJECT, ARRAY]) = (r7 I:??[OBJECT, ARRAY] A[D('pending' java.util.List)]), block:B:34:0x0182 */
    /* JADX WARN: Not initialized variable reg: 8, insn: 0x0183: MOVE (r14 I:??[OBJECT, ARRAY]) = (r8 I:??[OBJECT, ARRAY] A[D('cache' explorer.WorkoutCache)]), block:B:34:0x0182 */
    /* JADX WARN: Not initialized variable reg: 9, insn: 0x0184: MOVE (r15 I:??[OBJECT, ARRAY]) = (r9 I:??[OBJECT, ARRAY] A[D('zone' java.time.ZoneId)]), block:B:34:0x0182 */
    /* JADX WARN: Path cross not found for [B:80:0x036a, B:84:0x038a], limit reached: 221 */
    /* JADX WARN: Removed duplicated region for block: B:100:0x040e  */
    /* JADX WARN: Removed duplicated region for block: B:105:0x0447 A[Catch: Exception -> 0x05f0, CancellationException -> 0x05f8, TryCatch #31 {CancellationException -> 0x05f8, Exception -> 0x05f0, blocks: (B:103:0x042d, B:105:0x0447, B:107:0x0453), top: B:193:0x042d }] */
    /* JADX WARN: Removed duplicated region for block: B:107:0x0453 A[Catch: Exception -> 0x05f0, CancellationException -> 0x05f8, TRY_LEAVE, TryCatch #31 {CancellationException -> 0x05f8, Exception -> 0x05f0, blocks: (B:103:0x042d, B:105:0x0447, B:107:0x0453), top: B:193:0x042d }] */
    /* JADX WARN: Removed duplicated region for block: B:111:0x0486 A[Catch: Exception -> 0x05dd, CancellationException -> 0x05e7, TRY_LEAVE, TryCatch #25 {CancellationException -> 0x05e7, Exception -> 0x05dd, blocks: (B:109:0x0480, B:111:0x0486), top: B:204:0x0480 }] */
    /* JADX WARN: Removed duplicated region for block: B:127:0x0559 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:128:0x055a  */
    /* JADX WARN: Removed duplicated region for block: B:152:0x05cd  */
    /* JADX WARN: Removed duplicated region for block: B:174:0x0628  */
    /* JADX WARN: Removed duplicated region for block: B:175:0x062b  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0265 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:50:0x0266  */
    /* JADX WARN: Removed duplicated region for block: B:54:0x028b  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x02ea A[Catch: Exception -> 0x0392, CancellationException -> 0x03ab, TRY_LEAVE, TryCatch #8 {CancellationException -> 0x03ab, blocks: (B:65:0x02e5, B:67:0x02ea, B:69:0x031e), top: B:183:0x02e5 }] */
    /* JADX WARN: Removed duplicated region for block: B:76:0x0349  */
    /* JADX WARN: Removed duplicated region for block: B:79:0x0368  */
    /* JADX WARN: Removed duplicated region for block: B:93:0x03b7  */
    /* JADX WARN: Removed duplicated region for block: B:99:0x040d A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:128:0x055a -> B:129:0x0567). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:140:0x05a3 -> B:204:0x0480). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:72:0x0325 -> B:73:0x0333). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:76:0x0349 -> B:194:0x0360). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:92:0x03b5 -> B:52:0x0285). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:93:0x03b7 -> B:52:0x0285). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r35) {
        /*
            Method dump skipped, instructions count: 1620
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$YearScreen$10$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0016  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.Object invokeSuspend$publishMonth(androidx.compose.runtime.snapshots.SnapshotStateMap<java.time.YearMonth, java.util.Map<java.time.LocalDate, java.util.List<explorer.SessionRef>>> r21, androidx.compose.runtime.snapshots.SnapshotStateMap<java.time.YearMonth, java.util.Map<java.time.LocalDate, explorer.DayRuns>> r22, explorer.WorkoutCache r23, java.time.ZoneId r24, java.io.File r25, androidx.compose.runtime.MutableState<java.time.LocalDate> r26, java.time.YearMonth r27, explorer.MonthIndex r28, kotlin.coroutines.Continuation<? super kotlin.Unit> r29) {
        /*
            Method dump skipped, instructions count: 270
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$YearScreen$10$1.invokeSuspend$publishMonth(androidx.compose.runtime.snapshots.SnapshotStateMap, androidx.compose.runtime.snapshots.SnapshotStateMap, explorer.WorkoutCache, java.time.ZoneId, java.io.File, androidx.compose.runtime.MutableState, java.time.YearMonth, explorer.MonthIndex, kotlin.coroutines.Continuation):java.lang.Object");
    }
}
