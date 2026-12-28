package explorer;

import kotlin.Metadata;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;

/* compiled from: Year.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$YearScreen$10$1", f = "Year.kt", i = {0}, l = {353}, m = "invokeSuspend$publishMonth", n = {"month"}, s = {"L$0"})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$10$1$publishMonth$1 extends ContinuationImpl {
    Object L$0;
    Object L$1;
    int label;
    /* synthetic */ Object result;

    YearKt$YearScreen$10$1$publishMonth$1(Continuation<? super YearKt$YearScreen$10$1$publishMonth$1> continuation) {
        super(continuation);
    }

    public final Object invokeSuspend(Object obj) {
        this.result = obj;
        this.label |= Integer.MIN_VALUE;
        return YearKt$YearScreen$10$1.invokeSuspend$publishMonth(null, null, null, null, null, null, null, null, (Continuation) this);
    }
}
