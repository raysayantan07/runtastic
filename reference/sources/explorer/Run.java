package explorer;

import java.time.Duration;
import java.time.Instant;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Model.kt */
@Metadata(d1 = {"\u0000P\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0017\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\bS\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\b\u0018\u00002\u00020\u0001BÙ\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\u0006\u0010\b\u001a\u00020\t\u0012\u0006\u0010\n\u001a\u00020\t\u0012\u0006\u0010\u000b\u001a\u00020\f\u0012\b\u0010\r\u001a\u0004\u0018\u00010\u000e\u0012\u0006\u0010\u000f\u001a\u00020\u000e\u0012\b\u0010\u0010\u001a\u0004\u0018\u00010\u0011\u0012\u0006\u0010\u0012\u001a\u00020\u0005\u0012\b\u0010\u0013\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\u0014\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\u0015\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\u0016\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\u0017\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\u0018\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\u0019\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\u001a\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\u001b\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\u001c\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\u001d\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\u001e\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\u001f\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010 \u001a\u0004\u0018\u00010\u000e\u0012\b\u0010!\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010\"\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010#\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010$\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010%\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010&\u001a\u0004\u0018\u00010\u000e\u0012\b\u0010'\u001a\u0004\u0018\u00010\u0005\u0012\u000e\u0010(\u001a\n\u0012\u0004\u0012\u00020*\u0018\u00010)\u0012\u000e\u0010+\u001a\n\u0012\u0004\u0012\u00020,\u0018\u00010)¢\u0006\u0004\b-\u0010.J\t\u0010[\u001a\u00020\u0003HÆ\u0003J\t\u0010\\\u001a\u00020\u0005HÆ\u0003J\u000b\u0010]\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u000b\u0010^\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\t\u0010_\u001a\u00020\tHÆ\u0003J\t\u0010`\u001a\u00020\tHÆ\u0003J\t\u0010a\u001a\u00020\fHÆ\u0003J\u0010\u0010b\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\t\u0010c\u001a\u00020\u000eHÆ\u0003J\u0010\u0010d\u001a\u0004\u0018\u00010\u0011HÆ\u0003¢\u0006\u0002\u0010@J\t\u0010e\u001a\u00020\u0005HÆ\u0003J\u0010\u0010f\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010g\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010h\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010i\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010j\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010k\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010l\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010m\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010n\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010o\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010p\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010q\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010r\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010s\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010t\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010u\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010v\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010w\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010x\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u0010\u0010y\u001a\u0004\u0018\u00010\u000eHÆ\u0003¢\u0006\u0002\u0010;J\u000b\u0010z\u001a\u0004\u0018\u00010\u0005HÆ\u0003J\u0011\u0010{\u001a\n\u0012\u0004\u0012\u00020*\u0018\u00010)HÆ\u0003J\u0011\u0010|\u001a\n\u0012\u0004\u0012\u00020,\u0018\u00010)HÆ\u0003J¤\u0003\u0010}\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\t2\b\b\u0002\u0010\u000b\u001a\u00020\f2\n\b\u0002\u0010\r\u001a\u0004\u0018\u00010\u000e2\b\b\u0002\u0010\u000f\u001a\u00020\u000e2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00052\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\u0016\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\u0017\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\u0019\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\u001b\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\u001d\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\u001e\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\u001f\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010 \u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010!\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010\"\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010#\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010$\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010%\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010&\u001a\u0004\u0018\u00010\u000e2\n\b\u0002\u0010'\u001a\u0004\u0018\u00010\u00052\u0010\b\u0002\u0010(\u001a\n\u0012\u0004\u0012\u00020*\u0018\u00010)2\u0010\b\u0002\u0010+\u001a\n\u0012\u0004\u0012\u00020,\u0018\u00010)HÆ\u0001¢\u0006\u0002\u0010~J\u0015\u0010\u007f\u001a\u00030\u0080\u00012\t\u0010\u0081\u0001\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\n\u0010\u0082\u0001\u001a\u00020\u0011HÖ\u0001J\n\u0010\u0083\u0001\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b/\u00100R\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b1\u00102R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b3\u00102R\u0013\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b4\u00102R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b5\u00106R\u0011\u0010\n\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b7\u00106R\u0011\u0010\u000b\u001a\u00020\f¢\u0006\b\n\u0000\u001a\u0004\b8\u00109R\u0015\u0010\r\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\b:\u0010;R\u0011\u0010\u000f\u001a\u00020\u000e¢\u0006\b\n\u0000\u001a\u0004\b=\u0010>R\u0015\u0010\u0010\u001a\u0004\u0018\u00010\u0011¢\u0006\n\n\u0002\u0010A\u001a\u0004\b?\u0010@R\u0011\u0010\u0012\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\bB\u00102R\u0015\u0010\u0013\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bC\u0010;R\u0015\u0010\u0014\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bD\u0010;R\u0015\u0010\u0015\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bE\u0010;R\u0015\u0010\u0016\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bF\u0010;R\u0015\u0010\u0017\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bG\u0010;R\u0015\u0010\u0018\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bH\u0010;R\u0015\u0010\u0019\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bI\u0010;R\u0015\u0010\u001a\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bJ\u0010;R\u0015\u0010\u001b\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bK\u0010;R\u0015\u0010\u001c\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bL\u0010;R\u0015\u0010\u001d\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bM\u0010;R\u0015\u0010\u001e\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bN\u0010;R\u0015\u0010\u001f\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bO\u0010;R\u0015\u0010 \u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bP\u0010;R\u0015\u0010!\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bQ\u0010;R\u0015\u0010\"\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bR\u0010;R\u0015\u0010#\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bS\u0010;R\u0015\u0010$\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bT\u0010;R\u0015\u0010%\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bU\u0010;R\u0015\u0010&\u001a\u0004\u0018\u00010\u000e¢\u0006\n\n\u0002\u0010<\u001a\u0004\bV\u0010;R\u0013\u0010'\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\bW\u00102R\u0019\u0010(\u001a\n\u0012\u0004\u0012\u00020*\u0018\u00010)¢\u0006\b\n\u0000\u001a\u0004\bX\u0010YR\u0019\u0010+\u001a\n\u0012\u0004\u0012\u00020,\u0018\u00010)¢\u0006\b\n\u0000\u001a\u0004\bZ\u0010Y¨\u0006\u0084\u0001"}, d2 = {"Lexplorer/Run;", "", "origin", "Lexplorer/Origin;", "type", "", "title", "comment", "start", "Ljava/time/Instant;", "end", "duration", "Ljava/time/Duration;", "meters", "", "kcal", "count", "", "countType", "meanSpeed", "maxSpeed", "meanHr", "minHr", "maxHr", "meanCadence", "maxCadence", "meanPower", "maxPower", "minAltitude", "maxAltitude", "gain", "loss", "incline", "decline", "vo2Max", "meanRpm", "maxRpm", "meanCalorieBurnRate", "maxCalorieBurnRate", "swimmingLog", "log", "", "Lexplorer/Sample;", "route", "Lexplorer/Fix;", "<init>", "(Lexplorer/Origin;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/lang/Double;DLjava/lang/Integer;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V", "getOrigin", "()Lexplorer/Origin;", "getType", "()Ljava/lang/String;", "getTitle", "getComment", "getStart", "()Ljava/time/Instant;", "getEnd", "getDuration", "()Ljava/time/Duration;", "getMeters", "()Ljava/lang/Double;", "Ljava/lang/Double;", "getKcal", "()D", "getCount", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getCountType", "getMeanSpeed", "getMaxSpeed", "getMeanHr", "getMinHr", "getMaxHr", "getMeanCadence", "getMaxCadence", "getMeanPower", "getMaxPower", "getMinAltitude", "getMaxAltitude", "getGain", "getLoss", "getIncline", "getDecline", "getVo2Max", "getMeanRpm", "getMaxRpm", "getMeanCalorieBurnRate", "getMaxCalorieBurnRate", "getSwimmingLog", "getLog", "()Ljava/util/List;", "getRoute", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "component9", "component10", "component11", "component12", "component13", "component14", "component15", "component16", "component17", "component18", "component19", "component20", "component21", "component22", "component23", "component24", "component25", "component26", "component27", "component28", "component29", "component30", "component31", "component32", "component33", "component34", "copy", "(Lexplorer/Origin;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/lang/Double;DLjava/lang/Integer;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Lexplorer/Run;", "equals", "", "other", "hashCode", "toString", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Run {
    private final String comment;
    private final Integer count;
    private final String countType;
    private final Double decline;
    private final Duration duration;
    private final Instant end;
    private final Double gain;
    private final Double incline;
    private final double kcal;
    private final List<Sample> log;
    private final Double loss;
    private final Double maxAltitude;
    private final Double maxCadence;
    private final Double maxCalorieBurnRate;
    private final Double maxHr;
    private final Double maxPower;
    private final Double maxRpm;
    private final Double maxSpeed;
    private final Double meanCadence;
    private final Double meanCalorieBurnRate;
    private final Double meanHr;
    private final Double meanPower;
    private final Double meanRpm;
    private final Double meanSpeed;
    private final Double meters;
    private final Double minAltitude;
    private final Double minHr;
    private final Origin origin;
    private final List<Fix> route;
    private final Instant start;
    private final String swimmingLog;
    private final String title;
    private final String type;
    private final Double vo2Max;

    public static /* synthetic */ Run copy$default(Run run, Origin origin, String str, String str2, String str3, Instant instant, Instant instant2, Duration duration, Double d, double d2, Integer num, String str4, Double d3, Double d4, Double d5, Double d6, Double d7, Double d8, Double d9, Double d10, Double d11, Double d12, Double d13, Double d14, Double d15, Double d16, Double d17, Double d18, Double d19, Double d20, Double d21, Double d22, String str5, List list, List list2, int i, int i2, Object obj) {
        List list3;
        List list4;
        Double d23;
        Double d24;
        Double d25;
        Double d26;
        Double d27;
        Double d28;
        Double d29;
        Double d30;
        Double d31;
        Double d32;
        Double d33;
        Double d34;
        Double d35;
        Double d36;
        String str6;
        Double d37;
        String str7;
        Instant instant3;
        Instant instant4;
        Duration duration2;
        Double d38;
        double d39;
        Integer num2;
        String str8;
        Double d40;
        Double d41;
        Double d42;
        Double d43;
        Double d44;
        String str9;
        String str10;
        Origin origin2 = (i & 1) != 0 ? run.origin : origin;
        String str11 = (i & 2) != 0 ? run.type : str;
        String str12 = (i & 4) != 0 ? run.title : str2;
        String str13 = (i & 8) != 0 ? run.comment : str3;
        Instant instant5 = (i & 16) != 0 ? run.start : instant;
        Instant instant6 = (i & 32) != 0 ? run.end : instant2;
        Duration duration3 = (i & 64) != 0 ? run.duration : duration;
        Double d45 = (i & 128) != 0 ? run.meters : d;
        double d46 = (i & 256) != 0 ? run.kcal : d2;
        Integer num3 = (i & 512) != 0 ? run.count : num;
        String str14 = (i & 1024) != 0 ? run.countType : str4;
        Double d47 = (i & 2048) != 0 ? run.meanSpeed : d3;
        Double d48 = (i & 4096) != 0 ? run.maxSpeed : d4;
        Origin origin3 = origin2;
        Double d49 = (i & 8192) != 0 ? run.meanHr : d5;
        Double d50 = (i & 16384) != 0 ? run.minHr : d6;
        Double d51 = (i & 32768) != 0 ? run.maxHr : d7;
        Double d52 = (i & 65536) != 0 ? run.meanCadence : d8;
        Double d53 = (i & 131072) != 0 ? run.maxCadence : d9;
        Double d54 = (i & 262144) != 0 ? run.meanPower : d10;
        Double d55 = (i & 524288) != 0 ? run.maxPower : d11;
        Double d56 = (i & 1048576) != 0 ? run.minAltitude : d12;
        Double d57 = (i & 2097152) != 0 ? run.maxAltitude : d13;
        Double d58 = (i & 4194304) != 0 ? run.gain : d14;
        Double d59 = (i & 8388608) != 0 ? run.loss : d15;
        Double d60 = (i & 16777216) != 0 ? run.incline : d16;
        Double d61 = (i & 33554432) != 0 ? run.decline : d17;
        Double d62 = (i & 67108864) != 0 ? run.vo2Max : d18;
        Double d63 = (i & 134217728) != 0 ? run.meanRpm : d19;
        Double d64 = (i & 268435456) != 0 ? run.maxRpm : d20;
        Double d65 = (i & 536870912) != 0 ? run.meanCalorieBurnRate : d21;
        Double d66 = (i & 1073741824) != 0 ? run.maxCalorieBurnRate : d22;
        String str15 = (i & Integer.MIN_VALUE) != 0 ? run.swimmingLog : str5;
        List list5 = (i2 & 1) != 0 ? run.log : list;
        if ((i2 & 2) != 0) {
            list4 = list5;
            list3 = run.route;
            d24 = d54;
            d25 = d55;
            d26 = d56;
            d27 = d57;
            d28 = d58;
            d29 = d59;
            d30 = d60;
            d31 = d61;
            d32 = d62;
            d33 = d63;
            d34 = d64;
            d35 = d65;
            d36 = d66;
            str6 = str15;
            d37 = d50;
            instant3 = instant5;
            instant4 = instant6;
            duration2 = duration3;
            d38 = d45;
            d39 = d46;
            num2 = num3;
            str8 = str14;
            d40 = d47;
            d41 = d48;
            d42 = d49;
            d43 = d51;
            d44 = d52;
            d23 = d53;
            str9 = str11;
            str10 = str12;
            str7 = str13;
        } else {
            list3 = list2;
            list4 = list5;
            d23 = d53;
            d24 = d54;
            d25 = d55;
            d26 = d56;
            d27 = d57;
            d28 = d58;
            d29 = d59;
            d30 = d60;
            d31 = d61;
            d32 = d62;
            d33 = d63;
            d34 = d64;
            d35 = d65;
            d36 = d66;
            str6 = str15;
            d37 = d50;
            str7 = str13;
            instant3 = instant5;
            instant4 = instant6;
            duration2 = duration3;
            d38 = d45;
            d39 = d46;
            num2 = num3;
            str8 = str14;
            d40 = d47;
            d41 = d48;
            d42 = d49;
            d43 = d51;
            d44 = d52;
            str9 = str11;
            str10 = str12;
        }
        return run.copy(origin3, str9, str10, str7, instant3, instant4, duration2, d38, d39, num2, str8, d40, d41, d42, d37, d43, d44, d23, d24, d25, d26, d27, d28, d29, d30, d31, d32, d33, d34, d35, d36, str6, list4, list3);
    }

    /* renamed from: component1, reason: from getter */
    public final Origin getOrigin() {
        return this.origin;
    }

    /* renamed from: component10, reason: from getter */
    public final Integer getCount() {
        return this.count;
    }

    /* renamed from: component11, reason: from getter */
    public final String getCountType() {
        return this.countType;
    }

    /* renamed from: component12, reason: from getter */
    public final Double getMeanSpeed() {
        return this.meanSpeed;
    }

    /* renamed from: component13, reason: from getter */
    public final Double getMaxSpeed() {
        return this.maxSpeed;
    }

    /* renamed from: component14, reason: from getter */
    public final Double getMeanHr() {
        return this.meanHr;
    }

    /* renamed from: component15, reason: from getter */
    public final Double getMinHr() {
        return this.minHr;
    }

    /* renamed from: component16, reason: from getter */
    public final Double getMaxHr() {
        return this.maxHr;
    }

    /* renamed from: component17, reason: from getter */
    public final Double getMeanCadence() {
        return this.meanCadence;
    }

    /* renamed from: component18, reason: from getter */
    public final Double getMaxCadence() {
        return this.maxCadence;
    }

    /* renamed from: component19, reason: from getter */
    public final Double getMeanPower() {
        return this.meanPower;
    }

    /* renamed from: component2, reason: from getter */
    public final String getType() {
        return this.type;
    }

    /* renamed from: component20, reason: from getter */
    public final Double getMaxPower() {
        return this.maxPower;
    }

    /* renamed from: component21, reason: from getter */
    public final Double getMinAltitude() {
        return this.minAltitude;
    }

    /* renamed from: component22, reason: from getter */
    public final Double getMaxAltitude() {
        return this.maxAltitude;
    }

    /* renamed from: component23, reason: from getter */
    public final Double getGain() {
        return this.gain;
    }

    /* renamed from: component24, reason: from getter */
    public final Double getLoss() {
        return this.loss;
    }

    /* renamed from: component25, reason: from getter */
    public final Double getIncline() {
        return this.incline;
    }

    /* renamed from: component26, reason: from getter */
    public final Double getDecline() {
        return this.decline;
    }

    /* renamed from: component27, reason: from getter */
    public final Double getVo2Max() {
        return this.vo2Max;
    }

    /* renamed from: component28, reason: from getter */
    public final Double getMeanRpm() {
        return this.meanRpm;
    }

    /* renamed from: component29, reason: from getter */
    public final Double getMaxRpm() {
        return this.maxRpm;
    }

    /* renamed from: component3, reason: from getter */
    public final String getTitle() {
        return this.title;
    }

    /* renamed from: component30, reason: from getter */
    public final Double getMeanCalorieBurnRate() {
        return this.meanCalorieBurnRate;
    }

    /* renamed from: component31, reason: from getter */
    public final Double getMaxCalorieBurnRate() {
        return this.maxCalorieBurnRate;
    }

    /* renamed from: component32, reason: from getter */
    public final String getSwimmingLog() {
        return this.swimmingLog;
    }

    public final List<Sample> component33() {
        return this.log;
    }

    public final List<Fix> component34() {
        return this.route;
    }

    /* renamed from: component4, reason: from getter */
    public final String getComment() {
        return this.comment;
    }

    /* renamed from: component5, reason: from getter */
    public final Instant getStart() {
        return this.start;
    }

    /* renamed from: component6, reason: from getter */
    public final Instant getEnd() {
        return this.end;
    }

    /* renamed from: component7, reason: from getter */
    public final Duration getDuration() {
        return this.duration;
    }

    /* renamed from: component8, reason: from getter */
    public final Double getMeters() {
        return this.meters;
    }

    /* renamed from: component9, reason: from getter */
    public final double getKcal() {
        return this.kcal;
    }

    public final Run copy(Origin origin, String type, String title, String comment, Instant start, Instant end, Duration duration, Double meters, double kcal, Integer count, String countType, Double meanSpeed, Double maxSpeed, Double meanHr, Double minHr, Double maxHr, Double meanCadence, Double maxCadence, Double meanPower, Double maxPower, Double minAltitude, Double maxAltitude, Double gain, Double loss, Double incline, Double decline, Double vo2Max, Double meanRpm, Double maxRpm, Double meanCalorieBurnRate, Double maxCalorieBurnRate, String swimmingLog, List<Sample> log, List<Fix> route) {
        Intrinsics.checkNotNullParameter(origin, "origin");
        Intrinsics.checkNotNullParameter(type, "type");
        Intrinsics.checkNotNullParameter(start, "start");
        Intrinsics.checkNotNullParameter(end, "end");
        Intrinsics.checkNotNullParameter(duration, "duration");
        Intrinsics.checkNotNullParameter(countType, "countType");
        return new Run(origin, type, title, comment, start, end, duration, meters, kcal, count, countType, meanSpeed, maxSpeed, meanHr, minHr, maxHr, meanCadence, maxCadence, meanPower, maxPower, minAltitude, maxAltitude, gain, loss, incline, decline, vo2Max, meanRpm, maxRpm, meanCalorieBurnRate, maxCalorieBurnRate, swimmingLog, log, route);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Run)) {
            return false;
        }
        Run run = (Run) other;
        return Intrinsics.areEqual(this.origin, run.origin) && Intrinsics.areEqual(this.type, run.type) && Intrinsics.areEqual(this.title, run.title) && Intrinsics.areEqual(this.comment, run.comment) && Intrinsics.areEqual(this.start, run.start) && Intrinsics.areEqual(this.end, run.end) && Intrinsics.areEqual(this.duration, run.duration) && Intrinsics.areEqual(this.meters, run.meters) && Double.compare(this.kcal, run.kcal) == 0 && Intrinsics.areEqual(this.count, run.count) && Intrinsics.areEqual(this.countType, run.countType) && Intrinsics.areEqual(this.meanSpeed, run.meanSpeed) && Intrinsics.areEqual(this.maxSpeed, run.maxSpeed) && Intrinsics.areEqual(this.meanHr, run.meanHr) && Intrinsics.areEqual(this.minHr, run.minHr) && Intrinsics.areEqual(this.maxHr, run.maxHr) && Intrinsics.areEqual(this.meanCadence, run.meanCadence) && Intrinsics.areEqual(this.maxCadence, run.maxCadence) && Intrinsics.areEqual(this.meanPower, run.meanPower) && Intrinsics.areEqual(this.maxPower, run.maxPower) && Intrinsics.areEqual(this.minAltitude, run.minAltitude) && Intrinsics.areEqual(this.maxAltitude, run.maxAltitude) && Intrinsics.areEqual(this.gain, run.gain) && Intrinsics.areEqual(this.loss, run.loss) && Intrinsics.areEqual(this.incline, run.incline) && Intrinsics.areEqual(this.decline, run.decline) && Intrinsics.areEqual(this.vo2Max, run.vo2Max) && Intrinsics.areEqual(this.meanRpm, run.meanRpm) && Intrinsics.areEqual(this.maxRpm, run.maxRpm) && Intrinsics.areEqual(this.meanCalorieBurnRate, run.meanCalorieBurnRate) && Intrinsics.areEqual(this.maxCalorieBurnRate, run.maxCalorieBurnRate) && Intrinsics.areEqual(this.swimmingLog, run.swimmingLog) && Intrinsics.areEqual(this.log, run.log) && Intrinsics.areEqual(this.route, run.route);
    }

    public int hashCode() {
        return (((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((this.origin.hashCode() * 31) + this.type.hashCode()) * 31) + (this.title == null ? 0 : this.title.hashCode())) * 31) + (this.comment == null ? 0 : this.comment.hashCode())) * 31) + this.start.hashCode()) * 31) + this.end.hashCode()) * 31) + this.duration.hashCode()) * 31) + (this.meters == null ? 0 : this.meters.hashCode())) * 31) + Double.hashCode(this.kcal)) * 31) + (this.count == null ? 0 : this.count.hashCode())) * 31) + this.countType.hashCode()) * 31) + (this.meanSpeed == null ? 0 : this.meanSpeed.hashCode())) * 31) + (this.maxSpeed == null ? 0 : this.maxSpeed.hashCode())) * 31) + (this.meanHr == null ? 0 : this.meanHr.hashCode())) * 31) + (this.minHr == null ? 0 : this.minHr.hashCode())) * 31) + (this.maxHr == null ? 0 : this.maxHr.hashCode())) * 31) + (this.meanCadence == null ? 0 : this.meanCadence.hashCode())) * 31) + (this.maxCadence == null ? 0 : this.maxCadence.hashCode())) * 31) + (this.meanPower == null ? 0 : this.meanPower.hashCode())) * 31) + (this.maxPower == null ? 0 : this.maxPower.hashCode())) * 31) + (this.minAltitude == null ? 0 : this.minAltitude.hashCode())) * 31) + (this.maxAltitude == null ? 0 : this.maxAltitude.hashCode())) * 31) + (this.gain == null ? 0 : this.gain.hashCode())) * 31) + (this.loss == null ? 0 : this.loss.hashCode())) * 31) + (this.incline == null ? 0 : this.incline.hashCode())) * 31) + (this.decline == null ? 0 : this.decline.hashCode())) * 31) + (this.vo2Max == null ? 0 : this.vo2Max.hashCode())) * 31) + (this.meanRpm == null ? 0 : this.meanRpm.hashCode())) * 31) + (this.maxRpm == null ? 0 : this.maxRpm.hashCode())) * 31) + (this.meanCalorieBurnRate == null ? 0 : this.meanCalorieBurnRate.hashCode())) * 31) + (this.maxCalorieBurnRate == null ? 0 : this.maxCalorieBurnRate.hashCode())) * 31) + (this.swimmingLog == null ? 0 : this.swimmingLog.hashCode())) * 31) + (this.log == null ? 0 : this.log.hashCode())) * 31) + (this.route != null ? this.route.hashCode() : 0);
    }

    public String toString() {
        return "Run(origin=" + this.origin + ", type=" + this.type + ", title=" + this.title + ", comment=" + this.comment + ", start=" + this.start + ", end=" + this.end + ", duration=" + this.duration + ", meters=" + this.meters + ", kcal=" + this.kcal + ", count=" + this.count + ", countType=" + this.countType + ", meanSpeed=" + this.meanSpeed + ", maxSpeed=" + this.maxSpeed + ", meanHr=" + this.meanHr + ", minHr=" + this.minHr + ", maxHr=" + this.maxHr + ", meanCadence=" + this.meanCadence + ", maxCadence=" + this.maxCadence + ", meanPower=" + this.meanPower + ", maxPower=" + this.maxPower + ", minAltitude=" + this.minAltitude + ", maxAltitude=" + this.maxAltitude + ", gain=" + this.gain + ", loss=" + this.loss + ", incline=" + this.incline + ", decline=" + this.decline + ", vo2Max=" + this.vo2Max + ", meanRpm=" + this.meanRpm + ", maxRpm=" + this.maxRpm + ", meanCalorieBurnRate=" + this.meanCalorieBurnRate + ", maxCalorieBurnRate=" + this.maxCalorieBurnRate + ", swimmingLog=" + this.swimmingLog + ", log=" + this.log + ", route=" + this.route + ")";
    }

    public Run(Origin origin, String type, String title, String comment, Instant start, Instant end, Duration duration, Double meters, double kcal, Integer count, String countType, Double meanSpeed, Double maxSpeed, Double meanHr, Double minHr, Double maxHr, Double meanCadence, Double maxCadence, Double meanPower, Double maxPower, Double minAltitude, Double maxAltitude, Double gain, Double loss, Double incline, Double decline, Double vo2Max, Double meanRpm, Double maxRpm, Double meanCalorieBurnRate, Double maxCalorieBurnRate, String swimmingLog, List<Sample> list, List<Fix> list2) {
        Intrinsics.checkNotNullParameter(origin, "origin");
        Intrinsics.checkNotNullParameter(type, "type");
        Intrinsics.checkNotNullParameter(start, "start");
        Intrinsics.checkNotNullParameter(end, "end");
        Intrinsics.checkNotNullParameter(duration, "duration");
        Intrinsics.checkNotNullParameter(countType, "countType");
        this.origin = origin;
        this.type = type;
        this.title = title;
        this.comment = comment;
        this.start = start;
        this.end = end;
        this.duration = duration;
        this.meters = meters;
        this.kcal = kcal;
        this.count = count;
        this.countType = countType;
        this.meanSpeed = meanSpeed;
        this.maxSpeed = maxSpeed;
        this.meanHr = meanHr;
        this.minHr = minHr;
        this.maxHr = maxHr;
        this.meanCadence = meanCadence;
        this.maxCadence = maxCadence;
        this.meanPower = meanPower;
        this.maxPower = maxPower;
        this.minAltitude = minAltitude;
        this.maxAltitude = maxAltitude;
        this.gain = gain;
        this.loss = loss;
        this.incline = incline;
        this.decline = decline;
        this.vo2Max = vo2Max;
        this.meanRpm = meanRpm;
        this.maxRpm = maxRpm;
        this.meanCalorieBurnRate = meanCalorieBurnRate;
        this.maxCalorieBurnRate = maxCalorieBurnRate;
        this.swimmingLog = swimmingLog;
        this.log = list;
        this.route = list2;
    }

    public final Origin getOrigin() {
        return this.origin;
    }

    public final String getType() {
        return this.type;
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getComment() {
        return this.comment;
    }

    public final Instant getStart() {
        return this.start;
    }

    public final Instant getEnd() {
        return this.end;
    }

    public final Duration getDuration() {
        return this.duration;
    }

    public final Double getMeters() {
        return this.meters;
    }

    public final double getKcal() {
        return this.kcal;
    }

    public final Integer getCount() {
        return this.count;
    }

    public final String getCountType() {
        return this.countType;
    }

    public final Double getMeanSpeed() {
        return this.meanSpeed;
    }

    public final Double getMaxSpeed() {
        return this.maxSpeed;
    }

    public final Double getMeanHr() {
        return this.meanHr;
    }

    public final Double getMinHr() {
        return this.minHr;
    }

    public final Double getMaxHr() {
        return this.maxHr;
    }

    public final Double getMeanCadence() {
        return this.meanCadence;
    }

    public final Double getMaxCadence() {
        return this.maxCadence;
    }

    public final Double getMeanPower() {
        return this.meanPower;
    }

    public final Double getMaxPower() {
        return this.maxPower;
    }

    public final Double getMinAltitude() {
        return this.minAltitude;
    }

    public final Double getMaxAltitude() {
        return this.maxAltitude;
    }

    public final Double getGain() {
        return this.gain;
    }

    public final Double getLoss() {
        return this.loss;
    }

    public final Double getIncline() {
        return this.incline;
    }

    public final Double getDecline() {
        return this.decline;
    }

    public final Double getVo2Max() {
        return this.vo2Max;
    }

    public final Double getMeanRpm() {
        return this.meanRpm;
    }

    public final Double getMaxRpm() {
        return this.maxRpm;
    }

    public final Double getMeanCalorieBurnRate() {
        return this.meanCalorieBurnRate;
    }

    public final Double getMaxCalorieBurnRate() {
        return this.maxCalorieBurnRate;
    }

    public final String getSwimmingLog() {
        return this.swimmingLog;
    }

    public final List<Sample> getLog() {
        return this.log;
    }

    public final List<Fix> getRoute() {
        return this.route;
    }
}
