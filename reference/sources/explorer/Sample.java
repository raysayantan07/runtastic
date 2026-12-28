package explorer;

import java.time.Instant;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Model.kt */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u000e\n\u0002\u0010 \n\u0002\b\t\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001BA\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\b\u001a\u0004\u0018\u00010\u0005\u0012\b\u0010\t\u001a\u0004\u0018\u00010\n¢\u0006\u0004\b\u000b\u0010\fJ\u000e\u0010\u0018\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u00050\u0019J\t\u0010\u001a\u001a\u00020\u0003HÆ\u0003J\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0010J\u0010\u0010\u001c\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0010J\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0010J\u0010\u0010\u001e\u001a\u0004\u0018\u00010\u0005HÆ\u0003¢\u0006\u0002\u0010\u0010J\u0010\u0010\u001f\u001a\u0004\u0018\u00010\nHÆ\u0003¢\u0006\u0002\u0010\u0016JT\u0010 \u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\u00052\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\nHÆ\u0001¢\u0006\u0002\u0010!J\u0013\u0010\"\u001a\u00020#2\b\u0010$\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010%\u001a\u00020\nHÖ\u0001J\t\u0010&\u001a\u00020'HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0011\u001a\u0004\b\u000f\u0010\u0010R\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0011\u001a\u0004\b\u0012\u0010\u0010R\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0011\u001a\u0004\b\u0013\u0010\u0010R\u0015\u0010\b\u001a\u0004\u0018\u00010\u0005¢\u0006\n\n\u0002\u0010\u0011\u001a\u0004\b\u0014\u0010\u0010R\u0015\u0010\t\u001a\u0004\u0018\u00010\n¢\u0006\n\n\u0002\u0010\u0017\u001a\u0004\b\u0015\u0010\u0016¨\u0006("}, d2 = {"Lexplorer/Sample;", "", "time", "Ljava/time/Instant;", "bpm", "", "cadence", "speedMps", "watts", "count", "", "<init>", "(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Integer;)V", "getTime", "()Ljava/time/Instant;", "getBpm", "()Ljava/lang/Double;", "Ljava/lang/Double;", "getCadence", "getSpeedMps", "getWatts", "getCount", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "values", "", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Integer;)Lexplorer/Sample;", "equals", "", "other", "hashCode", "toString", "", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Sample {
    private final Double bpm;
    private final Double cadence;
    private final Integer count;
    private final Double speedMps;
    private final Instant time;
    private final Double watts;

    public static /* synthetic */ Sample copy$default(Sample sample, Instant instant, Double d, Double d2, Double d3, Double d4, Integer num, int i, Object obj) {
        if ((i & 1) != 0) {
            instant = sample.time;
        }
        if ((i & 2) != 0) {
            d = sample.bpm;
        }
        if ((i & 4) != 0) {
            d2 = sample.cadence;
        }
        if ((i & 8) != 0) {
            d3 = sample.speedMps;
        }
        if ((i & 16) != 0) {
            d4 = sample.watts;
        }
        if ((i & 32) != 0) {
            num = sample.count;
        }
        Double d5 = d4;
        Integer num2 = num;
        return sample.copy(instant, d, d2, d3, d5, num2);
    }

    /* renamed from: component1, reason: from getter */
    public final Instant getTime() {
        return this.time;
    }

    /* renamed from: component2, reason: from getter */
    public final Double getBpm() {
        return this.bpm;
    }

    /* renamed from: component3, reason: from getter */
    public final Double getCadence() {
        return this.cadence;
    }

    /* renamed from: component4, reason: from getter */
    public final Double getSpeedMps() {
        return this.speedMps;
    }

    /* renamed from: component5, reason: from getter */
    public final Double getWatts() {
        return this.watts;
    }

    /* renamed from: component6, reason: from getter */
    public final Integer getCount() {
        return this.count;
    }

    public final Sample copy(Instant time, Double bpm, Double cadence, Double speedMps, Double watts, Integer count) {
        Intrinsics.checkNotNullParameter(time, "time");
        return new Sample(time, bpm, cadence, speedMps, watts, count);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Sample)) {
            return false;
        }
        Sample sample = (Sample) other;
        return Intrinsics.areEqual(this.time, sample.time) && Intrinsics.areEqual(this.bpm, sample.bpm) && Intrinsics.areEqual(this.cadence, sample.cadence) && Intrinsics.areEqual(this.speedMps, sample.speedMps) && Intrinsics.areEqual(this.watts, sample.watts) && Intrinsics.areEqual(this.count, sample.count);
    }

    public int hashCode() {
        return (((((((((this.time.hashCode() * 31) + (this.bpm == null ? 0 : this.bpm.hashCode())) * 31) + (this.cadence == null ? 0 : this.cadence.hashCode())) * 31) + (this.speedMps == null ? 0 : this.speedMps.hashCode())) * 31) + (this.watts == null ? 0 : this.watts.hashCode())) * 31) + (this.count != null ? this.count.hashCode() : 0);
    }

    public String toString() {
        return "Sample(time=" + this.time + ", bpm=" + this.bpm + ", cadence=" + this.cadence + ", speedMps=" + this.speedMps + ", watts=" + this.watts + ", count=" + this.count + ")";
    }

    public Sample(Instant time, Double bpm, Double cadence, Double speedMps, Double watts, Integer count) {
        Intrinsics.checkNotNullParameter(time, "time");
        this.time = time;
        this.bpm = bpm;
        this.cadence = cadence;
        this.speedMps = speedMps;
        this.watts = watts;
        this.count = count;
    }

    public final Instant getTime() {
        return this.time;
    }

    public final Double getBpm() {
        return this.bpm;
    }

    public final Double getCadence() {
        return this.cadence;
    }

    public final Double getSpeedMps() {
        return this.speedMps;
    }

    public final Double getWatts() {
        return this.watts;
    }

    public final Integer getCount() {
        return this.count;
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x0021  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x0095  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.util.List<java.lang.Double> values() {
        /*
            r22 = this;
            r0 = r22
            r1 = 5
            java.lang.Double[] r1 = new java.lang.Double[r1]
            java.lang.Double r2 = r0.bpm
            r3 = 0
            r5 = 1
            r6 = 0
            r7 = 0
            if (r2 == 0) goto L21
            r8 = r2
            java.lang.Number r8 = (java.lang.Number) r8
            double r8 = r8.doubleValue()
            r10 = 0
            int r11 = (r8 > r3 ? 1 : (r8 == r3 ? 0 : -1))
            if (r11 <= 0) goto L1d
            r8 = r5
            goto L1e
        L1d:
            r8 = r7
        L1e:
            if (r8 == 0) goto L21
            goto L22
        L21:
            r2 = r6
        L22:
            r1[r7] = r2
            java.lang.Double r2 = r0.cadence
            r1[r5] = r2
            r2 = 2
            java.lang.Double r8 = r0.speedMps
            r1[r2] = r8
            r2 = 3
            java.lang.Double r8 = r0.watts
            r1[r2] = r8
            java.lang.Integer r2 = r0.count
            if (r2 == 0) goto L40
            int r2 = r2.intValue()
            double r8 = (double) r2
            java.lang.Double r2 = java.lang.Double.valueOf(r8)
            goto L41
        L40:
            r2 = r6
        L41:
            r8 = 4
            r1[r8] = r2
            java.util.List r1 = kotlin.collections.CollectionsKt.listOf(r1)
            java.lang.Iterable r1 = (java.lang.Iterable) r1
            r2 = 0
            java.util.ArrayList r8 = new java.util.ArrayList
            r9 = 10
            int r9 = kotlin.collections.CollectionsKt.collectionSizeOrDefault(r1, r9)
            r8.<init>(r9)
            java.util.Collection r8 = (java.util.Collection) r8
            r9 = r1
            r10 = 0
            java.util.Iterator r11 = r9.iterator()
        L5e:
            boolean r12 = r11.hasNext()
            if (r12 == 0) goto L9a
            java.lang.Object r12 = r11.next()
            r13 = r12
            java.lang.Double r13 = (java.lang.Double) r13
            r14 = 0
            if (r13 == 0) goto L95
            r15 = r13
            java.lang.Number r15 = (java.lang.Number) r15
            double r15 = r15.doubleValue()
            r17 = 0
            double r18 = java.lang.Math.abs(r15)
            r20 = 9218868437227405311(0x7fefffffffffffff, double:1.7976931348623157E308)
            int r18 = (r18 > r20 ? 1 : (r18 == r20 ? 0 : -1))
            if (r18 > 0) goto L87
            r18 = r5
            goto L89
        L87:
            r18 = r7
        L89:
            if (r18 == 0) goto L91
            int r18 = (r15 > r3 ? 1 : (r15 == r3 ? 0 : -1))
            if (r18 < 0) goto L91
            r15 = r5
            goto L92
        L91:
            r15 = r7
        L92:
            if (r15 == 0) goto L95
            goto L96
        L95:
            r13 = r6
        L96:
            r8.add(r13)
            goto L5e
        L9a:
            r3 = r8
            java.util.List r3 = (java.util.List) r3
            return r3
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.Sample.values():java.util.List");
    }
}
