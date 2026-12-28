package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationVector1D;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$WeeklyPlan$4$1$2$3$1$3$1", f = "Year.kt", i = {0, 1}, l = {2144, 2145}, m = "invokeSuspend", n = {"$this$LaunchedEffect", "$this$LaunchedEffect"}, s = {"L$0", "L$0"})
/* loaded from: /tmp/classes6.dex */
final class YearKt$WeeklyPlan$4$1$2$3$1$3$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ boolean $done;
    final /* synthetic */ boolean $isCurrent;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $turn;
    final /* synthetic */ boolean $visible;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$WeeklyPlan$4$1$2$3$1$3$1(boolean z, boolean z2, boolean z3, Animatable<Float, AnimationVector1D> animatable, Continuation<? super YearKt$WeeklyPlan$4$1$2$3$1$3$1> continuation) {
        super(2, continuation);
        this.$done = z;
        this.$visible = z2;
        this.$isCurrent = z3;
        this.$turn = animatable;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> yearKt$WeeklyPlan$4$1$2$3$1$3$1 = new YearKt$WeeklyPlan$4$1$2$3$1$3$1(this.$done, this.$visible, this.$isCurrent, this.$turn, continuation);
        yearKt$WeeklyPlan$4$1$2$3$1$3$1.L$0 = obj;
        return yearKt$WeeklyPlan$4$1$2$3$1$3$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x0048  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x009d A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:21:0x009b -> B:15:0x0042). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r14) {
        /*
            r13 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r13.label
            r2 = 2
            switch(r1) {
                case 0: goto L2b;
                case 1: goto L1f;
                case 2: goto L12;
                default: goto La;
            }
        La:
            java.lang.IllegalStateException r14 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r14.<init>(r0)
            throw r14
        L12:
            java.lang.Object r1 = r13.L$0
            kotlinx.coroutines.CoroutineScope r1 = (kotlinx.coroutines.CoroutineScope) r1
            kotlin.ResultKt.throwOnFailure(r14)
            r3 = r1
            r1 = r0
            r0 = r14
            r14 = r13
            goto L9e
        L1f:
            java.lang.Object r1 = r13.L$0
            kotlinx.coroutines.CoroutineScope r1 = (kotlinx.coroutines.CoroutineScope) r1
            kotlin.ResultKt.throwOnFailure(r14)
            r3 = r1
            r1 = r0
            r0 = r14
            r14 = r13
            goto L89
        L2b:
            kotlin.ResultKt.throwOnFailure(r14)
            java.lang.Object r1 = r13.L$0
            kotlinx.coroutines.CoroutineScope r1 = (kotlinx.coroutines.CoroutineScope) r1
            boolean r3 = r13.$done
            if (r3 == 0) goto L9f
            boolean r3 = r13.$visible
            if (r3 == 0) goto L9f
            boolean r3 = r13.$isCurrent
            if (r3 == 0) goto L9f
            r3 = r1
            r1 = r0
            r0 = r14
            r14 = r13
        L42:
            boolean r4 = kotlinx.coroutines.CoroutineScopeKt.isActive(r3)
            if (r4 == 0) goto La1
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r5 = r14.$turn
            r4 = 1065353216(0x3f800000, float:1.0)
            java.lang.Float r6 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r4)
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r7 = r14.$turn
            java.lang.Object r7 = r7.getValue()
            java.lang.Number r7 = (java.lang.Number) r7
            float r7 = r7.floatValue()
            float r4 = r4 - r7
            r7 = 5000(0x1388, float:7.006E-42)
            float r7 = (float) r7
            float r4 = r4 * r7
            int r4 = kotlin.math.MathKt.roundToInt(r4)
            r7 = 1
            int r4 = java.lang.Math.max(r7, r4)
            androidx.compose.animation.core.Easing r8 = androidx.compose.animation.core.EasingKt.getLinearEasing()
            r9 = 0
            r10 = 0
            androidx.compose.animation.core.TweenSpec r4 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r4, r10, r8, r2, r9)
            androidx.compose.animation.core.AnimationSpec r4 = (androidx.compose.animation.core.AnimationSpec) r4
            r10 = r14
            kotlin.coroutines.Continuation r10 = (kotlin.coroutines.Continuation) r10
            r14.L$0 = r3
            r14.label = r7
            r8 = 0
            r11 = 12
            r12 = 0
            r7 = r4
            java.lang.Object r4 = androidx.compose.animation.core.Animatable.animateTo$default(r5, r6, r7, r8, r9, r10, r11, r12)
            if (r4 != r1) goto L89
            return r1
        L89:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r4 = r14.$turn
            r5 = 0
            java.lang.Float r5 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r5)
            r6 = r14
            kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
            r14.L$0 = r3
            r14.label = r2
            java.lang.Object r4 = r4.snapTo(r5, r6)
            if (r4 != r1) goto L9e
            return r1
        L9e:
            goto L42
        L9f:
            r0 = r14
            r14 = r13
        La1:
            kotlin.Unit r1 = kotlin.Unit.INSTANCE
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$WeeklyPlan$4$1$2$3$1$3$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
