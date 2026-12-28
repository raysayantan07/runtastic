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

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanHomeKt$HistoryDay$2$1", f = "PlanHome.kt", i = {0}, l = {398, 399}, m = "invokeSuspend", n = {"d"}, s = {"F$0"})
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$HistoryDay$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ int $index;
    final /* synthetic */ Integer $lifted;
    final /* synthetic */ boolean $raised;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $wobble;
    float F$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlanHomeKt$HistoryDay$2$1(Integer num, boolean z, int i, Animatable<Float, AnimationVector1D> animatable, Continuation<? super PlanHomeKt$HistoryDay$2$1> continuation) {
        super(2, continuation);
        this.$lifted = num;
        this.$raised = z;
        this.$index = i;
        this.$wobble = animatable;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlanHomeKt$HistoryDay$2$1(this.$lifted, this.$raised, this.$index, this.$wobble, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:17:0x0078  */
    /* JADX WARN: Removed duplicated region for block: B:18:0x007b  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x0091 A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r11) {
        /*
            r10 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r10.label
            switch(r1) {
                case 0: goto L1c;
                case 1: goto L16;
                case 2: goto L11;
                default: goto L9;
            }
        L9:
            java.lang.IllegalStateException r11 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r11.<init>(r0)
            throw r11
        L11:
            kotlin.ResultKt.throwOnFailure(r11)
            goto L92
        L16:
            float r1 = r10.F$0
            kotlin.ResultKt.throwOnFailure(r11)
            goto L5e
        L1c:
            kotlin.ResultKt.throwOnFailure(r11)
            java.lang.Integer r1 = r10.$lifted
            if (r1 == 0) goto L93
            boolean r1 = r10.$raised
            if (r1 != 0) goto L93
            java.lang.Integer r1 = r10.$lifted
            int r1 = r1.intValue()
            int r1 = r1 % 7
            int r2 = r10.$index
            int r2 = r2 % 7
            int r1 = r1 - r2
            float r1 = (float) r1
            double r1 = (double) r1
            java.lang.Integer r3 = r10.$lifted
            int r3 = r3.intValue()
            int r3 = r3 / 7
            int r4 = r10.$index
            int r4 = r4 / 7
            int r3 = r3 - r4
            float r3 = (float) r3
            double r3 = (double) r3
            double r1 = java.lang.Math.hypot(r1, r3)
            float r1 = (float) r1
            r2 = 29
            float r2 = (float) r2
            float r2 = r2 * r1
            long r2 = (long) r2
            r4 = r10
            kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
            r10.F$0 = r1
            r5 = 1
            r10.label = r5
            java.lang.Object r2 = kotlinx.coroutines.DelayKt.delay(r2, r4)
            if (r2 != r0) goto L5e
            return r0
        L5e:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r2 = r10.$wobble
            r3 = 0
            java.lang.Float r3 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r3)
            r4 = 1129775104(0x43570000, float:215.0)
            r5 = 4
            r6 = 1046562734(0x3e6147ae, float:0.22)
            r7 = 0
            androidx.compose.animation.core.SpringSpec r4 = androidx.compose.animation.core.AnimationSpecKt.spring$default(r6, r4, r7, r5, r7)
            androidx.compose.animation.core.AnimationSpec r4 = (androidx.compose.animation.core.AnimationSpec) r4
            int r5 = r10.$index
            r6 = 2
            int r5 = r5 % r6
            if (r5 != 0) goto L7b
            r5 = 1104150528(0x41d00000, float:26.0)
            goto L7d
        L7b:
            r5 = -1043333120(0xffffffffc1d00000, float:-26.0)
        L7d:
            float r5 = r5 / r1
            java.lang.Float r5 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r5)
            r7 = r10
            kotlin.coroutines.Continuation r7 = (kotlin.coroutines.Continuation) r7
            r10.label = r6
            r6 = 0
            r8 = 8
            r9 = 0
            java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r2, r3, r4, r5, r6, r7, r8, r9)
            if (r1 != r0) goto L92
            return r0
        L92:
        L93:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt$HistoryDay$2$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
