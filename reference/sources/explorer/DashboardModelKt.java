package explorer;

import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.SetsKt;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: DashboardModel.kt */
@Metadata(d1 = {"\u0000\f\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\u001a\n\u0010\u0000\u001a\u00020\u0001*\u00020\u0002¨\u0006\u0003"}, d2 = {"diagnostics", "", "Lexplorer/Snapshot;", "app_debug"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class DashboardModelKt {
    public static final String diagnostics(Snapshot $this$diagnostics) {
        Intrinsics.checkNotNullParameter($this$diagnostics, "<this>");
        StringBuilder sb = new StringBuilder();
        int i = 0;
        sb.append("Samsung Health " + $this$diagnostics.getConnection().getHealth() + " · SDK " + $this$diagnostics.getConnection().getSdk() + " · " + $this$diagnostics.getConnection().getStatus()).append('\n');
        String error = $this$diagnostics.getConnection().getError();
        if (error != null) {
            sb.append(error).append('\n');
        }
        sb.append("Zone " + $this$diagnostics.getZone() + " · last successful read " + $this$diagnostics.getLastRefresh()).append('\n');
        sb.append("Samsung Health sync time unavailable").append('\n');
        sb.append("SDK types · EXERCISE, EXERCISE_LOCATION, HEART_RATE, SLEEP, SLEEP_GOAL, STEPS, STEPS_GOAL, ENERGY_SCORE, BLOOD_OXYGEN, BODY_COMPOSITION, SKIN_TEMPERATURE, ACTIVITY_SUMMARY, FLOORS_CLIMBED").append('\n');
        for (Map.Entry entry : $this$diagnostics.getConnection().getCheckErrors().entrySet()) {
            sb.append("Check " + entry.getKey() + " · " + entry.getValue()).append('\n');
        }
        for (Map.Entry entry2 : $this$diagnostics.getConnection().getPermissions().entrySet()) {
            sb.append(entry2.getKey() + " READ · " + (entry2.getValue().booleanValue() ? "Granted" : "Denied / not granted")).append('\n');
        }
        for (Map.Entry entry3 : $this$diagnostics.getPanels().entrySet()) {
            String key = entry3.getKey();
            Iterable rows = entry3.getValue().getRows();
            Collection arrayList = new ArrayList();
            for (Object obj : rows) {
                StringBuilder sb2 = sb;
                if (SetsKt.setOf(new Status[]{Status.ERROR, Status.UNSUPPORTED}).contains(((Metric) obj).getStatus())) {
                    arrayList.add(obj);
                }
                sb = sb2;
            }
            StringBuilder sb3 = sb;
            Iterable<Metric> iterable = (List) arrayList;
            int i2 = 0;
            for (Metric metric : iterable) {
                sb.append(key + " · " + metric.getLabel() + " · " + metric.getValue()).append('\n');
                iterable = iterable;
                i2 = i2;
                i = i;
            }
            sb = sb3;
        }
        StringBuilder sb4 = sb;
        for (Query query : $this$diagnostics.getQueries()) {
            String name = query.getName();
            String range = query.getRange();
            long ms = query.getMs();
            Object records = query.getRecords();
            if (records == null) {
                records = "—";
            }
            String error2 = query.getError();
            if (error2 == null) {
                error2 = "";
            }
            sb.append(name + " " + range + " · " + ms + " ms · " + records + " records " + error2).append('\n');
        }
        return sb4.toString();
    }
}
