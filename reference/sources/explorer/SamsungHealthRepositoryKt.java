package explorer;

import com.samsung.android.sdk.health.data.data.DataSource;
import com.samsung.android.sdk.health.data.data.HealthDataPoint;
import com.samsung.android.sdk.health.data.data.entries.ExerciseLocation;
import com.samsung.android.sdk.health.data.data.entries.ExerciseLog;
import com.samsung.android.sdk.health.data.data.entries.ExerciseSession;
import com.samsung.android.sdk.health.data.data.entries.SwimmingLog;
import com.samsung.android.sdk.health.data.request.DataType;
import java.time.Duration;
import java.time.Instant;
import java.time.ZoneOffset;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: SamsungHealthRepository.kt */
@Metadata(d1 = {"\u0000<\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\n\u0010\u0000\u001a\u00020\u0001*\u00020\u0002\u001a\u001c\u0010\u0003\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00022\u0006\u0010\u0007\u001a\u00020\bH\u0002\u001a\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000b\u001a\u001a\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000b2\n\u0010\u0012\u001a\u00060\u0013j\u0002`\u0014\"\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\n¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\r¨\u0006\u0015"}, d2 = {"origin", "Lexplorer/Origin;", "Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;", "runDto", "Lexplorer/Run;", "Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;", "p", "location", "", "sections", "", "", "getSections", "()Ljava/util/List;", "missing", "Lexplorer/Metric;", "label", "errorRow", "e", "Ljava/lang/Exception;", "Lkotlin/Exception;", "app_debug"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class SamsungHealthRepositoryKt {
    private static final List<String> sections = CollectionsKt.listOf(new String[]{"Today", "Run", "Exercise log", "GPS", "Graphs", "Sleep", "Energy Score", "Recovery", "Advanced", "History"});

    public static final Origin origin(HealthDataPoint $this$origin) {
        Intrinsics.checkNotNullParameter($this$origin, "<this>");
        String uid = $this$origin.getUid();
        DataSource dataSource = $this$origin.getDataSource();
        String appId = dataSource != null ? dataSource.getAppId() : null;
        DataSource dataSource2 = $this$origin.getDataSource();
        String deviceId = dataSource2 != null ? dataSource2.getDeviceId() : null;
        ZoneOffset zoneOffset = $this$origin.getZoneOffset();
        return new Origin(uid, appId, deviceId, zoneOffset != null ? zoneOffset.toString() : null, $this$origin.getUpdateTime(), $this$origin.getClientDataId(), $this$origin.getClientVersion());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Run runDto(ExerciseSession $this$runDto, HealthDataPoint p, boolean location) {
        String str;
        Double dValueOf;
        String str2;
        Origin origin;
        Double dValueOf2;
        Double d;
        Double dValueOf3;
        Double d2;
        Double dValueOf4;
        Double d3;
        Double dValueOf5;
        Double d4;
        Double dValueOf6;
        Double d5;
        Double dValueOf7;
        Double d6;
        Double dValueOf8;
        Double d7;
        Double dValueOf9;
        Double d8;
        Double dValueOf10;
        Double d9;
        Double dValueOf11;
        Double d10;
        Double dValueOf12;
        Double d11;
        Double dValueOf13;
        Double d12;
        Double dValueOf14;
        Double d13;
        Double dValueOf15;
        Double d14;
        Double dValueOf16;
        Double d15;
        Double dValueOf17;
        Double d16;
        Double dValueOf18;
        Double d17;
        Double dValueOf19;
        String str3;
        String str4;
        ArrayList arrayList;
        ArrayList arrayList2;
        ArrayList arrayList3;
        Iterable route;
        double d18;
        Double dValueOf20;
        Double d19;
        Double dValueOf21;
        Iterable iterable;
        Iterable iterable2;
        int i;
        Double dValueOf22;
        Origin origin2 = origin(p);
        String strName = $this$runDto.getExerciseType().name();
        String customTitle = $this$runDto.getCustomTitle();
        if (customTitle == null) {
            customTitle = (String) p.getValue(DataType.ExerciseType.CUSTOM_TITLE);
        }
        String comment = $this$runDto.getComment();
        Instant startTime = $this$runDto.getStartTime();
        Instant endTime = $this$runDto.getEndTime();
        Duration duration = $this$runDto.getDuration();
        Double dValueOf23 = $this$runDto.getDistance() != null ? Double.valueOf(r8.floatValue()) : null;
        double calories = $this$runDto.getCalories();
        Integer count = $this$runDto.getCount();
        String strName2 = $this$runDto.getCountType().name();
        Double dValueOf24 = $this$runDto.getMeanSpeed() != null ? Double.valueOf(r14.floatValue()) : null;
        if ($this$runDto.getMaxSpeed() != null) {
            str = strName2;
            dValueOf = Double.valueOf(r15.floatValue());
        } else {
            str = strName2;
            dValueOf = null;
        }
        if ($this$runDto.getMeanHeartRate() != null) {
            str2 = customTitle;
            origin = origin2;
            dValueOf2 = Double.valueOf(r13.floatValue());
        } else {
            str2 = customTitle;
            origin = origin2;
            dValueOf2 = null;
        }
        if ($this$runDto.getMinHeartRate() != null) {
            d = dValueOf2;
            dValueOf3 = Double.valueOf(r1.floatValue());
        } else {
            d = dValueOf2;
            dValueOf3 = null;
        }
        if ($this$runDto.getMaxHeartRate() != null) {
            d2 = dValueOf3;
            dValueOf4 = Double.valueOf(r1.floatValue());
        } else {
            d2 = dValueOf3;
            dValueOf4 = null;
        }
        if ($this$runDto.getMeanCadence() != null) {
            d3 = dValueOf4;
            dValueOf5 = Double.valueOf(r1.floatValue());
        } else {
            d3 = dValueOf4;
            dValueOf5 = null;
        }
        if ($this$runDto.getMaxCadence() != null) {
            d4 = dValueOf5;
            dValueOf6 = Double.valueOf(r1.floatValue());
        } else {
            d4 = dValueOf5;
            dValueOf6 = null;
        }
        if ($this$runDto.getMeanPower() != null) {
            d5 = dValueOf6;
            dValueOf7 = Double.valueOf(r1.floatValue());
        } else {
            d5 = dValueOf6;
            dValueOf7 = null;
        }
        if ($this$runDto.getMaxPower() != null) {
            d6 = dValueOf7;
            dValueOf8 = Double.valueOf(r1.floatValue());
        } else {
            d6 = dValueOf7;
            dValueOf8 = null;
        }
        if ($this$runDto.getMinAltitude() != null) {
            d7 = dValueOf8;
            dValueOf9 = Double.valueOf(r1.floatValue());
        } else {
            d7 = dValueOf8;
            dValueOf9 = null;
        }
        if ($this$runDto.getMaxAltitude() != null) {
            d8 = dValueOf9;
            dValueOf10 = Double.valueOf(r1.floatValue());
        } else {
            d8 = dValueOf9;
            dValueOf10 = null;
        }
        if ($this$runDto.getAltitudeGain() != null) {
            d9 = dValueOf10;
            dValueOf11 = Double.valueOf(r1.floatValue());
        } else {
            d9 = dValueOf10;
            dValueOf11 = null;
        }
        if ($this$runDto.getAltitudeLoss() != null) {
            d10 = dValueOf11;
            dValueOf12 = Double.valueOf(r1.floatValue());
        } else {
            d10 = dValueOf11;
            dValueOf12 = null;
        }
        if ($this$runDto.getInclineDistance() != null) {
            d11 = dValueOf12;
            dValueOf13 = Double.valueOf(r1.floatValue());
        } else {
            d11 = dValueOf12;
            dValueOf13 = null;
        }
        if ($this$runDto.getDeclineDistance() != null) {
            d12 = dValueOf13;
            dValueOf14 = Double.valueOf(r1.floatValue());
        } else {
            d12 = dValueOf13;
            dValueOf14 = null;
        }
        if ($this$runDto.getVo2Max() != null) {
            d13 = dValueOf14;
            dValueOf15 = Double.valueOf(r1.floatValue());
        } else {
            d13 = dValueOf14;
            dValueOf15 = null;
        }
        if ($this$runDto.getMeanRpm() != null) {
            d14 = dValueOf15;
            dValueOf16 = Double.valueOf(r1.floatValue());
        } else {
            d14 = dValueOf15;
            dValueOf16 = null;
        }
        if ($this$runDto.getMaxRpm() != null) {
            d15 = dValueOf16;
            dValueOf17 = Double.valueOf(r1.floatValue());
        } else {
            d15 = dValueOf16;
            dValueOf17 = null;
        }
        if ($this$runDto.getMeanCalorieBurnRate() != null) {
            d16 = dValueOf17;
            dValueOf18 = Double.valueOf(r1.floatValue());
        } else {
            d16 = dValueOf17;
            dValueOf18 = null;
        }
        if ($this$runDto.getMaxCalorieBurnRate() != null) {
            d17 = dValueOf18;
            dValueOf19 = Double.valueOf(r1.floatValue());
        } else {
            d17 = dValueOf18;
            dValueOf19 = null;
        }
        SwimmingLog swimmingLog = $this$runDto.getSwimmingLog();
        String string = swimmingLog != null ? swimmingLog.toString() : null;
        Iterable log = $this$runDto.getLog();
        Double d20 = dValueOf19;
        if (log == null) {
            str3 = string;
            str4 = strName;
            arrayList = null;
        } else {
            Iterable iterable3 = log;
            str3 = string;
            str4 = strName;
            Collection arrayList4 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterable3, 10));
            Iterable<ExerciseLog> iterable4 = iterable3;
            int i2 = 0;
            for (ExerciseLog exerciseLog : iterable4) {
                Instant timestamp = exerciseLog.getTimestamp();
                if (exerciseLog.getHeartRate() != null) {
                    iterable = iterable3;
                    iterable2 = iterable4;
                    i = i2;
                    dValueOf22 = Double.valueOf(r46.floatValue());
                } else {
                    iterable = iterable3;
                    iterable2 = iterable4;
                    i = i2;
                    dValueOf22 = null;
                }
                arrayList4.add(new Sample(timestamp, dValueOf22, exerciseLog.getCadence() != null ? Double.valueOf(r0.floatValue()) : null, exerciseLog.getSpeed() != null ? Double.valueOf(r0.floatValue()) : null, exerciseLog.getPower() != null ? Double.valueOf(r0.floatValue()) : null, exerciseLog.getCount()));
                iterable3 = iterable;
                iterable4 = iterable2;
                i2 = i;
            }
            arrayList = (List) arrayList4;
        }
        if (!location || (route = $this$runDto.getRoute()) == null) {
            arrayList2 = arrayList;
            arrayList3 = null;
        } else {
            Iterable<ExerciseLocation> iterable5 = route;
            int i3 = 0;
            arrayList2 = arrayList;
            Collection arrayList5 = new ArrayList(CollectionsKt.collectionSizeOrDefault(iterable5, 10));
            for (ExerciseLocation exerciseLocation : iterable5) {
                Instant timestamp2 = exerciseLocation.getTimestamp();
                Iterable iterable6 = iterable5;
                int i4 = i3;
                double latitude = exerciseLocation.getLatitude();
                double longitude = exerciseLocation.getLongitude();
                if (exerciseLocation.getAltitude() != null) {
                    d18 = longitude;
                    dValueOf20 = Double.valueOf(r48.floatValue());
                } else {
                    d18 = longitude;
                    dValueOf20 = null;
                }
                if (exerciseLocation.getAccuracy() != null) {
                    d19 = dValueOf20;
                    dValueOf21 = Double.valueOf(r2.floatValue());
                } else {
                    d19 = dValueOf20;
                    dValueOf21 = null;
                }
                arrayList5.add(new Fix(timestamp2, latitude, d18, d19, dValueOf21));
                iterable5 = iterable6;
                i3 = i4;
            }
            arrayList3 = (List) arrayList5;
        }
        return new Run(origin, str4, str2, comment, startTime, endTime, duration, dValueOf23, calories, count, str, dValueOf24, dValueOf, d, d2, d3, d4, d5, d6, d7, d8, d9, d10, d11, d12, d13, d14, d15, d16, d17, d20, str3, arrayList2, arrayList3);
    }

    public static final List<String> getSections() {
        return sections;
    }

    public static final Metric missing(String label) {
        Intrinsics.checkNotNullParameter(label, "label");
        return new Metric(label, "Permission missing", Status.DENIED);
    }

    public static final Metric errorRow(String label, Exception e) {
        Intrinsics.checkNotNullParameter(label, "label");
        Intrinsics.checkNotNullParameter(e, "e");
        return new Metric(label, SamsungHealthManagerKt.failure(e), Status.ERROR);
    }
}
