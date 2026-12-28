package explorer;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: SamsungHealthManager.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.SamsungHealthManager", f = "SamsungHealthManager.kt", i = {0, 0, 0, 0, 0, 0}, l = {82}, m = "connect$inspect", n = {"checks", "errors", "health", "name", "permission", "$calendarOnly"}, s = {"L$0", "L$1", "L$2", "L$4", "L$5", "Z$0"})
/* loaded from: /tmp/classes4.dex */
final class SamsungHealthManager$connect$inspect$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    Object L$5;
    Object L$6;
    Object L$7;
    boolean Z$0;
    int label;
    /* synthetic */ Object result;

    SamsungHealthManager$connect$inspect$1(Continuation<? super SamsungHealthManager$connect$inspect$1> continuation) {
        super(continuation);
    }

    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return SamsungHealthManager.connect$inspect(null, null, null, false, null, (Continuation) this);
    }
}
