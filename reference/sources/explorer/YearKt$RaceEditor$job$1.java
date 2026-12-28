package explorer;

import androidx.compose.runtime.MutableState;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$RaceEditor$job$1", f = "Year.kt", i = {}, l = {4428}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$RaceEditor$job$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Function1<Continuation<? super Unit>, Object> $block;
    final /* synthetic */ MutableState<String> $message$delegate;
    final /* synthetic */ boolean $savingRace;
    final /* synthetic */ MutableState<Boolean> $working$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$RaceEditor$job$1(Function1<? super Continuation<? super Unit>, ? extends Object> function1, boolean z, MutableState<String> mutableState, MutableState<Boolean> mutableState2, Continuation<? super YearKt$RaceEditor$job$1> continuation) {
        super(2, continuation);
        this.$block = function1;
        this.$savingRace = z;
        this.$message$delegate = mutableState;
        this.$working$delegate = mutableState2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$RaceEditor$job$1(this.$block, this.$savingRace, this.$message$delegate, this.$working$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        try {
            try {
                try {
                    switch (this.label) {
                        case 0:
                            ResultKt.throwOnFailure($result);
                            Function1<Continuation<? super Unit>, Object> function1 = this.$block;
                            this.label = 1;
                            if (function1.invoke(this) == coroutine_suspended) {
                                return coroutine_suspended;
                            }
                            break;
                        case 1:
                            ResultKt.throwOnFailure($result);
                            break;
                        default:
                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                } catch (Exception e) {
                    this.$message$delegate.setValue(this.$savingRace ? "Race not saved (" + e.getClass().getSimpleName() + "). Check device storage. Your entries are still here." : "Could not load that item. Choose a different photo or workout.");
                }
                return Unit.INSTANCE;
            } catch (CancellationException e2) {
                throw e2;
            }
        } finally {
            YearKt.RaceEditor$lambda$796(this.$working$delegate, false);
        }
    }
}
