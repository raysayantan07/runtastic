package explorer;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import com.google.gson.JsonDeserializationContext;
import com.google.gson.JsonDeserializer;
import com.google.gson.JsonElement;
import com.google.gson.JsonPrimitive;
import com.google.gson.JsonSerializationContext;
import com.google.gson.JsonSerializer;
import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStreamWriter;
import java.io.Reader;
import java.io.Writer;
import java.lang.reflect.Type;
import java.time.Duration;
import java.time.Instant;
import java.time.YearMonth;
import java.time.ZoneId;
import java.util.LinkedHashSet;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.ContinuationImpl;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.Charsets;

/* compiled from: WorkoutCache.kt */
@Metadata(d1 = {"\u0000N\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\u0018\u0000 \u001b2\u00020\u0001:\u0001\u001bB\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J\u0010\u0010\b\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\nH\u0002J\f\u0010\u000b\u001a\u00020\f*\u00020\rH\u0002J\u0010\u0010\u000e\u001a\u0004\u0018\u00010\f2\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012JT\u0010\u0013\u001a\u00020\f2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0014\u001a\u00020\u001524\u0010\u0016\u001a0\b\u0001\u0012\u0016\u0012\u0014\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00180\u0017\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00180\u0019\u0012\u0006\u0012\u0004\u0018\u00010\u00010\u0017H\u0086@¢\u0006\u0002\u0010\u001aR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u001c"}, d2 = {"Lexplorer/WorkoutCache;", "", "directory", "Ljava/io/File;", "zone", "Ljava/time/ZoneId;", "<init>", "(Ljava/io/File;Ljava/time/ZoneId;)V", "file", "month", "Ljava/time/YearMonth;", "index", "Lexplorer/MonthIndex;", "Ljava/util/zip/ZipFile;", "load", "detail", "Lexplorer/CalendarRead;", "ref", "Lexplorer/SessionRef;", "replace", "today", "Ljava/time/LocalDate;", "fetch", "Lkotlin/Function2;", "", "Lkotlin/coroutines/Continuation;", "(Ljava/time/YearMonth;Ljava/time/LocalDate;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "Companion", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final class WorkoutCache {
    private static final Gson json = new GsonBuilder().serializeNulls().serializeSpecialFloatingPointValues().registerTypeAdapter(Instant.class, new JsonSerializer() { // from class: explorer.WorkoutCache$$ExternalSyntheticLambda1
        public final JsonElement serialize(Object obj, Type type, JsonSerializationContext jsonSerializationContext) {
            return WorkoutCache.json$lambda$9((Instant) obj, type, jsonSerializationContext);
        }
    }).registerTypeAdapter(Instant.class, new JsonDeserializer() { // from class: explorer.WorkoutCache$$ExternalSyntheticLambda2
        public final Object deserialize(JsonElement jsonElement, Type type, JsonDeserializationContext jsonDeserializationContext) {
            return WorkoutCache.json$lambda$10(jsonElement, type, jsonDeserializationContext);
        }
    }).registerTypeAdapter(Duration.class, new JsonSerializer() { // from class: explorer.WorkoutCache$$ExternalSyntheticLambda3
        public final JsonElement serialize(Object obj, Type type, JsonSerializationContext jsonSerializationContext) {
            return WorkoutCache.json$lambda$11((Duration) obj, type, jsonSerializationContext);
        }
    }).registerTypeAdapter(Duration.class, new JsonDeserializer() { // from class: explorer.WorkoutCache$$ExternalSyntheticLambda4
        public final Object deserialize(JsonElement jsonElement, Type type, JsonDeserializationContext jsonDeserializationContext) {
            return WorkoutCache.json$lambda$12(jsonElement, type, jsonDeserializationContext);
        }
    }).create();
    private final File directory;
    private final ZoneId zone;

    /* compiled from: WorkoutCache.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.WorkoutCache", f = "WorkoutCache.kt", i = {0, 0, 0, 0, 0}, l = {58}, m = "replace", n = {"month", "today", "temp", "refs", "out"}, s = {"L$0", "L$1", "L$2", "L$3", "L$5"})
    /* renamed from: explorer.WorkoutCache$replace$1, reason: invalid class name */
    static final class AnonymousClass1 extends ContinuationImpl {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        Object L$5;
        int label;
        /* synthetic */ Object result;

        AnonymousClass1(Continuation<? super AnonymousClass1> continuation) {
            super(continuation);
        }

        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return WorkoutCache.this.replace(null, null, null, (Continuation) this);
        }
    }

    public WorkoutCache(File directory, ZoneId zone) {
        Intrinsics.checkNotNullParameter(directory, "directory");
        Intrinsics.checkNotNullParameter(zone, "zone");
        this.directory = directory;
        this.zone = zone;
    }

    private final File file(YearMonth month) {
        return new File(this.directory, month + ".zip");
    }

    /* JADX WARN: Removed duplicated region for block: B:27:0x0091  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    private final explorer.MonthIndex index(java.util.zip.ZipFile r17) throws java.io.IOException {
        /*
            r16 = this;
            r1 = r17
            java.lang.String r0 = "index"
            java.util.zip.ZipEntry r0 = r1.getEntry(r0)
            java.io.InputStream r0 = r1.getInputStream(r0)
            java.lang.String r2 = "getInputStream(...)"
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r0, r2)
            java.nio.charset.Charset r2 = kotlin.text.Charsets.UTF_8
            java.io.InputStreamReader r3 = new java.io.InputStreamReader
            r3.<init>(r0, r2)
            java.io.Reader r3 = (java.io.Reader) r3
            boolean r0 = r3 instanceof java.io.BufferedReader
            if (r0 == 0) goto L21
            java.io.BufferedReader r3 = (java.io.BufferedReader) r3
            goto L29
        L21:
            java.io.BufferedReader r0 = new java.io.BufferedReader
            r2 = 8192(0x2000, float:1.148E-41)
            r0.<init>(r3, r2)
            r3 = r0
        L29:
            java.io.Closeable r3 = (java.io.Closeable) r3
            r0 = r3
            java.io.BufferedReader r0 = (java.io.BufferedReader) r0     // Catch: java.lang.Throwable -> Lae
            r2 = 0
            com.google.gson.Gson r4 = explorer.WorkoutCache.json     // Catch: java.lang.Throwable -> Lae
            r5 = r0
            java.io.Reader r5 = (java.io.Reader) r5     // Catch: java.lang.Throwable -> Lae
            java.lang.Class<explorer.MonthIndex> r6 = explorer.MonthIndex.class
            java.lang.Object r4 = r4.fromJson(r5, r6)     // Catch: java.lang.Throwable -> Lae
            r5 = r4
            explorer.MonthIndex r5 = (explorer.MonthIndex) r5     // Catch: java.lang.Throwable -> Lae
            r6 = 0
            java.lang.String r7 = r5.getZone()     // Catch: java.lang.Throwable -> Lae
            r8 = r16
            java.time.ZoneId r9 = r8.zone     // Catch: java.lang.Throwable -> Lac
            java.lang.String r9 = r9.getId()     // Catch: java.lang.Throwable -> Lac
            boolean r7 = kotlin.jvm.internal.Intrinsics.areEqual(r7, r9)     // Catch: java.lang.Throwable -> Lac
            if (r7 == 0) goto L91
            boolean r7 = r5.getFilteredAuto()     // Catch: java.lang.Throwable -> Lac
            if (r7 != 0) goto L8f
            java.util.List r7 = r5.getSessions()     // Catch: java.lang.Throwable -> Lac
            java.lang.Iterable r7 = (java.lang.Iterable) r7     // Catch: java.lang.Throwable -> Lac
            r11 = 0
            boolean r12 = r7 instanceof java.util.Collection     // Catch: java.lang.Throwable -> Lac
            if (r12 == 0) goto L6c
            r12 = r7
            java.util.Collection r12 = (java.util.Collection) r12     // Catch: java.lang.Throwable -> Lac
            boolean r12 = r12.isEmpty()     // Catch: java.lang.Throwable -> Lac
            if (r12 == 0) goto L6c
            r10 = 1
            goto L8d
        L6c:
            java.util.Iterator r12 = r7.iterator()     // Catch: java.lang.Throwable -> Lac
        L70:
            boolean r13 = r12.hasNext()     // Catch: java.lang.Throwable -> Lac
            if (r13 == 0) goto L8c
            java.lang.Object r13 = r12.next()     // Catch: java.lang.Throwable -> Lac
            r14 = r13
            explorer.SessionRef r14 = (explorer.SessionRef) r14     // Catch: java.lang.Throwable -> Lac
            r15 = 0
            java.lang.String r9 = r14.getType()     // Catch: java.lang.Throwable -> Lac
            java.lang.String r10 = "OTHER"
            boolean r9 = kotlin.jvm.internal.Intrinsics.areEqual(r9, r10)     // Catch: java.lang.Throwable -> Lac
            if (r9 == 0) goto L70
            r10 = 0
            goto L8d
        L8c:
            r10 = 1
        L8d:
            if (r10 == 0) goto L91
        L8f:
            r9 = 1
            goto L92
        L91:
            r9 = 0
        L92:
            if (r9 == 0) goto La0
            explorer.MonthIndex r4 = (explorer.MonthIndex) r4     // Catch: java.lang.Throwable -> Lac
            r0 = 0
            kotlin.io.CloseableKt.closeFinally(r3, r0)
            java.lang.String r0 = "use(...)"
            kotlin.jvm.internal.Intrinsics.checkNotNullExpressionValue(r4, r0)
            return r4
        La0:
            java.lang.String r4 = "Failed requirement."
            java.lang.IllegalArgumentException r7 = new java.lang.IllegalArgumentException     // Catch: java.lang.Throwable -> Lac
            java.lang.String r4 = r4.toString()     // Catch: java.lang.Throwable -> Lac
            r7.<init>(r4)     // Catch: java.lang.Throwable -> Lac
            throw r7     // Catch: java.lang.Throwable -> Lac
        Lac:
            r0 = move-exception
            goto Lb1
        Lae:
            r0 = move-exception
            r8 = r16
        Lb1:
            r2 = r0
            throw r2     // Catch: java.lang.Throwable -> Lb3
        Lb3:
            r0 = move-exception
            kotlin.io.CloseableKt.closeFinally(r3, r2)
            throw r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.WorkoutCache.index(java.util.zip.ZipFile):explorer.MonthIndex");
    }

    public final MonthIndex load(YearMonth month) {
        Intrinsics.checkNotNullParameter(month, "month");
        try {
            ZipFile zipFile = new ZipFile(file(month));
            try {
                ZipFile it = zipFile;
                MonthIndex monthIndexIndex = index(it);
                CloseableKt.closeFinally(zipFile, (Throwable) null);
                return monthIndexIndex;
            } finally {
            }
        } catch (Exception e) {
            return null;
        }
    }

    public final CalendarRead detail(SessionRef ref) {
        Intrinsics.checkNotNullParameter(ref, "ref");
        YearMonth month = YearMonth.from(ref.getStart().atZone(this.zone));
        Intrinsics.checkNotNull(month);
        BufferedReader zipFile = new ZipFile(file(month));
        try {
            ZipFile zip = zipFile;
            int id = index(zip).getSessions().indexOf(ref);
            if (!(id >= 0)) {
                throw new IllegalArgumentException("Failed requirement.".toString());
            }
            InputStream inputStream = zip.getInputStream(zip.getEntry(String.valueOf(id)));
            Intrinsics.checkNotNullExpressionValue(inputStream, "getInputStream(...)");
            Reader inputStreamReader = new InputStreamReader(inputStream, Charsets.UTF_8);
            zipFile = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
            try {
                BufferedReader it = zipFile;
                CalendarRead calendarRead = (CalendarRead) json.fromJson(it, CalendarRead.class);
                CloseableKt.closeFinally(zipFile, (Throwable) null);
                CloseableKt.closeFinally(zipFile, (Throwable) null);
                Intrinsics.checkNotNullExpressionValue(calendarRead, "use(...)");
                return calendarRead;
            } finally {
            }
        } finally {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:7:0x0018  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object replace(java.time.YearMonth r20, java.time.LocalDate r21, kotlin.jvm.functions.Function2<? super kotlin.jvm.functions.Function2<? super explorer.SessionRef, ? super explorer.CalendarRead, kotlin.Unit>, ? super kotlin.coroutines.Continuation<? super kotlin.Unit>, ? extends java.lang.Object> r22, kotlin.coroutines.Continuation<? super explorer.MonthIndex> r23) throws java.io.IOException {
        /*
            Method dump skipped, instructions count: 292
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.WorkoutCache.replace(java.time.YearMonth, java.time.LocalDate, kotlin.jvm.functions.Function2, kotlin.coroutines.Continuation):java.lang.Object");
    }

    private static final void replace$lambda$8$write(ZipOutputStream $out, String key, Object value) throws IOException {
        $out.putNextEntry(new ZipEntry(key));
        Writer outputStreamWriter = new OutputStreamWriter($out, Charsets.UTF_8);
        BufferedWriter writer = outputStreamWriter instanceof BufferedWriter ? (BufferedWriter) outputStreamWriter : new BufferedWriter(outputStreamWriter, 8192);
        json.toJson(value, writer);
        writer.flush();
        $out.closeEntry();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit replace$lambda$8$lambda$6(LinkedHashSet $refs, ZipOutputStream $out, SessionRef ref, CalendarRead data) throws IOException {
        Intrinsics.checkNotNullParameter(ref, "ref");
        Intrinsics.checkNotNullParameter(data, "data");
        if ($refs.add(ref)) {
            replace$lambda$8$write($out, String.valueOf($refs.size() - 1), data);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final JsonElement json$lambda$9(Instant v, Type type, JsonSerializationContext jsonSerializationContext) {
        return new JsonPrimitive(v.toString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Instant json$lambda$10(JsonElement v, Type type, JsonDeserializationContext jsonDeserializationContext) {
        return Instant.parse(v.getAsString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final JsonElement json$lambda$11(Duration v, Type type, JsonSerializationContext jsonSerializationContext) {
        return new JsonPrimitive(v.toString());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Duration json$lambda$12(JsonElement v, Type type, JsonDeserializationContext jsonDeserializationContext) {
        return Duration.parse(v.getAsString());
    }
}
