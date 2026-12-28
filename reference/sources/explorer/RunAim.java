package explorer;

import androidx.compose.ui.graphics.Color;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.net.URLEncoder;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000F\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0004\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0014\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0002\b\u0012\b\u0082\b\u0018\u00002\u00020\u0001BU\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\b\u001a\u00020\u0005\u0012\u0006\u0010\t\u001a\u00020\u0007\u0012\u0006\u0010\n\u001a\u00020\u0003\u0012\f\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\f\u0012\u0006\u0010\u000e\u001a\u00020\u000f\u0012\u0006\u0010\u0010\u001a\u00020\u0011¢\u0006\u0004\b\u0012\u0010\u0013J\u0016\u0010(\u001a\n )*\u0004\u0018\u00010\u00030\u00032\u0006\u0010*\u001a\u00020\u0007J\u001a\u0010+\u001a\b\u0012\u0004\u0012\u00020\r0\f2\f\u0010,\u001a\b\u0012\u0004\u0012\u00020-0\fJ\u0016\u0010.\u001a\u0004\u0018\u00010\r2\f\u0010/\u001a\b\u0012\u0004\u0012\u00020\r0\fJ\u0014\u00100\u001a\u00020\u00072\f\u0010/\u001a\b\u0012\u0004\u0012\u00020\r0\fJ\u0006\u00101\u001a\u00020\u0003J\t\u00102\u001a\u00020\u0003HÆ\u0003J\t\u00103\u001a\u00020\u0005HÆ\u0003J\t\u00104\u001a\u00020\u0007HÆ\u0003J\t\u00105\u001a\u00020\u0005HÆ\u0003J\t\u00106\u001a\u00020\u0007HÆ\u0003J\t\u00107\u001a\u00020\u0003HÆ\u0003J\u000f\u00108\u001a\b\u0012\u0004\u0012\u00020\r0\fHÆ\u0003J\t\u00109\u001a\u00020\u000fHÆ\u0003J\t\u0010:\u001a\u00020\u0011HÆ\u0003Ji\u0010;\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00052\b\b\u0002\u0010\t\u001a\u00020\u00072\b\b\u0002\u0010\n\u001a\u00020\u00032\u000e\b\u0002\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\f2\b\b\u0002\u0010\u000e\u001a\u00020\u000f2\b\b\u0002\u0010\u0010\u001a\u00020\u0011HÆ\u0001J\u0013\u0010<\u001a\u00020\u00112\b\u0010=\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010>\u001a\u00020\u0005HÖ\u0001J\t\u0010?\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0011\u0010\b\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u0017R\u0011\u0010\t\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0019R\u0011\u0010\n\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u0015R\u0017\u0010\u000b\u001a\b\u0012\u0004\u0012\u00020\r0\f¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001eR\u0011\u0010\u000e\u001a\u00020\u000f¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010 R\u0011\u0010\u0010\u001a\u00020\u0011¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\"R\u0011\u0010#\u001a\u00020\u00038F¢\u0006\u0006\u001a\u0004\b$\u0010\u0015R\u0011\u0010%\u001a\u00020&8F¢\u0006\u0006\u001a\u0004\b'\u0010 "}, d2 = {"Lexplorer/RunAim;", "", "name", "", "kind", "", "target", "", "event", "start", "unit", "log", "", "Lexplorer/GoalSample;", "created", "", "sample", "", "<init>", "(Ljava/lang/String;IDIDLjava/lang/String;Ljava/util/List;JZ)V", "getName", "()Ljava/lang/String;", "getKind", "()I", "getTarget", "()D", "getEvent", "getStart", "getUnit", "getLog", "()Ljava/util/List;", "getCreated", "()J", "getSample", "()Z", "title", "getTitle", "tint", "Landroidx/compose/ui/graphics/Color;", "getTint-0d7_KjU", "show", "kotlin.jvm.PlatformType", "n", "measure", "runs", "Lexplorer/Effort;", "best", "values", "progress", "encode", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "copy", "equals", "other", "hashCode", "toString"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class RunAim {
    private final long created;
    private final int event;
    private final int kind;
    private final List<GoalSample> log;
    private final String name;
    private final boolean sample;
    private final double start;
    private final double target;
    private final String unit;

    /* renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* renamed from: component2, reason: from getter */
    public final int getKind() {
        return this.kind;
    }

    /* renamed from: component3, reason: from getter */
    public final double getTarget() {
        return this.target;
    }

    /* renamed from: component4, reason: from getter */
    public final int getEvent() {
        return this.event;
    }

    /* renamed from: component5, reason: from getter */
    public final double getStart() {
        return this.start;
    }

    /* renamed from: component6, reason: from getter */
    public final String getUnit() {
        return this.unit;
    }

    public final List<GoalSample> component7() {
        return this.log;
    }

    /* renamed from: component8, reason: from getter */
    public final long getCreated() {
        return this.created;
    }

    /* renamed from: component9, reason: from getter */
    public final boolean getSample() {
        return this.sample;
    }

    public final RunAim copy(String name, int kind, double target, int event, double start, String unit, List<GoalSample> log, long created, boolean sample) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(unit, "unit");
        Intrinsics.checkNotNullParameter(log, "log");
        return new RunAim(name, kind, target, event, start, unit, log, created, sample);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof RunAim)) {
            return false;
        }
        RunAim runAim = (RunAim) other;
        return Intrinsics.areEqual(this.name, runAim.name) && this.kind == runAim.kind && Double.compare(this.target, runAim.target) == 0 && this.event == runAim.event && Double.compare(this.start, runAim.start) == 0 && Intrinsics.areEqual(this.unit, runAim.unit) && Intrinsics.areEqual(this.log, runAim.log) && this.created == runAim.created && this.sample == runAim.sample;
    }

    public int hashCode() {
        return (((((((((((((((this.name.hashCode() * 31) + Integer.hashCode(this.kind)) * 31) + Double.hashCode(this.target)) * 31) + Integer.hashCode(this.event)) * 31) + Double.hashCode(this.start)) * 31) + this.unit.hashCode()) * 31) + this.log.hashCode()) * 31) + Long.hashCode(this.created)) * 31) + Boolean.hashCode(this.sample);
    }

    public String toString() {
        return "RunAim(name=" + this.name + ", kind=" + this.kind + ", target=" + this.target + ", event=" + this.event + ", start=" + this.start + ", unit=" + this.unit + ", log=" + this.log + ", created=" + this.created + ", sample=" + this.sample + ')';
    }

    public RunAim(String name, int kind, double target, int event, double start, String unit, List<GoalSample> list, long created, boolean sample) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(unit, "unit");
        Intrinsics.checkNotNullParameter(list, "log");
        this.name = name;
        this.kind = kind;
        this.target = target;
        this.event = event;
        this.start = start;
        this.unit = unit;
        this.log = list;
        this.created = created;
        this.sample = sample;
    }

    public final int getEvent() {
        return this.event;
    }

    public final int getKind() {
        return this.kind;
    }

    public final String getName() {
        return this.name;
    }

    public final double getTarget() {
        return this.target;
    }

    public final long getCreated() {
        return this.created;
    }

    public final List<GoalSample> getLog() {
        return this.log;
    }

    public final boolean getSample() {
        return this.sample;
    }

    public final double getStart() {
        return this.start;
    }

    public final String getUnit() {
        return this.unit;
    }

    public final String getTitle() {
        switch (this.kind) {
            case 0:
                return "DISTANCE";
            case 1:
                return ((String) YearKt.events.get(this.event)) + " PB";
            default:
                return "MANUAL";
        }
    }

    /* renamed from: getTint-0d7_KjU, reason: not valid java name */
    public final long m85getTint0d7_KjU() {
        return ((Color) YearKt.palette.get(this.kind)).unbox-impl();
    }

    public final String show(double n) {
        if (this.kind == 1) {
            return YearKt.clock(Double.valueOf(Math.ceil(n)));
        }
        return BigDecimal.valueOf(n).setScale(this.kind == 0 ? 2 : 3, RoundingMode.HALF_UP).stripTrailingZeros().toPlainString();
    }

    public final List<GoalSample> measure(List<Effort> runs) {
        Double meters;
        int $i$f$mapNotNull;
        Iterable $this$mapNotNullTo$iv$iv;
        int $i$f$mapNotNullTo;
        GoalSample goalSample;
        Double v;
        double d;
        double d2;
        double base;
        RunAim runAim = this;
        Intrinsics.checkNotNullParameter(runs, "runs");
        if (runAim.sample) {
            switch (runAim.kind) {
                case 0:
                    d = runAim.target;
                    d2 = 0.32d;
                    base = d * d2;
                    break;
                case 1:
                    d = runAim.target;
                    d2 = 1.45d;
                    base = d * d2;
                    break;
                default:
                    base = runAim.start;
                    break;
            }
            Iterable $this$mapIndexed$iv = CollectionsKt.listOf(new Double[]{Double.valueOf(0.0d), Double.valueOf(0.14d), Double.valueOf(0.25d), Double.valueOf(0.18d), Double.valueOf(0.42d), Double.valueOf(0.58d), Double.valueOf(0.5d), Double.valueOf(0.69d), Double.valueOf(0.82d)});
            Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$mapIndexed$iv, 10));
            Iterable $this$mapIndexedTo$iv$iv = $this$mapIndexed$iv;
            int $i$f$mapIndexedTo = 0;
            int index$iv$iv = 0;
            for (Iterator it = $this$mapIndexedTo$iv$iv.iterator(); it.hasNext(); it = it) {
                Object item$iv$iv = it.next();
                int index$iv$iv2 = index$iv$iv + 1;
                if (index$iv$iv < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                double f = ((Number) item$iv$iv).doubleValue();
                destination$iv$iv.add(new GoalSample(runAim.created + index$iv$iv, ((runAim.target - base) * f) + base));
                index$iv$iv = index$iv$iv2;
                $this$mapIndexed$iv = $this$mapIndexed$iv;
                $this$mapIndexedTo$iv$iv = $this$mapIndexedTo$iv$iv;
                $i$f$mapIndexedTo = $i$f$mapIndexedTo;
            }
            return (List) destination$iv$iv;
        }
        if (runAim.kind == 2) {
            return runAim.log;
        }
        List<Effort> $this$mapNotNull$iv = runs;
        int $i$f$mapNotNull2 = 0;
        Collection destination$iv$iv2 = new ArrayList();
        Iterable $this$mapNotNullTo$iv$iv2 = $this$mapNotNull$iv;
        int $i$f$mapNotNullTo2 = 0;
        for (Object element$iv$iv$iv : $this$mapNotNullTo$iv$iv2) {
            Effort r = (Effort) element$iv$iv$iv;
            Iterable $this$mapNotNull$iv2 = $this$mapNotNull$iv;
            if (r.getStart().toEpochMilli() > runAim.created && (meters = r.getMeters()) != null) {
                double m = meters.doubleValue();
                if (runAim.kind == 0) {
                    $i$f$mapNotNull = $i$f$mapNotNull2;
                    v = Double.valueOf(m / 1000);
                } else {
                    $i$f$mapNotNull = $i$f$mapNotNull2;
                    v = m >= ((Number) YearKt.lengths.get(runAim.event)).doubleValue() ? r.getSeconds() : null;
                }
                if (v != null) {
                    double it2 = v.doubleValue();
                    $this$mapNotNullTo$iv$iv = $this$mapNotNullTo$iv$iv2;
                    $i$f$mapNotNullTo = $i$f$mapNotNullTo2;
                    goalSample = new GoalSample(r.getStart().toEpochMilli(), it2);
                } else {
                    $this$mapNotNullTo$iv$iv = $this$mapNotNullTo$iv$iv2;
                    $i$f$mapNotNullTo = $i$f$mapNotNullTo2;
                    goalSample = null;
                }
            } else {
                $i$f$mapNotNull = $i$f$mapNotNull2;
                $this$mapNotNullTo$iv$iv = $this$mapNotNullTo$iv$iv2;
                $i$f$mapNotNullTo = $i$f$mapNotNullTo2;
                goalSample = null;
            }
            if (goalSample != null) {
                destination$iv$iv2.add(goalSample);
            }
            runAim = this;
            $this$mapNotNull$iv = $this$mapNotNull$iv2;
            $i$f$mapNotNull2 = $i$f$mapNotNull;
            $this$mapNotNullTo$iv$iv2 = $this$mapNotNullTo$iv$iv;
            $i$f$mapNotNullTo2 = $i$f$mapNotNullTo;
        }
        Iterable $this$sortedBy$iv = (List) destination$iv$iv2;
        return CollectionsKt.sortedWith($this$sortedBy$iv, new Comparator() { // from class: explorer.RunAim$measure$$inlined$sortedBy$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                GoalSample it3 = (GoalSample) t;
                GoalSample it4 = (GoalSample) t2;
                return ComparisonsKt.compareValues(Long.valueOf(it3.getTime()), Long.valueOf(it4.getTime()));
            }
        });
    }

    public final GoalSample best(List<GoalSample> values) {
        Intrinsics.checkNotNullParameter(values, "values");
        Object minElem$iv = null;
        switch (this.kind) {
            case 0:
                List<GoalSample> $this$maxByOrNull$iv = values;
                Iterator iterator$iv = $this$maxByOrNull$iv.iterator();
                if (iterator$iv.hasNext()) {
                    minElem$iv = iterator$iv.next();
                    if (iterator$iv.hasNext()) {
                        GoalSample it = (GoalSample) minElem$iv;
                        double maxValue$iv = it.getValue();
                        do {
                            Object e$iv = iterator$iv.next();
                            GoalSample it2 = (GoalSample) e$iv;
                            double v$iv = it2.getValue();
                            if (Double.compare(maxValue$iv, v$iv) < 0) {
                                minElem$iv = e$iv;
                                maxValue$iv = v$iv;
                            }
                        } while (iterator$iv.hasNext());
                    }
                }
                return (GoalSample) minElem$iv;
            case 1:
                List<GoalSample> $this$minByOrNull$iv = values;
                Iterator iterator$iv2 = $this$minByOrNull$iv.iterator();
                if (iterator$iv2.hasNext()) {
                    minElem$iv = iterator$iv2.next();
                    if (iterator$iv2.hasNext()) {
                        GoalSample it3 = (GoalSample) minElem$iv;
                        double minValue$iv = it3.getValue();
                        do {
                            Object e$iv2 = iterator$iv2.next();
                            GoalSample it4 = (GoalSample) e$iv2;
                            double v$iv2 = it4.getValue();
                            if (Double.compare(minValue$iv, v$iv2) > 0) {
                                minElem$iv = e$iv2;
                                minValue$iv = v$iv2;
                            }
                        } while (iterator$iv2.hasNext());
                    }
                }
                return (GoalSample) minElem$iv;
            default:
                return (GoalSample) CollectionsKt.lastOrNull(values);
        }
    }

    public final double progress(List<GoalSample> values) {
        boolean z;
        boolean z2;
        Intrinsics.checkNotNullParameter(values, "values");
        if (values.size() < 2) {
            return 0.0d;
        }
        double baseline = ((GoalSample) CollectionsKt.first(values)).getValue();
        GoalSample goalSampleBest = best(values);
        Intrinsics.checkNotNull(goalSampleBest);
        double v = goalSampleBest.getValue();
        if (this.kind != 0 || baseline < this.target) {
            if (this.kind != 1 || baseline > this.target) {
                if (this.target == baseline) {
                    return 0.0d;
                }
                return RangesKt.coerceIn((v - baseline) / (this.target - baseline), 0.0d, 1.0d);
            }
            Iterable $this$any$iv = CollectionsKt.drop(values, 1);
            if (!($this$any$iv instanceof Collection) || !((Collection) $this$any$iv).isEmpty()) {
                Iterator it = $this$any$iv.iterator();
                while (true) {
                    if (it.hasNext()) {
                        Object element$iv = it.next();
                        GoalSample it2 = (GoalSample) element$iv;
                        if (it2.getValue() <= this.target) {
                            z = true;
                            break;
                        }
                    } else {
                        z = false;
                        break;
                    }
                }
            } else {
                z = false;
            }
            return z ? 1.0d : 0.0d;
        }
        Iterable $this$any$iv2 = CollectionsKt.drop(values, 1);
        if (!($this$any$iv2 instanceof Collection) || !((Collection) $this$any$iv2).isEmpty()) {
            Iterator it3 = $this$any$iv2.iterator();
            while (true) {
                if (it3.hasNext()) {
                    Object element$iv2 = it3.next();
                    GoalSample it4 = (GoalSample) element$iv2;
                    if (it4.getValue() >= this.target) {
                        z2 = true;
                        break;
                    }
                } else {
                    z2 = false;
                    break;
                }
            }
        } else {
            z2 = false;
        }
        return z2 ? 1.0d : 0.0d;
    }

    public final String encode() {
        return CollectionsKt.joinToString$default(CollectionsKt.listOf(new String[]{URLEncoder.encode(this.name, "UTF-8"), String.valueOf(this.kind), String.valueOf(this.target), String.valueOf(this.event), String.valueOf(this.start), URLEncoder.encode(this.unit, "UTF-8"), CollectionsKt.joinToString$default(this.log, ";", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, new Function1<GoalSample, CharSequence>() { // from class: explorer.RunAim.encode.1
            public final CharSequence invoke(GoalSample it) {
                Intrinsics.checkNotNullParameter(it, "it");
                return new StringBuilder().append(it.getTime()).append(',').append(it.getValue()).toString();
            }
        }, 30, (Object) null), String.valueOf(this.created), String.valueOf(this.sample)}), "|", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null);
    }
}
