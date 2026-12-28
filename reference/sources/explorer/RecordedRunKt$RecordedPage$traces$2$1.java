package explorer;

import androidx.compose.runtime.ProduceStateScope;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* compiled from: RecordedRun.kt */
@Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u0010\u0012\f\u0012\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00030\u0002H\n"}, d2 = {"<anonymous>", "", "Landroidx/compose/runtime/ProduceStateScope;", "", "Lexplorer/Trace;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.RecordedRunKt$RecordedPage$traces$2$1", f = "RecordedRun.kt", i = {}, l = {208}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class RecordedRunKt$RecordedPage$traces$2$1 extends SuspendLambda implements Function2<ProduceStateScope<List<? extends Trace>>, Continuation<? super Unit>, Object> {
    final /* synthetic */ Run $run;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    RecordedRunKt$RecordedPage$traces$2$1(Run run, Continuation<? super RecordedRunKt$RecordedPage$traces$2$1> continuation) {
        super(2, continuation);
        this.$run = run;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> recordedRunKt$RecordedPage$traces$2$1 = new RecordedRunKt$RecordedPage$traces$2$1(this.$run, continuation);
        recordedRunKt$RecordedPage$traces$2$1.L$0 = obj;
        return recordedRunKt$RecordedPage$traces$2$1;
    }

    public final Object invoke(ProduceStateScope<List<Trace>> produceStateScope, Continuation<? super Unit> continuation) {
        return create(produceStateScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* compiled from: RecordedRun.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lexplorer/Trace;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.RecordedRunKt$RecordedPage$traces$2$1$1", f = "RecordedRun.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.RecordedRunKt$RecordedPage$traces$2$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends Trace>>, Object> {
        final /* synthetic */ Run $run;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Run run, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$run = run;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$run, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<Trace>> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    return RecordedRunKt.traces(this.$run);
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public final Object invokeSuspend(Object $result) {
        ProduceStateScope $this$produceState;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                $this$produceState = (ProduceStateScope) this.L$0;
                this.L$0 = $this$produceState;
                this.label = 1;
                Object objWithContext = BuildersKt.withContext(Dispatchers.getDefault(), new AnonymousClass1(this.$run, null), (Continuation) this);
                if (objWithContext != coroutine_suspended) {
                    $result = objWithContext;
                    break;
                } else {
                    return coroutine_suspended;
                }
            case 1:
                ProduceStateScope produceStateScope = (ProduceStateScope) this.L$0;
                ResultKt.throwOnFailure($result);
                $this$produceState = produceStateScope;
                break;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        $this$produceState.setValue($result);
        return Unit.INSTANCE;
    }
}
