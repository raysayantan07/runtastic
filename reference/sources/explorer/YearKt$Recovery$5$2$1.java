package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.foundation.ScrollState;
import androidx.compose.runtime.MutableIntState;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$Recovery$5$2$1", f = "Year.kt", i = {}, l = {3333, 3334, 3335, 3336}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$Recovery$5$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ boolean $focusBreak;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $highlight;
    final /* synthetic */ ScrollState $scroll;
    final /* synthetic */ MutableIntState $sectionY$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$Recovery$5$2$1(boolean z, ScrollState scrollState, Animatable<Float, AnimationVector1D> animatable, MutableIntState mutableIntState, Continuation<? super YearKt$Recovery$5$2$1> continuation) {
        super(2, continuation);
        this.$focusBreak = z;
        this.$scroll = scrollState;
        this.$highlight = animatable;
        this.$sectionY$delegate = mutableIntState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$Recovery$5$2$1(this.$focusBreak, this.$scroll, this.$highlight, this.$sectionY$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:19:0x006d A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:22:0x0090 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00b1 A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r15) {
        /*
            r14 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r14.label
            r2 = 6
            r3 = 0
            r4 = 4
            r5 = 0
            switch(r1) {
                case 0: goto L26;
                case 1: goto L22;
                case 2: goto L1e;
                case 3: goto L1a;
                case 4: goto L15;
                default: goto Ld;
            }
        Ld:
            java.lang.IllegalStateException r15 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r15.<init>(r0)
            throw r15
        L15:
            kotlin.ResultKt.throwOnFailure(r15)
            goto Lb2
        L1a:
            kotlin.ResultKt.throwOnFailure(r15)
            goto L91
        L1e:
            kotlin.ResultKt.throwOnFailure(r15)
            goto L6e
        L22:
            kotlin.ResultKt.throwOnFailure(r15)
            goto L44
        L26:
            kotlin.ResultKt.throwOnFailure(r15)
            boolean r1 = r14.$focusBreak
            if (r1 == 0) goto Lb3
            androidx.compose.runtime.MutableIntState r1 = r14.$sectionY$delegate
            int r1 = explorer.YearKt.access$Recovery$lambda$568$lambda$563(r1)
            if (r1 < 0) goto Lb3
            r1 = r14
            kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
            r6 = 1
            r14.label = r6
            r6 = 240(0xf0, double:1.186E-321)
            java.lang.Object r1 = kotlinx.coroutines.DelayKt.delay(r6, r1)
            if (r1 != r0) goto L44
            return r0
        L44:
            androidx.compose.foundation.ScrollState r1 = r14.$scroll
            androidx.compose.runtime.MutableIntState r6 = r14.$sectionY$delegate
            int r6 = explorer.YearKt.access$Recovery$lambda$568$lambda$563(r6)
            androidx.compose.foundation.ScrollState r7 = r14.$scroll
            int r7 = r7.getMaxValue()
            int r6 = kotlin.ranges.RangesKt.coerceAtMost(r6, r7)
            r7 = 1063339950(0x3f6147ae, float:0.88)
            r8 = 1125187584(0x43110000, float:145.0)
            androidx.compose.animation.core.SpringSpec r7 = androidx.compose.animation.core.AnimationSpecKt.spring$default(r7, r8, r5, r4, r5)
            androidx.compose.animation.core.AnimationSpec r7 = (androidx.compose.animation.core.AnimationSpec) r7
            r8 = r14
            kotlin.coroutines.Continuation r8 = (kotlin.coroutines.Continuation) r8
            r9 = 2
            r14.label = r9
            java.lang.Object r1 = r1.animateScrollTo(r6, r7, r8)
            if (r1 != r0) goto L6e
            return r0
        L6e:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r6 = r14.$highlight
            r1 = 1065353216(0x3f800000, float:1.0)
            java.lang.Float r7 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r1)
            r1 = 160(0xa0, float:2.24E-43)
            androidx.compose.animation.core.TweenSpec r1 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r1, r3, r5, r2, r5)
            r8 = r1
            androidx.compose.animation.core.AnimationSpec r8 = (androidx.compose.animation.core.AnimationSpec) r8
            r11 = r14
            kotlin.coroutines.Continuation r11 = (kotlin.coroutines.Continuation) r11
            r1 = 3
            r14.label = r1
            r9 = 0
            r10 = 0
            r12 = 12
            r13 = 0
            java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r6, r7, r8, r9, r10, r11, r12, r13)
            if (r1 != r0) goto L91
            return r0
        L91:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r6 = r14.$highlight
            r1 = 0
            java.lang.Float r7 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r1)
            r1 = 1900(0x76c, float:2.662E-42)
            androidx.compose.animation.core.TweenSpec r1 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r1, r3, r5, r2, r5)
            r8 = r1
            androidx.compose.animation.core.AnimationSpec r8 = (androidx.compose.animation.core.AnimationSpec) r8
            r11 = r14
            kotlin.coroutines.Continuation r11 = (kotlin.coroutines.Continuation) r11
            r14.label = r4
            r9 = 0
            r10 = 0
            r12 = 12
            r13 = 0
            java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r6, r7, r8, r9, r10, r11, r12, r13)
            if (r1 != r0) goto Lb2
            return r0
        Lb2:
        Lb3:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$Recovery$5$2$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
