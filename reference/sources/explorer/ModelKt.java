package explorer;

import java.time.Duration;
import java.time.Instant;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.Result;
import kotlin.ResultKt;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.IntIterator;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* compiled from: Model.kt */
@Metadata(d1 = {"\u0000n\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0006\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0010$\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\b\u0003\u001a\u0018\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u001a\u0018\u0010\u0006\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u001a\u000e\u0010\u0007\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003\u001a\n\u0010\b\u001a\u00020\u0003*\u00020\t\u001a\u001e\u0010\n\u001a\n \f*\u0004\u0018\u00010\u000b0\u000b2\u0006\u0010\r\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u000f\u001a\u001c\u0010\u0010\u001a\n \f*\u0004\u0018\u00010\u00030\u0003*\u00020\u000b2\b\b\u0002\u0010\u000e\u001a\u00020\u000f\u001a\u0017\u0010\u0011\u001a\u0004\u0018\u00010\t2\b\u0010\u0012\u001a\u0004\u0018\u00010\t¢\u0006\u0002\u0010\u0013\u001a\u0017\u0010\u0014\u001a\u0004\u0018\u00010\t2\b\u0010\u0015\u001a\u0004\u0018\u00010\t¢\u0006\u0002\u0010\u0013\u001a\u0017\u0010\u0016\u001a\u0004\u0018\u00010\u00032\b\u0010\u0015\u001a\u0004\u0018\u00010\t¢\u0006\u0002\u0010\u0017\u001a\u0016\u0010\u0018\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u00032\u0006\u0010\u001b\u001a\u00020\u0019\u001aQ\u0010\u001c\u001a\u0004\u0018\u0001H\u001d\"\u0004\b\u0000\u0010\u001d2\f\u0010\u001e\u001a\b\u0012\u0004\u0012\u0002H\u001d0\u001f2\u0006\u0010\u001b\u001a\u00020\u00192\u0012\u0010\u001a\u001a\u000e\u0012\u0004\u0012\u0002H\u001d\u0012\u0004\u0012\u00020\u00030 2\u0012\u0010!\u001a\u000e\u0012\u0004\u0012\u0002H\u001d\u0012\u0004\u0012\u00020\u000b0 ¢\u0006\u0002\u0010\"\u001a\u0019\u0010#\u001a\u0004\u0018\u00010\t*\u00020$2\u0006\u0010\u001a\u001a\u00020\u0003¢\u0006\u0002\u0010%\u001a\u0014\u0010&\u001a\u00020'2\f\u0010(\u001a\b\u0012\u0004\u0012\u00020\u000b0\u001f\u001a\u001b\u0010)\u001a\u0004\u0018\u00010\t2\f\u0010*\u001a\b\u0012\u0004\u0012\u00020+0\u001f¢\u0006\u0002\u0010,\u001a \u00102\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020'032\f\u00104\u001a\b\u0012\u0004\u0012\u0002050\u001f\u001a\u0018\u00106\u001a\b\u0012\u0004\u0012\u00020\u00010\u001f*\u00020'2\u0006\u00107\u001a\u00020\u0003\u001a\n\u00108\u001a\u00020\u0003*\u00020\u0001\u001a\u000e\u00109\u001a\u00020\u00032\u0006\u0010#\u001a\u00020\t\u001a\u001c\u0010:\u001a\u00020\u0019*\u00020;2\b\u0010<\u001a\u0004\u0018\u00010\u000b2\u0006\u0010=\u001a\u00020\u000b\"\u0017\u0010-\u001a\b\u0012\u0004\u0012\u00020\u00030\u001f¢\u0006\b\n\u0000\u001a\u0004\b.\u0010/\"\u0017\u00100\u001a\b\u0012\u0004\u0012\u00020\u00030\u001f¢\u0006\b\n\u0000\u001a\u0004\b1\u0010/¨\u0006>"}, d2 = {"direct", "Lexplorer/Metric;", "label", "", "value", "", "calc", "unsupported", "f", "", "midnight", "Ljava/time/Instant;", "kotlin.jvm.PlatformType", "now", "zone", "Ljava/time/ZoneId;", "local", "km", "m", "(Ljava/lang/Double;)Ljava/lang/Double;", "pace", "speed", "paceLabel", "(Ljava/lang/Double;)Ljava/lang/String;", "isRun", "", "type", "outdoor", "latestRun", "T", "items", "", "Lkotlin/Function1;", "start", "(Ljava/util/List;ZLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;", "minutes", "Lexplorer/Sleep;", "(Lexplorer/Sleep;Ljava/lang/String;)Ljava/lang/Double;", "stats", "Lexplorer/Stats;", "times", "distance", "fixes", "Lexplorer/Fix;", "(Ljava/util/List;)Ljava/lang/Double;", "advanced", "getAdvanced", "()Ljava/util/List;", "channels", "getChannels", "sampling", "", "log", "Lexplorer/Sample;", "rows", "name", "displayValue", "paceMinutes", "inside", "Lexplorer/Reading;", "from", "to", "core"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final class ModelKt {
    private static final List<String> advanced = CollectionsKt.listOf(new String[]{"Running asymmetry", "Ground contact time", "Flight time", "Vertical oscillation", "Running regularity", "Stiffness", "Stride length", "Automatic kilometre laps", "Manual laps", "Heart rate zones", "Pause and resume events", "Recovery heart rate", "Running coach assessment", "Training load", "Aerobic training effect", "Anaerobic training effect"});
    private static final List<String> channels = CollectionsKt.listOf(new String[]{"HR", "Cadence", "Speed", "Power", "Count · SDK log count"});

    public static final Metric direct(String label, Object value) {
        Intrinsics.checkNotNullParameter(label, "label");
        return new Metric(label, value != null ? value.toString() : null, value == null ? Status.EMPTY : Status.DIRECT);
    }

    public static final Metric calc(String label, Object value) {
        Intrinsics.checkNotNullParameter(label, "label");
        Metric it = direct(label, value);
        return value == null ? it : Metric.copy$default(it, null, null, Status.CALCULATED, 3, null);
    }

    public static final Metric unsupported(String label) {
        Intrinsics.checkNotNullParameter(label, "label");
        return new Metric(label, "Not exposed by SDK", Status.UNSUPPORTED);
    }

    public static final String f(double $this$f) {
        String str = String.format(Locale.US, "%.2f", Arrays.copyOf(new Object[]{Double.valueOf($this$f)}, 1));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    public static final Instant midnight(Instant now, ZoneId zone) {
        Intrinsics.checkNotNullParameter(now, "now");
        Intrinsics.checkNotNullParameter(zone, "zone");
        return now.atZone(zone).toLocalDate().atStartOfDay(zone).toInstant();
    }

    public static /* synthetic */ String local$default(Instant instant, ZoneId zoneId, int i, Object obj) {
        if ((i & 1) != 0) {
            zoneId = ZoneId.systemDefault();
        }
        return local(instant, zoneId);
    }

    public static final String local(Instant $this$local, ZoneId zone) {
        Intrinsics.checkNotNullParameter($this$local, "<this>");
        Intrinsics.checkNotNullParameter(zone, "zone");
        return DateTimeFormatter.ofPattern("uuuu-MM-dd HH:mm:ss.SSS XXX").withZone(zone).format($this$local);
    }

    public static final Double km(Double m) {
        if (m != null) {
            return Double.valueOf(m.doubleValue() / 1000);
        }
        return null;
    }

    public static final Double pace(Double speed) {
        if (speed != null) {
            double it = speed.doubleValue();
            Double d = ((Math.abs(it) > Double.MAX_VALUE ? 1 : (Math.abs(it) == Double.MAX_VALUE ? 0 : -1)) <= 0) && it > 0.0d ? speed : null;
            if (d != null) {
                return Double.valueOf(1000 / d.doubleValue());
            }
            return null;
        }
        return null;
    }

    public static final String paceLabel(Double speed) {
        Double dPace = pace(speed);
        if (dPace == null) {
            return null;
        }
        long it = MathKt.roundToLong(dPace.doubleValue());
        long j = 60;
        String str = String.format(Locale.US, "%02d:%02d", Arrays.copyOf(new Object[]{Long.valueOf(it / j), Long.valueOf(it % j)}, 2));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    public static final boolean isRun(String type, boolean outdoor) {
        Intrinsics.checkNotNullParameter(type, "type");
        return Intrinsics.areEqual(type, "RUNNING") || Intrinsics.areEqual(type, "TRACK_RUNNING") || (!outdoor && Intrinsics.areEqual(type, "TREADMILL"));
    }

    public static final <T> T latestRun(List<? extends T> list, boolean outdoor, Function1<? super T, String> function1, Function1<? super T, Instant> function12) {
        Intrinsics.checkNotNullParameter(list, "items");
        Intrinsics.checkNotNullParameter(function1, "type");
        Intrinsics.checkNotNullParameter(function12, "start");
        List<? extends T> $this$filter$iv = list;
        Collection destination$iv$iv = new ArrayList();
        for (T t : $this$filter$iv) {
            if (isRun((String) function1.invoke(t), outdoor)) {
                destination$iv$iv.add(t);
            }
        }
        Iterable $this$maxByOrNull$iv = (List) destination$iv$iv;
        Iterator iterator$iv = $this$maxByOrNull$iv.iterator();
        if (!iterator$iv.hasNext()) {
            return null;
        }
        T next = iterator$iv.next();
        if (!iterator$iv.hasNext()) {
            return next;
        }
        Comparable maxValue$iv = (Comparable) function12.invoke(next);
        do {
            T next2 = iterator$iv.next();
            Comparable v$iv = (Comparable) function12.invoke(next2);
            if (maxValue$iv.compareTo(v$iv) < 0) {
                next = next2;
                maxValue$iv = v$iv;
            }
        } while (iterator$iv.hasNext());
        return next;
    }

    public static final Double minutes(Sleep $this$minutes, String type) {
        Intrinsics.checkNotNullParameter($this$minutes, "<this>");
        Intrinsics.checkNotNullParameter(type, "type");
        Iterable stages = $this$minutes.getStages();
        if (stages == null) {
            return null;
        }
        Iterable $this$filter$iv = stages;
        Collection destination$iv$iv = new ArrayList();
        for (Object element$iv$iv : $this$filter$iv) {
            Stage it = (Stage) element$iv$iv;
            if (Intrinsics.areEqual(it.getType(), type) && it.getEnd().compareTo(it.getStart()) > 0) {
                destination$iv$iv.add(element$iv$iv);
            }
        }
        List<Stage> it2 = (List) destination$iv$iv;
        if (it2.isEmpty()) {
            it2 = null;
        }
        if (it2 == null) {
            return null;
        }
        long millis = 0;
        for (Stage it3 : it2) {
            millis += Duration.between(it3.getStart(), it3.getEnd()).toMillis();
        }
        return Double.valueOf(millis / 60000.0d);
    }

    public static final Stats stats(List<Instant> list) {
        List result$iv;
        int $i$f$count;
        int $i$f$count2;
        Intrinsics.checkNotNullParameter(list, "times");
        List t = CollectionsKt.sorted(list);
        List $this$zipWithNext$iv = t;
        Iterator iterator$iv = $this$zipWithNext$iv.iterator();
        if (iterator$iv.hasNext()) {
            result$iv = new ArrayList();
            Object current$iv = iterator$iv.next();
            while (iterator$iv.hasNext()) {
                Object next$iv = iterator$iv.next();
                Instant b = (Instant) next$iv;
                Instant a = (Instant) current$iv;
                result$iv.add(Double.valueOf(Duration.between(a, b).toMillis() / 1000.0d));
                current$iv = next$iv;
            }
        } else {
            result$iv = CollectionsKt.emptyList();
        }
        List d = CollectionsKt.sorted(result$iv);
        int mid = d.size() / 2;
        int size = t.size();
        Instant instant = (Instant) CollectionsKt.firstOrNull(t);
        Instant instant2 = (Instant) CollectionsKt.lastOrNull(t);
        Double dValueOf = t.isEmpty() ? null : Double.valueOf(CollectionsKt.sumOfDouble(d));
        Double d2 = (Double) CollectionsKt.firstOrNull(d);
        Double d3 = (Double) CollectionsKt.lastOrNull(d);
        List list2 = !d.isEmpty() ? d : null;
        Double dValueOf2 = list2 != null ? Double.valueOf(CollectionsKt.averageOfDouble(list2)) : null;
        Double dValueOf3 = d.isEmpty() ? null : Double.valueOf((((Number) d.get(mid)).doubleValue() + ((Number) d.get((d.size() - 1) / 2)).doubleValue()) / 2);
        List $this$count$iv = d;
        if (($this$count$iv instanceof Collection) && $this$count$iv.isEmpty()) {
            $i$f$count = 0;
        } else {
            int count$iv = 0;
            for (Object element$iv : $this$count$iv) {
                double it = ((Number) element$iv).doubleValue();
                if ((it > 5.0d) && (count$iv = count$iv + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
            $i$f$count = count$iv;
        }
        List $this$count$iv2 = d;
        if (($this$count$iv2 instanceof Collection) && $this$count$iv2.isEmpty()) {
            $i$f$count2 = 0;
        } else {
            int count$iv2 = 0;
            for (Object element$iv2 : $this$count$iv2) {
                double it2 = ((Number) element$iv2).doubleValue();
                if ((it2 == 0.0d) && (count$iv2 = count$iv2 + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
            $i$f$count2 = count$iv2;
        }
        return new Stats(size, instant, instant2, dValueOf, d2, d3, dValueOf2, dValueOf3, $i$f$count, $i$f$count2);
    }

    public static final Double distance(List<Fix> list) {
        Iterable iterableEmptyList;
        Intrinsics.checkNotNullParameter(list, "fixes");
        List<Fix> $this$filter$iv = list;
        Collection destination$iv$iv = new ArrayList();
        for (Object element$iv$iv : $this$filter$iv) {
            if (((Fix) element$iv$iv).valid()) {
                destination$iv$iv.add(element$iv$iv);
            }
        }
        Iterable $this$sortedBy$iv = (List) destination$iv$iv;
        List it = CollectionsKt.sortedWith($this$sortedBy$iv, new Comparator() { // from class: explorer.ModelKt$distance$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                Fix it2 = (Fix) t;
                Fix it3 = (Fix) t2;
                return ComparisonsKt.compareValues(it2.getTime(), it3.getTime());
            }
        });
        int i = 2;
        if (!(it.size() >= 2)) {
            it = null;
        }
        if (it != null) {
            List result$iv = it;
            int $i$f$zipWithNext = 0;
            Iterator iterator$iv = result$iv.iterator();
            if (iterator$iv.hasNext()) {
                List result$iv2 = new ArrayList();
                Object current$iv = iterator$iv.next();
                while (iterator$iv.hasNext()) {
                    Object next$iv = iterator$iv.next();
                    Fix b = (Fix) next$iv;
                    Fix a = (Fix) current$iv;
                    double phi = Math.toRadians(b.getLat() - a.getLat());
                    double lambda = Math.toRadians(b.getLon() - a.getLon());
                    double d = i;
                    List result$iv3 = result$iv2;
                    List $this$zipWithNext$iv = result$iv;
                    double h = Math.pow(Math.sin(phi / d), d) + (Math.cos(Math.toRadians(a.getLat())) * Math.cos(Math.toRadians(b.getLat())) * Math.pow(Math.sin(lambda / d), d));
                    result$iv3.add(Double.valueOf(12742000 * Math.asin(Math.sqrt(RangesKt.coerceIn(h, 0.0d, 1.0d)))));
                    current$iv = next$iv;
                    result$iv2 = result$iv3;
                    $i$f$zipWithNext = $i$f$zipWithNext;
                    result$iv = $this$zipWithNext$iv;
                    i = 2;
                }
                Iterable $this$zipWithNext$iv2 = result$iv2;
                iterableEmptyList = $this$zipWithNext$iv2;
            } else {
                iterableEmptyList = CollectionsKt.emptyList();
            }
            if (iterableEmptyList != null) {
                return Double.valueOf(CollectionsKt.sumOfDouble(iterableEmptyList));
            }
        }
        return null;
    }

    public static final List<String> getAdvanced() {
        return advanced;
    }

    public static final List<String> getChannels() {
        return channels;
    }

    public static final Map<String, Stats> sampling(List<Sample> list) {
        Instant time;
        Iterable $this$associate$iv;
        Collection destination$iv$iv;
        Iterable iterable = list;
        Intrinsics.checkNotNullParameter(iterable, "log");
        Iterable $this$map$iv = iterable;
        Collection destination$iv$iv2 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
        for (Object item$iv$iv : $this$map$iv) {
            Sample it = (Sample) item$iv$iv;
            destination$iv$iv2.add(it.values());
        }
        List values = (List) destination$iv$iv2;
        Iterable $this$map$iv2 = iterable;
        Collection destination$iv$iv3 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv2, 10));
        for (Object item$iv$iv2 : $this$map$iv2) {
            Sample it2 = (Sample) item$iv$iv2;
            destination$iv$iv3.add(it2.getTime());
        }
        Map mapMapOf = MapsKt.mapOf(TuplesKt.to("All", stats((List) destination$iv$iv3)));
        Iterable $this$associate$iv2 = CollectionsKt.getIndices(channels);
        int capacity$iv = RangesKt.coerceAtLeast(MapsKt.mapCapacity(CollectionsKt.collectionSizeOrDefault($this$associate$iv2, 10)), 16);
        Map destination$iv$iv4 = new LinkedHashMap(capacity$iv);
        IntIterator it3 = $this$associate$iv2.iterator();
        while (it3.hasNext()) {
            int element$iv$iv = it3.nextInt();
            String str = channels.get(element$iv$iv);
            Iterable $this$mapIndexedNotNull$iv = iterable;
            Collection destination$iv$iv5 = new ArrayList();
            int index$iv$iv$iv = 0;
            for (Object item$iv$iv$iv : $this$mapIndexedNotNull$iv) {
                int index$iv$iv$iv2 = index$iv$iv$iv + 1;
                if (index$iv$iv$iv < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                Sample s = (Sample) item$iv$iv$iv;
                int j = index$iv$iv$iv;
                Double d = (Double) ((List) values.get(j)).get(element$iv$iv);
                if (d != null) {
                    d.doubleValue();
                    time = s.getTime();
                } else {
                    time = null;
                }
                if (time != null) {
                    $this$associate$iv = $this$associate$iv2;
                    destination$iv$iv = destination$iv$iv5;
                    destination$iv$iv.add(time);
                } else {
                    $this$associate$iv = $this$associate$iv2;
                    destination$iv$iv = destination$iv$iv5;
                }
                destination$iv$iv5 = destination$iv$iv;
                index$iv$iv$iv = index$iv$iv$iv2;
                $this$associate$iv2 = $this$associate$iv;
            }
            Pair pair = TuplesKt.to(str, stats((List) destination$iv$iv5));
            destination$iv$iv4.put(pair.getFirst(), pair.getSecond());
            iterable = list;
            $this$associate$iv2 = $this$associate$iv2;
        }
        return MapsKt.plus(mapMapOf, destination$iv$iv4);
    }

    public static final List<Metric> rows(Stats $this$rows, String name) {
        Intrinsics.checkNotNullParameter($this$rows, "<this>");
        Intrinsics.checkNotNullParameter(name, "name");
        Metric[] metricArr = new Metric[10];
        metricArr[0] = calc(name + " · samples", Integer.valueOf($this$rows.getCount()));
        Instant first = $this$rows.getFirst();
        metricArr[1] = direct("First", first != null ? local$default(first, null, 1, null) : null);
        Instant last = $this$rows.getLast();
        metricArr[2] = direct("Last", last != null ? local$default(last, null, 1, null) : null);
        metricArr[3] = calc("Span (s)", $this$rows.getSpanSec());
        metricArr[4] = calc("Min Δ (s)", $this$rows.getMinSec());
        metricArr[5] = calc("Max Δ (s)", $this$rows.getMaxSec());
        Double averageSec = $this$rows.getAverageSec();
        metricArr[6] = calc("Mean Δ (s)", averageSec != null ? f(averageSec.doubleValue()) : null);
        metricArr[7] = calc("Median Δ (s)", $this$rows.getMedianSec());
        metricArr[8] = calc("Gaps >5 s", Integer.valueOf($this$rows.getGapsOver5s()));
        metricArr[9] = calc("Duplicate timestamps", Integer.valueOf($this$rows.getDuplicates()));
        return CollectionsKt.listOf(metricArr);
    }

    public static final String displayValue(Metric $this$displayValue) {
        Object obj;
        String str;
        Double doubleOrNull;
        Intrinsics.checkNotNullParameter($this$displayValue, "<this>");
        String raw = $this$displayValue.getValue();
        if (raw == null) {
            return "No value";
        }
        if (StringsKt.startsWith$default(raw, "PT", false, 2, (Object) null)) {
            try {
                Result.Companion companion = Result.Companion;
                obj = Result.constructor-impl(Long.valueOf(Duration.parse(raw).toMillis()));
            } catch (Throwable th) {
                Result.Companion companion2 = Result.Companion;
                obj = Result.constructor-impl(ResultKt.createFailure(th));
            }
            if (Result.isFailure-impl(obj)) {
                obj = null;
            }
            Long ms = (Long) obj;
            if (ms != null) {
                long n = Math.abs(ms.longValue());
                String str2 = ms.longValue() < 0 ? "−" : "";
                long j = 60;
                long j2 = 1000;
                String str3 = String.format(Locale.US, "%02d:%02d:%02d", Arrays.copyOf(new Object[]{Long.valueOf(n / 3600000), Long.valueOf((n / 60000) % j), Long.valueOf((n / j2) % j)}, 3));
                Intrinsics.checkNotNullExpressionValue(str3, "format(...)");
                if (n % j2 == 0) {
                    str = "";
                } else {
                    str = String.format(Locale.US, ".%03d", Arrays.copyOf(new Object[]{Long.valueOf(n % j2)}, 1));
                    Intrinsics.checkNotNullExpressionValue(str, "format(...)");
                }
                return str2 + str3 + str;
            }
        }
        if (SetsKt.setOf(new String[]{"Record ID", "Device ID", "Comments", "Title", "Source app"}).contains($this$displayValue.getLabel()) || (doubleOrNull = StringsKt.toDoubleOrNull(raw)) == null) {
            return raw;
        }
        double number = doubleOrNull.doubleValue();
        if (StringsKt.contains$default(raw, '.', false, 2, (Object) null)) {
            if (Math.abs(number) <= Double.MAX_VALUE) {
                int digits = (StringsKt.contains$default($this$displayValue.getLabel(), "(s)", false, 2, (Object) null) || StringsKt.contains$default($this$displayValue.getLabel(), "(km)", false, 2, (Object) null)) ? 3 : 2;
                String str4 = String.format(Locale.US, "%." + digits + "f", Arrays.copyOf(new Object[]{Double.valueOf(number)}, 1));
                Intrinsics.checkNotNullExpressionValue(str4, "format(...)");
                return StringsKt.trimEnd(StringsKt.trimEnd(str4, new char[]{'0'}), new char[]{'.'});
            }
        }
        return raw;
    }

    public static final String paceMinutes(double minutes) {
        long secs = MathKt.roundToLong(60 * minutes);
        long j = 60;
        String str = String.format(Locale.US, "%02d:%02d", Arrays.copyOf(new Object[]{Long.valueOf(secs / j), Long.valueOf(secs % j)}, 2));
        Intrinsics.checkNotNullExpressionValue(str, "format(...)");
        return str;
    }

    public static final boolean inside(Reading $this$inside, Instant from, Instant to) {
        Intrinsics.checkNotNullParameter($this$inside, "<this>");
        Intrinsics.checkNotNullParameter(to, "to");
        return (from == null || $this$inside.getTime().compareTo(from) >= 0) && $this$inside.getTime().compareTo(to) < 0;
    }
}
