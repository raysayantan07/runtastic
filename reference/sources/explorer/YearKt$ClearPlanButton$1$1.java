package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.runtime.MutableIntState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$ClearPlanButton$1$1", f = "Year.kt", i = {}, l = {3099, 3100, 3101}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$ClearPlanButton$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Animatable<Float, AnimationVector1D> $pop;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $shake;
    final /* synthetic */ MutableIntState $warning$delegate;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$ClearPlanButton$1$1(Animatable<Float, AnimationVector1D> animatable, MutableIntState mutableIntState, Animatable<Float, AnimationVector1D> animatable2, Continuation<? super YearKt$ClearPlanButton$1$1> continuation) {
        super(2, continuation);
        this.$pop = animatable;
        this.$warning$delegate = mutableIntState;
        this.$shake = animatable2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> yearKt$ClearPlanButton$1$1 = new YearKt$ClearPlanButton$1$1(this.$pop, this.$warning$delegate, this.$shake, continuation);
        yearKt$ClearPlanButton$1$1.L$0 = obj;
        return yearKt$ClearPlanButton$1$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x0081 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00a5 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00a6  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r20) {
        /*
            r19 = this;
            r0 = r19
            java.lang.Object r1 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r2 = r0.label
            r3 = 0
            switch(r2) {
                case 0: goto L27;
                case 1: goto L21;
                case 2: goto L1b;
                case 3: goto L14;
                default: goto Lc;
            }
        Lc:
            java.lang.IllegalStateException r1 = new java.lang.IllegalStateException
            java.lang.String r2 = "call to 'resume' before 'invoke' with coroutine"
            r1.<init>(r2)
            throw r1
        L14:
            r1 = r20
            kotlin.ResultKt.throwOnFailure(r1)
            goto La7
        L1b:
            r2 = r20
            kotlin.ResultKt.throwOnFailure(r2)
            goto L82
        L21:
            r2 = r20
            kotlin.ResultKt.throwOnFailure(r2)
            goto L73
        L27:
            kotlin.ResultKt.throwOnFailure(r20)
            r2 = r20
            java.lang.Object r4 = r0.L$0
            kotlinx.coroutines.CoroutineScope r4 = (kotlinx.coroutines.CoroutineScope) r4
            androidx.compose.runtime.MutableIntState r5 = r0.$warning$delegate
            int r5 = explorer.YearKt.access$ClearPlanButton$lambda$470(r5)
            if (r5 <= 0) goto La8
            explorer.YearKt$ClearPlanButton$1$1$1 r5 = new explorer.YearKt$ClearPlanButton$1$1$1
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r6 = r0.$shake
            r5.<init>(r6, r3)
            r8 = r5
            kotlin.jvm.functions.Function2 r8 = (kotlin.jvm.functions.Function2) r8
            r9 = 3
            r10 = 0
            r6 = 0
            r7 = 0
            r5 = r4
            kotlinx.coroutines.BuildersKt.launch$default(r5, r6, r7, r8, r9, r10)
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r11 = r0.$pop
            r4 = 1065353216(0x3f800000, float:1.0)
            java.lang.Float r12 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r4)
            r4 = 1133248512(0x438c0000, float:280.0)
            r5 = 4
            r6 = 1056293519(0x3ef5c28f, float:0.48)
            androidx.compose.animation.core.SpringSpec r4 = androidx.compose.animation.core.AnimationSpecKt.spring$default(r6, r4, r3, r5, r3)
            r13 = r4
            androidx.compose.animation.core.AnimationSpec r13 = (androidx.compose.animation.core.AnimationSpec) r13
            r16 = r0
            kotlin.coroutines.Continuation r16 = (kotlin.coroutines.Continuation) r16
            r4 = 1
            r0.label = r4
            r14 = 0
            r15 = 0
            r17 = 12
            r18 = 0
            java.lang.Object r4 = androidx.compose.animation.core.Animatable.animateTo$default(r11, r12, r13, r14, r15, r16, r17, r18)
            if (r4 != r1) goto L73
            return r1
        L73:
            r4 = r0
            kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
            r5 = 2
            r0.label = r5
            r5 = 650(0x28a, double:3.21E-321)
            java.lang.Object r4 = kotlinx.coroutines.DelayKt.delay(r5, r4)
            if (r4 != r1) goto L82
            return r1
        L82:
            androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D> r4 = r0.$pop
            r5 = 0
            java.lang.Float r5 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r5)
            r6 = 0
            r7 = 6
            r8 = 180(0xb4, float:2.52E-43)
            androidx.compose.animation.core.TweenSpec r3 = androidx.compose.animation.core.AnimationSpecKt.tween$default(r8, r6, r3, r7, r3)
            r6 = r3
            androidx.compose.animation.core.AnimationSpec r6 = (androidx.compose.animation.core.AnimationSpec) r6
            r9 = r0
            kotlin.coroutines.Continuation r9 = (kotlin.coroutines.Continuation) r9
            r3 = 3
            r0.label = r3
            r7 = 0
            r8 = 0
            r10 = 12
            r11 = 0
            java.lang.Object r3 = androidx.compose.animation.core.Animatable.animateTo$default(r4, r5, r6, r7, r8, r9, r10, r11)
            if (r3 != r1) goto La6
            return r1
        La6:
            r1 = r2
        La7:
            r2 = r1
        La8:
            kotlin.Unit r1 = kotlin.Unit.INSTANCE
            return r1
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$ClearPlanButton$1$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$ClearPlanButton$1$1$1", f = "Year.kt", i = {}, l = {3098}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$ClearPlanButton$1$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Animatable<Float, AnimationVector1D> $shake;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(Animatable<Float, AnimationVector1D> animatable, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$shake = animatable;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$shake, continuation);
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
                    if (Animatable.animateTo$default(this.$shake, Boxing.boxFloat(0.0f), AnimationSpecKt.spring(0.23f, 460.0f, Boxing.boxFloat(0.01f)), Boxing.boxFloat(142.0f), (Function1) null, (Continuation) this, 8, (Object) null) == coroutine_suspended) {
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
