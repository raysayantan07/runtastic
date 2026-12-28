package explorer;

import java.time.LocalDate;
import java.time.YearMonth;
import java.time.chrono.ChronoLocalDate;
import java.util.List;
import kotlin.Metadata;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: WorkoutCache.kt */
@Metadata(d1 = {"\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\b\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B/\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006\u0012\b\b\u0002\u0010\b\u001a\u00020\t¢\u0006\u0004\b\n\u0010\u000bJ\u0016\u0010\u0013\u001a\u00020\t2\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017J\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u001a\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006HÆ\u0003J\t\u0010\u001b\u001a\u00020\tHÆ\u0003J7\u0010\u001c\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u00062\b\b\u0002\u0010\b\u001a\u00020\tHÆ\u0001J\u0013\u0010\u001d\u001a\u00020\t2\b\u0010\u001e\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001f\u001a\u00020 HÖ\u0001J\t\u0010!\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012¨\u0006\""}, d2 = {"Lexplorer/MonthIndex;", "", "zone", "", "checked", "sessions", "", "Lexplorer/SessionRef;", "filteredAuto", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Z)V", "getZone", "()Ljava/lang/String;", "getChecked", "getSessions", "()Ljava/util/List;", "getFilteredAuto", "()Z", "fresh", "month", "Ljava/time/YearMonth;", "today", "Ljava/time/LocalDate;", "component1", "component2", "component3", "component4", "copy", "equals", "other", "hashCode", "", "toString", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class MonthIndex {
    private final String checked;
    private final boolean filteredAuto;
    private final List<SessionRef> sessions;
    private final String zone;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ MonthIndex copy$default(MonthIndex monthIndex, String str, String str2, List list, boolean z, int i, Object obj) {
        if ((i & 1) != 0) {
            str = monthIndex.zone;
        }
        if ((i & 2) != 0) {
            str2 = monthIndex.checked;
        }
        if ((i & 4) != 0) {
            list = monthIndex.sessions;
        }
        if ((i & 8) != 0) {
            z = monthIndex.filteredAuto;
        }
        return monthIndex.copy(str, str2, list, z);
    }

    /* renamed from: component1, reason: from getter */
    public final String getZone() {
        return this.zone;
    }

    /* renamed from: component2, reason: from getter */
    public final String getChecked() {
        return this.checked;
    }

    public final List<SessionRef> component3() {
        return this.sessions;
    }

    /* renamed from: component4, reason: from getter */
    public final boolean getFilteredAuto() {
        return this.filteredAuto;
    }

    public final MonthIndex copy(String zone, String checked, List<SessionRef> sessions, boolean filteredAuto) {
        Intrinsics.checkNotNullParameter(zone, "zone");
        Intrinsics.checkNotNullParameter(checked, "checked");
        Intrinsics.checkNotNullParameter(sessions, "sessions");
        return new MonthIndex(zone, checked, sessions, filteredAuto);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof MonthIndex)) {
            return false;
        }
        MonthIndex monthIndex = (MonthIndex) other;
        return Intrinsics.areEqual(this.zone, monthIndex.zone) && Intrinsics.areEqual(this.checked, monthIndex.checked) && Intrinsics.areEqual(this.sessions, monthIndex.sessions) && this.filteredAuto == monthIndex.filteredAuto;
    }

    public int hashCode() {
        return (((((this.zone.hashCode() * 31) + this.checked.hashCode()) * 31) + this.sessions.hashCode()) * 31) + Boolean.hashCode(this.filteredAuto);
    }

    public String toString() {
        return "MonthIndex(zone=" + this.zone + ", checked=" + this.checked + ", sessions=" + this.sessions + ", filteredAuto=" + this.filteredAuto + ")";
    }

    public MonthIndex(String zone, String checked, List<SessionRef> list, boolean filteredAuto) {
        Intrinsics.checkNotNullParameter(zone, "zone");
        Intrinsics.checkNotNullParameter(checked, "checked");
        Intrinsics.checkNotNullParameter(list, "sessions");
        this.zone = zone;
        this.checked = checked;
        this.sessions = list;
        this.filteredAuto = filteredAuto;
    }

    public /* synthetic */ MonthIndex(String str, String str2, List list, boolean z, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this(str, str2, list, (i & 8) != 0 ? true : z);
    }

    public final String getChecked() {
        return this.checked;
    }

    public final boolean getFilteredAuto() {
        return this.filteredAuto;
    }

    public final List<SessionRef> getSessions() {
        return this.sessions;
    }

    public final String getZone() {
        return this.zone;
    }

    public final boolean fresh(YearMonth month, LocalDate today) {
        Intrinsics.checkNotNullParameter(month, "month");
        Intrinsics.checkNotNullParameter(today, "today");
        LocalDate localDate = LocalDate.parse(this.checked);
        LocalDate localDateAtDay = month.plusMonths(1L).atDay(1);
        Intrinsics.checkNotNullExpressionValue(localDateAtDay, "atDay(...)");
        return localDate.compareTo((ChronoLocalDate) ComparisonsKt.minOf(today, localDateAtDay)) >= 0;
    }
}
