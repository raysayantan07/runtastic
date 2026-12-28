package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.runtime.State;
import androidx.compose.ui.hapticfeedback.HapticFeedback;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanHomeKt$HistoryDay$6$1$3$job$1", f = "PlanHome.kt", i = {}, l = {454, 457}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$HistoryDay$6$1$3$job$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Animatable<Float, AnimationVector1D> $burst;
    final /* synthetic */ Ref.BooleanRef $finished;
    final /* synthetic */ HapticFeedback $haptic;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $level;
    final /* synthetic */ Mark $mark;
    final /* synthetic */ State<Function1<Mark, Unit>> $onCommit$delegate;
    final /* synthetic */ State<Function1<Boolean, Unit>> $onLift$delegate;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ Ref.BooleanRef $started;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlanHomeKt$HistoryDay$6$1$3$job$1(Ref.BooleanRef booleanRef, Animatable<Float, AnimationVector1D> animatable, Mark mark, Ref.BooleanRef booleanRef2, HapticFeedback hapticFeedback, CoroutineScope coroutineScope, State<? extends Function1<? super Boolean, Unit>> state, Animatable<Float, AnimationVector1D> animatable2, State<? extends Function1<? super Mark, Unit>> state2, Continuation<? super PlanHomeKt$HistoryDay$6$1$3$job$1> continuation) {
        super(2, continuation);
        this.$started = booleanRef;
        this.$level = animatable;
        this.$mark = mark;
        this.$finished = booleanRef2;
        this.$haptic = hapticFeedback;
        this.$scope = coroutineScope;
        this.$onLift$delegate = state;
        this.$burst = animatable2;
        this.$onCommit$delegate = state2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlanHomeKt$HistoryDay$6$1$3$job$1(this.$started, this.$level, this.$mark, this.$finished, this.$haptic, this.$scope, this.$onLift$delegate, this.$burst, this.$onCommit$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x0048  */
    /* JADX WARN: Removed duplicated region for block: B:14:0x004a  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x006e A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0086  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r15) {
        /*
            r14 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r14.label
            r2 = 0
            r3 = 0
            r4 = 1
            switch(r1) {
                case 0: goto L1c;
                case 1: goto L18;
                case 2: goto L14;
                default: goto Lc;
            }
        Lc:
            java.lang.IllegalStateException r15 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r15.<init>(r0)
            throw r15
        L14:
            kotlin.ResultKt.throwOnFailure(r15)
            goto L6f
        L18:
            kotlin.ResultKt.throwOnFailure(r15)
            goto L2d
        L1c:
            kotlin.ResultKt.throwOnFailure(r15)
            r1 = r14
            kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
            r14.label = r4
            r5 = 180(0xb4, double:8.9E-322)
            java.lang.Object r1 = kotlinx.coroutines.DelayKt.delay(r5, r1)
            if (r1 != r0) goto L2d
            return r0
        L2d:
            kotlin.jvm.internal.Ref$BooleanRef r1 = r14.$started
            r1.element = r4
            androidx.compose.runtime.State<kotlin.jvm.functions.Function1<java.lang.Boolean, kotlin.Unit>> r1 = r14.$onLift$delegate
            kotlin.jvm.functions.Function1 r1 = explorer.PlanHomeKt.access$HistoryDay_vyfIt0E$lambda$102(r1)
            java.lang.Boolean r5 = kotlin.coroutines.jvm.internal.Boxing.boxBoolean(r4)
            r1.invoke(r5)
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r6 = r14.$level
            explorer.Mark r1 = r14.$mark
            boolean r1 = r1.getFilled()
            if (r1 == 0) goto L4a
            r1 = 0
            goto L4c
        L4a:
            r1 = 1065353216(0x3f800000, float:1.0)
        L4c:
            java.lang.Float r7 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r1)
            r1 = 1170(0x492, float:1.64E-42)
            androidx.compose.animation.core.Easing r5 = androidx.compose.animation.core.EasingKt.getLinearEasing()
            r8 = 2
            androidx.compose.animation.core.TweenSpec r1 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r1, r3, r5, r8, r2)
            androidx.compose.animation.core.AnimationSpec r1 = (androidx.compose.animation.core.AnimationSpec) r1
            r11 = r14
            kotlin.coroutines.Continuation r11 = (kotlin.coroutines.Continuation) r11
            r14.label = r8
            r9 = 0
            r10 = 0
            r12 = 12
            r13 = 0
            r8 = r1
            java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r6, r7, r8, r9, r10, r11, r12, r13)
            if (r1 != r0) goto L6f
            return r0
        L6f:
            kotlin.jvm.internal.Ref$BooleanRef r0 = r14.$finished
            r0.element = r4
            androidx.compose.ui.hapticfeedback.HapticFeedback r0 = r14.$haptic
            androidx.compose.ui.hapticfeedback.HapticFeedbackType$Companion r1 = androidx.compose.ui.hapticfeedback.HapticFeedbackType.Companion
            int r1 = r1.getLongPress-5zf0vsI()
            r0.performHapticFeedback-CdsT49E(r1)
            explorer.Mark r0 = r14.$mark
            boolean r0 = r0.getFilled()
            if (r0 != 0) goto L99
            kotlinx.coroutines.CoroutineScope r4 = r14.$scope
            explorer.PlanHomeKt$HistoryDay$6$1$3$job$1$1 r0 = new explorer.PlanHomeKt$HistoryDay$6$1$3$job$1$1
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r1 = r14.$burst
            r0.<init>(r1, r2)
            r7 = r0
            kotlin.jvm.functions.Function2 r7 = (kotlin.jvm.functions.Function2) r7
            r8 = 3
            r9 = 0
            r5 = 0
            r6 = 0
            kotlinx.coroutines.BuildersKt.launch$default(r4, r5, r6, r7, r8, r9)
        L99:
            androidx.compose.runtime.State<kotlin.jvm.functions.Function1<java.lang.Boolean, kotlin.Unit>> r0 = r14.$onLift$delegate
            kotlin.jvm.functions.Function1 r0 = explorer.PlanHomeKt.access$HistoryDay_vyfIt0E$lambda$102(r0)
            java.lang.Boolean r1 = kotlin.coroutines.jvm.internal.Boxing.boxBoolean(r3)
            r0.invoke(r1)
            androidx.compose.runtime.State<kotlin.jvm.functions.Function1<explorer.Mark, kotlin.Unit>> r0 = r14.$onCommit$delegate
            kotlin.jvm.functions.Function1 r0 = explorer.PlanHomeKt.access$HistoryDay_vyfIt0E$lambda$104(r0)
            explorer.Mark r1 = r14.$mark
            explorer.Mark r1 = r1.toggle()
            r0.invoke(r1)
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt$HistoryDay$6$1$3$job$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* compiled from: PlanHome.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.PlanHomeKt$HistoryDay$6$1$3$job$1$1", f = "PlanHome.kt", i = {}, l = {461, 462}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.PlanHomeKt$HistoryDay$6$1$3$job$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Animatable<Float, AnimationVector1D> $burst;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Animatable<Float, AnimationVector1D> animatable, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$burst = animatable;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$burst, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:13:0x0056 A[RETURN] */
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
                goto L57
            L15:
                kotlin.ResultKt.throwOnFailure(r10)
                goto L30
            L19:
                kotlin.ResultKt.throwOnFailure(r10)
                androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r1 = r9.$burst
                r2 = 0
                java.lang.Float r2 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r2)
                r3 = r9
                kotlin.coroutines.Continuation r3 = (kotlin.coroutines.Continuation) r3
                r4 = 1
                r9.label = r4
                java.lang.Object r1 = r1.snapTo(r2, r3)
                if (r1 != r0) goto L30
                return r0
            L30:
                androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r1 = r9.$burst
                r2 = 1065353216(0x3f800000, float:1.0)
                java.lang.Float r2 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r2)
                androidx.compose.animation.core.Easing r3 = androidx.compose.animation.core.EasingKt.getLinearOutSlowInEasing()
                r4 = 0
                r5 = 660(0x294, float:9.25E-43)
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
                if (r1 != r0) goto L57
                return r0
            L57:
                kotlin.Unit r0 = kotlin.Unit.INSTANCE
                return r0
            */
            throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt$HistoryDay$6$1$3$job$1.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }
}
