package explorer;

import java.time.Instant;
import java.time.ZoneId;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Reports.kt */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u001e\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001Bk\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005\u0012\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\t\u0012\b\b\u0002\u0010\u000b\u001a\u00020\u0006\u0012\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r\u0012\b\b\u0002\u0010\u000e\u001a\u00020\u000f\u0012\b\b\u0002\u0010\u0010\u001a\u00020\u000f\u0012\b\b\u0002\u0010\u0011\u001a\u00020\u000f¢\u0006\u0004\b\u0012\u0010\u0013J\t\u0010\"\u001a\u00020\u0003HÆ\u0003J\u0015\u0010#\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005HÆ\u0003J\u000f\u0010$\u001a\b\u0012\u0004\u0012\u00020\n0\tHÆ\u0003J\t\u0010%\u001a\u00020\u0006HÆ\u0003J\u000b\u0010&\u001a\u0004\u0018\u00010\rHÆ\u0003J\t\u0010'\u001a\u00020\u000fHÆ\u0003J\t\u0010(\u001a\u00020\u000fHÆ\u0003J\t\u0010)\u001a\u00020\u000fHÆ\u0003Jm\u0010*\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\u0014\b\u0002\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u00052\u000e\b\u0002\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\t2\b\b\u0002\u0010\u000b\u001a\u00020\u00062\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r2\b\b\u0002\u0010\u000e\u001a\u00020\u000f2\b\b\u0002\u0010\u0010\u001a\u00020\u000f2\b\b\u0002\u0010\u0011\u001a\u00020\u000fHÆ\u0001J\u0013\u0010+\u001a\u00020\u000f2\b\u0010,\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010-\u001a\u00020.HÖ\u0001J\t\u0010/\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u001d\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0006\u0012\u0004\u0012\u00020\u00070\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0017\u0010\b\u001a\b\u0012\u0004\u0012\u00020\n0\t¢\u0006\b\n\u0000\u001a\u0004\b\u0018\u0010\u0019R\u0011\u0010\u000b\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u001a\u0010\u001bR\u0013\u0010\f\u001a\u0004\u0018\u00010\r¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001dR\u0011\u0010\u000e\u001a\u00020\u000f¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001fR\u0011\u0010\u0010\u001a\u00020\u000f¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u001fR\u0011\u0010\u0011\u001a\u00020\u000f¢\u0006\b\n\u0000\u001a\u0004\b!\u0010\u001f¨\u00060"}, d2 = {"Lexplorer/Snapshot;", "", "connection", "Lexplorer/Connection;", "panels", "", "", "Lexplorer/Panel;", "queries", "", "Lexplorer/Query;", "zone", "lastRefresh", "Ljava/time/Instant;", "busy", "", "scanning", "outdoor", "<init>", "(Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZ)V", "getConnection", "()Lexplorer/Connection;", "getPanels", "()Ljava/util/Map;", "getQueries", "()Ljava/util/List;", "getZone", "()Ljava/lang/String;", "getLastRefresh", "()Ljava/time/Instant;", "getBusy", "()Z", "getScanning", "getOutdoor", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "other", "hashCode", "", "toString", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Snapshot {
    private final boolean busy;
    private final Connection connection;
    private final Instant lastRefresh;
    private final boolean outdoor;
    private final Map<String, Panel> panels;
    private final List<Query> queries;
    private final boolean scanning;
    private final String zone;

    public Snapshot() {
        this(null, null, null, null, null, false, false, false, 255, null);
    }

    public static /* synthetic */ Snapshot copy$default(Snapshot snapshot, Connection connection, Map map, List list, String str, Instant instant, boolean z, boolean z2, boolean z3, int i, Object obj) {
        if ((i & 1) != 0) {
            connection = snapshot.connection;
        }
        if ((i & 2) != 0) {
            map = snapshot.panels;
        }
        if ((i & 4) != 0) {
            list = snapshot.queries;
        }
        if ((i & 8) != 0) {
            str = snapshot.zone;
        }
        if ((i & 16) != 0) {
            instant = snapshot.lastRefresh;
        }
        if ((i & 32) != 0) {
            z = snapshot.busy;
        }
        if ((i & 64) != 0) {
            z2 = snapshot.scanning;
        }
        if ((i & 128) != 0) {
            z3 = snapshot.outdoor;
        }
        boolean z4 = z2;
        boolean z5 = z3;
        Instant instant2 = instant;
        boolean z6 = z;
        return snapshot.copy(connection, map, list, str, instant2, z6, z4, z5);
    }

    /* renamed from: component1, reason: from getter */
    public final Connection getConnection() {
        return this.connection;
    }

    public final Map<String, Panel> component2() {
        return this.panels;
    }

    public final List<Query> component3() {
        return this.queries;
    }

    /* renamed from: component4, reason: from getter */
    public final String getZone() {
        return this.zone;
    }

    /* renamed from: component5, reason: from getter */
    public final Instant getLastRefresh() {
        return this.lastRefresh;
    }

    /* renamed from: component6, reason: from getter */
    public final boolean getBusy() {
        return this.busy;
    }

    /* renamed from: component7, reason: from getter */
    public final boolean getScanning() {
        return this.scanning;
    }

    /* renamed from: component8, reason: from getter */
    public final boolean getOutdoor() {
        return this.outdoor;
    }

    public final Snapshot copy(Connection connection, Map<String, Panel> panels, List<Query> queries, String zone, Instant lastRefresh, boolean busy, boolean scanning, boolean outdoor) {
        Intrinsics.checkNotNullParameter(connection, "connection");
        Intrinsics.checkNotNullParameter(panels, "panels");
        Intrinsics.checkNotNullParameter(queries, "queries");
        Intrinsics.checkNotNullParameter(zone, "zone");
        return new Snapshot(connection, panels, queries, zone, lastRefresh, busy, scanning, outdoor);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Snapshot)) {
            return false;
        }
        Snapshot snapshot = (Snapshot) other;
        return Intrinsics.areEqual(this.connection, snapshot.connection) && Intrinsics.areEqual(this.panels, snapshot.panels) && Intrinsics.areEqual(this.queries, snapshot.queries) && Intrinsics.areEqual(this.zone, snapshot.zone) && Intrinsics.areEqual(this.lastRefresh, snapshot.lastRefresh) && this.busy == snapshot.busy && this.scanning == snapshot.scanning && this.outdoor == snapshot.outdoor;
    }

    public int hashCode() {
        return (((((((((((((this.connection.hashCode() * 31) + this.panels.hashCode()) * 31) + this.queries.hashCode()) * 31) + this.zone.hashCode()) * 31) + (this.lastRefresh == null ? 0 : this.lastRefresh.hashCode())) * 31) + Boolean.hashCode(this.busy)) * 31) + Boolean.hashCode(this.scanning)) * 31) + Boolean.hashCode(this.outdoor);
    }

    public String toString() {
        return "Snapshot(connection=" + this.connection + ", panels=" + this.panels + ", queries=" + this.queries + ", zone=" + this.zone + ", lastRefresh=" + this.lastRefresh + ", busy=" + this.busy + ", scanning=" + this.scanning + ", outdoor=" + this.outdoor + ")";
    }

    public Snapshot(Connection connection, Map<String, Panel> map, List<Query> list, String zone, Instant lastRefresh, boolean busy, boolean scanning, boolean outdoor) {
        Intrinsics.checkNotNullParameter(connection, "connection");
        Intrinsics.checkNotNullParameter(map, "panels");
        Intrinsics.checkNotNullParameter(list, "queries");
        Intrinsics.checkNotNullParameter(zone, "zone");
        this.connection = connection;
        this.panels = map;
        this.queries = list;
        this.zone = zone;
        this.lastRefresh = lastRefresh;
        this.busy = busy;
        this.scanning = scanning;
        this.outdoor = outdoor;
    }

    public /* synthetic */ Snapshot(Connection connection, Map map, List list, String str, Instant instant, boolean z, boolean z2, boolean z3, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? new Connection(null, null, null, null, null, null, 63, null) : connection, (i & 2) != 0 ? MapsKt.emptyMap() : map, (i & 4) != 0 ? CollectionsKt.emptyList() : list, (i & 8) != 0 ? ZoneId.systemDefault().getId() : str, (i & 16) != 0 ? null : instant, (i & 32) != 0 ? false : z, (i & 64) != 0 ? false : z2, (i & 128) == 0 ? z3 : false);
    }

    public final Connection getConnection() {
        return this.connection;
    }

    public final Map<String, Panel> getPanels() {
        return this.panels;
    }

    public final List<Query> getQueries() {
        return this.queries;
    }

    public final String getZone() {
        return this.zone;
    }

    public final Instant getLastRefresh() {
        return this.lastRefresh;
    }

    public final boolean getBusy() {
        return this.busy;
    }

    public final boolean getScanning() {
        return this.scanning;
    }

    public final boolean getOutdoor() {
        return this.outdoor;
    }
}
