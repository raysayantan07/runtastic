package explorer;

import explorer.SamsungHealthRepository;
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

/* compiled from: SamsungHealthRepository.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lexplorer/Panel;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.SamsungHealthRepository$refresh$2$score$1", f = "SamsungHealthRepository.kt", i = {}, l = {585}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class SamsungHealthRepository$refresh$2$score$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Panel>, Object> {
    final /* synthetic */ Function2<String, Panel, Unit> $emit;
    int label;
    final /* synthetic */ SamsungHealthRepository this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    SamsungHealthRepository$refresh$2$score$1(SamsungHealthRepository samsungHealthRepository, Function2<? super String, ? super Panel, Unit> function2, Continuation<? super SamsungHealthRepository$refresh$2$score$1> continuation) {
        super(2, continuation);
        this.this$0 = samsungHealthRepository;
        this.$emit = function2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new SamsungHealthRepository$refresh$2$score$1(this.this$0, this.$emit, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Panel> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* compiled from: SamsungHealthRepository.kt */
    @Metadata(d1 = {"\u0000\u0006\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001H\n"}, d2 = {"<anonymous>", "Lexplorer/Panel;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.SamsungHealthRepository$refresh$2$score$1$1", f = "SamsungHealthRepository.kt", i = {}, l = {585}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.SamsungHealthRepository$refresh$2$score$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function1<Continuation<? super Panel>, Object> {
        int label;
        final /* synthetic */ SamsungHealthRepository this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(SamsungHealthRepository samsungHealthRepository, Continuation<? super AnonymousClass1> continuation) {
            super(1, continuation);
            this.this$0 = samsungHealthRepository;
        }

        public final Continuation<Unit> create(Continuation<?> continuation) {
            return new AnonymousClass1(this.this$0, continuation);
        }

        public final Object invoke(Continuation<? super Panel> continuation) {
            return create(continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object $result) throws Exception {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    this.label = 1;
                    Object objEnergy = this.this$0.energy((Continuation) this);
                    return objEnergy == coroutine_suspended ? coroutine_suspended : objEnergy;
                case 1:
                    ResultKt.throwOnFailure($result);
                    return $result;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                this.label = 1;
                Object objInvokeSuspend$safe = SamsungHealthRepository.AnonymousClass2.invokeSuspend$safe(this.$emit, "Energy Score", new AnonymousClass1(this.this$0, null), (Continuation) this);
                return objInvokeSuspend$safe == coroutine_suspended ? coroutine_suspended : objInvokeSuspend$safe;
            case 1:
                ResultKt.throwOnFailure($result);
                return $result;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
