package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$ProgramEditor$1$1", f = "Year.kt", i = {}, l = {2758, 2761, 2762}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$ProgramEditor$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Function0<Unit> $close;
    final /* synthetic */ MutableState<Boolean> $commitOnExit$delegate;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $enter;
    final /* synthetic */ MutableState<Boolean> $leaving$delegate;
    final /* synthetic */ MutableState<Program> $result$delegate;
    final /* synthetic */ Function1<Program, Unit> $save;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    YearKt$ProgramEditor$1$1(Animatable<Float, AnimationVector1D> animatable, Function1<? super Program, Unit> function1, Function0<Unit> function0, MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2, MutableState<Program> mutableState3, Continuation<? super YearKt$ProgramEditor$1$1> continuation) {
        super(2, continuation);
        this.$enter = animatable;
        this.$save = function1;
        this.$close = function0;
        this.$leaving$delegate = mutableState;
        this.$commitOnExit$delegate = mutableState2;
        this.$result$delegate = mutableState3;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$ProgramEditor$1$1(this.$enter, this.$save, this.$close, this.$leaving$delegate, this.$commitOnExit$delegate, this.$result$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x0056  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0062  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x009f A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r12) {
        /*
            r11 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r11.label
            r2 = 0
            switch(r1) {
                case 0: goto L1f;
                case 1: goto L1b;
                case 2: goto L17;
                case 3: goto L12;
                default: goto La;
            }
        La:
            java.lang.IllegalStateException r12 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r12.<init>(r0)
            throw r12
        L12:
            kotlin.ResultKt.throwOnFailure(r12)
            goto La0
        L17:
            kotlin.ResultKt.throwOnFailure(r12)
            goto L79
        L1b:
            kotlin.ResultKt.throwOnFailure(r12)
            goto L4e
        L1f:
            kotlin.ResultKt.throwOnFailure(r12)
            androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r11.$leaving$delegate
            boolean r1 = explorer.YearKt.access$ProgramEditor$lambda$379(r1)
            if (r1 == 0) goto L6a
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r3 = r11.$enter
            r1 = 0
            java.lang.Float r4 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r1)
            r1 = 0
            r5 = 6
            r6 = 185(0xb9, float:2.59E-43)
            androidx.compose.animation.core.TweenSpec r1 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r6, r1, r2, r5, r2)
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
            if (r1 != r0) goto L4e
            return r0
        L4e:
            androidx.compose.runtime.MutableState<java.lang.Boolean> r0 = r11.$commitOnExit$delegate
            boolean r0 = explorer.YearKt.access$ProgramEditor$lambda$382(r0)
            if (r0 == 0) goto L62
            kotlin.jvm.functions.Function1<explorer.Program, kotlin.Unit> r0 = r11.$save
            androidx.compose.runtime.MutableState<explorer.Program> r1 = r11.$result$delegate
            explorer.Program r1 = explorer.YearKt.access$ProgramEditor$lambda$385(r1)
            r0.invoke(r1)
            goto L67
        L62:
            kotlin.jvm.functions.Function0<kotlin.Unit> r0 = r11.$close
            r0.invoke()
        L67:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            goto La0
        L6a:
            r1 = r11
            kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
            r3 = 2
            r11.label = r3
            r3 = 290(0x122, double:1.433E-321)
            java.lang.Object r1 = kotlinx.coroutines.DelayKt.delay(r3, r1)
            if (r1 != r0) goto L79
            return r0
        L79:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r3 = r11.$enter
            r1 = 1065353216(0x3f800000, float:1.0)
            java.lang.Float r4 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r1)
            r1 = 1128792064(0x43480000, float:200.0)
            r5 = 4
            r6 = 1060991140(0x3f3d70a4, float:0.74)
            androidx.compose.animation.core.SpringSpec r1 = androidx.compose.animation.core.AnimationSpecKt.spring$default(r6, r1, r2, r5, r2)
            r5 = r1
            androidx.compose.animation.core.AnimationSpec r5 = (androidx.compose.animation.core.AnimationSpec) r5
            r8 = r11
            kotlin.coroutines.Continuation r8 = (kotlin.coroutines.Continuation) r8
            r1 = 3
            r11.label = r1
            r6 = 0
            r7 = 0
            r9 = 12
            r10 = 0
            java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r3, r4, r5, r6, r7, r8, r9, r10)
            if (r1 != r0) goto La0
            return r0
        La0:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$ProgramEditor$1$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
