package explorer;

import android.content.Context;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import java.time.LocalDate;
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

/* compiled from: RecordedRun.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.RecordedRunKt$RunScreen$3$4$1$2$1$1", f = "RecordedRun.kt", i = {}, l = {192}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class RecordedRunKt$RunScreen$3$4$1$2$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $app;
    final /* synthetic */ LocalDate $day;
    final /* synthetic */ SnapshotStateMap<SessionRef, CalendarRead> $reads;
    final /* synthetic */ SessionRef $ref;
    Object L$0;
    Object L$1;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    RecordedRunKt$RunScreen$3$4$1$2$1$1(SnapshotStateMap<SessionRef, CalendarRead> snapshotStateMap, SessionRef sessionRef, Context context, LocalDate localDate, Continuation<? super RecordedRunKt$RunScreen$3$4$1$2$1$1> continuation) {
        super(2, continuation);
        this.$reads = snapshotStateMap;
        this.$ref = sessionRef;
        this.$app = context;
        this.$day = localDate;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new RecordedRunKt$RunScreen$3$4$1$2$1$1(this.$reads, this.$ref, this.$app, this.$day, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Map map;
        SessionRef sessionRef;
        Object $result2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                if (!this.$reads.containsKey(this.$ref)) {
                    map = this.$reads;
                    sessionRef = this.$ref;
                    Context context = this.$app;
                    Intrinsics.checkNotNull(context);
                    this.L$0 = map;
                    this.L$1 = sessionRef;
                    this.label = 1;
                    Object calendarActivity = RecordedRunKt.readCalendarActivity(context, this.$day, this.$ref, (Continuation) this);
                    if (calendarActivity == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    $result2 = $result;
                    $result = calendarActivity;
                    map.put(sessionRef, $result);
                }
                return Unit.INSTANCE;
            case 1:
                SessionRef sessionRef2 = (SessionRef) this.L$1;
                map = (Map) this.L$0;
                ResultKt.throwOnFailure($result);
                sessionRef = sessionRef2;
                $result2 = $result;
                map.put(sessionRef, $result);
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
