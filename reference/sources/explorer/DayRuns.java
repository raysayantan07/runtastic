package explorer;

import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.ColorKt;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0010\u000e\b\u0082\b\u0018\u00002\u00020\u0001B-\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\f\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\b0\u0003¢\u0006\u0004\b\t\u0010\nJ\u000f\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u0006HÆ\u0003¢\u0006\u0002\u0010\u000eJ\u000f\u0010\u001f\u001a\b\u0012\u0004\u0012\u00020\b0\u0003HÆ\u0003J:\u0010 \u001a\u00020\u00002\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\u000e\b\u0002\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\b0\u0003HÆ\u0001¢\u0006\u0002\u0010!J\u0013\u0010\"\u001a\u00020\u00122\b\u0010#\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010$\u001a\u00020\u0016HÖ\u0001J\t\u0010%\u001a\u00020&HÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0015\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\n\n\u0002\u0010\u000f\u001a\u0004\b\r\u0010\u000eR\u0017\u0010\u0007\u001a\b\u0012\u0004\u0012\u00020\b0\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\fR\u0011\u0010\u0011\u001a\u00020\u0012¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\u0015\u001a\u00020\u0016¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0011\u0010\u0019\u001a\u00020\u001a8F¢\u0006\u0006\u001a\u0004\b\u001b\u0010\u001c"}, d2 = {"Lexplorer/DayRuns;", "", "refs", "", "Lexplorer/SessionRef;", "meters", "", "efforts", "Lexplorer/Effort;", "<init>", "(Ljava/util/List;Ljava/lang/Double;Ljava/util/List;)V", "getRefs", "()Ljava/util/List;", "getMeters", "()Ljava/lang/Double;", "Ljava/lang/Double;", "getEfforts", "strength", "", "getStrength", "()Z", "runCount", "", "getRunCount", "()I", "color", "Landroidx/compose/ui/graphics/Color;", "getColor-0d7_KjU", "()J", "component1", "component2", "component3", "copy", "(Ljava/util/List;Ljava/lang/Double;Ljava/util/List;)Lexplorer/DayRuns;", "equals", "other", "hashCode", "toString", ""}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class DayRuns {
    private final List<Effort> efforts;
    private final Double meters;
    private final List<SessionRef> refs;
    private final int runCount;
    private final boolean strength;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ DayRuns copy$default(DayRuns dayRuns, List list, Double d, List list2, int i, Object obj) {
        if ((i & 1) != 0) {
            list = dayRuns.refs;
        }
        if ((i & 2) != 0) {
            d = dayRuns.meters;
        }
        if ((i & 4) != 0) {
            list2 = dayRuns.efforts;
        }
        return dayRuns.copy(list, d, list2);
    }

    public final List<SessionRef> component1() {
        return this.refs;
    }

    /* renamed from: component2, reason: from getter */
    public final Double getMeters() {
        return this.meters;
    }

    public final List<Effort> component3() {
        return this.efforts;
    }

    public final DayRuns copy(List<SessionRef> refs, Double meters, List<Effort> efforts) {
        Intrinsics.checkNotNullParameter(refs, "refs");
        Intrinsics.checkNotNullParameter(efforts, "efforts");
        return new DayRuns(refs, meters, efforts);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof DayRuns)) {
            return false;
        }
        DayRuns dayRuns = (DayRuns) other;
        return Intrinsics.areEqual(this.refs, dayRuns.refs) && Intrinsics.areEqual(this.meters, dayRuns.meters) && Intrinsics.areEqual(this.efforts, dayRuns.efforts);
    }

    public int hashCode() {
        return (((this.refs.hashCode() * 31) + (this.meters == null ? 0 : this.meters.hashCode())) * 31) + this.efforts.hashCode();
    }

    public String toString() {
        return "DayRuns(refs=" + this.refs + ", meters=" + this.meters + ", efforts=" + this.efforts + ')';
    }

    public DayRuns(List<SessionRef> list, Double meters, List<Effort> list2) {
        boolean z;
        Intrinsics.checkNotNullParameter(list, "refs");
        Intrinsics.checkNotNullParameter(list2, "efforts");
        this.refs = list;
        this.meters = meters;
        this.efforts = list2;
        Iterable $this$any$iv = this.refs;
        int i = 0;
        if (!($this$any$iv instanceof Collection) || !((Collection) $this$any$iv).isEmpty()) {
            Iterator it = $this$any$iv.iterator();
            while (true) {
                if (it.hasNext()) {
                    Object element$iv = it.next();
                    SessionRef it2 = (SessionRef) element$iv;
                    if (Intrinsics.areEqual(it2.getType(), "OTHER")) {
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
        this.strength = z;
        Iterable $this$count$iv = this.refs;
        if (!($this$count$iv instanceof Collection) || !((Collection) $this$count$iv).isEmpty()) {
            int count$iv = 0;
            for (Object element$iv2 : $this$count$iv) {
                SessionRef it3 = (SessionRef) element$iv2;
                if ((!Intrinsics.areEqual(it3.getType(), "OTHER")) && (count$iv = count$iv + 1) < 0) {
                    CollectionsKt.throwCountOverflow();
                }
            }
            i = count$iv;
        }
        this.runCount = i;
    }

    public final List<Effort> getEfforts() {
        return this.efforts;
    }

    public final Double getMeters() {
        return this.meters;
    }

    public final List<SessionRef> getRefs() {
        return this.refs;
    }

    public final boolean getStrength() {
        return this.strength;
    }

    public final int getRunCount() {
        return this.runCount;
    }

    /* renamed from: getColor-0d7_KjU, reason: not valid java name */
    public final long m10getColor0d7_KjU() {
        if (this.meters == null) {
            return ColorKt.Color(4285756539L);
        }
        if (this.meters.doubleValue() < 1000.0d) {
            return YearKt.shortRun;
        }
        if (this.meters.doubleValue() < 3000.0d) {
            return ((Color) YearKt.palette.get(0)).unbox-impl();
        }
        if (this.meters.doubleValue() < 5000.0d) {
            return ((Color) YearKt.palette.get(1)).unbox-impl();
        }
        if (this.meters.doubleValue() < 10000.0d) {
            return ((Color) YearKt.palette.get(2)).unbox-impl();
        }
        return this.meters.doubleValue() < 15000.0d ? ((Color) YearKt.palette.get(3)).unbox-impl() : ((Color) YearKt.palette.get(4)).unbox-impl();
    }
}
