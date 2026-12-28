package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimatableKt;
import androidx.compose.animation.core.AnimationVector1D;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Job;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\b\u0002\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000fH\u0086@¢\u0006\u0002\u0010\u0010R\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u001d\u0010\n\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\t"}, d2 = {"Lexplorer/TicketFlight;", "", "<init>", "()V", "poster", "Landroidx/compose/animation/core/Animatable;", "", "Landroidx/compose/animation/core/AnimationVector1D;", "getPoster", "()Landroidx/compose/animation/core/Animatable;", "ticket", "getTicket", "move", "Lkotlinx/coroutines/Job;", "edit", "", "(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class TicketFlight {
    private final Animatable<Float, AnimationVector1D> poster = AnimatableKt.Animatable$default(0.0f, 0.0f, 2, (Object) null);
    private final Animatable<Float, AnimationVector1D> ticket = AnimatableKt.Animatable$default(1.0f, 0.0f, 2, (Object) null);

    public final Animatable<Float, AnimationVector1D> getPoster() {
        return this.poster;
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lkotlinx/coroutines/Job;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.TicketFlight$move$2", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.TicketFlight$move$2, reason: invalid class name */
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Job>, Object> {
        final /* synthetic */ boolean $edit;
        private /* synthetic */ Object L$0;
        int label;
        final /* synthetic */ TicketFlight this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(boolean z, TicketFlight ticketFlight, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$edit = z;
            this.this$0 = ticketFlight;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> anonymousClass2 = new AnonymousClass2(this.$edit, this.this$0, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Job> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* compiled from: Year.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "explorer.TicketFlight$move$2$1", f = "Year.kt", i = {}, l = {4228, 4229}, m = "invokeSuspend", n = {}, s = {})
        /* renamed from: explorer.TicketFlight$move$2$1, reason: invalid class name */
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ boolean $edit;
            int label;
            final /* synthetic */ TicketFlight this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(boolean z, TicketFlight ticketFlight, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$edit = z;
                this.this$0 = ticketFlight;
            }

            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$edit, this.this$0, continuation);
            }

            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
            }

            /* JADX WARN: Removed duplicated region for block: B:16:0x003a  */
            /* JADX WARN: Removed duplicated region for block: B:17:0x003d  */
            /* JADX WARN: Removed duplicated region for block: B:20:0x0046  */
            /* JADX WARN: Removed duplicated region for block: B:21:0x004a  */
            /* JADX WARN: Removed duplicated region for block: B:24:0x006e A[RETURN] */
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
                        case 0: goto L19;
                        case 1: goto L15;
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
                    goto L6f
                L15:
                    kotlin.ResultKt.throwOnFailure(r11)
                    goto L2f
                L19:
                    kotlin.ResultKt.throwOnFailure(r11)
                    boolean r1 = r10.$edit
                    if (r1 != 0) goto L30
                    r1 = r10
                    kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
                    r2 = 1
                    r10.label = r2
                    r2 = 95
                    java.lang.Object r1 = kotlinx.coroutines.DelayKt.delay(r2, r1)
                    if (r1 != r0) goto L2f
                    return r0
                L2f:
                L30:
                    explorer.TicketFlight r1 = r10.this$0
                    androidx.compose.animation.core.Animatable r2 = r1.getPoster()
                    boolean r1 = r10.$edit
                    if (r1 == 0) goto L3d
                    r1 = 1065353216(0x3f800000, float:1.0)
                    goto L3e
                L3d:
                    r1 = 0
                L3e:
                    java.lang.Float r3 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r1)
                    boolean r1 = r10.$edit
                    if (r1 == 0) goto L4a
                    r1 = 1062668861(0x3f570a3d, float:0.84)
                    goto L4d
                L4a:
                    r1 = 1059984507(0x3f2e147b, float:0.68)
                L4d:
                    r4 = 981668463(0x3a83126f, float:0.001)
                    java.lang.Float r4 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r4)
                    r5 = 1129119744(0x434d0000, float:205.0)
                    androidx.compose.animation.core.SpringSpec r1 = androidx.compose.animation.core.AnimationSpecKt.spring(r1, r5, r4)
                    r4 = r1
                    androidx.compose.animation.core.AnimationSpec r4 = (androidx.compose.animation.core.AnimationSpec) r4
                    r7 = r10
                    kotlin.coroutines.Continuation r7 = (kotlin.coroutines.Continuation) r7
                    r1 = 2
                    r10.label = r1
                    r5 = 0
                    r6 = 0
                    r8 = 12
                    r9 = 0
                    java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r2, r3, r4, r5, r6, r7, r8, r9)
                    if (r1 != r0) goto L6f
                    return r0
                L6f:
                    kotlin.Unit r0 = kotlin.Unit.INSTANCE
                    return r0
                */
                throw new UnsupportedOperationException("Method not decompiled: explorer.TicketFlight.AnonymousClass2.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
            }
        }

        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    CoroutineScope $this$coroutineScope = (CoroutineScope) this.L$0;
                    BuildersKt.launch$default($this$coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(this.$edit, this.this$0, null), 3, (Object) null);
                    return BuildersKt.launch$default($this$coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new C00042(this.$edit, this.this$0, null), 3, (Object) null);
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }

        /* compiled from: Year.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "explorer.TicketFlight$move$2$2", f = "Year.kt", i = {}, l = {4232, 4233}, m = "invokeSuspend", n = {}, s = {})
        /* renamed from: explorer.TicketFlight$move$2$2, reason: invalid class name and collision with other inner class name */
        static final class C00042 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ boolean $edit;
            int label;
            final /* synthetic */ TicketFlight this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            C00042(boolean z, TicketFlight ticketFlight, Continuation<? super C00042> continuation) {
                super(2, continuation);
                this.$edit = z;
                this.this$0 = ticketFlight;
            }

            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C00042(this.$edit, this.this$0, continuation);
            }

            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
            }

            /* JADX WARN: Removed duplicated region for block: B:16:0x003a  */
            /* JADX WARN: Removed duplicated region for block: B:17:0x003c  */
            /* JADX WARN: Removed duplicated region for block: B:20:0x0046  */
            /* JADX WARN: Removed duplicated region for block: B:21:0x004a  */
            /* JADX WARN: Removed duplicated region for block: B:24:0x006e A[RETURN] */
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
                        case 0: goto L19;
                        case 1: goto L15;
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
                    goto L6f
                L15:
                    kotlin.ResultKt.throwOnFailure(r11)
                    goto L2f
                L19:
                    kotlin.ResultKt.throwOnFailure(r11)
                    boolean r1 = r10.$edit
                    if (r1 == 0) goto L30
                    r1 = r10
                    kotlin.coroutines.Continuation r1 = (kotlin.coroutines.Continuation) r1
                    r2 = 1
                    r10.label = r2
                    r2 = 95
                    java.lang.Object r1 = kotlinx.coroutines.DelayKt.delay(r2, r1)
                    if (r1 != r0) goto L2f
                    return r0
                L2f:
                L30:
                    explorer.TicketFlight r1 = r10.this$0
                    androidx.compose.animation.core.Animatable r2 = r1.getTicket()
                    boolean r1 = r10.$edit
                    if (r1 == 0) goto L3c
                    r1 = 0
                    goto L3e
                L3c:
                    r1 = 1065353216(0x3f800000, float:1.0)
                L3e:
                    java.lang.Float r3 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r1)
                    boolean r1 = r10.$edit
                    if (r1 == 0) goto L4a
                    r1 = 1059648963(0x3f28f5c3, float:0.66)
                    goto L4d
                L4a:
                    r1 = 1062668861(0x3f570a3d, float:0.84)
                L4d:
                    r4 = 981668463(0x3a83126f, float:0.001)
                    java.lang.Float r4 = kotlin.coroutines.jvm.internal.Boxing.boxFloat(r4)
                    r5 = 1128136704(0x433e0000, float:190.0)
                    androidx.compose.animation.core.SpringSpec r1 = androidx.compose.animation.core.AnimationSpecKt.spring(r1, r5, r4)
                    r4 = r1
                    androidx.compose.animation.core.AnimationSpec r4 = (androidx.compose.animation.core.AnimationSpec) r4
                    r7 = r10
                    kotlin.coroutines.Continuation r7 = (kotlin.coroutines.Continuation) r7
                    r1 = 2
                    r10.label = r1
                    r5 = 0
                    r6 = 0
                    r8 = 12
                    r9 = 0
                    java.lang.Object r1 = androidx.compose.animation.core.Animatable.animateTo$default(r2, r3, r4, r5, r6, r7, r8, r9)
                    if (r1 != r0) goto L6f
                    return r0
                L6f:
                    kotlin.Unit r0 = kotlin.Unit.INSTANCE
                    return r0
                */
                throw new UnsupportedOperationException("Method not decompiled: explorer.TicketFlight.AnonymousClass2.C00042.invokeSuspend(java.lang.Object):java.lang.Object");
            }
        }
    }

    public final Animatable<Float, AnimationVector1D> getTicket() {
        return this.ticket;
    }

    public final Object move(boolean edit, Continuation<? super Job> continuation) {
        return CoroutineScopeKt.coroutineScope(new AnonymousClass2(edit, this, null), continuation);
    }
}
