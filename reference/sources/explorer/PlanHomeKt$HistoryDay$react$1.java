package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.runtime.State;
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
import kotlinx.coroutines.CoroutineScope;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanHomeKt$HistoryDay$react$1", f = "PlanHome.kt", i = {}, l = {417, 420, 421}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$HistoryDay$react$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ State<Boolean> $canEdit$delegate;
    final /* synthetic */ boolean $edit;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $lock;
    final /* synthetic */ State<Function0<Unit>> $showEditor$delegate;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $wobble;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlanHomeKt$HistoryDay$react$1(boolean z, Animatable<Float, AnimationVector1D> animatable, Animatable<Float, AnimationVector1D> animatable2, State<Boolean> state, State<? extends Function0<Unit>> state2, Continuation<? super PlanHomeKt$HistoryDay$react$1> continuation) {
        super(2, continuation);
        this.$edit = z;
        this.$lock = animatable;
        this.$wobble = animatable2;
        this.$canEdit$delegate = state;
        this.$showEditor$delegate = state2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> planHomeKt$HistoryDay$react$1 = new PlanHomeKt$HistoryDay$react$1(this.$edit, this.$lock, this.$wobble, this.$canEdit$delegate, this.$showEditor$delegate, continuation);
        planHomeKt$HistoryDay$react$1.L$0 = obj;
        return planHomeKt$HistoryDay$react$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* compiled from: PlanHome.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.PlanHomeKt$HistoryDay$react$1$1", f = "PlanHome.kt", i = {}, l = {415}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.PlanHomeKt$HistoryDay$react$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Animatable<Float, AnimationVector1D> $wobble;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Animatable<Float, AnimationVector1D> animatable, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$wobble = animatable;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$wobble, continuation);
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
                    if (Animatable.animateTo$default(this.$wobble, Boxing.boxFloat(0.0f), AnimationSpecKt.spring$default(0.24f, 650.0f, (Object) null, 4, (Object) null), Boxing.boxFloat(65.0f), (Function1) null, (Continuation) this, 8, (Object) null) == coroutine_suspended) {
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

    /* JADX WARN: Removed duplicated region for block: B:16:0x0054  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x009a A[RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r13) {
        /*
            r12 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r12.label
            r2 = 2
            r3 = 0
            switch(r1) {
                case 0: goto L20;
                case 1: goto L1c;
                case 2: goto L18;
                case 3: goto L13;
                default: goto Lb;
            }
        Lb:
            java.lang.IllegalStateException r13 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r13.<init>(r0)
            throw r13
        L13:
            kotlin.ResultKt.throwOnFailure(r13)
            goto L9b
        L18:
            kotlin.ResultKt.throwOnFailure(r13)
            goto L73
        L1c:
            kotlin.ResultKt.throwOnFailure(r13)
            goto L4c
        L20:
            kotlin.ResultKt.throwOnFailure(r13)
            java.lang.Object r1 = r12.L$0
            r4 = r1
            kotlinx.coroutines.CoroutineScope r4 = (kotlinx.coroutines.CoroutineScope) r4
            explorer.PlanHomeKt$HistoryDay$react$1$1 r1 = new explorer.PlanHomeKt$HistoryDay$react$1$1
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r5 = r12.$wobble
            r1.<init>(r5, r3)
            r7 = r1
            kotlin.jvm.functions.Function2 r7 = (kotlin.jvm.functions.Function2) r7
            r8 = 3
            r9 = 0
            r5 = 0
            r6 = 0
            kotlinx.coroutines.BuildersKt.launch$default(r4, r5, r6, r7, r8, r9)
            boolean r1 = r12.$edit
            if (r1 == 0) goto L60
            r1 = r12
            kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
            r2 = 1
            r12.label = r2
            r2 = 145(0x91, double:7.16E-322)
            java.lang.Object r1 = kotlinx.coroutines.DelayKt.delay(r2, r1)
            if (r1 != r0) goto L4c
            return r0
        L4c:
            androidx.compose.runtime.State<java.lang.Boolean> r0 = r12.$canEdit$delegate
            boolean r0 = explorer.PlanHomeKt.access$HistoryDay_vyfIt0E$lambda$103(r0)
            if (r0 == 0) goto L5d
            androidx.compose.runtime.State<kotlin.jvm.functions.Function0<kotlin.Unit>> r0 = r12.$showEditor$delegate
            kotlin.jvm.functions.Function0 r0 = explorer.PlanHomeKt.access$HistoryDay_vyfIt0E$lambda$100(r0)
            r0.invoke()
        L5d:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            goto L9b
        L60:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r1 = r12.$lock
            r4 = 0
            java.lang.Float r4 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r4)
            r5 = r12
            kotlin.coroutines.Continuation r5 = (kotlin.coroutines.Continuation) r5
            r12.label = r2
            java.lang.Object r1 = r1.snapTo(r4, r5)
            if (r1 != r0) goto L73
            return r0
        L73:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r4 = r12.$lock
            r1 = 1065353216(0x3f800000, float:1.0)
            java.lang.Float r5 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r1)
            r1 = 0
            androidx.compose.animation.core.Easing r6 = androidx.compose.animation.core.EasingKt.getLinearEasing()
            r7 = 790(0x316, float:1.107E-42)
            androidx.compose.animation.core.TweenSpec r1 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r7, r1, r6, r2, r3)
            r6 = r1
            androidx.compose.animation.core.AnimationSpec r6 = (androidx.compose.animation.core.AnimationSpec) r6
            r9 = r12
            kotlin.coroutines.Continuation r9 = (kotlin.coroutines.Continuation) r9
            r1 = 3
            r12.label = r1
            r7 = 0
            r8 = 0
            r10 = 12
            r11 = 0
            java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r4, r5, r6, r7, r8, r9, r10, r11)
            if (r1 != r0) goto L9b
            return r0
        L9b:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt$HistoryDay$react$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
