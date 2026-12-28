package explorer;

import explorer.SamsungHealthRepository;
import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: SamsungHealthRepository.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.SamsungHealthRepository$refresh$2", f = "SamsungHealthRepository.kt", i = {0, 0}, l = {575}, m = "invokeSuspend$safe", n = {"$emit", "name"}, s = {"L$0", "L$1"})
/* loaded from: /tmp/classes4.dex */
final class SamsungHealthRepository$refresh$2$safe$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    int label;
    /* synthetic */ Object result;

    SamsungHealthRepository$refresh$2$safe$1(Continuation<? super SamsungHealthRepository$refresh$2$safe$1> continuation) {
        super(continuation);
    }

    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return SamsungHealthRepository.AnonymousClass2.invokeSuspend$safe(null, null, null, (Continuation) this);
    }
}
