package explorer;

import java.time.Duration;
import java.util.ArrayList;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.collections.SetsKt;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Reports.kt */
@Metadata(d1 = {"\u0000*\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\n\u0010\u0000\u001a\u00020\u0001*\u00020\u0002\u001a\u0012\u0010\u0003\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0004\u001a\u00020\u0005\u001a\u0010\u0010\u0000\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006*\u00020\b\u001a\n\u0010\t\u001a\u00020\n*\u00020\n\u001a\n\u0010\t\u001a\u00020\u000b*\u00020\u000b¨\u0006\f"}, d2 = {"report", "Lexplorer/Panel;", "Lexplorer/Run;", "gpsReport", "granted", "", "", "Lexplorer/Metric;", "Lexplorer/Sleep;", "redacted", "Lexplorer/Origin;", "Lexplorer/Snapshot;", "core"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final class ReportsKt {
    public static final Panel report(Run $this$report) {
        Double meters;
        Intrinsics.checkNotNullParameter($this$report, "<this>");
        Duration elapsed = Duration.between($this$report.getStart(), $this$report.getEnd());
        String length = (!Intrinsics.areEqual($this$report.getCountType(), "STRIDE") || $this$report.getCount() == null || $this$report.getCount().intValue() <= 0 || (meters = $this$report.getMeters()) == null) ? null : ModelKt.f(meters.doubleValue() / $this$report.getCount().intValue());
        Metric[] metricArr = new Metric[41];
        metricArr[0] = ModelKt.direct("Record ID", $this$report.getOrigin().getUid());
        metricArr[1] = ModelKt.direct("Exercise", $this$report.getType());
        metricArr[2] = ModelKt.direct("Title", $this$report.getTitle());
        metricArr[3] = ModelKt.direct("Source app", $this$report.getOrigin().getApp());
        metricArr[4] = ModelKt.direct("Device ID", $this$report.getOrigin().getDeviceId());
        metricArr[5] = ModelKt.direct("Source offset", $this$report.getOrigin().getOffset());
        metricArr[6] = ModelKt.direct("Start", ModelKt.local$default($this$report.getStart(), null, 1, null));
        metricArr[7] = ModelKt.direct("End", ModelKt.local$default($this$report.getEnd(), null, 1, null));
        metricArr[8] = ModelKt.direct("Exercise duration", $this$report.getDuration());
        metricArr[9] = ModelKt.calc("Elapsed", elapsed);
        metricArr[10] = ModelKt.calc("Elapsed − exercise", elapsed.minus($this$report.getDuration()));
        metricArr[11] = ModelKt.calc("Distance (km)", ModelKt.km($this$report.getMeters()));
        metricArr[12] = ModelKt.direct("Energy (kcal)", Double.valueOf($this$report.getKcal()));
        metricArr[13] = ModelKt.direct("Count type", $this$report.getCountType());
        metricArr[14] = ModelKt.direct("Movement count", $this$report.getCount());
        metricArr[15] = ModelKt.unsupported("Explicit step count");
        metricArr[16] = ModelKt.direct("Comments", $this$report.getComment());
        Double meanSpeed = $this$report.getMeanSpeed();
        metricArr[17] = ModelKt.calc("Mean speed (km/h)", meanSpeed != null ? ModelKt.f(meanSpeed.doubleValue() * 3.6d) : null);
        Double maxSpeed = $this$report.getMaxSpeed();
        metricArr[18] = ModelKt.calc("Peak speed (km/h)", maxSpeed != null ? ModelKt.f(maxSpeed.doubleValue() * 3.6d) : null);
        metricArr[19] = ModelKt.calc("Mean pace (min/km)", ModelKt.paceLabel($this$report.getMeanSpeed()));
        metricArr[20] = ModelKt.calc("Peak speed pace (min/km)", ModelKt.paceLabel($this$report.getMaxSpeed()));
        metricArr[21] = ModelKt.direct("Mean HR (bpm)", $this$report.getMeanHr());
        metricArr[22] = ModelKt.direct("Min HR (bpm)", $this$report.getMinHr());
        metricArr[23] = ModelKt.direct("Peak HR (bpm)", $this$report.getMaxHr());
        metricArr[24] = ModelKt.direct("Mean cadence (/min)", $this$report.getMeanCadence());
        metricArr[25] = ModelKt.direct("Peak cadence (/min)", $this$report.getMaxCadence());
        metricArr[26] = ModelKt.direct("Mean power (W)", $this$report.getMeanPower());
        metricArr[27] = ModelKt.direct("Peak power (W)", $this$report.getMaxPower());
        metricArr[28] = new Metric("Estimated m/step if STRIDE counts steps", length, length == null ? Status.EMPTY : Status.ESTIMATED);
        metricArr[29] = ModelKt.direct("Min altitude (m)", $this$report.getMinAltitude());
        metricArr[30] = ModelKt.direct("Max altitude (m)", $this$report.getMaxAltitude());
        metricArr[31] = ModelKt.direct("Gain (m)", $this$report.getGain());
        metricArr[32] = ModelKt.direct("Loss (m)", $this$report.getLoss());
        metricArr[33] = ModelKt.direct("Incline (m)", $this$report.getIncline());
        metricArr[34] = ModelKt.direct("Decline (m)", $this$report.getDecline());
        metricArr[35] = ModelKt.direct("VO₂ max", $this$report.getVo2Max());
        metricArr[36] = ModelKt.direct("Mean RPM", $this$report.getMeanRpm());
        metricArr[37] = ModelKt.direct("Peak RPM", $this$report.getMaxRpm());
        metricArr[38] = ModelKt.direct("Mean calorie burn rate", $this$report.getMeanCalorieBurnRate());
        metricArr[39] = ModelKt.direct("Peak calorie burn rate", $this$report.getMaxCalorieBurnRate());
        metricArr[40] = ModelKt.direct("Swimming log", $this$report.getSwimmingLog());
        return new Panel(CollectionsKt.listOf(metricArr), $this$report, null, null, null, null, false, SetsKt.setOf(new String[]{"Record ID", "Title", "Device ID", "Comments", "Swimming log"}), 124, null);
    }

    /* JADX WARN: Removed duplicated region for block: B:95:0x02b0  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final explorer.Panel gpsReport(explorer.Run r19, boolean r20) {
        /*
            Method dump skipped, instructions count: 796
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.ReportsKt.gpsReport(explorer.Run, boolean):explorer.Panel");
    }

    public static final List<Metric> report(Sleep $this$report) {
        Intrinsics.checkNotNullParameter($this$report, "<this>");
        char c = 3;
        Iterable phases = CollectionsKt.listOf(new String[]{"LIGHT", "DEEP", "REM"});
        Iterable $this$mapNotNull$iv = phases;
        Collection destination$iv$iv = new ArrayList();
        for (Object element$iv$iv$iv : $this$mapNotNull$iv) {
            char c2 = c;
            Double dMinutes = ModelKt.minutes($this$report, (String) element$iv$iv$iv);
            if (dMinutes != null) {
                destination$iv$iv.add(dMinutes);
            }
            c = c2;
        }
        char c3 = c;
        List it = (List) destination$iv$iv;
        if (it.isEmpty()) {
            it = null;
        }
        Double asleep = it != null ? Double.valueOf(CollectionsKt.sumOfDouble(it)) : null;
        long elapsed = Duration.between($this$report.getStart(), $this$report.getEnd()).toMillis();
        Metric[] metricArr = new Metric[8];
        metricArr[0] = ModelKt.direct("Sleep start", ModelKt.local$default($this$report.getStart(), null, 1, null));
        metricArr[1] = ModelKt.direct("Wake", ModelKt.local$default($this$report.getEnd(), null, 1, null));
        metricArr[2] = ModelKt.direct("Session duration", $this$report.getDuration());
        metricArr[c3] = ModelKt.direct("Record duration", $this$report.getRecordDuration());
        metricArr[4] = ModelKt.direct("Sleep score · record", $this$report.getScore());
        List<Stage> stages = $this$report.getStages();
        metricArr[5] = ModelKt.calc("Stage records", stages != null ? Integer.valueOf(stages.size()) : null);
        metricArr[6] = ModelKt.calc("Staged sleep (min)", asleep != null ? ModelKt.f(asleep.doubleValue()) : null);
        metricArr[7] = ModelKt.calc("Staged sleep efficiency (%)", (elapsed <= 0 || asleep == null) ? null : ModelKt.f(asleep.doubleValue() * (6000000.0d / elapsed)));
        List listListOf = CollectionsKt.listOf(metricArr);
        Iterable $this$map$iv = CollectionsKt.plus((Collection) phases, "AWAKE");
        Collection destination$iv$iv2 = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
        for (Object item$iv$iv : $this$map$iv) {
            String it2 = (String) item$iv$iv;
            Double asleep2 = asleep;
            String str = it2 + " (min)";
            Double dMinutes2 = ModelKt.minutes($this$report, it2);
            destination$iv$iv2.add(ModelKt.calc(str, dMinutes2 != null ? ModelKt.f(dMinutes2.doubleValue()) : null));
            asleep = asleep2;
        }
        return CollectionsKt.plus(CollectionsKt.plus(listListOf, (List) destination$iv$iv2), ModelKt.unsupported("HRV"));
    }

    public static final Origin redacted(Origin $this$redacted) {
        Intrinsics.checkNotNullParameter($this$redacted, "<this>");
        return Origin.copy$default($this$redacted, null, null, null, null, null, null, null, 90, null);
    }

    public static final Snapshot redacted(Snapshot $this$redacted) {
        Intrinsics.checkNotNullParameter($this$redacted, "<this>");
        Map $this$mapValues$iv = $this$redacted.getPanels();
        int $i$f$mapValues = 0;
        Map destination$iv$iv = new LinkedHashMap(MapsKt.mapCapacity($this$mapValues$iv.size()));
        Iterable $this$associateByTo$iv$iv$iv = $this$mapValues$iv.entrySet();
        for (Object element$iv$iv$iv : $this$associateByTo$iv$iv$iv) {
            Map.Entry it$iv$iv = (Map.Entry) element$iv$iv$iv;
            Object key = it$iv$iv.getKey();
            Panel p = (Panel) ((Map.Entry) element$iv$iv$iv).getValue();
            Iterable $this$filterNot$iv = p.getRows();
            Collection destination$iv$iv2 = new ArrayList();
            for (Object element$iv$iv : $this$filterNot$iv) {
                Map $this$mapValues$iv2 = $this$mapValues$iv;
                int $i$f$mapValues2 = $i$f$mapValues;
                if (!p.getPrivateLabels().contains(((Metric) element$iv$iv).getLabel())) {
                    destination$iv$iv2.add(element$iv$iv);
                }
                $this$mapValues$iv = $this$mapValues$iv2;
                $i$f$mapValues = $i$f$mapValues2;
            }
            Map $this$mapValues$iv3 = $this$mapValues$iv;
            int $i$f$mapValues3 = $i$f$mapValues;
            ArrayList arrayList = (List) destination$iv$iv2;
            Run it = p.getRun();
            Energy energyCopy$default = null;
            Run runCopy$default = it != null ? Run.copy$default(it, redacted(it.getOrigin()), null, null, null, null, null, null, null, 0.0d, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, null, 2147483634, 1, null) : null;
            Sleep it2 = p.getSleep();
            Sleep sleepCopy$default = it2 != null ? Sleep.copy$default(it2, null, null, null, null, null, null, redacted(it2.getOrigin()), 63, null) : null;
            Energy it3 = p.getEnergy();
            if (it3 != null) {
                energyCopy$default = Energy.copy$default(it3, null, null, null, redacted(it3.getOrigin()), 7, null);
            }
            destination$iv$iv.put(key, Panel.copy$default(p, arrayList, runCopy$default, sleepCopy$default, energyCopy$default, null, null, false, null, 240, null));
            $this$mapValues$iv = $this$mapValues$iv3;
            $i$f$mapValues = $i$f$mapValues3;
        }
        return Snapshot.copy$default($this$redacted, null, destination$iv$iv, null, null, null, false, false, false, 253, null);
    }
}
