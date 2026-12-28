package explorer;

import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000<\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b,\b\u0082\b\u0018\u00002\u00020\u0001Bi\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0006\u0012\b\b\u0002\u0010\u0007\u001a\u00020\b\u0012\u000e\b\u0002\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\n\u0012\b\b\u0002\u0010\f\u001a\u00020\r\u0012\u000e\b\u0002\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u000f0\n\u0012\u000e\b\u0002\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00110\n¢\u0006\u0004\b\u0012\u0010\u0013J\u0006\u0010+\u001a\u00020\u0006J\u0006\u0010,\u001a\u00020\u0006J\u000e\u0010-\u001a\u00020\u00002\u0006\u0010.\u001a\u00020\u0003J\u000e\u0010/\u001a\u00020\u00002\u0006\u00100\u001a\u00020\u0003J\t\u00101\u001a\u00020\u0003HÆ\u0003J\t\u00102\u001a\u00020\u0003HÆ\u0003J\t\u00103\u001a\u00020\u0006HÆ\u0003J\t\u00104\u001a\u00020\bHÆ\u0003J\u000f\u00105\u001a\b\u0012\u0004\u0012\u00020\u000b0\nHÆ\u0003J\t\u00106\u001a\u00020\rHÆ\u0003J\u000f\u00107\u001a\b\u0012\u0004\u0012\u00020\u000f0\nHÆ\u0003J\u000f\u00108\u001a\b\u0012\u0004\u0012\u00020\u00110\nHÆ\u0003Jk\u00109\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\b\b\u0002\u0010\u0007\u001a\u00020\b2\u000e\b\u0002\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\n2\b\b\u0002\u0010\f\u001a\u00020\r2\u000e\b\u0002\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u000f0\n2\u000e\b\u0002\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00110\nHÆ\u0001J\u0013\u0010:\u001a\u00020\r2\b\u0010;\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010<\u001a\u00020\u0003HÖ\u0001J\t\u0010=\u001a\u00020\u0006HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0015R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0017\u0010\u0018R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0019\u0010\u001aR\u0017\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\n¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001cR\u0011\u0010\f\u001a\u00020\r¢\u0006\b\n\u0000\u001a\u0004\b\u001d\u0010\u001eR\u0017\u0010\u000e\u001a\b\u0012\u0004\u0012\u00020\u000f0\n¢\u0006\b\n\u0000\u001a\u0004\b\u001f\u0010\u001cR\u0017\u0010\u0010\u001a\b\u0012\u0004\u0012\u00020\u00110\n¢\u0006\b\n\u0000\u001a\u0004\b \u0010\u001cR\u0011\u0010!\u001a\u00020\r8F¢\u0006\u0006\u001a\u0004\b\"\u0010\u001eR\u0011\u0010#\u001a\u00020\u00038F¢\u0006\u0006\u001a\u0004\b$\u0010\u0015R\u0011\u0010%\u001a\u00020\b8F¢\u0006\u0006\u001a\u0004\b&\u0010\u001aR\u0011\u0010'\u001a\u00020\u00068F¢\u0006\u0006\u001a\u0004\b(\u0010\u0018R\u0011\u0010)\u001a\u00020\r8F¢\u0006\u0006\u001a\u0004\b*\u0010\u001e"}, d2 = {"Lexplorer/WeekSession;", "", "type", "", "minutes", "note", "", "km", "", "exercises", "", "Lexplorer/Exercise;", "custom", "", "intervals", "Lexplorer/RepeatPair;", "groups", "Lexplorer/Circuit;", "<init>", "(IILjava/lang/String;DLjava/util/List;ZLjava/util/List;Ljava/util/List;)V", "getType", "()I", "getMinutes", "getNote", "()Ljava/lang/String;", "getKm", "()D", "getExercises", "()Ljava/util/List;", "getCustom", "()Z", "getIntervals", "getGroups", "detailed", "getDetailed", "intervalCount", "getIntervalCount", "distance", "getDistance", "kind", "getKind", "run", "getRun", "encode", "duration", "step", "delta", "switch", "t", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "component8", "copy", "equals", "other", "hashCode", "toString"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class WeekSession {
    private final boolean custom;
    private final List<Exercise> exercises;
    private final List<Circuit> groups;
    private final List<RepeatPair> intervals;
    private final double km;
    private final int minutes;
    private final String note;
    private final int type;

    public WeekSession() {
        this(0, 0, null, 0.0d, null, false, null, null, 255, null);
    }

    public static /* synthetic */ WeekSession copy$default(WeekSession weekSession, int i, int i2, String str, double d, List list, boolean z, List list2, List list3, int i3, Object obj) {
        return weekSession.copy((i3 & 1) != 0 ? weekSession.type : i, (i3 & 2) != 0 ? weekSession.minutes : i2, (i3 & 4) != 0 ? weekSession.note : str, (i3 & 8) != 0 ? weekSession.km : d, (i3 & 16) != 0 ? weekSession.exercises : list, (i3 & 32) != 0 ? weekSession.custom : z, (i3 & 64) != 0 ? weekSession.intervals : list2, (i3 & 128) != 0 ? weekSession.groups : list3);
    }

    /* renamed from: component1, reason: from getter */
    public final int getType() {
        return this.type;
    }

    /* renamed from: component2, reason: from getter */
    public final int getMinutes() {
        return this.minutes;
    }

    /* renamed from: component3, reason: from getter */
    public final String getNote() {
        return this.note;
    }

    /* renamed from: component4, reason: from getter */
    public final double getKm() {
        return this.km;
    }

    public final List<Exercise> component5() {
        return this.exercises;
    }

    /* renamed from: component6, reason: from getter */
    public final boolean getCustom() {
        return this.custom;
    }

    public final List<RepeatPair> component7() {
        return this.intervals;
    }

    public final List<Circuit> component8() {
        return this.groups;
    }

    public final WeekSession copy(int type, int minutes, String note, double km, List<Exercise> exercises, boolean custom, List<RepeatPair> intervals, List<Circuit> groups) {
        Intrinsics.checkNotNullParameter(note, "note");
        Intrinsics.checkNotNullParameter(exercises, "exercises");
        Intrinsics.checkNotNullParameter(intervals, "intervals");
        Intrinsics.checkNotNullParameter(groups, "groups");
        return new WeekSession(type, minutes, note, km, exercises, custom, intervals, groups);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof WeekSession)) {
            return false;
        }
        WeekSession weekSession = (WeekSession) other;
        return this.type == weekSession.type && this.minutes == weekSession.minutes && Intrinsics.areEqual(this.note, weekSession.note) && Double.compare(this.km, weekSession.km) == 0 && Intrinsics.areEqual(this.exercises, weekSession.exercises) && this.custom == weekSession.custom && Intrinsics.areEqual(this.intervals, weekSession.intervals) && Intrinsics.areEqual(this.groups, weekSession.groups);
    }

    public int hashCode() {
        return (((((((((((((Integer.hashCode(this.type) * 31) + Integer.hashCode(this.minutes)) * 31) + this.note.hashCode()) * 31) + Double.hashCode(this.km)) * 31) + this.exercises.hashCode()) * 31) + Boolean.hashCode(this.custom)) * 31) + this.intervals.hashCode()) * 31) + this.groups.hashCode();
    }

    public String toString() {
        return "WeekSession(type=" + this.type + ", minutes=" + this.minutes + ", note=" + this.note + ", km=" + this.km + ", exercises=" + this.exercises + ", custom=" + this.custom + ", intervals=" + this.intervals + ", groups=" + this.groups + ')';
    }

    public WeekSession(int type, int minutes, String note, double km, List<Exercise> list, boolean custom, List<RepeatPair> list2, List<Circuit> list3) {
        Intrinsics.checkNotNullParameter(note, "note");
        Intrinsics.checkNotNullParameter(list, "exercises");
        Intrinsics.checkNotNullParameter(list2, "intervals");
        Intrinsics.checkNotNullParameter(list3, "groups");
        this.type = type;
        this.minutes = minutes;
        this.note = note;
        this.km = km;
        this.exercises = list;
        this.custom = custom;
        this.intervals = list2;
        this.groups = list3;
    }

    public /* synthetic */ WeekSession(int i, int i2, String str, double d, List list, boolean z, List list2, List list3, int i3, DefaultConstructorMarker defaultConstructorMarker) {
        this((i3 & 1) != 0 ? 0 : i, (i3 & 2) != 0 ? 0 : i2, (i3 & 4) != 0 ? "" : str, (i3 & 8) != 0 ? 0.0d : d, (i3 & 16) != 0 ? CollectionsKt.emptyList() : list, (i3 & 32) != 0 ? false : z, (i3 & 64) != 0 ? CollectionsKt.emptyList() : list2, (i3 & 128) != 0 ? CollectionsKt.emptyList() : list3);
    }

    public final double getKm() {
        return this.km;
    }

    public final int getMinutes() {
        return this.minutes;
    }

    public final String getNote() {
        return this.note;
    }

    public final int getType() {
        return this.type;
    }

    public final boolean getCustom() {
        return this.custom;
    }

    public final List<Exercise> getExercises() {
        return this.exercises;
    }

    public final List<Circuit> getGroups() {
        return this.groups;
    }

    public final List<RepeatPair> getIntervals() {
        return this.intervals;
    }

    public final boolean getDetailed() {
        return (this.intervals.isEmpty() ^ true) || (this.groups.isEmpty() ^ true) || (this.exercises.isEmpty() ^ true);
    }

    public final int getIntervalCount() {
        int repeats = 0;
        for (RepeatPair it : this.intervals) {
            repeats += it.getRepeats();
        }
        return repeats;
    }

    public final double getDistance() {
        if (this.intervals.isEmpty()) {
            return this.km;
        }
        long j = 0;
        for (RepeatPair pair : this.intervals) {
            long repeats = pair.getRepeats();
            int value = 0;
            int value2 = pair.getWork().getTime() ? 0 : pair.getWork().getValue();
            if (!pair.getRest().getTime()) {
                value = pair.getRest().getValue();
            }
            j += repeats * (value2 + value);
        }
        return j / 1000.0d;
    }

    public final String getKind() {
        switch (this.type) {
            case 0:
                return "Rest";
            case 1:
            case 2:
            case 3:
            case 4:
            default:
                return "Run";
            case 5:
            case 6:
            case 9:
                return "Strength";
            case 7:
                return "PB";
            case 8:
                return "Race";
        }
    }

    public final boolean getRun() {
        return (this.type == 0 || Intrinsics.areEqual(getKind(), "Strength")) ? false : true;
    }

    public final String encode() {
        return (this.km > 0.0d ? new StringBuilder().append("km/").append(this.type).append('/').append(this.km) : new StringBuilder().append(this.type).append('/').append(this.minutes)).append('/').append(this.note).toString();
    }

    public final String duration() {
        StringBuilder sbAppend;
        String str;
        if (this.type == 4 && this.intervals.isEmpty()) {
            if ((this.km == 0.0d) && this.minutes == 0) {
                return "Intervals";
            }
        }
        if (!this.intervals.isEmpty()) {
            if (getIntervalCount() == 1) {
                return "1 interval";
            }
            sbAppend = new StringBuilder().append(getIntervalCount());
            str = " intervals";
        } else if (getRun()) {
            if (this.km <= 0.0d) {
                return "Set km";
            }
            sbAppend = new StringBuilder().append(YearKt.kmText(this.km));
            str = " km";
        } else {
            if (this.type == 0) {
                return "0 min";
            }
            if (this.minutes == 0) {
                return "Set time";
            }
            sbAppend = new StringBuilder().append(this.minutes);
            str = " min";
        }
        return sbAppend.append(str).toString();
    }

    public final WeekSession step(int delta) {
        if (getRun()) {
            return copy$default(this, 0, 0, null, this.km == 0.0d ? 5.0d : RangesKt.coerceIn(this.km + (delta * 0.5d), 0.1d, 1000.0d), null, false, null, null, 247, null);
        }
        return copy$default(this, 0, RangesKt.coerceIn(this.minutes + (delta * 5), 1, 720), null, 0.0d, null, false, null, null, 253, null);
    }

    /* renamed from: switch, reason: not valid java name */
    public final WeekSession m108switch(int t) {
        if (t == this.type) {
            return this;
        }
        WeekSession next = new WeekSession(t, 0, null, 0.0d, null, false, null, null, 254, null);
        if (t == 0) {
            return next;
        }
        if (next.getRun()) {
            return copy$default(next, 0, 0, null, (!getRun() || this.km <= 0.0d) ? 5.0d : this.km, null, false, null, null, 247, null);
        }
        return copy$default(next, 0, (getRun() || this.minutes <= 0) ? 30 : this.minutes, null, 0.0d, null, false, null, null, 253, null);
    }
}
