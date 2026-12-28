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
@DebugMetadata(c = "explorer.YearKt$GoalOverlay$3$1", f = "Year.kt", i = {}, l = {1460, 1461}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$GoalOverlay$3$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ boolean $create;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $motion;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$GoalOverlay$3$1(boolean z, Animatable<Float, AnimationVector1D> animatable, Continuation<? super YearKt$GoalOverlay$3$1> continuation) {
        super(2, continuation);
        this.$create = z;
        this.$motion = animatable;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$GoalOverlay$3$1(this.$create, this.$motion, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x0076 A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r12) {
        /*
            r11 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r11.label
            r2 = 2
            switch(r1) {
                case 0: goto L1a;
                case 1: goto L16;
                case 2: goto L12;
                default: goto La;
            }
        La:
            java.lang.IllegalStateException r12 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r12.<init>(r0)
            throw r12
        L12:
            kotlin.ResultKt.throwOnFailure(r12)
            goto L77
        L16:
            kotlin.ResultKt.throwOnFailure(r12)
            goto L4a
        L1a:
            kotlin.ResultKt.throwOnFailure(r12)
            boolean r1 = r11.$create
            if (r1 == 0) goto L4b
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r3 = r11.$motion
            r1 = 1061158912(0x3f400000, float:0.75)
            java.lang.Float r4 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r1)
            androidx.compose.animation.core.Easing r1 = androidx.compose.animation.core.EasingKt.getLinearEasing()
            r5 = 0
            r6 = 700(0x2bc, float:9.81E-43)
            r7 = 0
            androidx.compose.animation.core.TweenSpec r1 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r6, r7, r1, r2, r5)
            r5 = r1
            androidx.compose.animation.core.AnimationSpec r5 = (androidx.compose.animation.core.AnimationSpec) r5
            r8 = r11
            kotlin.coroutines.Continuation r8 = (kotlin.coroutines.Continuation) r8
            r1 = 1
            r11.label = r1
            r6 = 0
            r7 = 0
            r9 = 12
            r10 = 0
            java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r3, r4, r5, r6, r7, r8, r9, r10)
            if (r1 != r0) goto L4a
            return r0
        L4a:
        L4b:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r3 = r11.$motion
            r1 = 1065353216(0x3f800000, float:1.0)
            java.lang.Float r4 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r1)
            r1 = 981668463(0x3a83126f, float:0.001)
            java.lang.Float r1 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r1)
            r5 = 1061662228(0x3f47ae14, float:0.78)
            r6 = 1128792064(0x43480000, float:200.0)
            androidx.compose.animation.core.SpringSpec r1 = androidx.compose.animation.core.AnimationSpecKt.spring(r5, r6, r1)
            r5 = r1
            androidx.compose.animation.core.AnimationSpec r5 = (androidx.compose.animation.core.AnimationSpec) r5
            r8 = r11
            kotlin.coroutines.Continuation r8 = (kotlin.coroutines.Continuation) r8
            r11.label = r2
            r6 = 0
            r7 = 0
            r9 = 12
            r10 = 0
            java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r3, r4, r5, r6, r7, r8, r9, r10)
            if (r1 != r0) goto L77
            return r0
        L77:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$GoalOverlay$3$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
