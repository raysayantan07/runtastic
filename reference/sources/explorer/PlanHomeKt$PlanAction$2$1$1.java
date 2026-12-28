package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanHomeKt$PlanAction$2$1$1", f = "PlanHome.kt", i = {0, 0, 1, 1, 2, 2}, l = {673, 675, 676, 679, 680}, m = "invokeSuspend", n = {"$this$launch", "gravity", "$this$launch", "gravity", "$this$launch", "gravity"}, s = {"L$0", "F$0", "L$0", "F$0", "L$0", "F$0"})
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PlanAction$2$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Boolean> $busy$delegate;
    final /* synthetic */ MutableFloatState $elevation$delegate;
    final /* synthetic */ Function0<Unit> $finish;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $squash;
    float F$0;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlanHomeKt$PlanAction$2$1$1(Animatable<Float, AnimationVector1D> animatable, Function0<Unit> function0, MutableFloatState mutableFloatState, MutableState<Boolean> mutableState, Continuation<? super PlanHomeKt$PlanAction$2$1$1> continuation) {
        super(2, continuation);
        this.$squash = animatable;
        this.$finish = function0;
        this.$elevation$delegate = mutableFloatState;
        this.$busy$delegate = mutableState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> planHomeKt$PlanAction$2$1$1 = new PlanHomeKt$PlanAction$2$1$1(this.$squash, this.$finish, this.$elevation$delegate, this.$busy$delegate, continuation);
        planHomeKt$PlanAction$2$1$1.L$0 = obj;
        return planHomeKt$PlanAction$2$1$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x0095 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00af A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00d8 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0103 A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r15) {
        /*
            Method dump skipped, instructions count: 284
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt$PlanAction$2$1$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final java.lang.Object invokeSuspend$hop(final float r10, final androidx.compose.runtime.MutableFloatState r11, final float r12, kotlin.coroutines.Continuation<? super kotlin.Unit> r13) {
        /*
            boolean r0 = r13 instanceof explorer.PlanHomeKt$PlanAction$2$1$1$hop$1
            if (r0 == 0) goto L14
            r0 = r13
            explorer.PlanHomeKt$PlanAction$2$1$1$hop$1 r0 = (explorer.PlanHomeKt$PlanAction$2$1$1$hop$1) r0
            int r1 = r0.label
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r1 = r1 & r2
            if (r1 == 0) goto L14
            int r1 = r0.label
            int r1 = r1 - r2
            r0.label = r1
            goto L19
        L14:
            explorer.PlanHomeKt$PlanAction$2$1$1$hop$1 r0 = new explorer.PlanHomeKt$PlanAction$2$1$1$hop$1
            r0.<init>(r13)
        L19:
            r6 = r0
            java.lang.Object r0 = r6.result
            java.lang.Object r9 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r6.label
            switch(r1) {
                case 0: goto L35;
                case 1: goto L2d;
                default: goto L25;
            }
        L25:
            java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
            java.lang.String r11 = "call to 'resume' before 'invoke' with coroutine"
            r10.<init>(r11)
            throw r10
        L2d:
            java.lang.Object r10 = r6.L$0
            androidx.compose.runtime.MutableFloatState r10 = (androidx.compose.runtime.MutableFloatState) r10
            kotlin.ResultKt.throwOnFailure(r0)
            goto L64
        L35:
            kotlin.ResultKt.throwOnFailure(r0)
            r1 = 2
            float r2 = (float) r1
            float r2 = r2 * r12
            float r2 = r2 / r10
            r3 = 1000(0x3e8, float:1.401E-42)
            float r3 = (float) r3
            float r3 = r3 * r2
            int r3 = (int) r3
            androidx.compose.animation.core.Easing r4 = androidx.compose.animation.core.EasingKt.getLinearEasing()
            r5 = 0
            r7 = 0
            androidx.compose.animation.core.TweenSpec r1 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r3, r7, r4, r1, r5)
            r4 = r1
            androidx.compose.animation.core.AnimationSpec r4 = (androidx.compose.animation.core.AnimationSpec) r4
            explorer.PlanHomeKt$PlanAction$2$1$1$$ExternalSyntheticLambda0 r5 = new explorer.PlanHomeKt$PlanAction$2$1$1$$ExternalSyntheticLambda0
            r5.<init>()
            r6.L$0 = r11
            r1 = 1
            r6.label = r1
            r1 = 0
            r3 = 0
            r7 = 4
            r8 = 0
            java.lang.Object r10 = androidx.compose.animation.core.SuspendAnimationKt.animate$default(r1, r2, r3, r4, r5, r6, r7, r8)
            if (r10 != r9) goto L63
            return r9
        L63:
            r10 = r11
        L64:
            r11 = 0
            explorer.PlanHomeKt.access$PlanAction$lambda$168(r10, r11)
            kotlin.Unit r11 = kotlin.Unit.INSTANCE
            return r11
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt$PlanAction$2$1$1.invokeSuspend$hop(float, androidx.compose.runtime.MutableFloatState, float, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invokeSuspend$hop$lambda$0(float $speed, float $gravity, MutableFloatState $elevation$delegate, float t, float f) {
        $elevation$delegate.setFloatValue(RangesKt.coerceAtLeast(($speed * t) - (((0.5f * $gravity) * t) * t), 0.0f));
        return Unit.INSTANCE;
    }

    /* compiled from: PlanHome.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.PlanHomeKt$PlanAction$2$1$1$1", f = "PlanHome.kt", i = {}, l = {674}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.PlanHomeKt$PlanAction$2$1$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Animatable<Float, AnimationVector1D> $squash;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Animatable<Float, AnimationVector1D> animatable, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$squash = animatable;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$squash, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object $result) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    this.label = 1;
                    if (Animatable.animateTo$default(this.$squash, Boxing.boxFloat(0.0f), AnimationSpecKt.spring$default(0.34f, 525.0f, (Object) null, 4, (Object) null), Boxing.boxFloat(-5.0f), (Function1) null, (Continuation) this, 8, (Object) null) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    break;
                case 1:
                    ResultKt.throwOnFailure($result);
                    break;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            return Unit.INSTANCE;
        }
    }

    /* compiled from: PlanHome.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.PlanHomeKt$PlanAction$2$1$1$2", f = "PlanHome.kt", i = {}, l = {677}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.PlanHomeKt$PlanAction$2$1$1$2, reason: invalid class name */
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Animatable<Float, AnimationVector1D> $squash;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Animatable<Float, AnimationVector1D> animatable, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$squash = animatable;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$squash, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object $result) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    this.label = 1;
                    if (Animatable.animateTo$default(this.$squash, Boxing.boxFloat(0.0f), AnimationSpecKt.spring$default(0.41f, 570.0f, (Object) null, 4, (Object) null), Boxing.boxFloat(-3.0f), (Function1) null, (Continuation) this, 8, (Object) null) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    break;
                case 1:
                    ResultKt.throwOnFailure($result);
                    break;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            return Unit.INSTANCE;
        }
    }
}
