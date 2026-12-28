package explorer;

import java.io.IOException;
import java.time.LocalDate;
import java.time.YearMonth;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lexplorer/MonthIndex;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.PlanHomeKt$PlanCalendar$request$1$index$1", f = "PlanHome.kt", i = {}, l = {257}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PlanCalendar$request$1$index$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super MonthIndex>, Object> {
    final /* synthetic */ WorkoutCache $cache;
    final /* synthetic */ LocalDate $checked;
    final /* synthetic */ YearMonth $m;
    final /* synthetic */ SamsungHealthRepository $repository;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    PlanHomeKt$PlanCalendar$request$1$index$1(WorkoutCache workoutCache, YearMonth yearMonth, LocalDate localDate, SamsungHealthRepository samsungHealthRepository, Continuation<? super PlanHomeKt$PlanCalendar$request$1$index$1> continuation) {
        super(2, continuation);
        this.$cache = workoutCache;
        this.$m = yearMonth;
        this.$checked = localDate;
        this.$repository = samsungHealthRepository;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new PlanHomeKt$PlanCalendar$request$1$index$1(this.$cache, this.$m, this.$checked, this.$repository, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super MonthIndex> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* compiled from: PlanHome.kt */
    @Metadata(d1 = {"\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0018\u0010\u0002\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0003H\n"}, d2 = {"<anonymous>", "", "saveEntry", "Lkotlin/Function2;", "Lexplorer/SessionRef;", "Lexplorer/CalendarRead;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.PlanHomeKt$PlanCalendar$request$1$index$1$1", f = "PlanHome.kt", i = {}, l = {257}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.PlanHomeKt$PlanCalendar$request$1$index$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<Function2<? super SessionRef, ? super CalendarRead, ? extends Unit>, Continuation<? super Unit>, Object> {
        final /* synthetic */ YearMonth $m;
        final /* synthetic */ SamsungHealthRepository $repository;
        /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(SamsungHealthRepository samsungHealthRepository, YearMonth yearMonth, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$repository = samsungHealthRepository;
            this.$m = yearMonth;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> anonymousClass1 = new AnonymousClass1(this.$repository, this.$m, continuation);
            anonymousClass1.L$0 = obj;
            return anonymousClass1;
        }

        public final Object invoke(Function2<? super SessionRef, ? super CalendarRead, Unit> function2, Continuation<? super Unit> continuation) {
            return create(function2, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object $result) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    Function2 saveEntry = (Function2) this.L$0;
                    this.label = 1;
                    if (this.$repository.calendarMonth(this.$m, saveEntry, (Continuation) this) == coroutine_suspended) {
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

    public final Object invokeSuspend(Object $result) throws IOException {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                WorkoutCache workoutCache = this.$cache;
                YearMonth yearMonth = this.$m;
                LocalDate localDate = this.$checked;
                Intrinsics.checkNotNull(localDate);
                this.label = 1;
                Object objReplace = workoutCache.replace(yearMonth, localDate, new AnonymousClass1(this.$repository, this.$m, null), (Continuation) this);
                if (objReplace == coroutine_suspended) {
                    return coroutine_suspended;
                }
                return objReplace;
            case 1:
                ResultKt.throwOnFailure($result);
                return $result;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
