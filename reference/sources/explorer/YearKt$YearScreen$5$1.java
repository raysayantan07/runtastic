package explorer;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import java.time.Duration;
import java.time.LocalDate;
import java.time.chrono.ChronoLocalDate;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$YearScreen$5$1", f = "Year.kt", i = {}, l = {215}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$5$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Context $app;
    final /* synthetic */ LocalDate $monday;
    final /* synthetic */ List<WeekSession> $savedWeek;
    final /* synthetic */ LocalDate $shown;
    final /* synthetic */ List<List<SessionRef>> $weekRefs;
    final /* synthetic */ MutableState<String> $weeklyText$delegate;
    Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    YearKt$YearScreen$5$1(List<? extends List<SessionRef>> list, Context context, List<WeekSession> list2, LocalDate localDate, LocalDate localDate2, MutableState<String> mutableState, Continuation<? super YearKt$YearScreen$5$1> continuation) {
        super(2, continuation);
        this.$weekRefs = list;
        this.$app = context;
        this.$savedWeek = list2;
        this.$shown = localDate;
        this.$monday = localDate2;
        this.$weeklyText$delegate = mutableState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$YearScreen$5$1(this.$weekRefs, this.$app, this.$savedWeek, this.$shown, this.$monday, this.$weeklyText$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        MutableState<String> mutableState;
        Object $result2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                Iterable $this$any$iv = this.$weekRefs;
                boolean z = false;
                if (!($this$any$iv instanceof Collection) || !((Collection) $this$any$iv).isEmpty()) {
                    Iterator it = $this$any$iv.iterator();
                    while (true) {
                        if (it.hasNext()) {
                            Object element$iv = it.next();
                            List it2 = (List) element$iv;
                            List it3 = !it2.isEmpty() ? 1 : null;
                            if (it3 != null) {
                                z = true;
                            }
                        }
                    }
                }
                if (z) {
                    mutableState = this.$weeklyText$delegate;
                    this.L$0 = mutableState;
                    this.label = 1;
                    Object objWithContext = BuildersKt.withContext(Dispatchers.getIO(), new AnonymousClass2(this.$app, this.$savedWeek, this.$weekRefs, this.$shown, this.$monday, null), (Continuation) this);
                    if (objWithContext == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    $result2 = $result;
                    $result = objWithContext;
                    mutableState.setValue((String) $result);
                }
                return Unit.INSTANCE;
            case 1:
                MutableState<String> mutableState2 = (MutableState) this.L$0;
                ResultKt.throwOnFailure($result);
                mutableState = mutableState2;
                $result2 = $result;
                mutableState.setValue((String) $result);
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$YearScreen$5$1$2", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$YearScreen$5$1$2, reason: invalid class name */
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super String>, Object> {
        final /* synthetic */ Context $app;
        final /* synthetic */ LocalDate $monday;
        final /* synthetic */ List<WeekSession> $savedWeek;
        final /* synthetic */ LocalDate $shown;
        final /* synthetic */ List<List<SessionRef>> $weekRefs;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        AnonymousClass2(Context context, List<WeekSession> list, List<? extends List<SessionRef>> list2, LocalDate localDate, LocalDate localDate2, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$app = context;
            this.$savedWeek = list;
            this.$weekRefs = list2;
            this.$shown = localDate;
            this.$monday = localDate2;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass2(this.$app, this.$savedWeek, this.$weekRefs, this.$shown, this.$monday, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super String> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object obj) {
            Object $result;
            WorkoutCache cache;
            List<List<SessionRef>> list;
            LocalDate localDate;
            List refs;
            Run run;
            WorkoutCache cache2;
            List<List<SessionRef>> list2;
            LocalDate localDate2;
            int minutes;
            double dDoubleValue;
            Duration duration;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure(obj);
                    Object $result2 = obj;
                    Context context = this.$app;
                    Intrinsics.checkNotNull(context);
                    WorkoutCache cache3 = RecordedRunKt.androidWorkoutCache(context);
                    List<WeekSession> list3 = this.$savedWeek;
                    List<List<SessionRef>> list4 = this.$weekRefs;
                    LocalDate localDate3 = this.$shown;
                    LocalDate localDate4 = this.$monday;
                    List arrayList = new ArrayList();
                    int i = 0;
                    for (Object obj2 : list3) {
                        int i2 = i + 1;
                        if (i < 0) {
                            CollectionsKt.throwIndexOverflow();
                        }
                        WeekSession day = (WeekSession) obj2;
                        List refs2 = list4.get(i);
                        if (refs2.isEmpty()) {
                            $result = $result2;
                            cache = cache3;
                            list = list4;
                            localDate = localDate3;
                        } else if (localDate3.compareTo((ChronoLocalDate) localDate4) < 0 || day.getType() == 0) {
                            List $this$map$iv = refs2;
                            Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
                            for (Object item$iv$iv : $this$map$iv) {
                                SessionRef ref = (SessionRef) item$iv$iv;
                                try {
                                    try {
                                        try {
                                            run = cache3.detail(ref).getRun();
                                        } catch (CancellationException e) {
                                            throw e;
                                        }
                                    } catch (CancellationException e2) {
                                        throw e2;
                                    }
                                } catch (Exception e3) {
                                    run = null;
                                }
                                Object $result3 = $result2;
                                boolean strength = Intrinsics.areEqual(ref.getType(), "OTHER");
                                int i3 = strength ? 9 : 10;
                                if (run == null || (duration = run.getDuration()) == null) {
                                    cache2 = cache3;
                                    list2 = list4;
                                    localDate2 = localDate3;
                                    minutes = day.getMinutes();
                                } else {
                                    cache2 = cache3;
                                    long it = duration.toMillis();
                                    list2 = list4;
                                    localDate2 = localDate3;
                                    minutes = MathKt.roundToInt(it / 60000.0d);
                                }
                                if (strength) {
                                    dDoubleValue = 0.0d;
                                } else {
                                    Double dValid = YearKt.valid(run != null ? run.getMeters() : null);
                                    dDoubleValue = dValid != null ? dValid.doubleValue() / 1000 : day.getDistance();
                                }
                                destination$iv$iv.add(new WeekSession(i3, minutes, null, dDoubleValue, null, false, null, null, 244, null));
                                cache3 = cache2;
                                $result2 = $result3;
                                list4 = list2;
                                localDate3 = localDate2;
                            }
                            $result = $result2;
                            cache = cache3;
                            list = list4;
                            localDate = localDate3;
                            refs = (List) destination$iv$iv;
                            CollectionsKt.addAll(arrayList, refs);
                            i = i2;
                            cache3 = cache;
                            $result2 = $result;
                            list4 = list;
                            localDate3 = localDate;
                        } else {
                            $result = $result2;
                            cache = cache3;
                            list = list4;
                            localDate = localDate3;
                        }
                        refs = CollectionsKt.listOf(day);
                        CollectionsKt.addAll(arrayList, refs);
                        i = i2;
                        cache3 = cache;
                        $result2 = $result;
                        list4 = list;
                        localDate3 = localDate;
                    }
                    List results = arrayList;
                    return YearKt.weekSummary(results);
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        }
    }
}
