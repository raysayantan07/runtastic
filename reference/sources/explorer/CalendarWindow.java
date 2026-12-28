package explorer;

import java.time.Instant;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* compiled from: CalendarRun.kt */
@Metadata(d1 = {"\u0000H\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\r\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0010\u001e\n\u0000\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ+\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00172\n\b\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u00152\n\b\u0002\u0010\u0019\u001a\u0004\u0018\u00010\u001a¢\u0006\u0002\u0010\u001bJ.\u0010\u001c\u001a\u001c\u0012\f\u0012\n \u000f*\u0004\u0018\u00010\u001e0\u001e\u0012\n\u0012\b\u0012\u0004\u0012\u00020\u00170\u001f0\u001d2\f\u0010 \u001a\b\u0012\u0004\u0012\u00020\u00170!R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0019\u0010\u000e\u001a\n \u000f*\u0004\u0018\u00010\u00070\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0019\u0010\u0012\u001a\n \u000f*\u0004\u0018\u00010\u00070\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0011¨\u0006\""}, d2 = {"Lexplorer/CalendarWindow;", "", "month", "Ljava/time/YearMonth;", "zone", "Ljava/time/ZoneId;", "now", "Ljava/time/Instant;", "<init>", "(Ljava/time/YearMonth;Ljava/time/ZoneId;Ljava/time/Instant;)V", "getMonth", "()Ljava/time/YearMonth;", "getZone", "()Ljava/time/ZoneId;", "start", "kotlin.jvm.PlatformType", "getStart", "()Ljava/time/Instant;", "end", "getEnd", "includes", "", "ref", "Lexplorer/SessionRef;", "autoDetected", "title", "", "(Lexplorer/SessionRef;Ljava/lang/Boolean;Ljava/lang/String;)Z", "days", "", "Ljava/time/LocalDate;", "", "refs", "", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final class CalendarWindow {
    private final Instant end;
    private final YearMonth month;
    private final Instant start;
    private final ZoneId zone;

    public CalendarWindow(YearMonth month, ZoneId zone, Instant now) {
        Intrinsics.checkNotNullParameter(month, "month");
        Intrinsics.checkNotNullParameter(zone, "zone");
        Intrinsics.checkNotNullParameter(now, "now");
        this.month = month;
        this.zone = zone;
        this.start = this.month.atDay(1).atStartOfDay(this.zone).toInstant();
        Instant instant = this.month.plusMonths(1L).atDay(1).atStartOfDay(this.zone).toInstant();
        Intrinsics.checkNotNullExpressionValue(instant, "toInstant(...)");
        this.end = (Instant) ComparisonsKt.minOf(now, instant);
    }

    public final YearMonth getMonth() {
        return this.month;
    }

    public final ZoneId getZone() {
        return this.zone;
    }

    public final Instant getStart() {
        return this.start;
    }

    public final Instant getEnd() {
        return this.end;
    }

    public static /* synthetic */ boolean includes$default(CalendarWindow calendarWindow, SessionRef sessionRef, Boolean bool, String str, int i, Object obj) {
        if ((i & 2) != 0) {
            bool = null;
        }
        if ((i & 4) != 0) {
            str = null;
        }
        return calendarWindow.includes(sessionRef, bool, str);
    }

    public final boolean includes(SessionRef ref, Boolean autoDetected, String title) {
        Intrinsics.checkNotNullParameter(ref, "ref");
        if (ref.getStart().compareTo(this.start) < 0 || ref.getStart().compareTo(this.end) >= 0) {
            return false;
        }
        if (!ModelKt.isRun(ref.getType(), false)) {
            if (!Intrinsics.areEqual(ref.getType(), "OTHER") || Intrinsics.areEqual(autoDetected, true)) {
                return false;
            }
            if (StringsKt.equals(title != null ? StringsKt.trim(title).toString() : null, "Other workout (auto)", true)) {
                return false;
            }
        }
        return true;
    }

    public final Map<LocalDate, List<SessionRef>> days(Collection<SessionRef> refs) {
        ArrayList answer$iv$iv$iv;
        Intrinsics.checkNotNullParameter(refs, "refs");
        Collection<SessionRef> $this$filter$iv = refs;
        Collection destination$iv$iv = new ArrayList();
        for (Object element$iv$iv : $this$filter$iv) {
            SessionRef p0 = (SessionRef) element$iv$iv;
            if (includes$default(this, p0, null, null, 6, null)) {
                destination$iv$iv.add(element$iv$iv);
            }
        }
        Iterable $this$sortedByDescending$iv = CollectionsKt.distinct((List) destination$iv$iv);
        Iterable $this$groupBy$iv = CollectionsKt.sortedWith($this$sortedByDescending$iv, new Comparator() { // from class: explorer.CalendarWindow$days$$inlined$sortedByDescending$1
            /* JADX WARN: Multi-variable type inference failed */
            @Override // java.util.Comparator
            public final int compare(T t, T t2) {
                SessionRef it = (SessionRef) t2;
                SessionRef it2 = (SessionRef) t;
                return ComparisonsKt.compareValues(it.getStart(), it2.getStart());
            }
        });
        Map destination$iv$iv2 = new LinkedHashMap();
        for (Object element$iv$iv2 : $this$groupBy$iv) {
            SessionRef it = (SessionRef) element$iv$iv2;
            LocalDate localDate = it.getStart().atZone(this.zone).toLocalDate();
            Object value$iv$iv$iv = destination$iv$iv2.get(localDate);
            if (value$iv$iv$iv == null) {
                answer$iv$iv$iv = new ArrayList();
                destination$iv$iv2.put(localDate, answer$iv$iv$iv);
            } else {
                answer$iv$iv$iv = value$iv$iv$iv;
            }
            List list$iv$iv = (List) answer$iv$iv$iv;
            list$iv$iv.add(element$iv$iv2);
        }
        return destination$iv$iv2;
    }
}
