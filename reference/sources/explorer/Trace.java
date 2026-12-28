package explorer;

import androidx.compose.ui.graphics.Color;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: RecordedRun.kt */
@Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\t\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0018\n\u0002\u0010\b\n\u0002\b\u0002\b\u0082\b\u0018\u00002\u00020\u0001BC\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0018\u0010\u0007\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t0\b\u0012\b\b\u0002\u0010\f\u001a\u00020\r¢\u0006\u0004\b\u000e\u0010\u000fJ\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001b\u001a\u00020\u0003HÆ\u0003J\u0010\u0010\u001c\u001a\u00020\u0006HÆ\u0003¢\u0006\u0004\b\u001d\u0010\u0014J\u001b\u0010\u001e\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t0\bHÆ\u0003J\t\u0010\u001f\u001a\u00020\rHÆ\u0003JT\u0010 \u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\u001a\b\u0002\u0010\u0007\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t0\b2\b\b\u0002\u0010\f\u001a\u00020\rHÆ\u0001¢\u0006\u0004\b!\u0010\"J\u0013\u0010#\u001a\u00020\r2\b\u0010$\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010%\u001a\u00020&HÖ\u0001J\t\u0010'\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0011R\u0013\u0010\u0005\u001a\u00020\u0006¢\u0006\n\n\u0002\u0010\u0015\u001a\u0004\b\u0013\u0010\u0014R#\u0010\u0007\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t0\b¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0011\u0010\f\u001a\u00020\r¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019¨\u0006("}, d2 = {"Lexplorer/Trace;", "", "label", "", "unit", "color", "Landroidx/compose/ui/graphics/Color;", "points", "", "Lkotlin/Pair;", "", "", "pace", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;JLjava/util/List;ZLkotlin/jvm/internal/DefaultConstructorMarker;)V", "getLabel", "()Ljava/lang/String;", "getUnit", "getColor-0d7_KjU", "()J", "J", "getPoints", "()Ljava/util/List;", "getPace", "()Z", "component1", "component2", "component3", "component3-0d7_KjU", "component4", "component5", "copy", "copy-XO-JAsU", "(Ljava/lang/String;Ljava/lang/String;JLjava/util/List;Z)Lexplorer/Trace;", "equals", "other", "hashCode", "", "toString", "app_debug"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
final /* data */ class Trace {
    private final long color;
    private final String label;
    private final boolean pace;
    private final List<Pair<Long, Double>> points;
    private final String unit;

    public /* synthetic */ Trace(String str, String str2, long j, List list, boolean z, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, j, list, z);
    }

    /* renamed from: copy-XO-JAsU$default, reason: not valid java name */
    public static /* synthetic */ Trace m102copyXOJAsU$default(Trace trace, String str, String str2, long j, List list, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            str = trace.label;
        }
        if ((i & 2) != 0) {
            str2 = trace.unit;
        }
        if ((i & 4) != 0) {
            j = trace.color;
        }
        if ((i & 8) != 0) {
            list = trace.points;
        }
        if ((i & 16) != 0) {
            z = trace.pace;
        }
        long j2 = j;
        return trace.m104copyXOJAsU(str, str2, j2, list, z);
    }

    /* renamed from: component1, reason: from getter */
    public final String getLabel() {
        return this.label;
    }

    /* renamed from: component2, reason: from getter */
    public final String getUnit() {
        return this.unit;
    }

    /* renamed from: component3-0d7_KjU, reason: not valid java name and from getter */
    public final long getColor() {
        return this.color;
    }

    public final List<Pair<Long, Double>> component4() {
        return this.points;
    }

    /* renamed from: component5, reason: from getter */
    public final boolean getPace() {
        return this.pace;
    }

    /* renamed from: copy-XO-JAsU, reason: not valid java name */
    public final Trace m104copyXOJAsU(String label, String unit, long color, List<Pair<Long, Double>> points, boolean pace) {
        Intrinsics.checkNotNullParameter(label, "label");
        Intrinsics.checkNotNullParameter(unit, "unit");
        Intrinsics.checkNotNullParameter(points, "points");
        return new Trace(label, unit, color, points, pace, null);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Trace)) {
            return false;
        }
        Trace trace = (Trace) other;
        return Intrinsics.areEqual(this.label, trace.label) && Intrinsics.areEqual(this.unit, trace.unit) && Color.equals-impl0(this.color, trace.color) && Intrinsics.areEqual(this.points, trace.points) && this.pace == trace.pace;
    }

    public int hashCode() {
        return (((((((this.label.hashCode() * 31) + this.unit.hashCode()) * 31) + Color.hashCode-impl(this.color)) * 31) + this.points.hashCode()) * 31) + Boolean.hashCode(this.pace);
    }

    public String toString() {
        return "Trace(label=" + this.label + ", unit=" + this.unit + ", color=" + Color.toString-impl(this.color) + ", points=" + this.points + ", pace=" + this.pace + ")";
    }

    private Trace(String label, String unit, long color, List<Pair<Long, Double>> list, boolean pace) {
        Intrinsics.checkNotNullParameter(label, "label");
        Intrinsics.checkNotNullParameter(unit, "unit");
        Intrinsics.checkNotNullParameter(list, "points");
        this.label = label;
        this.unit = unit;
        this.color = color;
        this.points = list;
        this.pace = pace;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ Trace(String str, String str2, long j, List list, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        boolean z2;
        if ((i & 16) == 0) {
            z2 = z;
        } else {
            z2 = false;
        }
        this(str, str2, j, list, z2, null);
    }

    /* renamed from: getColor-0d7_KjU, reason: not valid java name */
    public final long m105getColor0d7_KjU() {
        return this.color;
    }

    public final String getLabel() {
        return this.label;
    }

    public final String getUnit() {
        return this.unit;
    }

    public final boolean getPace() {
        return this.pace;
    }

    public final List<Pair<Long, Double>> getPoints() {
        return this.points;
    }
}
