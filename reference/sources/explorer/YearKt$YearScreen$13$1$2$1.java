package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.runtime.MutableFloatState;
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
@DebugMetadata(c = "explorer.YearKt$YearScreen$13$1$2$1", f = "Year.kt", i = {}, l = {469, 470}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$13$1$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ int $active;
    final /* synthetic */ MutableState<Boolean> $expanded$delegate;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $flight;
    final /* synthetic */ MutableFloatState $kick$delegate;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $lift;
    final /* synthetic */ PreviewState $previews;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $reveal;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$13$1$2$1(PreviewState previewState, int i, Animatable<Float, AnimationVector1D> animatable, Animatable<Float, AnimationVector1D> animatable2, MutableState<Boolean> mutableState, Animatable<Float, AnimationVector1D> animatable3, MutableFloatState mutableFloatState, Continuation<? super YearKt$YearScreen$13$1$2$1> continuation) {
        super(2, continuation);
        this.$previews = previewState;
        this.$active = i;
        this.$reveal = animatable;
        this.$flight = animatable2;
        this.$expanded$delegate = mutableState;
        this.$lift = animatable3;
        this.$kick$delegate = mutableFloatState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> yearKt$YearScreen$13$1$2$1 = new YearKt$YearScreen$13$1$2$1(this.$previews, this.$active, this.$reveal, this.$flight, this.$expanded$delegate, this.$lift, this.$kick$delegate, continuation);
        yearKt$YearScreen$13$1$2$1.L$0 = obj;
        return yearKt$YearScreen$13$1$2$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:20:0x0078  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x007b  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0088  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x0093  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x00b1 A[RETURN] */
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
                case 0: goto L1b;
                case 1: goto L17;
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
            goto Lb2
        L17:
            kotlin.ResultKt.throwOnFailure(r12)
            goto L6d
        L1b:
            kotlin.ResultKt.throwOnFailure(r12)
            java.lang.Object r1 = r11.L$0
            kotlinx.coroutines.CoroutineScope r1 = (kotlinx.coroutines.CoroutineScope) r1
            explorer.PreviewState r3 = r11.$previews
            r3.setTarget(r2)
            explorer.YearKt$YearScreen$13$1$2$1$1 r3 = new explorer.YearKt$YearScreen$13$1$2$1$1
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r4 = r11.$flight
            androidx.compose.runtime.MutableState<java.lang.Boolean> r5 = r11.$expanded$delegate
            r3.<init>(r4, r5, r2)
            r6 = r3
            kotlin.jvm.functions.Function2 r6 = (kotlin.jvm.functions.Function2) r6
            r7 = 3
            r8 = 0
            r4 = 0
            r5 = 0
            r3 = r1
            kotlinx.coroutines.BuildersKt.launch$default(r3, r4, r5, r6, r7, r8)
            explorer.YearKt$YearScreen$13$1$2$1$2 r3 = new explorer.YearKt$YearScreen$13$1$2$1$2
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r4 = r11.$lift
            androidx.compose.runtime.MutableState<java.lang.Boolean> r5 = r11.$expanded$delegate
            androidx.compose.runtime.MutableFloatState r6 = r11.$kick$delegate
            r3.<init>(r4, r5, r6, r2)
            r6 = r3
            kotlin.jvm.functions.Function2 r6 = (kotlin.jvm.functions.Function2) r6
            r4 = 0
            r5 = 0
            r3 = r1
            kotlinx.coroutines.BuildersKt.launch$default(r3, r4, r5, r6, r7, r8)
            androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r11.$expanded$delegate
            boolean r1 = explorer.YearKt.access$YearScreen$lambda$99(r1)
            if (r1 == 0) goto L6e
            int r1 = r11.$active
            r3 = 1
            if (r1 == r3) goto L5f
            r4 = 490(0x1ea, double:2.42E-321)
            goto L61
        L5f:
            r4 = 335(0x14f, double:1.655E-321)
        L61:
            r1 = r11
            kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
            r11.label = r3
            java.lang.Object r1 = kotlinx.coroutines.DelayKt.delay(r4, r1)
            if (r1 != r0) goto L6d
            return r0
        L6d:
        L6e:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r3 = r11.$reveal
            androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r11.$expanded$delegate
            boolean r1 = explorer.YearKt.access$YearScreen$lambda$99(r1)
            if (r1 == 0) goto L7b
            r1 = 1065353216(0x3f800000, float:1.0)
            goto L7c
        L7b:
            r1 = 0
        L7c:
            java.lang.Float r4 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r1)
            androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r11.$expanded$delegate
            boolean r1 = explorer.YearKt.access$YearScreen$lambda$99(r1)
            if (r1 == 0) goto L93
            r1 = 1127481344(0x43340000, float:180.0)
            r5 = 4
            r6 = 1060655596(0x3f3851ec, float:0.72)
            androidx.compose.animation.core.SpringSpec r1 = androidx.compose.animation.core.AnimationSpecKt.spring$default(r6, r1, r2, r5, r2)
            goto L9b
        L93:
            r1 = 0
            r5 = 6
            r6 = 165(0xa5, float:2.31E-43)
            androidx.compose.animation.core.TweenSpec r1 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r6, r1, r2, r5, r2)
        L9b:
            androidx.compose.animation.core.FiniteAnimationSpec r1 = (androidx.compose.animation.core.FiniteAnimationSpec) r1
            r5 = r1
            androidx.compose.animation.core.AnimationSpec r5 = (androidx.compose.animation.core.AnimationSpec) r5
            r8 = r11
            kotlin.coroutines.Continuation r8 = (kotlin.coroutines.Continuation) r8
            r1 = 2
            r11.label = r1
            r6 = 0
            r7 = 0
            r9 = 12
            r10 = 0
            java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r3, r4, r5, r6, r7, r8, r9, r10)
            if (r1 != r0) goto Lb2
            return r0
        Lb2:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$YearScreen$13$1$2$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$YearScreen$13$1$2$1$1", f = "Year.kt", i = {}, l = {462, 463}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$YearScreen$13$1$2$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MutableState<Boolean> $expanded$delegate;
        final /* synthetic */ Animatable<Float, AnimationVector1D> $flight;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Animatable<Float, AnimationVector1D> animatable, MutableState<Boolean> mutableState, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$flight = animatable;
            this.$expanded$delegate = mutableState;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$flight, this.$expanded$delegate, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:16:0x003e  */
        /* JADX WARN: Removed duplicated region for block: B:17:0x0041  */
        /* JADX WARN: Removed duplicated region for block: B:20:0x0064 A[RETURN] */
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
                goto L65
            L15:
                kotlin.ResultKt.throwOnFailure(r10)
                goto L33
            L19:
                kotlin.ResultKt.throwOnFailure(r10)
                androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r9.$expanded$delegate
                boolean r1 = explorer.YearKt.access$YearScreen$lambda$99(r1)
                if (r1 != 0) goto L34
                r1 = r9
                kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
                r2 = 1
                r9.label = r2
                r2 = 135(0x87, double:6.67E-322)
                java.lang.Object r1 = kotlinx.coroutines.DelayKt.delay(r2, r1)
                if (r1 != r0) goto L33
                return r0
            L33:
            L34:
                androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r1 = r9.$flight
                androidx.compose.runtime.MutableState<java.lang.Boolean> r2 = r9.$expanded$delegate
                boolean r2 = explorer.YearKt.access$YearScreen$lambda$99(r2)
                if (r2 == 0) goto L41
                r2 = 1065353216(0x3f800000, float:1.0)
                goto L42
            L41:
                r2 = 0
            L42:
                java.lang.Float r2 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r2)
                androidx.compose.animation.core.Easing r3 = androidx.compose.animation.core.EasingKt.getLinearEasing()
                r4 = 0
                r5 = 565(0x235, float:7.92E-43)
                r6 = 0
                r7 = 2
                androidx.compose.animation.core.TweenSpec r3 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r5, r6, r3, r7, r4)
                androidx.compose.animation.core.AnimationSpec r3 = (androidx.compose.animation.core.AnimationSpec) r3
                r6 = r9
                kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
                r9.label = r7
                r5 = 0
                r7 = 12
                r8 = 0
                java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r1, r2, r3, r4, r5, r6, r7, r8)
                if (r1 != r0) goto L65
                return r0
            L65:
                kotlin.Unit r0 = kotlin.Unit.INSTANCE
                return r0
            */
            throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$YearScreen$13$1$2$1.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$YearScreen$13$1$2$1$2", f = "Year.kt", i = {}, l = {466, 467}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$YearScreen$13$1$2$1$2, reason: invalid class name */
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MutableState<Boolean> $expanded$delegate;
        final /* synthetic */ MutableFloatState $kick$delegate;
        final /* synthetic */ Animatable<Float, AnimationVector1D> $lift;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(Animatable<Float, AnimationVector1D> animatable, MutableState<Boolean> mutableState, MutableFloatState mutableFloatState, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$lift = animatable;
            this.$expanded$delegate = mutableState;
            this.$kick$delegate = mutableFloatState;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$lift, this.$expanded$delegate, this.$kick$delegate, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:16:0x003e  */
        /* JADX WARN: Removed duplicated region for block: B:17:0x0041  */
        /* JADX WARN: Removed duplicated region for block: B:20:0x006d A[RETURN] */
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
                goto L6e
            L15:
                kotlin.ResultKt.throwOnFailure(r10)
                goto L33
            L19:
                kotlin.ResultKt.throwOnFailure(r10)
                androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r9.$expanded$delegate
                boolean r1 = explorer.YearKt.access$YearScreen$lambda$99(r1)
                if (r1 == 0) goto L34
                r1 = r9
                kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
                r2 = 1
                r9.label = r2
                r2 = 130(0x82, double:6.4E-322)
                java.lang.Object r1 = kotlinx.coroutines.DelayKt.delay(r2, r1)
                if (r1 != r0) goto L33
                return r0
            L33:
            L34:
                androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r1 = r9.$lift
                androidx.compose.runtime.MutableState<java.lang.Boolean> r2 = r9.$expanded$delegate
                boolean r2 = explorer.YearKt.access$YearScreen$lambda$99(r2)
                if (r2 == 0) goto L41
                r2 = 1065353216(0x3f800000, float:1.0)
                goto L42
            L41:
                r2 = 0
            L42:
                java.lang.Float r2 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r2)
                r3 = 1127153664(0x432f0000, float:175.0)
                r4 = 4
                r5 = 1058977874(0x3f1eb852, float:0.62)
                r6 = 0
                androidx.compose.animation.core.SpringSpec r3 = androidx.compose.animation.core.AnimationSpecKt.spring$default(r5, r3, r6, r4, r6)
                androidx.compose.animation.core.AnimationSpec r3 = (androidx.compose.animation.core.AnimationSpec) r3
                androidx.compose.runtime.MutableFloatState r4 = r9.$kick$delegate
                float r4 = explorer.YearKt.access$YearScreen$lambda$102(r4)
                java.lang.Float r4 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r4)
                r6 = r9
                kotlin.coroutines.Continuation r6 = (kotlin.coroutines.Continuation) r6
                r5 = 2
                r9.label = r5
                r5 = 0
                r7 = 8
                r8 = 0
                java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r1, r2, r3, r4, r5, r6, r7, r8)
                if (r1 != r0) goto L6e
                return r0
            L6e:
                kotlin.Unit r0 = kotlin.Unit.INSTANCE
                return r0
            */
            throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$YearScreen$13$1$2$1.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }
}
