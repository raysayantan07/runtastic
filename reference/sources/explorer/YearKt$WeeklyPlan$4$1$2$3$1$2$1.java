package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$WeeklyPlan$4$1$2$3$1$2$1", f = "Year.kt", i = {}, l = {2136, 2137}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$WeeklyPlan$4$1$2$3$1$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableIntState $burst$delegate;
    final /* synthetic */ MutableState<Boolean> $manualDone$delegate;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $ripple;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$WeeklyPlan$4$1$2$3$1$2$1(Animatable<Float, AnimationVector1D> animatable, MutableIntState mutableIntState, MutableState<Boolean> mutableState, Continuation<? super YearKt$WeeklyPlan$4$1$2$3$1$2$1> continuation) {
        super(2, continuation);
        this.$ripple = animatable;
        this.$burst$delegate = mutableIntState;
        this.$manualDone$delegate = mutableState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$WeeklyPlan$4$1$2$3$1$2$1(this.$ripple, this.$burst$delegate, this.$manualDone$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:15:0x0048  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x004b  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x0069 A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r10) {
        /*
            r9 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r9.label
            switch(r1) {
                case 0: goto L19;
                case 1: goto L15;
                case 2: goto L11;
                default: goto L9;
            }
        L9:
            java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r10.<init>(r0)
            throw r10
        L11:
            kotlin.ResultKt.throwOnFailure(r10)
            goto L6a
        L15:
            kotlin.ResultKt.throwOnFailure(r10)
            goto L38
        L19:
            kotlin.ResultKt.throwOnFailure(r10)
            androidx.compose.runtime.MutableIntState r1 = r9.$burst$delegate
            int r1 = explorer.YearKt$WeeklyPlan$4$1$2.access$invoke$lambda$96$lambda$95$lambda$42(r1)
            if (r1 <= 0) goto L6b
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r1 = r9.$ripple
            r2 = 0
            java.lang.Float r2 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r2)
            r3 = r9
            kotlin.coroutines.Continuation r3 = (kotlin.coroutines.Continuation) r3
            r4 = 1
            r9.label = r4
            java.lang.Object r1 = r1.snapTo(r2, r3)
            if (r1 != r0) goto L38
            return r0
        L38:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r1 = r9.$ripple
            r2 = 1065353216(0x3f800000, float:1.0)
            java.lang.Float r2 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r2)
            androidx.compose.runtime.MutableState<java.lang.Boolean> r3 = r9.$manualDone$delegate
            boolean r3 = explorer.YearKt$WeeklyPlan$4$1$2.access$invoke$lambda$96$lambda$95$lambda$25(r3)
            if (r3 == 0) goto L4b
            r3 = 1450(0x5aa, float:2.032E-42)
            goto L4d
        L4b:
            r3 = 680(0x2a8, float:9.53E-43)
        L4d:
            androidx.compose.animation.core.Easing r4 = androidx.compose.animation.core.EasingKt.getLinearEasing()
            r5 = 0
            r6 = 0
            r7 = 2
            androidx.compose.animation.core.TweenSpec r3 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r3, r6, r4, r7, r5)
            androidx.compose.animation.core.AnimationSpec r3 = (androidx.compose.animation.core.AnimationSpec) r3
            r6 = r9
            kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
            r9.label = r7
            r4 = 0
            r7 = 12
            r8 = 0
            java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r1, r2, r3, r4, r5, r6, r7, r8)
            if (r1 != r0) goto L6a
            return r0
        L6a:
        L6b:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$WeeklyPlan$4$1$2$3$1$2$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
