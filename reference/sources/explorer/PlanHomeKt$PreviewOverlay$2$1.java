package explorer;

import android.content.Context;
import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanHomeKt$PreviewOverlay$2$1", f = "PlanHome.kt", i = {0}, l = {713, 726}, m = "invokeSuspend", n = {"$this$LaunchedEffect"}, s = {"L$0"})
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PreviewOverlay$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $app;
    final /* synthetic */ MutableState<PreviewTarget> $displayed$delegate;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $pop;
    final /* synthetic */ SnapshotStateMap<SessionRef, CalendarRead> $reads;
    final /* synthetic */ PreviewState $state;
    final /* synthetic */ PreviewTarget $target;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlanHomeKt$PreviewOverlay$2$1(Animatable<Float, AnimationVector1D> animatable, PreviewState previewState, SnapshotStateMap<SessionRef, CalendarRead> snapshotStateMap, PreviewTarget previewTarget, MutableState<PreviewTarget> mutableState, Context context, Continuation<? super PlanHomeKt$PreviewOverlay$2$1> continuation) {
        super(2, continuation);
        this.$pop = animatable;
        this.$state = previewState;
        this.$reads = snapshotStateMap;
        this.$target = previewTarget;
        this.$displayed$delegate = mutableState;
        this.$app = context;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> planHomeKt$PreviewOverlay$2$1 = new PlanHomeKt$PreviewOverlay$2$1(this.$pop, this.$state, this.$reads, this.$target, this.$displayed$delegate, this.$app, continuation);
        planHomeKt$PreviewOverlay$2$1.L$0 = obj;
        return planHomeKt$PreviewOverlay$2$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x006e  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x007c  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r14) {
        /*
            Method dump skipped, instructions count: 224
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt$PreviewOverlay$2$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* compiled from: PlanHome.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.PlanHomeKt$PreviewOverlay$2$1$1", f = "PlanHome.kt", i = {0}, l = {720}, m = "invokeSuspend", n = {"ref"}, s = {"L$1"})
    /* renamed from: explorer.PlanHomeKt$PreviewOverlay$2$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Context $app;
        final /* synthetic */ SnapshotStateMap<SessionRef, CalendarRead> $reads;
        final /* synthetic */ PreviewState $state;
        final /* synthetic */ PreviewTarget $target;
        Object L$0;
        Object L$1;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(PreviewTarget previewTarget, Context context, PreviewState previewState, SnapshotStateMap<SessionRef, CalendarRead> snapshotStateMap, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$target = previewTarget;
            this.$app = context;
            this.$state = previewState;
            this.$reads = snapshotStateMap;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$target, this.$app, this.$state, this.$reads, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:10:0x0039  */
        /* JADX WARN: Removed duplicated region for block: B:16:0x006d  */
        /* JADX WARN: Removed duplicated region for block: B:18:0x0079  */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:13:0x005b -> B:14:0x0061). Please report as a decompilation issue!!! */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r10) {
            /*
                r9 = this;
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r1 = r9.label
                switch(r1) {
                    case 0: goto L22;
                    case 1: goto L11;
                    default: goto L9;
                }
            L9:
                java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
                java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                r10.<init>(r0)
                throw r10
            L11:
                java.lang.Object r1 = r9.L$1
                explorer.SessionRef r1 = (explorer.SessionRef) r1
                java.lang.Object r2 = r9.L$0
                java.util.Iterator r2 = (java.util.Iterator) r2
                kotlin.ResultKt.throwOnFailure(r10)
                r3 = r1
                r4 = r2
                r1 = r10
                r2 = r0
                r0 = r9
                goto L61
            L22:
                kotlin.ResultKt.throwOnFailure(r10)
                explorer.PreviewTarget r1 = r9.$target
                java.util.List r1 = r1.getSessions()
                java.util.Iterator r1 = r1.iterator()
                r2 = r1
                r1 = r0
                r0 = r10
                r10 = r9
            L33:
                boolean r3 = r2.hasNext()
                if (r3 == 0) goto L79
                java.lang.Object r3 = r2.next()
                explorer.SessionRef r3 = (explorer.SessionRef) r3
                android.content.Context r4 = r10.$app
                kotlin.jvm.internal.Intrinsics.checkNotNull(r4)
                explorer.PreviewTarget r5 = r10.$target
                java.time.LocalDate r5 = r5.getDate()
                r6 = r10
                kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
                r10.L$0 = r2
                r10.L$1 = r3
                r7 = 1
                r10.label = r7
                java.lang.Object r4 = explorer.RecordedRunKt.readCalendarActivity(r4, r5, r3, r6)
                if (r4 != r1) goto L5b
                return r1
            L5b:
                r8 = r0
                r0 = r10
                r10 = r4
                r4 = r2
                r2 = r1
                r1 = r8
            L61:
                explorer.CalendarRead r10 = (explorer.CalendarRead) r10
                explorer.PreviewState r5 = r0.$state
                explorer.PreviewTarget r5 = r5.getTarget()
                explorer.PreviewTarget r6 = r0.$target
                if (r5 != r6) goto L74
                androidx.compose.runtime.snapshots.SnapshotStateMap<explorer.SessionRef, explorer.CalendarRead> r5 = r0.$reads
                java.util.Map r5 = (java.util.Map) r5
                r5.put(r3, r10)
            L74:
                r10 = r0
                r0 = r1
                r1 = r2
                r2 = r4
                goto L33
            L79:
                kotlin.Unit r1 = kotlin.Unit.INSTANCE
                return r1
            */
            throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt$PreviewOverlay$2$1.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }
}
