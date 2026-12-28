package explorer;

import com.samsung.android.sdk.health.data.HealthDataStore;
import com.samsung.android.sdk.health.data.data.HealthDataPoint;
import com.samsung.android.sdk.health.data.data.entries.ExerciseSession;
import com.samsung.android.sdk.health.data.data.entries.HeartRate;
import com.samsung.android.sdk.health.data.data.entries.OxygenSaturation;
import com.samsung.android.sdk.health.data.data.entries.SkinTemperature;
import com.samsung.android.sdk.health.data.data.entries.SleepSession;
import com.samsung.android.sdk.health.data.request.AggregateRequest;
import com.samsung.android.sdk.health.data.request.DataType;
import com.samsung.android.sdk.health.data.request.LocalDateFilter;
import com.samsung.android.sdk.health.data.request.LocalTimeFilter;
import java.time.Duration;
import java.time.Instant;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.YearMonth;
import java.time.ZoneId;
import java.time.temporal.TemporalAmount;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.NoSuchElementException;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.StringsKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.Deferred;

/* compiled from: SamsungHealthRepository.kt */
@Metadata(d1 = {"\u0000ª\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\b\n\u0002\u0010\u0000\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\f\b\u0007\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u0012\u0012\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t¢\u0006\u0004\b\f\u0010\rJ\u0010\u0010\u0016\u001a\u00020\u00072\u0006\u0010\u0017\u001a\u00020\u0006H\u0002JN\u0010\u0018\u001a\u0002H\u0019\"\u0004\b\u0000\u0010\u00192\u0006\u0010\u001a\u001a\u00020\u00062\u0006\u0010\u001b\u001a\u00020\u00062(\u0010\u001c\u001a$\b\u0001\u0012\u0016\u0012\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u0002H\u0019\u0012\u0004\u0012\u00020\u001f0\u001e0\u001d\u0012\u0006\u0012\u0004\u0018\u00010 0\tH\u0082@¢\u0006\u0002\u0010!JF\u0010\"\u001a\u00020\u000b2\u0006\u0010\u001a\u001a\u00020\u00062\n\b\u0002\u0010#\u001a\u0004\u0018\u00010\u000f2\b\b\u0002\u0010$\u001a\u00020\u000f2\u0018\u0010%\u001a\u0014\u0012\n\u0012\b\u0012\u0004\u0012\u00020'0&\u0012\u0004\u0012\u00020\u00070\tH\u0082@¢\u0006\u0002\u0010(J0\u0010)\u001a\u00020\u000b2\u0006\u0010*\u001a\u00020+2\u0018\u0010,\u001a\u0014\u0012\u0004\u0012\u00020.\u0012\u0004\u0012\u00020/\u0012\u0004\u0012\u00020\u000b0-H\u0086@¢\u0006\u0002\u00100J0\u00101\u001a\u0002022\u0006\u00103\u001a\u00020\u00062\u0006\u0010\u0017\u001a\u00020\u00062\u0010\u00104\u001a\f\u0012\b\u0012\u0006\u0012\u0002\b\u00030605H\u0082@¢\u0006\u0002\u00107J\b\u00108\u001a\u000209H\u0002J\b\u0010:\u001a\u00020;H\u0002J\u0014\u0010<\u001a\b\u0012\u0004\u0012\u0002020&H\u0082@¢\u0006\u0002\u0010=J\u000e\u0010>\u001a\u00020?H\u0082@¢\u0006\u0002\u0010=J\u001a\u0010@\u001a\b\u0012\u0004\u0012\u00020A0&*\u00020'2\u0006\u0010\u0017\u001a\u00020\u0006H\u0002J,\u0010C\u001a\u00020?2\u0006\u0010\u0017\u001a\u00020\u00062\n\b\u0002\u0010#\u001a\u0004\u0018\u00010\u000f2\b\b\u0002\u0010$\u001a\u00020\u000fH\u0082@¢\u0006\u0002\u0010DJ\u000e\u0010E\u001a\u00020?H\u0082@¢\u0006\u0002\u0010=J6\u0010F\u001a\b\u0012\u0004\u0012\u0002020&2\u0006\u0010G\u001a\u00020\u00072\u0018\u0010H\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020?\u0012\u0004\u0012\u00020\u000b0-H\u0082@¢\u0006\u0002\u0010IJ0\u0010J\u001a\u00020\u000b2\u0006\u0010G\u001a\u00020\u00072\u0018\u0010H\u001a\u0014\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020?\u0012\u0004\u0012\u00020\u000b0-H\u0096@¢\u0006\u0002\u0010IJ\"\u0010K\u001a\u00020\u000b2\u0012\u0010H\u001a\u000e\u0012\u0004\u0012\u00020?\u0012\u0004\u0012\u00020\u000b0\tH\u0096@¢\u0006\u0002\u0010LR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u000e\u001a\n \u0010*\u0004\u0018\u00010\u000f0\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u0011\u001a\n \u0010*\u0004\u0018\u00010\u00120\u0012X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u0013\u001a\n \u0010*\u0004\u0018\u00010\u00140\u0014X\u0082\u0004¢\u0006\u0002\n\u0000R\u0016\u0010\u0015\u001a\n \u0010*\u0004\u0018\u00010\u000f0\u000fX\u0082\u0004¢\u0006\u0002\n\u0000R\u001a\u0010B\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00060\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006M"}, d2 = {"Lexplorer/SamsungHealthRepository;", "Lexplorer/HealthRepository;", "store", "Lcom/samsung/android/sdk/health/data/HealthDataStore;", "permissions", "", "", "", "trace", "Lkotlin/Function1;", "Lexplorer/Query;", "", "<init>", "(Lcom/samsung/android/sdk/health/data/HealthDataStore;Ljava/util/Map;Lkotlin/jvm/functions/Function1;)V", "now", "Ljava/time/Instant;", "kotlin.jvm.PlatformType", "zone", "Ljava/time/ZoneId;", "today", "Ljava/time/LocalDate;", "morning", "has", "key", "timed", "T", "name", "range", "block", "Lkotlin/coroutines/Continuation;", "Lkotlin/Pair;", "", "", "(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "pages", "from", "to", "consume", "", "Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;", "(Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "calendarMonth", "month", "Ljava/time/YearMonth;", "storeEntry", "Lkotlin/Function2;", "Lexplorer/SessionRef;", "Lexplorer/CalendarRead;", "(Ljava/time/YearMonth;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "aggregate", "Lexplorer/Metric;", "label", "op", "Lkotlin/Function0;", "Lcom/samsung/android/sdk/health/data/request/AggregateRequest;", "(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "daily", "Lcom/samsung/android/sdk/health/data/request/LocalTimeFilter;", "date", "Lcom/samsung/android/sdk/health/data/request/LocalDateFilter;", "activity", "(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "energy", "Lexplorer/Panel;", "samples", "Lexplorer/Reading;", "names", "readings", "(Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "sleep", "exercise", "outdoor", "emit", "(ZLkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "refresh", "history", "(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "app_debug"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class SamsungHealthRepository implements HealthRepository {
    public static final int $stable = 8;
    private final Instant morning;
    private final Map<String, String> names;
    private final Instant now;
    private final Map<String, Boolean> permissions;
    private final HealthDataStore store;
    private final LocalDate today;
    private final Function1<Query, Unit> trace;
    private final ZoneId zone;

    /* compiled from: SamsungHealthRepository.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.SamsungHealthRepository", f = "SamsungHealthRepository.kt", i = {1}, l = {221, 225, 242, 247, 252, 257, 262}, m = "activity", n = {"steps"}, s = {"L$0"})
    /* renamed from: explorer.SamsungHealthRepository$activity$1, reason: invalid class name */
    static final class AnonymousClass1 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SamsungHealthRepository.this.activity((Continuation) this);
        }
    }

    /* compiled from: SamsungHealthRepository.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.SamsungHealthRepository", f = "SamsungHealthRepository.kt", i = {0}, l = {204}, m = "aggregate", n = {"label"}, s = {"L$0"})
    /* renamed from: explorer.SamsungHealthRepository$aggregate$1, reason: invalid class name and case insensitive filesystem */
    static final class C00211 extends ContinuationImpl {
        Object L$0;
        int label;
        /* synthetic */ Object result;

        C00211(Continuation<? super C00211> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SamsungHealthRepository.this.aggregate(null, null, null, (Continuation) this);
        }
    }

    /* compiled from: SamsungHealthRepository.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.SamsungHealthRepository", f = "SamsungHealthRepository.kt", i = {0, 0, 1}, l = {287, 287}, m = "energy", n = {"phase", "start", "phase"}, s = {"L$0", "L$1", "L$0"})
    /* renamed from: explorer.SamsungHealthRepository$energy$1, reason: invalid class name and case insensitive filesystem */
    static final class C00221 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00221(Continuation<? super C00221> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SamsungHealthRepository.this.energy((Continuation) this);
        }
    }

    /* compiled from: SamsungHealthRepository.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.SamsungHealthRepository", f = "SamsungHealthRepository.kt", i = {0, 0, 0, 0}, l = {507}, m = "exercise", n = {"emit", "found", "vo", "outdoor"}, s = {"L$0", "L$1", "L$2", "Z$0"})
    /* renamed from: explorer.SamsungHealthRepository$exercise$1, reason: invalid class name and case insensitive filesystem */
    static final class C00231 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        boolean Z$0;
        int label;
        /* synthetic */ Object result;

        C00231(Continuation<? super C00231> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SamsungHealthRepository.this.exercise(false, null, (Continuation) this);
        }
    }

    /* compiled from: SamsungHealthRepository.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.SamsungHealthRepository", f = "SamsungHealthRepository.kt", i = {0, 0, 0, 0, 0, 0, 0, 0}, l = {633}, m = "history", n = {"emit", "total", "records", "known", "meters", "oldest", "newest", "counts"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7"})
    /* renamed from: explorer.SamsungHealthRepository$history$1, reason: invalid class name and case insensitive filesystem */
    static final class C00241 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        int label;
        /* synthetic */ Object result;

        C00241(Continuation<? super C00241> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SamsungHealthRepository.this.history(null, (Continuation) this);
        }
    }

    /* compiled from: SamsungHealthRepository.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.SamsungHealthRepository", f = "SamsungHealthRepository.kt", i = {0, 0, 0, 0, 0, 0}, l = {158}, m = "pages", n = {"name", "from", "to", "consume", "token", "seen"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$5"})
    /* renamed from: explorer.SamsungHealthRepository$pages$1, reason: invalid class name and case insensitive filesystem */
    static final class C00251 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;
        /* synthetic */ Object result;

        C00251(Continuation<? super C00251> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SamsungHealthRepository.this.pages(null, null, null, null, (Continuation) this);
        }
    }

    /* compiled from: SamsungHealthRepository.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.SamsungHealthRepository", f = "SamsungHealthRepository.kt", i = {0, 0, 0}, l = {391}, m = "readings", n = {"from", "label", "data"}, s = {"L$0", "L$1", "L$2"})
    /* renamed from: explorer.SamsungHealthRepository$readings$1, reason: invalid class name and case insensitive filesystem */
    static final class C00261 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        int label;
        /* synthetic */ Object result;

        C00261(Continuation<? super C00261> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SamsungHealthRepository.this.readings(null, null, null, (Continuation) this);
        }
    }

    /* compiled from: SamsungHealthRepository.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.SamsungHealthRepository", f = "SamsungHealthRepository.kt", i = {2, 2, 2, 3, 3, 3, 3}, l = {435, 438, 447, 479}, m = "sleep", n = {"goals", "latest", "siblings", "goals", "siblings", "s", "destination\\2"}, s = {"L$0", "L$1", "L$2", "L$0", "L$1", "L$2", "L$3"})
    /* renamed from: explorer.SamsungHealthRepository$sleep$1, reason: invalid class name and case insensitive filesystem */
    static final class C00271 extends ContinuationImpl {
        int I$0;
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;
        /* synthetic */ Object result;

        C00271(Continuation<? super C00271> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SamsungHealthRepository.this.sleep((Continuation) this);
        }
    }

    /* compiled from: SamsungHealthRepository.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.SamsungHealthRepository", f = "SamsungHealthRepository.kt", i = {0, 0, 0}, l = {127}, m = "timed", n = {"name", "range", "start"}, s = {"L$0", "L$1", "J$0"})
    /* renamed from: explorer.SamsungHealthRepository$timed$1, reason: invalid class name and case insensitive filesystem */
    static final class C00281<T> extends ContinuationImpl {
        long J$0;
        Object L$0;
        Object L$1;
        int label;
        /* synthetic */ Object result;

        C00281(Continuation<? super C00281> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return SamsungHealthRepository.this.timed(null, null, null, (Continuation) this);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public SamsungHealthRepository(HealthDataStore store, Map<String, Boolean> map, Function1<? super Query, Unit> function1) {
        Intrinsics.checkNotNullParameter(store, "store");
        Intrinsics.checkNotNullParameter(map, "permissions");
        Intrinsics.checkNotNullParameter(function1, "trace");
        this.store = store;
        this.permissions = map;
        this.trace = function1;
        this.now = Instant.now();
        this.zone = ZoneId.systemDefault();
        this.today = this.now.atZone(this.zone).toLocalDate();
        Instant instant = this.now;
        Intrinsics.checkNotNullExpressionValue(instant, "now");
        ZoneId zoneId = this.zone;
        Intrinsics.checkNotNullExpressionValue(zoneId, "zone");
        this.morning = ModelKt.midnight(instant, zoneId);
        this.names = MapsKt.mapOf(new Pair[]{TuplesKt.to("Heart", "HR (bpm)"), TuplesKt.to("Oxygen", "SpO₂ (%)"), TuplesKt.to("Skin", "Skin (°C)"), TuplesKt.to("Weight", "Weight (kg)"), TuplesKt.to("Fat", "Body fat (%)")});
    }

    private final boolean has(String key) {
        return Intrinsics.areEqual(this.permissions.get(key), true);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0018  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final <T> java.lang.Object timed(java.lang.String r21, java.lang.String r22, kotlin.jvm.functions.Function1<? super kotlin.coroutines.Continuation<? super kotlin.Pair<? extends T, java.lang.Integer>>, ? extends java.lang.Object> r23, kotlin.coroutines.Continuation<? super T> r24) throws java.lang.Exception {
        /*
            r20 = this;
            r1 = r24
            boolean r0 = r1 instanceof explorer.SamsungHealthRepository.C00281
            if (r0 == 0) goto L18
            r0 = r1
            explorer.SamsungHealthRepository$timed$1 r0 = (explorer.SamsungHealthRepository.C00281) r0
            int r2 = r0.label
            r3 = -2147483648(0xffffffff80000000, float:-0.0)
            r2 = r2 & r3
            if (r2 == 0) goto L18
            int r2 = r0.label
            int r2 = r2 - r3
            r0.label = r2
            r2 = r20
            goto L1f
        L18:
            explorer.SamsungHealthRepository$timed$1 r0 = new explorer.SamsungHealthRepository$timed$1
            r2 = r20
            r0.<init>(r1)
        L1f:
            r3 = r0
            java.lang.Object r4 = r3.result
            java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r5 = r3.label
            switch(r5) {
                case 0: goto L52;
                case 1: goto L33;
                default: goto L2b;
            }
        L2b:
            java.lang.IllegalStateException r0 = new java.lang.IllegalStateException
            java.lang.String r2 = "call to 'resume' before 'invoke' with coroutine"
            r0.<init>(r2)
            throw r0
        L33:
            r2 = r20
            long r5 = r3.J$0
            java.lang.Object r0 = r3.L$1
            r7 = r0
            java.lang.String r7 = (java.lang.String) r7
            java.lang.Object r0 = r3.L$0
            r8 = r0
            java.lang.String r8 = (java.lang.String) r8
            kotlin.ResultKt.throwOnFailure(r4)     // Catch: java.lang.Exception -> L4a
            r14 = r5
            r6 = r4
            r11 = r2
            r13 = r7
            r12 = r8
            goto L7e
        L4a:
            r0 = move-exception
            r18 = r5
            r6 = r8
            r8 = r18
            r5 = r2
            goto La2
        L52:
            kotlin.ResultKt.throwOnFailure(r4)
            r2 = r20
            r7 = r22
            r8 = r21
            r5 = r23
            r6 = 0
            kotlin.coroutines.CoroutineContext r9 = r3.getContext()
            kotlinx.coroutines.JobKt.ensureActive(r9)
            long r9 = java.lang.System.nanoTime()
            r3.L$0 = r8     // Catch: java.lang.Exception -> L9e
            r3.L$1 = r7     // Catch: java.lang.Exception -> L9e
            r3.J$0 = r9     // Catch: java.lang.Exception -> L9e
            r6 = 1
            r3.label = r6     // Catch: java.lang.Exception -> L9e
            java.lang.Object r6 = r5.invoke(r3)     // Catch: java.lang.Exception -> L9e
            if (r6 != r0) goto L7a
            return r0
        L7a:
            r14 = r9
            r11 = r2
            r13 = r7
            r12 = r8
        L7e:
            kotlin.Pair r6 = (kotlin.Pair) r6     // Catch: java.lang.Exception -> L98
            java.lang.Object r0 = r6.component1()     // Catch: java.lang.Exception -> L98
            java.lang.Object r2 = r6.component2()     // Catch: java.lang.Exception -> L98
            java.lang.Number r2 = (java.lang.Number) r2     // Catch: java.lang.Exception -> L98
            int r2 = r2.intValue()     // Catch: java.lang.Exception -> L98
            java.lang.Integer r16 = kotlin.coroutines.jvm.internal.Boxing.boxInt(r2)     // Catch: java.lang.Exception -> L98
            r17 = 0
            timed$record(r11, r12, r13, r14, r16, r17)     // Catch: java.lang.Exception -> L98
            return r0
        L98:
            r0 = move-exception
            r5 = r11
            r6 = r12
            r7 = r13
            r8 = r14
            goto La2
        L9e:
            r0 = move-exception
            r5 = r2
            r6 = r8
            r8 = r9
        La2:
            r10 = 0
            java.lang.String r11 = explorer.SamsungHealthManagerKt.failure(r0)
            timed$record(r5, r6, r7, r8, r10, r11)
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthRepository.timed(java.lang.String, java.lang.String, kotlin.jvm.functions.Function1, kotlin.coroutines.Continuation):java.lang.Object");
    }

    private static final void timed$record(SamsungHealthRepository this$0, String $name, String $range, long start, Integer count, String error) {
        this$0.trace.invoke(new Query($name, $range, (System.nanoTime() - start) / 1000000, count, error));
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    /* JADX WARN: Path cross not found for [B:53:0x0152, B:47:0x0140], limit reached: 64 */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0084  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x0094  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00a4  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00b4  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x00c4  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00d4  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00e7  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x00ea  */
    /* JADX WARN: Removed duplicated region for block: B:41:0x011e A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:42:0x011f  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0139  */
    /* JADX WARN: Removed duplicated region for block: B:64:0x016d  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0018  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:42:0x011f -> B:43:0x0126). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object pages(java.lang.String r19, java.time.Instant r20, java.time.Instant r21, kotlin.jvm.functions.Function1<? super java.util.List<com.samsung.android.sdk.health.data.data.HealthDataPoint>, java.lang.Boolean> r22, kotlin.coroutines.Continuation<? super kotlin.Unit> r23) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 420
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthRepository.pages(java.lang.String, java.time.Instant, java.time.Instant, kotlin.jvm.functions.Function1, kotlin.coroutines.Continuation):java.lang.Object");
    }

    static /* synthetic */ Object pages$default(SamsungHealthRepository samsungHealthRepository, String str, Instant instant, Instant instant2, Function1 function1, Continuation continuation, int i, Object obj) {
        Instant instant3;
        Instant instant4;
        if ((i & 2) == 0) {
            instant3 = instant;
        } else {
            instant3 = null;
        }
        if ((i & 4) == 0) {
            instant4 = instant2;
        } else {
            instant4 = samsungHealthRepository.now;
        }
        return samsungHealthRepository.pages(str, instant3, instant4, function1, continuation);
    }

    public final Object calendarMonth(YearMonth month, Function2<? super SessionRef, ? super CalendarRead, Unit> function2, Continuation<? super Unit> continuation) throws Exception {
        if (!has("Exercise")) {
            throw new IllegalStateException("Check failed.");
        }
        ZoneId zoneId = this.zone;
        Intrinsics.checkNotNullExpressionValue(zoneId, "zone");
        Instant instant = this.now;
        Intrinsics.checkNotNullExpressionValue(instant, "now");
        CalendarWindow window = new CalendarWindow(month, zoneId, instant);
        if (window.getStart().compareTo(window.getEnd()) >= 0) {
            return Unit.INSTANCE;
        }
        Instant start = window.getStart();
        Instant end = window.getEnd();
        Intrinsics.checkNotNullExpressionValue(end, "<get-end>(...)");
        Object objPages = pages("Exercise", start, end, new SamsungHealthRepository$$ExternalSyntheticLambda14(window, this, function2), continuation);
        return objPages == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPages : Unit.INSTANCE;
    }

    public final Object calendarSince(YearMonth month, Instant instant, Function2<? super SessionRef, ? super CalendarRead, Unit> function2, Continuation<? super Unit> continuation) throws Exception {
        if (!has("Exercise")) {
            throw new IllegalStateException("Check failed.");
        }
        ZoneId zoneId = this.zone;
        Intrinsics.checkNotNullExpressionValue(zoneId, "zone");
        Instant instant2 = this.now;
        Intrinsics.checkNotNullExpressionValue(instant2, "now");
        CalendarWindow window = new CalendarWindow(month, zoneId, instant2);
        if (window.getStart().compareTo(window.getEnd()) >= 0) {
            return Unit.INSTANCE;
        }
        Instant end = window.getEnd();
        Intrinsics.checkNotNullExpressionValue(end, "<get-end>(...)");
        Object objPages = pages("Exercise", instant, end, new SamsungHealthRepository$$ExternalSyntheticLambda14(window, this, function2), continuation);
        return objPages == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objPages : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean calendarMonth$lambda$1(CalendarWindow $window, SamsungHealthRepository this$0, Function2 $storeEntry, List page) throws Exception {
        CalendarRead data;
        Intrinsics.checkNotNullParameter(page, "page");
        Iterator it = page.iterator();
        while (it.hasNext()) {
            HealthDataPoint point = (HealthDataPoint) it.next();
            List<ExerciseSession> listEmptyList = (List) point.getValue(DataType.ExerciseType.SESSIONS);
            if (listEmptyList == null) {
                listEmptyList = CollectionsKt.emptyList();
            }
            for (ExerciseSession session : listEmptyList) {
                SessionRef ref = new SessionRef(session.getStartTime(), session.getExerciseType().name(), point.getUid());
                Boolean autoDetected = session.getAutoDetected();
                String customTitle = session.getCustomTitle();
                if (customTitle == null) {
                    customTitle = (String) point.getValue(DataType.ExerciseType.CUSTOM_TITLE);
                }
                if ($window.includes(ref, autoDetected, customTitle)) {
                    if (!this$0.has("Location")) {
                        data = new CalendarRead(SamsungHealthRepositoryKt.runDto(session, point, false), null, "Location access unavailable", 2, null);
                    } else {
                        try {
                            data = new CalendarRead(SamsungHealthRepositoryKt.runDto(session, point, true), null, null, 6, null);
                        } catch (Exception e) {
                            data = new CalendarRead(SamsungHealthRepositoryKt.runDto(session, point, false), null, "Route unavailable. " + SamsungHealthManagerKt.failure(e), 2, null);
                        }
                    }
                    $storeEntry.invoke(ref, data);
                }
            }
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0014  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object aggregate(java.lang.String r9, java.lang.String r10, kotlin.jvm.functions.Function0<? extends com.samsung.android.sdk.health.data.request.AggregateRequest<?>> r11, kotlin.coroutines.Continuation<? super explorer.Metric> r12) {
        /*
            r8 = this;
            boolean r0 = r12 instanceof explorer.SamsungHealthRepository.C00211
            if (r0 == 0) goto L14
            r0 = r12
            explorer.SamsungHealthRepository$aggregate$1 r0 = (explorer.SamsungHealthRepository.C00211) r0
            int r1 = r0.label
            r2 = -2147483648(0xffffffff80000000, float:-0.0)
            r1 = r1 & r2
            if (r1 == 0) goto L14
            int r1 = r0.label
            int r1 = r1 - r2
            r0.label = r1
            goto L19
        L14:
            explorer.SamsungHealthRepository$aggregate$1 r0 = new explorer.SamsungHealthRepository$aggregate$1
            r0.<init>(r12)
        L19:
            java.lang.Object r1 = r0.result
            java.lang.Object r2 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
            int r3 = r0.label
            switch(r3) {
                case 0: goto L35;
                case 1: goto L2c;
                default: goto L24;
            }
        L24:
            java.lang.IllegalStateException r9 = new java.lang.IllegalStateException
            java.lang.String r10 = "call to 'resume' before 'invoke' with coroutine"
            r9.<init>(r10)
            throw r9
        L2c:
            java.lang.Object r9 = r0.L$0
            java.lang.String r9 = (java.lang.String) r9
            kotlin.ResultKt.throwOnFailure(r1)     // Catch: java.lang.Exception -> L8b
            r10 = r1
            goto L85
        L35:
            kotlin.ResultKt.throwOnFailure(r1)
            r3 = r8
            boolean r4 = r3.has(r10)
            if (r4 != 0) goto L44
            explorer.Metric r2 = explorer.SamsungHealthRepositoryKt.missing(r9)
            return r2
        L44:
            java.lang.String r4 = "goal"
            r5 = 0
            r6 = 2
            r7 = 0
            boolean r4 = kotlin.text.StringsKt.endsWith$default(r10, r4, r5, r6, r7)     // Catch: java.lang.Exception -> L8b
            if (r4 == 0) goto L57
            java.time.LocalDate r10 = r3.today     // Catch: java.lang.Exception -> L8b
            java.lang.String r10 = java.lang.String.valueOf(r10)     // Catch: java.lang.Exception -> L8b
            goto L72
        L57:
            java.time.Instant r10 = r3.morning     // Catch: java.lang.Exception -> L8b
            java.time.Instant r4 = r3.now     // Catch: java.lang.Exception -> L8b
            java.lang.StringBuilder r5 = new java.lang.StringBuilder     // Catch: java.lang.Exception -> L8b
            r5.<init>()     // Catch: java.lang.Exception -> L8b
            java.lang.StringBuilder r10 = r5.append(r10)     // Catch: java.lang.Exception -> L8b
            java.lang.String r5 = " → "
            java.lang.StringBuilder r10 = r10.append(r5)     // Catch: java.lang.Exception -> L8b
            java.lang.StringBuilder r10 = r10.append(r4)     // Catch: java.lang.Exception -> L8b
            java.lang.String r10 = r10.toString()     // Catch: java.lang.Exception -> L8b
        L72:
            explorer.SamsungHealthRepository$aggregate$value$1 r4 = new explorer.SamsungHealthRepository$aggregate$value$1     // Catch: java.lang.Exception -> L8b
            r4.<init>(r3, r11, r7)     // Catch: java.lang.Exception -> L8b
            kotlin.jvm.functions.Function1 r4 = (kotlin.jvm.functions.Function1) r4     // Catch: java.lang.Exception -> L8b
            r0.L$0 = r9     // Catch: java.lang.Exception -> L8b
            r5 = 1
            r0.label = r5     // Catch: java.lang.Exception -> L8b
            java.lang.Object r10 = r3.timed(r9, r10, r4, r0)     // Catch: java.lang.Exception -> L8b
            if (r10 != r2) goto L85
            return r2
        L85:
            explorer.Metric r11 = explorer.ModelKt.direct(r9, r10)     // Catch: java.lang.Exception -> L8b
            goto L90
        L8b:
            r10 = move-exception
            explorer.Metric r11 = explorer.SamsungHealthRepositoryKt.errorRow(r9, r10)
        L90:
            return r11
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthRepository.aggregate(java.lang.String, java.lang.String, kotlin.jvm.functions.Function0, kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX WARN: Type inference failed for: r2v2, types: [java.time.LocalDateTime] */
    private final LocalTimeFilter daily() {
        return LocalTimeFilter.Companion.of(this.today.atStartOfDay(), (LocalDateTime) this.now.atZone(this.zone).toLocalDateTime());
    }

    private final LocalDateFilter date() {
        return LocalDateFilter.Companion.of(this.today, this.today.plusDays(1L), true, false);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:24:0x00d3 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:27:0x00e2  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x0130 A[ADDED_TO_REGION, REMOVE] */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0146  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x016d  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x018a A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:63:0x018b  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x01a5 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:67:0x01a6  */
    /* JADX WARN: Removed duplicated region for block: B:70:0x01c0 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:71:0x01c1  */
    /* JADX WARN: Removed duplicated region for block: B:74:0x01db A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:75:0x01dc  */
    /* JADX WARN: Removed duplicated region for block: B:78:0x01f6 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:79:0x01f7  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0018  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object activity(kotlin.coroutines.Continuation<? super java.util.List<explorer.Metric>> r21) {
        /*
            Method dump skipped, instructions count: 544
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthRepository.activity(kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AggregateRequest activity$lambda$2(SamsungHealthRepository this$0) {
        return DataType.StepsType.TOTAL.getRequestBuilder().setLocalTimeFilter(this$0.daily()).build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AggregateRequest activity$lambda$3(SamsungHealthRepository this$0) {
        return DataType.StepsGoalType.LAST.getRequestBuilder().setLocalDateFilter(this$0.date()).build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AggregateRequest activity$lambda$6(SamsungHealthRepository this$0) {
        return DataType.ActivitySummaryType.TOTAL_ACTIVE_CALORIES_BURNED.getRequestBuilder().setLocalTimeFilter(this$0.daily()).build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AggregateRequest activity$lambda$7(SamsungHealthRepository this$0) {
        return DataType.ActivitySummaryType.TOTAL_CALORIES_BURNED.getRequestBuilder().setLocalTimeFilter(this$0.daily()).build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AggregateRequest activity$lambda$8(SamsungHealthRepository this$0) {
        return DataType.ActivitySummaryType.TOTAL_ACTIVE_TIME.getRequestBuilder().setLocalTimeFilter(this$0.daily()).build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AggregateRequest activity$lambda$9(SamsungHealthRepository this$0) {
        return DataType.ActivitySummaryType.TOTAL_DISTANCE.getRequestBuilder().setLocalTimeFilter(this$0.daily()).build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AggregateRequest activity$lambda$10(SamsungHealthRepository this$0) {
        return DataType.FloorsClimbedType.TOTAL.getRequestBuilder().setLocalTimeFilter(this$0.daily()).build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00b9 A[Catch: Exception -> 0x01a3, TryCatch #2 {Exception -> 0x01a3, blocks: (B:35:0x00d4, B:30:0x00b5, B:32:0x00b9, B:27:0x0090), top: B:91:0x0090 }] */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00d9  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00dd  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x010d  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x0117  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x011c  */
    /* JADX WARN: Removed duplicated region for block: B:54:0x0126  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0131  */
    /* JADX WARN: Removed duplicated region for block: B:60:0x013d  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x0148  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x0154  */
    /* JADX WARN: Removed duplicated region for block: B:69:0x015f  */
    /* JADX WARN: Removed duplicated region for block: B:72:0x016c  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0018  */
    /* JADX WARN: Removed duplicated region for block: B:81:0x01a9  */
    /* JADX WARN: Removed duplicated region for block: B:86:0x023d  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object energy(kotlin.coroutines.Continuation<? super explorer.Panel> r25) throws java.lang.Exception {
        /*
            Method dump skipped, instructions count: 584
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthRepository.energy(kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Object energy$search(SamsungHealthRepository this$0, Ref.ObjectRef<String> objectRef, LocalDate first, LocalDate exclusiveEnd, Continuation<? super HealthDataPoint> continuation) {
        return this$0.timed("Energy", first + " → " + exclusiveEnd + " (exclusive)", new SamsungHealthRepository$energy$e$search$2(objectRef, first, exclusiveEnd, this$0, null), continuation);
    }

    static /* synthetic */ List samples$one$default(HealthDataPoint healthDataPoint, Float f, Float f2, Float f3, int i, Object obj) {
        if ((i & 4) != 0) {
            f2 = null;
        }
        if ((i & 8) != 0) {
            f3 = null;
        }
        return samples$one(healthDataPoint, f, f2, f3);
    }

    private static final List<Reading> samples$one(HealthDataPoint $this_samples, Float v, Float lo, Float hi) {
        return CollectionsKt.listOf(new Reading($this_samples.getStartTime(), v != null ? Double.valueOf(v.floatValue()) : null, lo != null ? Double.valueOf(lo.floatValue()) : null, hi != null ? Double.valueOf(hi.floatValue()) : null, $this_samples.getEndTime()));
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    private final List<Reading> samples(HealthDataPoint $this$samples, String key) {
        Iterable iterable;
        switch (key.hashCode()) {
            case -1918734912:
                if (key.equals("Oxygen")) {
                    Iterable iterable2 = (List) $this$samples.getValue(DataType.BloodOxygenType.SERIES_DATA);
                    if (iterable2 != null) {
                        iterable = ((Collection) iterable2).isEmpty() ? null : iterable2;
                        if (iterable != null) {
                            Iterable iterable3 = iterable;
                            Collection arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterable3, 10));
                            Iterable<OxygenSaturation> iterable4 = iterable3;
                            for (OxygenSaturation oxygenSaturation : iterable4) {
                                arrayList.add(new Reading(oxygenSaturation.getStartTime(), Double.valueOf(oxygenSaturation.getOxygenSaturation()), Double.valueOf(oxygenSaturation.getMin()), Double.valueOf(oxygenSaturation.getMax()), oxygenSaturation.getEndTime()));
                                iterable3 = iterable3;
                                iterable4 = iterable4;
                            }
                            return (List) arrayList;
                        }
                    }
                    return samples$one($this$samples, (Float) $this$samples.getValue(DataType.BloodOxygenType.OXYGEN_SATURATION), (Float) $this$samples.getValue(DataType.BloodOxygenType.MIN_OXYGEN_SATURATION), (Float) $this$samples.getValue(DataType.BloodOxygenType.MAX_OXYGEN_SATURATION));
                }
                break;
            case -1707725160:
                if (key.equals("Weight")) {
                    return samples$one$default($this$samples, (Float) $this$samples.getValue(DataType.BodyCompositionType.WEIGHT), null, null, 12, null);
                }
                break;
            case 2578845:
                if (key.equals("Skin")) {
                    Iterable iterable5 = (List) $this$samples.getValue(DataType.SkinTemperatureType.SERIES_DATA);
                    if (iterable5 != null) {
                        iterable = ((Collection) iterable5).isEmpty() ? null : iterable5;
                        if (iterable != null) {
                            Iterable iterable6 = iterable;
                            Collection arrayList2 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterable6, 10));
                            Iterable<SkinTemperature> iterable7 = iterable6;
                            for (SkinTemperature skinTemperature : iterable7) {
                                arrayList2.add(new Reading(skinTemperature.getStartTime(), Double.valueOf(skinTemperature.getSkinTemperature()), Double.valueOf(skinTemperature.getMin()), Double.valueOf(skinTemperature.getMax()), skinTemperature.getEndTime()));
                                iterable6 = iterable6;
                                iterable7 = iterable7;
                            }
                            return (List) arrayList2;
                        }
                    }
                    return samples$one($this$samples, (Float) $this$samples.getValue(DataType.SkinTemperatureType.SKIN_TEMPERATURE), (Float) $this$samples.getValue(DataType.SkinTemperatureType.MIN_SKIN_TEMPERATURE), (Float) $this$samples.getValue(DataType.SkinTemperatureType.MAX_SKIN_TEMPERATURE));
                }
                break;
            case 69599270:
                if (key.equals("Heart")) {
                    Iterable iterable8 = (List) $this$samples.getValue(DataType.HeartRateType.SERIES_DATA);
                    if (iterable8 != null) {
                        iterable = ((Collection) iterable8).isEmpty() ? null : iterable8;
                        if (iterable != null) {
                            Iterable iterable9 = iterable;
                            Collection arrayList3 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterable9, 10));
                            Iterable<HeartRate> iterable10 = iterable9;
                            for (HeartRate heartRate : iterable10) {
                                arrayList3.add(new Reading(heartRate.getStartTime(), Double.valueOf(heartRate.getHeartRate()), Double.valueOf(heartRate.getMin()), Double.valueOf(heartRate.getMax()), heartRate.getEndTime()));
                                iterable9 = iterable9;
                                iterable10 = iterable10;
                            }
                            return (List) arrayList3;
                        }
                    }
                    return samples$one($this$samples, (Float) $this$samples.getValue(DataType.HeartRateType.HEART_RATE), (Float) $this$samples.getValue(DataType.HeartRateType.MIN_HEART_RATE), (Float) $this$samples.getValue(DataType.HeartRateType.MAX_HEART_RATE));
                }
                break;
        }
        return samples$one$default($this$samples, (Float) $this$samples.getValue(DataType.BodyCompositionType.BODY_FAT), null, null, 12, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:137:0x0138 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:47:0x0122  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0018  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object readings(final java.lang.String r28, final java.time.Instant r29, final java.time.Instant r30, kotlin.coroutines.Continuation<? super explorer.Panel> r31) {
        /*
            Method dump skipped, instructions count: 972
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthRepository.readings(java.lang.String, java.time.Instant, java.time.Instant, kotlin.coroutines.Continuation):java.lang.Object");
    }

    static /* synthetic */ Object readings$default(SamsungHealthRepository samsungHealthRepository, String str, Instant instant, Instant instant2, Continuation continuation, int i, Object obj) {
        if ((i & 2) != 0) {
            instant = null;
        }
        if ((i & 4) != 0) {
            instant2 = samsungHealthRepository.now;
        }
        return samsungHealthRepository.readings(str, instant, instant2, continuation);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean readings$lambda$22(List $data, Instant $from, SamsungHealthRepository this$0, String $key, Instant $to, List page) {
        Iterable iterable;
        Intrinsics.checkNotNullParameter(page, "page");
        List list = $data;
        Collection arrayList = new ArrayList();
        Iterator it = page.iterator();
        while (it.hasNext()) {
            CollectionsKt.addAll(arrayList, this$0.samples((HealthDataPoint) it.next(), $key));
        }
        Collection arrayList2 = new ArrayList();
        for (Object obj : (List) arrayList) {
            if (ModelKt.inside((Reading) obj, $from, $to)) {
                arrayList2.add(obj);
            }
        }
        CollectionsKt.addAll(list, (List) arrayList2);
        if ($from != null) {
            return true;
        }
        List list2 = $data;
        if ((list2 instanceof Collection) && list2.isEmpty()) {
            iterable = 1;
        } else {
            Iterator it2 = list2.iterator();
            while (true) {
                if (it2.hasNext()) {
                    if ((((Reading) it2.next()).getValue() != null ? 1 : null) != null) {
                        iterable = null;
                        break;
                    }
                } else {
                    iterable = 1;
                    break;
                }
            }
        }
        return iterable != null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00d8 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00d9  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00eb  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x010e  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x014c  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x0172  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x01a5  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x01ee  */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0018  */
    /* JADX WARN: Type inference failed for: r28v0, types: [kotlin.coroutines.Continuation<? super explorer.Panel>] */
    /* JADX WARN: Type inference failed for: r6v21 */
    /* JADX WARN: Type inference failed for: r6v5 */
    /* JADX WARN: Type inference failed for: r6v8 */
    /* JADX WARN: Type inference failed for: r8v0 */
    /* JADX WARN: Type inference failed for: r8v1 */
    /* JADX WARN: Type inference failed for: r8v2 */
    /* JADX WARN: Type inference failed for: r9v11, types: [java.util.Collection] */
    /* JADX WARN: Type inference failed for: r9v8 */
    /* JADX WARN: Type inference failed for: r9v9 */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:42:0x01cd -> B:43:0x01dc). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object sleep(kotlin.coroutines.Continuation<? super explorer.Panel> r28) {
        /*
            Method dump skipped, instructions count: 844
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthRepository.sleep(kotlin.coroutines.Continuation):java.lang.Object");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AggregateRequest sleep$lambda$29(SamsungHealthRepository this$0) {
        return DataType.SleepGoalType.LAST_BED_TIME.getRequestBuilder().setLocalDateFilter(this$0.date()).build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final AggregateRequest sleep$lambda$30(SamsungHealthRepository this$0) {
        return DataType.SleepGoalType.LAST_WAKE_UP_TIME.getRequestBuilder().setLocalDateFilter(this$0.date()).build();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean sleep$lambda$40(Ref.ObjectRef $latest, SamsungHealthRepository this$0, Ref.ObjectRef $siblings, List page) {
        Object next;
        boolean z;
        Iterable iterable;
        int i;
        Iterable iterable2;
        int i2;
        Iterator it;
        ArrayList arrayList;
        Intrinsics.checkNotNullParameter(page, "page");
        List list = page;
        int i3 = 0;
        Collection arrayList2 = new ArrayList();
        Iterable iterable3 = list;
        int i4 = 0;
        Iterator it2 = iterable3.iterator();
        while (it2.hasNext()) {
            HealthDataPoint healthDataPoint = (HealthDataPoint) it2.next();
            Iterable iterableEmptyList = (List) healthDataPoint.getValue(DataType.SleepType.SESSIONS);
            if (iterableEmptyList == null) {
                iterableEmptyList = CollectionsKt.emptyList();
            }
            Collection arrayList3 = new ArrayList();
            for (Object obj : iterableEmptyList) {
                if (((SleepSession) obj).getEndTime().compareTo(this$0.now) <= 0) {
                    arrayList3.add(obj);
                }
            }
            Iterable<SleepSession> iterable4 = (List) arrayList3;
            Collection arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterable4, 10));
            for (SleepSession sleepSession : iterable4) {
                Instant startTime = sleepSession.getStartTime();
                Instant endTime = sleepSession.getEndTime();
                Duration duration = sleepSession.getDuration();
                Iterable stages = sleepSession.getStages();
                if (stages == null) {
                    iterable = list;
                    i = i3;
                    iterable2 = iterable3;
                    i2 = i4;
                    it = it2;
                    arrayList = null;
                } else {
                    iterable = list;
                    Iterable iterable5 = stages;
                    i = i3;
                    iterable2 = iterable3;
                    i2 = i4;
                    Collection arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterable5, 10));
                    Iterable<SleepSession.SleepStage> iterable6 = iterable5;
                    int i5 = 0;
                    for (SleepSession.SleepStage sleepStage : iterable6) {
                        arrayList5.add(new Stage(sleepStage.getStage().name(), sleepStage.getStartTime(), sleepStage.getEndTime()));
                        iterable5 = iterable5;
                        i5 = i5;
                        iterable6 = iterable6;
                        it2 = it2;
                    }
                    it = it2;
                    arrayList = (List) arrayList5;
                }
                arrayList4.add(new Sleep(startTime, endTime, duration, arrayList, (Integer) healthDataPoint.getValue(DataType.SleepType.SLEEP_SCORE), (Duration) healthDataPoint.getValue(DataType.SleepType.DURATION), SamsungHealthRepositoryKt.origin(healthDataPoint)));
                list = iterable;
                i3 = i;
                iterable3 = iterable2;
                i4 = i2;
                it2 = it;
            }
            CollectionsKt.addAll(arrayList2, (List) arrayList4);
        }
        Iterator it3 = ((List) arrayList2).iterator();
        if (it3.hasNext()) {
            next = it3.next();
            if (it3.hasNext()) {
                Comparable end = ((Sleep) next).getEnd();
                while (true) {
                    Object next2 = it3.next();
                    Instant end2 = ((Sleep) next2).getEnd();
                    if (end.compareTo(end2) < 0) {
                        next = next2;
                        end = end2;
                    }
                    if (!it3.hasNext()) {
                        break;
                    }
                    next = next;
                }
            }
        } else {
            next = null;
        }
        $latest.element = next;
        Sleep sleep = (Sleep) $latest.element;
        if (sleep != null) {
            int i6 = 0;
            int i7 = 0;
            for (Object obj2 : page) {
                if (Intrinsics.areEqual(((HealthDataPoint) obj2).getUid(), sleep.getOrigin().getUid())) {
                    HealthDataPoint healthDataPoint2 = (HealthDataPoint) obj2;
                    Iterable iterableEmptyList2 = (List) healthDataPoint2.getValue(DataType.SleepType.SESSIONS);
                    if (iterableEmptyList2 == null) {
                        iterableEmptyList2 = CollectionsKt.emptyList();
                    }
                    List listSortedWith = CollectionsKt.sortedWith(iterableEmptyList2, new Comparator() { // from class: explorer.SamsungHealthRepository$sleep$lambda$40$lambda$39$$inlined$sortedBy$1
                        @Override // java.util.Comparator
                        public final int compare(T t, T t2) {
                            return ComparisonsKt.compareValues(((SleepSession) t).getStartTime(), ((SleepSession) t2).getStartTime());
                        }
                    });
                    List listListOf = CollectionsKt.listOf(ModelKt.calc("Sessions in record", Integer.valueOf(listSortedWith.size())));
                    List list2 = listSortedWith;
                    int i8 = 0;
                    Collection arrayList6 = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
                    int i9 = 0;
                    for (Object obj3 : list2) {
                        int i10 = i9 + 1;
                        if (i9 < 0) {
                            CollectionsKt.throwIndexOverflow();
                        }
                        SleepSession sleepSession2 = (SleepSession) obj3;
                        Sleep sleep2 = sleep;
                        int i11 = i6;
                        List list3 = listSortedWith;
                        String strLocal$default = ModelKt.local$default(sleepSession2.getStartTime(), null, 1, null);
                        Intrinsics.checkNotNullExpressionValue(strLocal$default, "local$default(...)");
                        String strTake = StringsKt.take(strLocal$default, 19);
                        String strLocal$default2 = ModelKt.local$default(sleepSession2.getEndTime(), null, 1, null);
                        Intrinsics.checkNotNullExpressionValue(strLocal$default2, "local$default(...)");
                        arrayList6.add(ModelKt.direct("Session " + (i9 + 1) + " · local time", strTake + " → " + StringsKt.take(strLocal$default2, 19)));
                        i9 = i10;
                        sleep = sleep2;
                        i6 = i11;
                        healthDataPoint2 = healthDataPoint2;
                        listSortedWith = list3;
                        i8 = i8;
                        list2 = list2;
                    }
                    $siblings.element = CollectionsKt.plus(listListOf, (List) arrayList6);
                    z = true;
                } else {
                    i7 = i7;
                    sleep = sleep;
                }
            }
            throw new NoSuchElementException("Collection contains no element matching the predicate.");
        }
        z = true;
        if ($latest.element == null) {
            return z;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00bc  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x00bf  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x00f0  */
    /* JADX WARN: Removed duplicated region for block: B:54:0x0100  */
    /* JADX WARN: Removed duplicated region for block: B:66:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:7:0x0018  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object exercise(boolean r21, final kotlin.jvm.functions.Function2<? super java.lang.String, ? super explorer.Panel, kotlin.Unit> r22, kotlin.coroutines.Continuation<? super java.util.List<explorer.Metric>> r23) {
        /*
            Method dump skipped, instructions count: 276
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthRepository.exercise(boolean, kotlin.jvm.functions.Function2, kotlin.coroutines.Continuation):java.lang.Object");
    }

    private static final void exercise$unavailable(Ref.BooleanRef found, Function2<? super String, ? super Panel, Unit> function2, Metric row) {
        if (found.element) {
            return;
        }
        Iterator it = CollectionsKt.listOf(new String[]{"Run", "Exercise log", "GPS", "Graphs"}).iterator();
        while (it.hasNext()) {
            function2.invoke((String) it.next(), new Panel(CollectionsKt.listOf(row), null, null, null, null, null, false, null, 254, null));
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:101:0x00a7 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:98:0x00f2 A[SYNTHETIC] */
    /* JADX WARN: Type inference failed for: r7v5, types: [java.util.List] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final boolean exercise$lambda$58(kotlin.jvm.internal.Ref.ObjectRef r42, kotlin.jvm.internal.Ref.BooleanRef r43, boolean r44, explorer.SamsungHealthRepository r45, kotlin.jvm.functions.Function2 r46, java.util.List r47) {
        /*
            Method dump skipped, instructions count: 763
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthRepository.exercise$lambda$58(kotlin.jvm.internal.Ref$ObjectRef, kotlin.jvm.internal.Ref$BooleanRef, boolean, explorer.SamsungHealthRepository, kotlin.jvm.functions.Function2, java.util.List):boolean");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String exercise$lambda$58$lambda$53(Pair it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return ((ExerciseSession) it.getSecond()).getExerciseType().name();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Instant exercise$lambda$58$lambda$54(Pair it) {
        Intrinsics.checkNotNullParameter(it, "it");
        return ((ExerciseSession) it.getSecond()).getStartTime();
    }

    /* compiled from: SamsungHealthRepository.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.SamsungHealthRepository$refresh$2", f = "SamsungHealthRepository.kt", i = {0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 2, 2, 2, 3, 3, 4}, l = {587, 588, 599, 600, 609}, m = "invokeSuspend", n = {"$this$coroutineScope", "run", "night", "score", "todayTotals", "result\\4", "$this$coroutineScope", "run", "night", "score", "todayTotals", "latest", "run", "score", "latest", "run", "latest", "body"}, s = {"L$0", "L$1", "L$2", "L$3", "L$4", "L$6", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$0", "L$1", "L$0"})
    /* renamed from: explorer.SamsungHealthRepository$refresh$2, reason: invalid class name */
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ Function2<String, Panel, Unit> $emit;
        final /* synthetic */ boolean $outdoor;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        Object L$6;
        Object L$7;
        Object L$8;
        Object L$9;
        int label;
        final /* synthetic */ SamsungHealthRepository this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        /* JADX WARN: Multi-variable type inference failed */
        AnonymousClass2(Function2<? super String, ? super Panel, Unit> function2, SamsungHealthRepository samsungHealthRepository, boolean z, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$emit = function2;
            this.this$0 = samsungHealthRepository;
            this.$outdoor = z;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> anonymousClass2 = new AnonymousClass2(this.$emit, this.this$0, this.$outdoor, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Removed duplicated region for block: B:18:0x01b1  */
        /* JADX WARN: Removed duplicated region for block: B:23:0x0207  */
        /* JADX WARN: Removed duplicated region for block: B:30:0x0282 A[LOOP:5: B:28:0x027c->B:30:0x0282, LOOP_END] */
        /* JADX WARN: Removed duplicated region for block: B:34:0x02b9 A[LOOP:6: B:32:0x02b3->B:34:0x02b9, LOOP_END] */
        /* JADX WARN: Removed duplicated region for block: B:38:0x0301 A[LOOP:7: B:36:0x02fb->B:38:0x0301, LOOP_END] */
        /* JADX WARN: Removed duplicated region for block: B:42:0x0344 A[LOOP:8: B:40:0x033e->B:42:0x0344, LOOP_END] */
        /* JADX WARN: Removed duplicated region for block: B:45:0x03cd A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:46:0x03ce  */
        /* JADX WARN: Removed duplicated region for block: B:49:0x03e5 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:50:0x03e6  */
        /* JADX WARN: Removed duplicated region for block: B:54:0x0414  */
        /* JADX WARN: Removed duplicated region for block: B:63:0x0456 A[LOOP:1: B:61:0x0450->B:63:0x0456, LOOP_END] */
        /* JADX WARN: Removed duplicated region for block: B:67:0x048b  */
        /* JADX WARN: Removed duplicated region for block: B:79:0x04d8 A[LOOP:3: B:77:0x04d2->B:79:0x04d8, LOOP_END] */
        /* JADX WARN: Removed duplicated region for block: B:83:0x051a A[LOOP:4: B:81:0x0514->B:83:0x051a, LOOP_END] */
        /* JADX WARN: Removed duplicated region for block: B:86:0x0578 A[RETURN] */
        /* JADX WARN: Removed duplicated region for block: B:87:0x0579  */
        /* JADX WARN: Type inference failed for: r2v52, types: [java.util.Collection] */
        /* JADX WARN: Type inference failed for: r5v52, types: [java.util.Map] */
        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:21:0x01ea -> B:22:0x01f8). Please report as a decompilation issue!!! */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r36) {
            /*
                Method dump skipped, instructions count: 1446
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthRepository.AnonymousClass2.invokeSuspend(java.lang.Object):java.lang.Object");
        }

        /* JADX INFO: Access modifiers changed from: private */
        /* JADX WARN: Removed duplicated region for block: B:7:0x0016  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public static final java.lang.Object invokeSuspend$safe(kotlin.jvm.functions.Function2<? super java.lang.String, ? super explorer.Panel, kotlin.Unit> r17, java.lang.String r18, kotlin.jvm.functions.Function1<? super kotlin.coroutines.Continuation<? super explorer.Panel>, ? extends java.lang.Object> r19, kotlin.coroutines.Continuation<? super explorer.Panel> r20) {
            /*
                r1 = r20
                boolean r0 = r1 instanceof explorer.SamsungHealthRepository$refresh$2$safe$1
                if (r0 == 0) goto L16
                r0 = r1
                explorer.SamsungHealthRepository$refresh$2$safe$1 r0 = (explorer.SamsungHealthRepository$refresh$2$safe$1) r0
                int r2 = r0.label
                r3 = -2147483648(0xffffffff80000000, float:-0.0)
                r2 = r2 & r3
                if (r2 == 0) goto L16
                int r2 = r0.label
                int r2 = r2 - r3
                r0.label = r2
                goto L1b
            L16:
                explorer.SamsungHealthRepository$refresh$2$safe$1 r0 = new explorer.SamsungHealthRepository$refresh$2$safe$1
                r0.<init>(r1)
            L1b:
                r2 = r0
                java.lang.Object r3 = r2.result
                java.lang.Object r0 = kotlin.coroutines.intrinsics.IntrinsicsKt.getCOROUTINE_SUSPENDED()
                int r4 = r2.label
                switch(r4) {
                    case 0: goto L40;
                    case 1: goto L2f;
                    default: goto L27;
                }
            L27:
                java.lang.IllegalStateException r0 = new java.lang.IllegalStateException
                java.lang.String r2 = "call to 'resume' before 'invoke' with coroutine"
                r0.<init>(r2)
                throw r0
            L2f:
                java.lang.Object r0 = r2.L$1
                r4 = r0
                java.lang.String r4 = (java.lang.String) r4
                java.lang.Object r0 = r2.L$0
                r5 = r0
                kotlin.jvm.functions.Function2 r5 = (kotlin.jvm.functions.Function2) r5
                kotlin.ResultKt.throwOnFailure(r3)     // Catch: java.lang.Exception -> L3e
                r7 = r3
                goto L59
            L3e:
                r0 = move-exception
                goto L5e
            L40:
                kotlin.ResultKt.throwOnFailure(r3)
                r5 = r17
                r4 = r19
                r6 = r18
                r2.L$0 = r5     // Catch: java.lang.Exception -> L5c
                r2.L$1 = r6     // Catch: java.lang.Exception -> L5c
                r7 = 1
                r2.label = r7     // Catch: java.lang.Exception -> L5c
                java.lang.Object r7 = r4.invoke(r2)     // Catch: java.lang.Exception -> L5c
                if (r7 != r0) goto L58
                return r0
            L58:
                r4 = r6
            L59:
                explorer.Panel r7 = (explorer.Panel) r7     // Catch: java.lang.Exception -> L3e
                goto L77
            L5c:
                r0 = move-exception
                r4 = r6
            L5e:
                explorer.Panel r6 = new explorer.Panel
                explorer.Metric r7 = explorer.SamsungHealthRepositoryKt.errorRow(r4, r0)
                java.util.List r7 = kotlin.collections.CollectionsKt.listOf(r7)
                r15 = 254(0xfe, float:3.56E-43)
                r16 = 0
                r8 = 0
                r9 = 0
                r10 = 0
                r11 = 0
                r12 = 0
                r13 = 0
                r14 = 0
                r6.<init>(r7, r8, r9, r10, r11, r12, r13, r14, r15, r16)
                r7 = r6
            L77:
                r5.invoke(r4, r7)
                return r7
            */
            throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthRepository.AnonymousClass2.invokeSuspend$safe(kotlin.jvm.functions.Function2, java.lang.String, kotlin.jvm.functions.Function1, kotlin.coroutines.Continuation):java.lang.Object");
        }

        /* compiled from: SamsungHealthRepository.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "explorer.SamsungHealthRepository$refresh$2$2", f = "SamsungHealthRepository.kt", i = {}, l = {595}, m = "invokeSuspend", n = {}, s = {})
        /* renamed from: explorer.SamsungHealthRepository$refresh$2$2, reason: invalid class name and collision with other inner class name */
        static final class C00032 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ Function2<String, Panel, Unit> $emit;
            final /* synthetic */ Deferred<Panel> $night;
            final /* synthetic */ Map<String, List<Reading>> $recoveryData;
            final /* synthetic */ List<Metric> $recoveryRows;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            C00032(Deferred<Panel> deferred, Function2<? super String, ? super Panel, Unit> function2, List<Metric> list, Map<String, ? extends List<Reading>> map, Continuation<? super C00032> continuation) {
                super(2, continuation);
                this.$night = deferred;
                this.$emit = function2;
                this.$recoveryRows = list;
                this.$recoveryData = map;
            }

            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new C00032(this.$night, this.$emit, this.$recoveryRows, this.$recoveryData, continuation);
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
                        Object objAwait = this.$night.await((Continuation) this);
                        if (objAwait == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        $result = objAwait;
                        break;
                    case 1:
                        ResultKt.throwOnFailure($result);
                        break;
                    default:
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                Iterable rows = ((Panel) $result).getRows();
                Collection arrayList = new ArrayList();
                for (Object obj : rows) {
                    if (StringsKt.contains$default(((Metric) obj).getLabel(), "Correlated · SpO₂", false, 2, (Object) null)) {
                        arrayList.add(obj);
                    }
                }
                List overnight = (List) arrayList;
                this.$emit.invoke("Recovery", new Panel(CollectionsKt.plus(this.$recoveryRows, overnight), null, null, null, null, this.$recoveryData, false, null, 222, null));
                return Unit.INSTANCE;
            }
        }
    }

    @Override // explorer.HealthRepository
    public Object refresh(boolean outdoor, Function2<? super String, ? super Panel, Unit> function2, Continuation<? super Unit> continuation) {
        Object objCoroutineScope = CoroutineScopeKt.coroutineScope(new AnonymousClass2(function2, this, outdoor, null), continuation);
        return objCoroutineScope == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? objCoroutineScope : Unit.INSTANCE;
    }

    /* JADX WARN: Removed duplicated region for block: B:7:0x0018  */
    @Override // explorer.HealthRepository
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public java.lang.Object history(final kotlin.jvm.functions.Function1<? super explorer.Panel, kotlin.Unit> r30, kotlin.coroutines.Continuation<? super kotlin.Unit> r31) {
        /*
            Method dump skipped, instructions count: 492
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SamsungHealthRepository.history(kotlin.jvm.functions.Function1, kotlin.coroutines.Continuation):java.lang.Object");
    }

    private static final Panel history$report(Ref.IntRef records, Ref.IntRef total, Ref.ObjectRef<Instant> objectRef, Ref.ObjectRef<Instant> objectRef2, Ref.IntRef known, Ref.DoubleRef meters, Map<Integer, Integer> map) {
        Metric[] metricArr = new Metric[6];
        metricArr[0] = ModelKt.calc("Records checked", Integer.valueOf(records.element));
        metricArr[1] = ModelKt.calc("Accessible running sessions", Integer.valueOf(total.element));
        Instant instant = (Instant) objectRef.element;
        Double dKm = null;
        metricArr[2] = ModelKt.direct("Oldest returned", instant != null ? ModelKt.local$default(instant, null, 1, null) : null);
        Instant instant2 = (Instant) objectRef2.element;
        metricArr[3] = ModelKt.direct("Newest returned", instant2 != null ? ModelKt.local$default(instant2, null, 1, null) : null);
        if (known.element > 0) {
            dKm = ModelKt.km(Double.valueOf(meters.element));
        }
        metricArr[4] = ModelKt.calc("Known distance (km)", dKm);
        metricArr[5] = ModelKt.calc("Missing distance", Integer.valueOf(total.element - known.element));
        List listListOf = CollectionsKt.listOf(metricArr);
        Collection arrayList = new ArrayList(map.size());
        for (Map.Entry entry : map.entrySet()) {
            arrayList.add(ModelKt.calc("Past " + entry.getKey() + " days", entry.getValue()));
        }
        return new Panel(CollectionsKt.plus(listListOf, (List) arrayList), null, null, null, null, null, false, null, 254, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean history$lambda$65(Ref.IntRef $records, Function1 $emit, Ref.IntRef $total, Ref.ObjectRef $oldest, Ref.ObjectRef $newest, Map $counts, Ref.DoubleRef $meters, Ref.IntRef $known, SamsungHealthRepository this$0, List page) {
        Ref.IntRef intRef = $total;
        Ref.ObjectRef objectRef = $oldest;
        Ref.ObjectRef objectRef2 = $newest;
        Ref.IntRef intRef2 = $known;
        Intrinsics.checkNotNullParameter(page, "page");
        $records.element += page.size();
        List list = page;
        Iterator it = list.iterator();
        while (it.hasNext()) {
            Iterable iterableEmptyList = (List) ((HealthDataPoint) it.next()).getValue(DataType.ExerciseType.SESSIONS);
            if (iterableEmptyList == null) {
                iterableEmptyList = CollectionsKt.emptyList();
            }
            Collection arrayList = new ArrayList();
            for (Object obj : iterableEmptyList) {
                Iterable iterable = list;
                if (ModelKt.isRun(((ExerciseSession) obj).getExerciseType().name(), false)) {
                    arrayList.add(obj);
                }
                list = iterable;
            }
            Iterable iterable2 = list;
            Iterable<ExerciseSession> iterable3 = (List) arrayList;
            int i = 0;
            for (ExerciseSession exerciseSession : iterable3) {
                Iterable iterable4 = iterable3;
                intRef.element++;
                Instant startTime = exerciseSession.getStartTime();
                Instant instant = (Instant) objectRef.element;
                if (instant == null) {
                    instant = startTime;
                }
                int i2 = i;
                objectRef.element = ComparisonsKt.minOf(instant, startTime);
                Instant instant2 = (Instant) objectRef2.element;
                if (instant2 == null) {
                    instant2 = startTime;
                }
                objectRef2.element = ComparisonsKt.maxOf(instant2, startTime);
                if (exerciseSession.getDistance() != null) {
                    $meters.element += r1.floatValue();
                    intRef2.element++;
                }
                Iterable iterableKeySet = $counts.keySet();
                int i3 = 0;
                Iterator it2 = iterableKeySet.iterator();
                while (it2.hasNext()) {
                    Iterable iterable5 = iterableKeySet;
                    int iIntValue = ((Number) it2.next()).intValue();
                    int i4 = i3;
                    Iterator it3 = it2;
                    if (startTime.compareTo(this$0.now.minus((TemporalAmount) Duration.ofDays(iIntValue))) >= 0) {
                        $counts.put(Integer.valueOf(iIntValue), Integer.valueOf(((Number) MapsKt.getValue($counts, Integer.valueOf(iIntValue))).intValue() + 1));
                    }
                    iterableKeySet = iterable5;
                    i3 = i4;
                    it2 = it3;
                }
                intRef = $total;
                objectRef = $oldest;
                objectRef2 = $newest;
                intRef2 = $known;
                iterable3 = iterable4;
                i = i2;
            }
            intRef = $total;
            objectRef = $oldest;
            objectRef2 = $newest;
            intRef2 = $known;
            list = iterable2;
        }
        $emit.invoke(Panel.copy$default(history$report($records, $total, $oldest, $newest, $known, $meters, $counts), null, null, null, null, null, null, true, null, 191, null));
        return true;
    }
}
