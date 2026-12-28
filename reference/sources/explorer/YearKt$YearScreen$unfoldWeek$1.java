package explorer;

import androidx.compose.foundation.pager.PagerState;
import java.time.LocalDate;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$YearScreen$unfoldWeek$1", f = "Year.kt", i = {}, l = {301, 302}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$unfoldWeek$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ LocalDate $date;
    final /* synthetic */ LocalDate $monday;
    final /* synthetic */ PagerState $sections;
    final /* synthetic */ PagerState $weekPager;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$unfoldWeek$1(PagerState pagerState, LocalDate localDate, LocalDate localDate2, PagerState pagerState2, Continuation<? super YearKt$YearScreen$unfoldWeek$1> continuation) {
        super(2, continuation);
        this.$weekPager = pagerState;
        this.$monday = localDate;
        this.$date = localDate2;
        this.$sections = pagerState2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$YearScreen$unfoldWeek$1(this.$weekPager, this.$monday, this.$date, this.$sections, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0052 A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r9) {
        /*
            r8 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r8.label
            switch(r1) {
                case 0: goto L19;
                case 1: goto L15;
                case 2: goto L11;
                default: goto L9;
            }
        L9:
            java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r9.<init>(r0)
            throw r9
        L11:
            kotlin.ResultKt.throwOnFailure(r9)
            goto L53
        L15:
            kotlin.ResultKt.throwOnFailure(r9)
            goto L3f
        L19:
            kotlin.ResultKt.throwOnFailure(r9)
            androidx.compose.foundation.pager.PagerState r1 = r8.$weekPager
            java.time.temporal.ChronoUnit r2 = java.time.temporal.ChronoUnit.WEEKS
            java.time.LocalDate r3 = r8.$monday
            java.time.temporal.Temporal r3 = (java.time.temporal.Temporal) r3
            java.time.LocalDate r4 = r8.$date
            java.time.temporal.Temporal r4 = (java.time.temporal.Temporal) r4
            long r2 = r2.between(r3, r4)
            int r2 = (int) r2
            int r2 = r2 + 5200
            r4 = r8
            kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
            r3 = 1
            r8.label = r3
            r3 = 0
            r5 = 2
            r6 = 0
            java.lang.Object r1 = androidx.compose.foundation.pager.PagerState.scrollToPage$default(r1, r2, r3, r4, r5, r6)
            if (r1 != r0) goto L3f
            return r0
        L3f:
            androidx.compose.foundation.pager.PagerState r1 = r8.$sections
            r5 = r8
            kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
            r2 = 2
            r8.label = r2
            r2 = 0
            r3 = 0
            r4 = 0
            r6 = 6
            r7 = 0
            java.lang.Object r1 = androidx.compose.foundation.pager.PagerState.animateScrollToPage$default(r1, r2, r3, r4, r5, r6, r7)
            if (r1 != r0) goto L53
            return r0
        L53:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$YearScreen$unfoldWeek$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
