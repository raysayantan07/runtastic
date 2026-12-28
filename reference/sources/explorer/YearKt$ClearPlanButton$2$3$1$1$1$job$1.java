package explorer;

import android.view.View;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.State;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$ClearPlanButton$2$3$1$1$1$job$1", f = "Year.kt", i = {}, l = {3116, 3117}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$ClearPlanButton$2$3$1$1$1$job$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableFloatState $fill$delegate;
    final /* synthetic */ State<Function0<Unit>> $onClear$delegate;
    final /* synthetic */ View $view;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$ClearPlanButton$2$3$1$1$1$job$1(View view, MutableFloatState mutableFloatState, State<? extends Function0<Unit>> state, Continuation<? super YearKt$ClearPlanButton$2$3$1$1$1$job$1> continuation) {
        super(2, continuation);
        this.$view = view;
        this.$fill$delegate = mutableFloatState;
        this.$onClear$delegate = state;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$ClearPlanButton$2$3$1$1$1$job$1(this.$view, this.$fill$delegate, this.$onClear$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0054 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:16:0x005d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r13) {
        /*
            r12 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r12.label
            switch(r1) {
                case 0: goto L19;
                case 1: goto L15;
                case 2: goto L11;
                default: goto L9;
            }
        L9:
            java.lang.IllegalStateException r13 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r13.<init>(r0)
            throw r13
        L11:
            kotlin.ResultKt.throwOnFailure(r13)
            goto L55
        L15:
            kotlin.ResultKt.throwOnFailure(r13)
            goto L2b
        L19:
            kotlin.ResultKt.throwOnFailure(r13)
            r1 = r12
            kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
            r2 = 1
            r12.label = r2
            r2 = 180(0xb4, double:8.9E-322)
            java.lang.Object r1 = kotlinx.coroutines.DelayKt.delay(r2, r1)
            if (r1 != r0) goto L2b
            return r0
        L2b:
            androidx.compose.animation.core.Easing r1 = androidx.compose.animation.core.EasingKt.getLinearEasing()
            r2 = 0
            r3 = 1420(0x58c, float:1.99E-42)
            r4 = 0
            r5 = 2
            androidx.compose.animation.core.TweenSpec r1 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r3, r4, r1, r5, r2)
            r9 = r1
            androidx.compose.animation.core.AnimationSpec r9 = (androidx.compose.animation.core.AnimationSpec) r9
            explorer.YearKt$ClearPlanButton$2$3$1$1$1$job$1$1 r1 = new explorer.YearKt$ClearPlanButton$2$3$1$1$1$job$1$1
            androidx.compose.runtime.MutableFloatState r2 = r12.$fill$delegate
            r1.<init>()
            r10 = r1
            kotlin.jvm.functions.Function2 r10 = (kotlin.jvm.functions.Function2) r10
            r11 = r12
            kotlin.coroutines.Continuation r11 = (kotlin.coroutines.Continuation) r11
            r12.label = r5
            r6 = 0
            r7 = 1065353216(0x3f800000, float:1.0)
            r8 = 0
            java.lang.Object r1 = androidx.compose.animation.core.SuspendAnimationKt.animate(r6, r7, r8, r9, r10, r11)
            if (r1 != r0) goto L55
            return r0
        L55:
            android.view.View r0 = r12.$view
            boolean r0 = r0.hasWindowFocus()
            if (r0 == 0) goto L6b
            android.view.View r0 = r12.$view
            explorer.YearKt.access$actionTap(r0)
            androidx.compose.runtime.State<kotlin.jvm.functions.Function0<kotlin.Unit>> r0 = r12.$onClear$delegate
            kotlin.jvm.functions.Function0 r0 = explorer.YearKt.access$ClearPlanButton$lambda$465(r0)
            r0.invoke()
        L6b:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$ClearPlanButton$2$3$1$1$1$job$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
