package explorer;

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
@DebugMetadata(c = "explorer.YearKt$RacePage$6$1$1", f = "Year.kt", i = {}, l = {4303}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$RacePage$6$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Boolean> $editing$delegate;
    final /* synthetic */ TicketFlight $flight;
    final /* synthetic */ MutableState<Boolean> $mounted$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$RacePage$6$1$1(TicketFlight ticketFlight, MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2, Continuation<? super YearKt$RacePage$6$1$1> continuation) {
        super(2, continuation);
        this.$flight = ticketFlight;
        this.$editing$delegate = mutableState;
        this.$mounted$delegate = mutableState2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$RacePage$6$1$1(this.$flight, this.$editing$delegate, this.$mounted$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x0045  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r6) {
        /*
            r5 = this;
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r1 = r5.label
            switch(r1) {
                case 0: goto L15;
                case 1: goto L11;
                default: goto L9;
            }
        L9:
            java.lang.IllegalStateException r6 = new java.lang.IllegalStateException
            java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
            r6.<init>(r0)
            throw r6
        L11:
            kotlin.ResultKt.throwOnFailure(r6)
            goto L3d
        L15:
            kotlin.ResultKt.throwOnFailure(r6)
            androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r5.$editing$delegate
            boolean r1 = explorer.YearKt.access$RacePage$lambda$745$lambda$705(r1)
            if (r1 != 0) goto L28
            androidx.compose.runtime.MutableState<java.lang.Boolean> r1 = r5.$mounted$delegate
            boolean r1 = explorer.YearKt.access$RacePage$lambda$745$lambda$709(r1)
            if (r1 == 0) goto L4b
        L28:
            explorer.TicketFlight r1 = r5.$flight
            androidx.compose.runtime.MutableState<java.lang.Boolean> r2 = r5.$editing$delegate
            boolean r2 = explorer.YearKt.access$RacePage$lambda$745$lambda$705(r2)
            r3 = r5
            kotlin.coroutines.Continuation r3 = (kotlin.coroutines.Continuation) r3
            r4 = 1
            r5.label = r4
            java.lang.Object r1 = r1.move(r2, r3)
            if (r1 != r0) goto L3d
            return r0
        L3d:
            androidx.compose.runtime.MutableState<java.lang.Boolean> r0 = r5.$editing$delegate
            boolean r0 = explorer.YearKt.access$RacePage$lambda$745$lambda$705(r0)
            if (r0 != 0) goto L4b
            androidx.compose.runtime.MutableState<java.lang.Boolean> r0 = r5.$mounted$delegate
            r1 = 0
            explorer.YearKt.access$RacePage$lambda$745$lambda$710(r0, r1)
        L4b:
            kotlin.Unit r0 = kotlin.Unit.INSTANCE
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$RacePage$6$1$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
