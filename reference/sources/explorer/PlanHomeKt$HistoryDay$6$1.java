package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.animation.core.Easing;
import androidx.compose.foundation.gestures.PressGestureScope;
import androidx.compose.foundation.gestures.TapGestureDetectorKt;
import androidx.compose.runtime.State;
import androidx.compose.ui.geometry.Offset;
import androidx.compose.ui.hapticfeedback.HapticFeedback;
import androidx.compose.ui.input.pointer.PointerInputEventHandler;
import androidx.compose.ui.input.pointer.PointerInputScope;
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
import kotlin.jvm.functions.Function3;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: PlanHome.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$HistoryDay$6$1 implements PointerInputEventHandler {
    final /* synthetic */ Animatable<Float, AnimationVector1D> $burst;
    final /* synthetic */ State<Boolean> $canEdit$delegate;
    final /* synthetic */ State<Function0<Unit>> $click$delegate;
    final /* synthetic */ boolean $direct;
    final /* synthetic */ boolean $editing;
    final /* synthetic */ boolean $future;
    final /* synthetic */ HapticFeedback $haptic;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $level;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $lock;
    final /* synthetic */ Mark $mark;
    final /* synthetic */ State<Function1<Mark, Unit>> $onCommit$delegate;
    final /* synthetic */ State<Function1<Boolean, Unit>> $onLift$delegate;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ State<Function0<Unit>> $showEditor$delegate;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $wobble;

    PlanHomeKt$HistoryDay$6$1(boolean z, boolean z2, boolean z3, Mark mark, HapticFeedback hapticFeedback, CoroutineScope coroutineScope, Animatable<Float, AnimationVector1D> animatable, Animatable<Float, AnimationVector1D> animatable2, State<Boolean> state, State<? extends Function0<Unit>> state2, State<? extends Function0<Unit>> state3, Animatable<Float, AnimationVector1D> animatable3, State<? extends Function1<? super Boolean, Unit>> state4, Animatable<Float, AnimationVector1D> animatable4, State<? extends Function1<? super Mark, Unit>> state5) {
        this.$editing = z;
        this.$direct = z2;
        this.$future = z3;
        this.$mark = mark;
        this.$haptic = hapticFeedback;
        this.$scope = coroutineScope;
        this.$lock = animatable;
        this.$wobble = animatable2;
        this.$canEdit$delegate = state;
        this.$showEditor$delegate = state2;
        this.$click$delegate = state3;
        this.$level = animatable3;
        this.$onLift$delegate = state4;
        this.$burst = animatable4;
        this.$onCommit$delegate = state5;
    }

    public final Object invoke(PointerInputScope $this$pointerInput, Continuation<? super Unit> continuation) {
        Object objDetectTapGestures$default;
        if (!(this.$editing && this.$direct) && (this.$editing || !this.$future)) {
            return ((this.$mark != null || this.$editing) && (objDetectTapGestures$default = TapGestureDetectorKt.detectTapGestures$default($this$pointerInput, (Function1) null, (Function1) null, new AnonymousClass3(this.$editing, this.$mark, this.$scope, this.$click$delegate, this.$level, this.$haptic, this.$onLift$delegate, this.$burst, this.$onCommit$delegate, null), (Function1) null, continuation, 11, (Object) null)) == IntrinsicsKt.getCOROUTINE_SUSPENDED()) ? objDetectTapGestures$default : Unit.INSTANCE;
        }
        final boolean z = this.$editing;
        final HapticFeedback hapticFeedback = this.$haptic;
        final CoroutineScope coroutineScope = this.$scope;
        final Animatable<Float, AnimationVector1D> animatable = this.$lock;
        final Animatable<Float, AnimationVector1D> animatable2 = this.$wobble;
        final State<Boolean> state = this.$canEdit$delegate;
        final State<Function0<Unit>> state2 = this.$showEditor$delegate;
        Function1 function1 = new Function1() { // from class: explorer.PlanHomeKt$HistoryDay$6$1$$ExternalSyntheticLambda0
            public final Object invoke(Object obj) {
                return PlanHomeKt$HistoryDay$6$1.invoke$lambda$0(z, hapticFeedback, coroutineScope, animatable, animatable2, state, state2, (Offset) obj);
            }
        };
        final State<Function0<Unit>> state3 = this.$click$delegate;
        Object objDetectTapGestures$default2 = TapGestureDetectorKt.detectTapGestures$default($this$pointerInput, (Function1) null, function1, (Function3) null, new Function1() { // from class: explorer.PlanHomeKt$HistoryDay$6$1$$ExternalSyntheticLambda1
            public final Object invoke(Object obj) {
                return PlanHomeKt$HistoryDay$6$1.invoke$lambda$1(state3, (Offset) obj);
            }
        }, continuation, 5, (Object) null);
        return objDetectTapGestures$default2 == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objDetectTapGestures$default2 : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$1(State $click$delegate, Offset it) {
        PlanHomeKt.HistoryDay_vyfIt0E$lambda$99($click$delegate).invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$0(boolean $editing, HapticFeedback $haptic, CoroutineScope $scope, Animatable $lock, Animatable $wobble, State $canEdit$delegate, State $showEditor$delegate, Offset it) {
        PlanHomeKt.HistoryDay_vyfIt0E$react($haptic, $scope, $lock, $wobble, $canEdit$delegate, $showEditor$delegate, $editing);
        return Unit.INSTANCE;
    }

    /* compiled from: PlanHome.kt */
    @Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/gestures/PressGestureScope;", "it", "Landroidx/compose/ui/geometry/Offset;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.PlanHomeKt$HistoryDay$6$1$3", f = "PlanHome.kt", i = {1, 1, 1}, l = {449, 468}, m = "invokeSuspend", n = {"started", "finished", "job"}, s = {"L$0", "L$1", "L$2"})
    /* renamed from: explorer.PlanHomeKt$HistoryDay$6$1$3, reason: invalid class name */
    static final class AnonymousClass3 extends SuspendLambda implements Function3<PressGestureScope, Offset, Continuation<? super Unit>, Object> {
        final /* synthetic */ Animatable<Float, AnimationVector1D> $burst;
        final /* synthetic */ State<Function0<Unit>> $click$delegate;
        final /* synthetic */ boolean $editing;
        final /* synthetic */ HapticFeedback $haptic;
        final /* synthetic */ Animatable<Float, AnimationVector1D> $level;
        final /* synthetic */ Mark $mark;
        final /* synthetic */ State<Function1<Mark, Unit>> $onCommit$delegate;
        final /* synthetic */ State<Function1<Boolean, Unit>> $onLift$delegate;
        final /* synthetic */ CoroutineScope $scope;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(boolean z, Mark mark, CoroutineScope coroutineScope, State<? extends Function0<Unit>> state, Animatable<Float, AnimationVector1D> animatable, HapticFeedback hapticFeedback, State<? extends Function1<? super Boolean, Unit>> state2, Animatable<Float, AnimationVector1D> animatable2, State<? extends Function1<? super Mark, Unit>> state3, Continuation<? super AnonymousClass3> continuation) {
            super(3, continuation);
            this.$editing = z;
            this.$mark = mark;
            this.$scope = coroutineScope;
            this.$click$delegate = state;
            this.$level = animatable;
            this.$haptic = hapticFeedback;
            this.$onLift$delegate = state2;
            this.$burst = animatable2;
            this.$onCommit$delegate = state3;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
            return m67invoked4ec7I((PressGestureScope) obj, ((Offset) obj2).unbox-impl(), (Continuation) obj3);
        }

        /* renamed from: invoke-d-4ec7I, reason: not valid java name */
        public final Object m67invoked4ec7I(PressGestureScope pressGestureScope, long j, Continuation<? super Unit> continuation) {
            AnonymousClass3 anonymousClass3 = new AnonymousClass3(this.$editing, this.$mark, this.$scope, this.$click$delegate, this.$level, this.$haptic, this.$onLift$delegate, this.$burst, this.$onCommit$delegate, continuation);
            anonymousClass3.L$0 = pressGestureScope;
            return anonymousClass3.invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:29:0x00b8  */
        /* JADX WARN: Removed duplicated region for block: B:42:0x00f2  */
        /* JADX WARN: Removed duplicated region for block: B:45:0x0103  */
        /* JADX WARN: Removed duplicated region for block: B:55:0x0133  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r21) throws java.lang.Throwable {
            /*
                Method dump skipped, instructions count: 330
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt$HistoryDay$6$1.AnonymousClass3.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* compiled from: PlanHome.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "explorer.PlanHomeKt$HistoryDay$6$1$3$1", f = "PlanHome.kt", i = {}, l = {472}, m = "invokeSuspend", n = {}, s = {})
        /* renamed from: explorer.PlanHomeKt$HistoryDay$6$1$3$1, reason: invalid class name */
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Animatable<Float, AnimationVector1D> $level;
            final /* synthetic */ Mark $mark;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(Animatable<Float, AnimationVector1D> animatable, Mark mark, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$level = animatable;
                this.$mark = mark;
            }

            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$level, this.$mark, continuation);
            }

            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
            }

            public final Object invokeSuspend(Object $result) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                switch (this.label) {
                    case 0:
                        ResultKt.throwOnFailure($result);
                        Animatable<Float, AnimationVector1D> animatable = this.$level;
                        float f = this.$mark.getFilled() ? 1.0f : 0.0f;
                        this.label = 1;
                        if (Animatable.animateTo$default(animatable, Boxing.boxFloat(f), AnimationSpecKt.tween$default(170, 0, (Easing) null, 6, (Object) null), (Object) null, (Function1) null, (Continuation) this, 12, (Object) null) == coroutine_suspended) {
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
}
