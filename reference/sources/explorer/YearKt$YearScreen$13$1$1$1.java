package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$YearScreen$13$1$1$1", f = "Year.kt", i = {0}, l = {435}, m = "invokeSuspend", n = {"entering"}, s = {"I$0"})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$13$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Boolean> $editWeek$delegate;
    final /* synthetic */ MutableState<Boolean> $expanded$delegate;
    final /* synthetic */ MutableState<Boolean> $mirrorWeek$delegate;
    final /* synthetic */ MutableIntState $primary$delegate;
    final /* synthetic */ List<Animatable<Float, AnimationVector1D>> $tickets;
    final /* synthetic */ MutableState<Boolean> $weekMounted$delegate;
    int I$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$13$1$1$1(MutableIntState mutableIntState, MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2, MutableState<Boolean> mutableState3, List<Animatable<Float, AnimationVector1D>> list, MutableState<Boolean> mutableState4, Continuation<? super YearKt$YearScreen$13$1$1$1> continuation) {
        super(2, continuation);
        this.$primary$delegate = mutableIntState;
        this.$mirrorWeek$delegate = mutableState;
        this.$expanded$delegate = mutableState2;
        this.$weekMounted$delegate = mutableState3;
        this.$tickets = list;
        this.$editWeek$delegate = mutableState4;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$YearScreen$13$1$1$1(this.$primary$delegate, this.$mirrorWeek$delegate, this.$expanded$delegate, this.$weekMounted$delegate, this.$tickets, this.$editWeek$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:38:0x0091  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r10) {
        /*
            r9 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r9.label
            r2 = 0
            switch(r1) {
                case 0: goto L19;
                case 1: goto L12;
                default: goto La;
            }
        La:
            java.lang.IllegalStateException r10 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r10.<init>(r0)
            throw r10
        L12:
            int r0 = r9.I$0
            kotlin.ResultKt.throwOnFailure(r10)
            goto L8f
        L19:
            kotlin.ResultKt.throwOnFailure(r10)
            androidx.compose.runtime.MutableIntState r1 = r9.$primary$delegate
            int r1 = explorer.YearKt.access$YearScreen$lambda$87(r1)
            r3 = 1
            if (r1 == r3) goto L35
            androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r9.$mirrorWeek$delegate
            androidx.compose.runtime.MutableIntState r4 = r9.$primary$delegate
            int r4 = explorer.YearKt.access$YearScreen$lambda$87(r4)
            if (r4 != 0) goto L31
            r4 = r3
            goto L32
        L31:
            r4 = r2
        L32:
            explorer.YearKt$YearScreen$13$1.access$invoke$lambda$11(r1, r4)
        L35:
            androidx.compose.runtime.MutableIntState r1 = r9.$primary$delegate
            int r1 = explorer.YearKt.access$YearScreen$lambda$87(r1)
            if (r1 != r3) goto L45
            androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r9.$expanded$delegate
            boolean r1 = explorer.YearKt.access$YearScreen$lambda$99(r1)
            if (r1 == 0) goto L4d
        L45:
            androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r9.$weekMounted$delegate
            boolean r1 = explorer.YearKt$YearScreen$13$1.access$invoke$lambda$5(r1)
            if (r1 == 0) goto L9b
        L4d:
            androidx.compose.runtime.MutableIntState r1 = r9.$primary$delegate
            int r1 = explorer.YearKt.access$YearScreen$lambda$87(r1)
            if (r1 != r3) goto L5f
            androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r9.$expanded$delegate
            boolean r1 = explorer.YearKt.access$YearScreen$lambda$99(r1)
            if (r1 != 0) goto L5f
            r1 = r3
            goto L60
        L5f:
            r1 = r2
        L60:
            androidx.compose.runtime.MutableState<java.lang.Boolean> r4 = r9.$weekMounted$delegate
            boolean r4 = explorer.YearKt$YearScreen$13$1.access$invoke$lambda$5(r4)
            r4 = r4 ^ r3
            androidx.compose.runtime.MutableState<java.lang.Boolean> r5 = r9.$weekMounted$delegate
            explorer.YearKt$YearScreen$13$1.access$invoke$lambda$6(r5, r3)
            explorer.YearKt$YearScreen$13$1$1$1$1 r5 = new explorer.YearKt$YearScreen$13$1$1$1$1
            java.util.List<androidx.compose.animation.core.Animatable<java.lang.Float, androidx.compose.animation.core.AnimationVector1D>> r6 = r9.$tickets
            if (r1 == 0) goto L74
            r7 = r3
            goto L75
        L74:
            r7 = r2
        L75:
            if (r4 == 0) goto L79
            r4 = r3
            goto L7a
        L79:
            r4 = r2
        L7a:
            r8 = 0
            r5.<init>(r6, r7, r4, r8)
            kotlin.jvm.functions.Function2 r5 = (kotlin.jvm.functions.Function2) r5
            r4 = r9
            kotlin.coroutines.Continuation r4 = (kotlin.coroutines.Continuation) r4
            r9.I$0 = r1
            r9.label = r3
            java.lang.Object r3 = kotlinx.coroutines.CoroutineScopeKt.coroutineScope(r5, r4)
            if (r3 != r0) goto L8e
            return r0
        L8e:
            r0 = r1
        L8f:
            if (r0 != 0) goto L9b
            androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r9.$weekMounted$delegate
            explorer.YearKt$YearScreen$13$1.access$invoke$lambda$6(r1, r2)
            androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r9.$editWeek$delegate
            explorer.YearKt.access$YearScreen$lambda$33(r1, r2)
        L9b:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$YearScreen$13$1$1$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$YearScreen$13$1$1$1$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$YearScreen$13$1$1$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ boolean $entering;
        final /* synthetic */ boolean $fresh;
        final /* synthetic */ List<Animatable<Float, AnimationVector1D>> $tickets;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(List<Animatable<Float, AnimationVector1D>> list, boolean z, boolean z2, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$tickets = list;
            this.$entering = z;
            this.$fresh = z2;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> anonymousClass1 = new AnonymousClass1(this.$tickets, this.$entering, this.$fresh, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) {
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    CoroutineScope $this$coroutineScope = (CoroutineScope) this.L$0;
                    Iterable $this$forEachIndexed$iv = this.$tickets;
                    boolean z = this.$entering;
                    boolean z2 = this.$fresh;
                    int index$iv = 0;
                    for (Object item$iv : $this$forEachIndexed$iv) {
                        int index$iv2 = index$iv + 1;
                        if (index$iv < 0) {
                            CollectionsKt.throwIndexOverflow();
                        }
                        BuildersKt.launch$default($this$coroutineScope, (CoroutineContext) null, (CoroutineStart) null, new YearKt$YearScreen$13$1$1$1$1$1$1(index$iv, z, (Animatable) item$iv, z2, null), 3, (Object) null);
                        index$iv = index$iv2;
                    }
                    return Unit.INSTANCE;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }
}
