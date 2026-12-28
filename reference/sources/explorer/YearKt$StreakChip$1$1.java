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
@DebugMetadata(c = "explorer.YearKt$StreakChip$1$1", f = "Year.kt", i = {0, 1}, l = {3269, 3269}, m = "invokeSuspend", n = {"$this$LaunchedEffect", "$this$LaunchedEffect"}, s = {"L$0", "L$0"})
/* loaded from: /tmp/classes6.dex */
final class YearKt$StreakChip$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Animatable<Float, AnimationVector1D> $flicker;
    final /* synthetic */ boolean $frozen;
    final /* synthetic */ int $number;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$StreakChip$1$1(boolean z, int i, Animatable<Float, AnimationVector1D> animatable, Continuation<? super YearKt$StreakChip$1$1> continuation) {
        super(2, continuation);
        this.$frozen = z;
        this.$number = i;
        this.$flicker = animatable;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> yearKt$StreakChip$1$1 = new YearKt$StreakChip$1$1(this.$frozen, this.$number, this.$flicker, continuation);
        yearKt$StreakChip$1$1.L$0 = obj;
        return yearKt$StreakChip$1$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:14:0x0041  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x008a A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:18:0x0088 -> B:12:0x003b). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r17) {
        /*
            r16 = this;
            r0 = r16
            java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r2 = r0.label
            r3 = 6
            r4 = 0
            r5 = 0
            switch(r2) {
                case 0: goto L2a;
                case 1: goto L20;
                case 2: goto L16;
                default: goto Le;
            }
        Le:
            java.lang.IllegalStateException r1 = new java.lang.IllegalStateException
            java.lang.String r2 = "call to 'resume' before 'invoke' with coroutine"
            r1.<init>(r2)
            throw r1
        L16:
            r2 = r17
            java.lang.Object r6 = r0.L$0
            kotlinx.coroutines.CoroutineScope r6 = (kotlinx.coroutines.CoroutineScope) r6
            kotlin.ResultKt.throwOnFailure(r2)
            goto L8b
        L20:
            r2 = r17
            java.lang.Object r6 = r0.L$0
            kotlinx.coroutines.CoroutineScope r6 = (kotlinx.coroutines.CoroutineScope) r6
            kotlin.ResultKt.throwOnFailure(r2)
            goto L67
        L2a:
            kotlin.ResultKt.throwOnFailure(r17)
            r2 = r17
            java.lang.Object r6 = r0.L$0
            kotlinx.coroutines.CoroutineScope r6 = (kotlinx.coroutines.CoroutineScope) r6
            boolean r7 = r0.$frozen
            if (r7 != 0) goto L8c
            int r7 = r0.$number
            if (r7 <= 0) goto L8c
        L3b:
            boolean r7 = kotlinx.coroutines.CoroutineScopeKt.isActive(r6)
            if (r7 == 0) goto L8c
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r8 = r0.$flicker
            r7 = 1062668861(0x3f570a3d, float:0.84)
            java.lang.Float r9 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r7)
            r7 = 470(0x1d6, float:6.59E-43)
            androidx.compose.animation.core.TweenSpec r7 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r7, r4, r5, r3, r5)
            r10 = r7
            androidx.compose.animation.core.AnimationSpec r10 = (androidx.compose.animation.core.AnimationSpec) r10
            r13 = r0
            kotlin.coroutines.Continuation r13 = (kotlin.coroutines.Continuation) r13
            r0.L$0 = r6
            r7 = 1
            r0.label = r7
            r11 = 0
            r12 = 0
            r14 = 12
            r15 = 0
            java.lang.Object r7 = androidx.compose.animation.core.Animatable.animateTo$default(r8, r9, r10, r11, r12, r13, r14, r15)
            if (r7 != r1) goto L67
            return r1
        L67:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r7 = r0.$flicker
            r8 = 1065353216(0x3f800000, float:1.0)
            java.lang.Float r8 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r8)
            r9 = 350(0x15e, float:4.9E-43)
            androidx.compose.animation.core.TweenSpec r9 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r9, r4, r5, r3, r5)
            androidx.compose.animation.core.AnimationSpec r9 = (androidx.compose.animation.core.AnimationSpec) r9
            r12 = r0
            kotlin.coroutines.Continuation r12 = (kotlin.coroutines.Continuation) r12
            r0.L$0 = r6
            r10 = 2
            r0.label = r10
            r10 = 0
            r11 = 0
            r13 = 12
            r14 = 0
            java.lang.Object r7 = androidx.compose.animation.core.Animatable.animateTo$default(r7, r8, r9, r10, r11, r12, r13, r14)
            if (r7 != r1) goto L8b
            return r1
        L8b:
            goto L3b
        L8c:
            kotlin.Unit r1 = kotlin.Unit.INSTANCE
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$StreakChip$1$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
