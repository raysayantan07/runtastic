package explorer;

import androidx.compose.runtime.ProduceStateScope;
import java.util.List;
import kotlin.Metadata;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u0010\u0012\f\u0012\n\u0012\u0004\u0012\u00020\u0004\u0018\u00010\u00030\u0002H\n"}, d2 = {"<anonymous>", "", "Landroidx/compose/runtime/ProduceStateScope;", "", "Lexplorer/RaceKm;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$RacePoster$splits$2$1", f = "Year.kt", i = {}, l = {4598}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$RacePoster$splits$2$1 extends SuspendLambda implements Function2<ProduceStateScope<List<? extends RaceKm>>, Continuation<? super Unit>, Object> {
    final /* synthetic */ RaceBook $book;
    final /* synthetic */ SessionRef $ref;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$RacePoster$splits$2$1(SessionRef sessionRef, RaceBook raceBook, Continuation<? super YearKt$RacePoster$splits$2$1> continuation) {
        super(2, continuation);
        this.$ref = sessionRef;
        this.$book = raceBook;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> yearKt$RacePoster$splits$2$1 = new YearKt$RacePoster$splits$2$1(this.$ref, this.$book, continuation);
        yearKt$RacePoster$splits$2$1.L$0 = obj;
        return yearKt$RacePoster$splits$2$1;
    }

    public final Object invoke(ProduceStateScope<List<RaceKm>> produceStateScope, Continuation<? super Unit> continuation) {
        return create(produceStateScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"}, d2 = {"<anonymous>", "", "Lexplorer/RaceKm;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$RacePoster$splits$2$1$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$RacePoster$splits$2$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super List<? extends RaceKm>>, Object> {
        final /* synthetic */ RaceBook $book;
        final /* synthetic */ SessionRef $ref;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(SessionRef sessionRef, RaceBook raceBook, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$ref = sessionRef;
            this.$book = raceBook;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> anonymousClass1 = new AnonymousClass1(this.$ref, this.$book, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super List<RaceKm>> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) {
            Object obj2;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    SessionRef sessionRef = this.$ref;
                    if (sessionRef != null) {
                        RaceBook raceBook = this.$book;
                        try {
                            Result.Companion companion = Result.Companion;
                            Run run = RecordedRunKt.androidWorkoutCache(raceBook.getApp()).detail(sessionRef).getRun();
                            obj2 = Result.constructor-impl(run != null ? YearKt.raceKm(run) : null);
                        } catch (Throwable th) {
                            Result.Companion companion2 = Result.Companion;
                            obj2 = Result.constructor-impl(ResultKt.createFailure(th));
                        }
                        obj = (List) (Result.isFailure-impl(obj2) ? null : obj2);
                    }
                    return obj == null ? CollectionsKt.emptyList() : obj;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }

    public final Object invokeSuspend(Object $result) {
        ProduceStateScope $this$produceState;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                $this$produceState = (ProduceStateScope) this.L$0;
                this.L$0 = $this$produceState;
                this.label = 1;
                Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass1(this.$ref, this.$book, null), (Continuation) this);
                if (objWithContext != coroutine_suspended) {
                    $result = objWithContext;
                    break;
                } else {
                    return coroutine_suspended;
                }
            case 1:
                ProduceStateScope produceStateScope = (ProduceStateScope) this.L$0;
                ResultKt.throwOnFailure($result);
                $this$produceState = produceStateScope;
                break;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        $this$produceState.setValue($result);
        return Unit.INSTANCE;
    }
}
