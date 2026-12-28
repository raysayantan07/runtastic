package explorer;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: PlanHome.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanHomeKt$PlanAction$2$1$1", f = "PlanHome.kt", i = {0}, l = {668}, m = "invokeSuspend$hop", n = {"elevation$delegate"}, s = {"L$0"})
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PlanAction$2$1$1$hop$1 extends ContinuationImpl {
    Object L$0;
    int label;
    /* synthetic */ Object result;

    PlanHomeKt$PlanAction$2$1$1$hop$1(Continuation<? super PlanHomeKt$PlanAction$2$1$1$hop$1> continuation) {
        super(continuation);
    }

    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return PlanHomeKt$PlanAction$2$1$1.invokeSuspend$hop(0.0f, null, 0.0f, (Continuation) this);
    }
}
