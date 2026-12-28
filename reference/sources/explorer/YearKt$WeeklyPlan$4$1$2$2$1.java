package explorer;

import androidx.compose.foundation.ScrollState;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.ui.unit.Density;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$WeeklyPlan$4$1$2$2$1", f = "Year.kt", i = {}, l = {2073, 2075}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$WeeklyPlan$4$1$2$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Density $density;
    final /* synthetic */ List<Float> $fractions;
    final /* synthetic */ float $lineHeight;
    final /* synthetic */ float $minimum;
    final /* synthetic */ MutableIntState $open$delegate;
    final /* synthetic */ boolean $overflow;
    final /* synthetic */ ScrollState $scroll;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$WeeklyPlan$4$1$2$2$1(boolean z, ScrollState scrollState, Density density, MutableIntState mutableIntState, float f, List<Float> list, float f2, Continuation<? super YearKt$WeeklyPlan$4$1$2$2$1> continuation) {
        super(2, continuation);
        this.$overflow = z;
        this.$scroll = scrollState;
        this.$density = density;
        this.$open$delegate = mutableIntState;
        this.$minimum = f;
        this.$fractions = list;
        this.$lineHeight = f2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$WeeklyPlan$4$1$2$2$1(this.$overflow, this.$scroll, this.$density, this.$open$delegate, this.$minimum, this.$fractions, this.$lineHeight, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:18:0x0057 A[LOOP:0: B:16:0x0051->B:18:0x0057, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:21:0x00a4 A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r13) {
        /*
            r12 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r12.label
            r2 = 1
            switch(r1) {
                case 0: goto L1b;
                case 1: goto L17;
                case 2: goto L12;
                default: goto La;
            }
        La:
            java.lang.IllegalStateException r13 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r13.<init>(r0)
            throw r13
        L12:
            kotlin.ResultKt.throwOnFailure(r13)
            goto La5
        L17:
            kotlin.ResultKt.throwOnFailure(r13)
            goto L38
        L1b:
            kotlin.ResultKt.throwOnFailure(r13)
            boolean r1 = r12.$overflow
            if (r1 == 0) goto La6
            androidx.compose.runtime.MutableIntState r1 = r12.$open$delegate
            int r1 = explorer.YearKt$WeeklyPlan$4$1$2.access$invoke$lambda$7(r1)
            if (r1 < 0) goto La6
            r1 = r12
            kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
            r12.label = r2
            r3 = 180(0xb4, double:8.9E-322)
            java.lang.Object r1 = kotlinx.coroutines.DelayKt.delay(r3, r1)
            if (r1 != r0) goto L38
            return r0
        L38:
            androidx.compose.runtime.MutableIntState r1 = r12.$open$delegate
            int r1 = explorer.YearKt$WeeklyPlan$4$1$2.access$invoke$lambda$7(r1)
            r3 = 0
            kotlin.ranges.IntRange r1 = kotlin.ranges.RangesKt.until(r3, r1)
            java.lang.Iterable r1 = (java.lang.Iterable) r1
            float r3 = r12.$minimum
            java.util.List<java.lang.Float> r4 = r12.$fractions
            float r5 = r12.$lineHeight
            java.util.Iterator r1 = r1.iterator()
            r6 = 0
        L51:
            boolean r8 = r1.hasNext()
            if (r8 == 0) goto L7b
            r8 = r1
            kotlin.collections.IntIterator r8 = (kotlin.collections.IntIterator) r8
            int r8 = r8.nextInt()
            r9 = 0
            float r10 = (float) r2
            java.lang.Object r11 = r4.get(r8)
            java.lang.Number r11 = (java.lang.Number) r11
            float r11 = r11.floatValue()
            float r10 = r10 - r11
            float r10 = r10 * r3
            java.lang.Object r11 = r4.get(r8)
            java.lang.Number r11 = (java.lang.Number) r11
            float r11 = r11.floatValue()
            float r11 = r11 * r5
            float r10 = r10 + r11
            double r8 = (double) r10
            double r6 = r6 + r8
            goto L51
        L7b:
            r1 = r6
            androidx.compose.foundation.ScrollState r3 = r12.$scroll
            androidx.compose.ui.unit.Density r4 = r12.$density
            r5 = 0
            float r1 = (float) r1
            r2 = 0
            float r1 = androidx.compose.ui.unit.Dp.constructor-impl(r1)
            int r1 = r4.roundToPx-0680j_4(r1)
            r2 = 1130102784(0x435c0000, float:220.0)
            r4 = 4
            r5 = 1064011039(0x3f6b851f, float:0.92)
            r6 = 0
            androidx.compose.animation.core.SpringSpec r2 = androidx.compose.animation.core.AnimationSpecKt.spring$default(r5, r2, r6, r4, r6)
            androidx.compose.animation.core.AnimationSpec r2 = (androidx.compose.animation.core.AnimationSpec) r2
            r4 = r12
            kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
            r5 = 2
            r12.label = r5
            java.lang.Object r1 = r3.animateScrollTo(r1, r2, r4)
            if (r1 != r0) goto La5
            return r0
        La5:
        La6:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$WeeklyPlan$4$1$2$2$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
