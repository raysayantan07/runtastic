package explorer;

import java.util.List;
import java.util.Map;
import java.util.Set;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Model.kt */
@Metadata(d1 = {"\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\"\n\u0002\b\u001d\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B\u0087\u0001\u0012\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u0012\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n\u0012\u0014\b\u0002\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\f\u0012\u001a\b\u0002\u0010\u000f\u001a\u0014\u0012\u0004\u0012\u00020\r\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00100\u00030\f\u0012\b\b\u0002\u0010\u0011\u001a\u00020\u0012\u0012\u000e\b\u0002\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\r0\u0014¢\u0006\u0004\b\u0015\u0010\u0016J\u000f\u0010&\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u000b\u0010'\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\u000b\u0010(\u001a\u0004\u0018\u00010\bHÆ\u0003J\u000b\u0010)\u001a\u0004\u0018\u00010\nHÆ\u0003J\u0015\u0010*\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\fHÆ\u0003J\u001b\u0010+\u001a\u0014\u0012\u0004\u0012\u00020\r\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00100\u00030\fHÆ\u0003J\t\u0010,\u001a\u00020\u0012HÆ\u0003J\u000f\u0010-\u001a\b\u0012\u0004\u0012\u00020\r0\u0014HÆ\u0003J\u0089\u0001\u0010.\u001a\u00020\u00002\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00062\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\n2\u0014\b\u0002\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\f2\u001a\b\u0002\u0010\u000f\u001a\u0014\u0012\u0004\u0012\u00020\r\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00100\u00030\f2\b\b\u0002\u0010\u0011\u001a\u00020\u00122\u000e\b\u0002\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\r0\u0014HÆ\u0001J\u0013\u0010/\u001a\u00020\u00122\b\u00100\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u00101\u001a\u000202HÖ\u0001J\t\u00103\u001a\u00020\rHÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001aR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR\u0013\u0010\t\u001a\u0004\u0018\u00010\n¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001eR\u001d\u0010\u000b\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u000e0\f¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010 R#\u0010\u000f\u001a\u0014\u0012\u0004\u0012\u00020\r\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00100\u00030\f¢\u0006\b\n\u0000\u001a\u0004\b!\u0010 R\u0011\u0010\u0011\u001a\u00020\u0012¢\u0006\b\n\u0000\u001a\u0004\b\"\u0010#R\u0017\u0010\u0013\u001a\b\u0012\u0004\u0012\u00020\r0\u0014¢\u0006\b\n\u0000\u001a\u0004\b$\u0010%¨\u00064"}, d2 = {"Lexplorer/Panel;", "", "rows", "", "Lexplorer/Metric;", "run", "Lexplorer/Run;", "sleep", "Lexplorer/Sleep;", "energy", "Lexplorer/Energy;", "statistics", "", "", "Lexplorer/Stats;", "measurements", "Lexplorer/Reading;", "loading", "", "privateLabels", "", "<init>", "(Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;)V", "getRows", "()Ljava/util/List;", "getRun", "()Lexplorer/Run;", "getSleep", "()Lexplorer/Sleep;", "getEnergy", "()Lexplorer/Energy;", "getStatistics", "()Ljava/util/Map;", "getMeasurements", "getLoading", "()Z", "getPrivateLabels", "()Ljava/util/Set;", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "other", "hashCode", "", "toString", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Panel {
    private final Energy energy;
    private final boolean loading;
    private final Map<String, List<Reading>> measurements;
    private final Set<String> privateLabels;
    private final List<Metric> rows;
    private final Run run;
    private final Sleep sleep;
    private final Map<String, Stats> statistics;

    public Panel() {
        this(null, null, null, null, null, null, false, null, 255, null);
    }

    public static /* synthetic */ Panel copy$default(Panel panel, List list, Run run, Sleep sleep, Energy energy, Map map, Map map2, boolean z, Set set, int i, Object obj) {
        if ((i & 1) != 0) {
            list = panel.rows;
        }
        if ((i & 2) != 0) {
            run = panel.run;
        }
        if ((i & 4) != 0) {
            sleep = panel.sleep;
        }
        if ((i & 8) != 0) {
            energy = panel.energy;
        }
        if ((i & 16) != 0) {
            map = panel.statistics;
        }
        if ((i & 32) != 0) {
            map2 = panel.measurements;
        }
        if ((i & 64) != 0) {
            z = panel.loading;
        }
        if ((i & 128) != 0) {
            set = panel.privateLabels;
        }
        boolean z2 = z;
        Set set2 = set;
        Map map3 = map;
        Map map4 = map2;
        return panel.copy(list, run, sleep, energy, map3, map4, z2, set2);
    }

    public final List<Metric> component1() {
        return this.rows;
    }

    /* renamed from: component2, reason: from getter */
    public final Run getRun() {
        return this.run;
    }

    /* renamed from: component3, reason: from getter */
    public final Sleep getSleep() {
        return this.sleep;
    }

    /* renamed from: component4, reason: from getter */
    public final Energy getEnergy() {
        return this.energy;
    }

    public final Map<String, Stats> component5() {
        return this.statistics;
    }

    public final Map<String, List<Reading>> component6() {
        return this.measurements;
    }

    /* renamed from: component7, reason: from getter */
    public final boolean getLoading() {
        return this.loading;
    }

    public final Set<String> component8() {
        return this.privateLabels;
    }

    public final Panel copy(List<Metric> rows, Run run, Sleep sleep, Energy energy, Map<String, Stats> statistics, Map<String, ? extends List<Reading>> measurements, boolean loading, Set<String> privateLabels) {
        Intrinsics.checkNotNullParameter(rows, "rows");
        Intrinsics.checkNotNullParameter(statistics, "statistics");
        Intrinsics.checkNotNullParameter(measurements, "measurements");
        Intrinsics.checkNotNullParameter(privateLabels, "privateLabels");
        return new Panel(rows, run, sleep, energy, statistics, measurements, loading, privateLabels);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Panel)) {
            return false;
        }
        Panel panel = (Panel) other;
        return Intrinsics.areEqual(this.rows, panel.rows) && Intrinsics.areEqual(this.run, panel.run) && Intrinsics.areEqual(this.sleep, panel.sleep) && Intrinsics.areEqual(this.energy, panel.energy) && Intrinsics.areEqual(this.statistics, panel.statistics) && Intrinsics.areEqual(this.measurements, panel.measurements) && this.loading == panel.loading && Intrinsics.areEqual(this.privateLabels, panel.privateLabels);
    }

    public int hashCode() {
        return (((((((((((((this.rows.hashCode() * 31) + (this.run == null ? 0 : this.run.hashCode())) * 31) + (this.sleep == null ? 0 : this.sleep.hashCode())) * 31) + (this.energy != null ? this.energy.hashCode() : 0)) * 31) + this.statistics.hashCode()) * 31) + this.measurements.hashCode()) * 31) + Boolean.hashCode(this.loading)) * 31) + this.privateLabels.hashCode();
    }

    public String toString() {
        return "Panel(rows=" + this.rows + ", run=" + this.run + ", sleep=" + this.sleep + ", energy=" + this.energy + ", statistics=" + this.statistics + ", measurements=" + this.measurements + ", loading=" + this.loading + ", privateLabels=" + this.privateLabels + ")";
    }

    /* JADX WARN: Multi-variable type inference failed */
    public Panel(List<Metric> list, Run run, Sleep sleep, Energy energy, Map<String, Stats> map, Map<String, ? extends List<Reading>> map2, boolean loading, Set<String> set) {
        Intrinsics.checkNotNullParameter(list, "rows");
        Intrinsics.checkNotNullParameter(map, "statistics");
        Intrinsics.checkNotNullParameter(map2, "measurements");
        Intrinsics.checkNotNullParameter(set, "privateLabels");
        this.rows = list;
        this.run = run;
        this.sleep = sleep;
        this.energy = energy;
        this.statistics = map;
        this.measurements = map2;
        this.loading = loading;
        this.privateLabels = set;
    }

    public /* synthetic */ Panel(List list, Run run, Sleep sleep, Energy energy, Map map, Map map2, boolean z, Set set, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? CollectionsKt.emptyList() : list, (i & 2) != 0 ? null : run, (i & 4) != 0 ? null : sleep, (i & 8) != 0 ? null : energy, (i & 16) != 0 ? MapsKt.emptyMap() : map, (i & 32) != 0 ? MapsKt.emptyMap() : map2, (i & 64) != 0 ? false : z, (i & 128) != 0 ? SetsKt.emptySet() : set);
    }

    public final List<Metric> getRows() {
        return this.rows;
    }

    public final Run getRun() {
        return this.run;
    }

    public final Sleep getSleep() {
        return this.sleep;
    }

    public final Energy getEnergy() {
        return this.energy;
    }

    public final Map<String, Stats> getStatistics() {
        return this.statistics;
    }

    public final Map<String, List<Reading>> getMeasurements() {
        return this.measurements;
    }

    public final boolean getLoading() {
        return this.loading;
    }

    public final Set<String> getPrivateLabels() {
        return this.privateLabels;
    }
}
