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
@DebugMetadata(c = "explorer.YearKt$RaceShelf$2$1$1", f = "Year.kt", i = {}, l = {3951, 3952, 3953}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$RaceShelf$2$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Animatable<Float, AnimationVector1D> $pop;
    final /* synthetic */ boolean $showYear;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$RaceShelf$2$1$1(boolean z, Animatable<Float, AnimationVector1D> animatable, Continuation<? super YearKt$RaceShelf$2$1$1> continuation) {
        super(2, continuation);
        this.$showYear = z;
        this.$pop = animatable;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$RaceShelf$2$1$1(this.$showYear, this.$pop, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x0061 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0062  */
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
                case 0: goto L20;
                case 1: goto L1c;
                case 2: goto L17;
                case 3: goto L11;
                default: goto L9;
            }
        L9:
            java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r10.<init>(r0)
            throw r10
        L11:
            kotlin.ResultKt.throwOnFailure(r10)
            r0 = r10
            goto L8d
        L17:
            kotlin.ResultKt.throwOnFailure(r10)
            r0 = r10
            goto L64
        L1c:
            kotlin.ResultKt.throwOnFailure(r10)
            goto L36
        L20:
            kotlin.ResultKt.throwOnFailure(r10)
            boolean r1 = r9.$showYear
            if (r1 == 0) goto L67
            r1 = r9
            kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
            r2 = 1
            r9.label = r2
            r2 = 115(0x73, double:5.7E-322)
            java.lang.Object r1 = kotlinx.coroutines.DelayKt.delay(r2, r1)
            if (r1 != r0) goto L36
            return r0
        L36:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r1 = r9.$pop
            r2 = 1065353216(0x3f800000, float:1.0)
            java.lang.Float r2 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r2)
            r3 = 981668463(0x3a83126f, float:0.001)
            java.lang.Float r3 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r3)
            r4 = 1058306785(0x3f147ae1, float:0.58)
            r5 = 1129185280(0x434e0000, float:206.0)
            androidx.compose.animation.core.SpringSpec r3 = androidx.compose.animation.core.AnimationSpecKt.spring(r4, r5, r3)
            androidx.compose.animation.core.AnimationSpec r3 = (androidx.compose.animation.core.AnimationSpec) r3
            r6 = r9
            kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
            r4 = 2
            r9.label = r4
            r4 = 0
            r5 = 0
            r7 = 12
            r8 = 0
            java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r1, r2, r3, r4, r5, r6, r7, r8)
            if (r1 != r0) goto L62
            return r0
        L62:
            r0 = r10
            r10 = r1
        L64:
            androidx.compose.animation.core.AnimationResult r10 = (androidx.compose.animation.core.AnimationResult) r10
            goto L8f
        L67:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r1 = r9.$pop
            r2 = 0
            java.lang.Float r2 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r2)
            r3 = 0
            r4 = 6
            r5 = 135(0x87, float:1.89E-43)
            r6 = 0
            androidx.compose.animation.core.TweenSpec r3 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r5, r3, r6, r4, r6)
            androidx.compose.animation.core.AnimationSpec r3 = (androidx.compose.animation.core.AnimationSpec) r3
            r6 = r9
            kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
            r4 = 3
            r9.label = r4
            r4 = 0
            r5 = 0
            r7 = 12
            r8 = 0
            java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r1, r2, r3, r4, r5, r6, r7, r8)
            if (r1 != r0) goto L8b
            return r0
        L8b:
            r0 = r10
            r10 = r1
        L8d:
            androidx.compose.animation.core.AnimationResult r10 = (androidx.compose.animation.core.AnimationResult) r10
        L8f:
            kotlin.Unit r10 = kotlin.Unit.INSTANCE
            return r10
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$RaceShelf$2$1$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
