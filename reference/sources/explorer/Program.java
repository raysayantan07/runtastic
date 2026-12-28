package explorer;

import android.util.JsonWriter;
import java.io.IOException;
import java.io.StringWriter;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\b\u0013\n\u0002\u0010\u000b\n\u0002\b\u0003\b\u0082\b\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0012\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\n0\t¢\u0006\u0004\b\u000b\u0010\fJ\u0006\u0010\u0017\u001a\u00020\u0003J\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0019\u001a\u00020\u0005HÆ\u0003J\t\u0010\u001a\u001a\u00020\u0007HÆ\u0003J\u0015\u0010\u001b\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\n0\tHÆ\u0003J=\u0010\u001c\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\u0014\b\u0002\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\n0\tHÆ\u0001J\u0013\u0010\u001d\u001a\u00020\u001e2\b\u0010\u001f\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010 \u001a\u00020\u0007HÖ\u0001J\t\u0010!\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u001d\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\n0\t¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0011\u0010\u0015\u001a\u00020\u00078F¢\u0006\u0006\u001a\u0004\b\u0016\u0010\u0012"}, d2 = {"Lexplorer/Program;", "", "name", "", "start", "Ljava/time/LocalDate;", "months", "", "days", "", "Lexplorer/WeekSession;", "<init>", "(Ljava/lang/String;Ljava/time/LocalDate;ILjava/util/Map;)V", "getName", "()Ljava/lang/String;", "getStart", "()Ljava/time/LocalDate;", "getMonths", "()I", "getDays", "()Ljava/util/Map;", "length", "getLength", "json", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "toString"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class Program {
    private final Map<Integer, WeekSession> days;
    private final int months;
    private final String name;
    private final LocalDate start;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Program copy$default(Program program, String str, LocalDate localDate, int i, Map map, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            str = program.name;
        }
        if ((i2 & 2) != 0) {
            localDate = program.start;
        }
        if ((i2 & 4) != 0) {
            i = program.months;
        }
        if ((i2 & 8) != 0) {
            map = program.days;
        }
        return program.copy(str, localDate, i, map);
    }

    /* renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* renamed from: component2, reason: from getter */
    public final LocalDate getStart() {
        return this.start;
    }

    /* renamed from: component3, reason: from getter */
    public final int getMonths() {
        return this.months;
    }

    public final Map<Integer, WeekSession> component4() {
        return this.days;
    }

    public final Program copy(String name, LocalDate start, int months, Map<Integer, WeekSession> days) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(start, "start");
        Intrinsics.checkNotNullParameter(days, "days");
        return new Program(name, start, months, days);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Program)) {
            return false;
        }
        Program program = (Program) other;
        return Intrinsics.areEqual(this.name, program.name) && Intrinsics.areEqual(this.start, program.start) && this.months == program.months && Intrinsics.areEqual(this.days, program.days);
    }

    public int hashCode() {
        return (((((this.name.hashCode() * 31) + this.start.hashCode()) * 31) + Integer.hashCode(this.months)) * 31) + this.days.hashCode();
    }

    public String toString() {
        return "Program(name=" + this.name + ", start=" + this.start + ", months=" + this.months + ", days=" + this.days + ')';
    }

    public Program(String name, LocalDate start, int months, Map<Integer, WeekSession> map) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(start, "start");
        Intrinsics.checkNotNullParameter(map, "days");
        this.name = name;
        this.start = start;
        this.months = months;
        this.days = map;
    }

    public final Map<Integer, WeekSession> getDays() {
        return this.days;
    }

    public final int getMonths() {
        return this.months;
    }

    public final String getName() {
        return this.name;
    }

    public final LocalDate getStart() {
        return this.start;
    }

    public final int getLength() {
        return (int) ChronoUnit.DAYS.between(this.start, this.start.plusMonths(this.months));
    }

    public final String json() throws IOException {
        StringWriter out = new StringWriter();
        JsonWriter w = new JsonWriter(out);
        w.beginObject().name("name").value(this.name).name("start").value(this.start.toString()).name("months").value(this.months).name("workouts").beginArray();
        for (Map.Entry<Integer, WeekSession> entry : this.days.entrySet()) {
            int d = entry.getKey().intValue();
            WeekSession work = entry.getValue();
            boolean z = false;
            if (d >= 0 && d < getLength()) {
                z = true;
            }
            if (z && (work.getType() != 0 || work.getCustom())) {
                w.beginObject().name("week").value((d / 7) + 1).name("day").value((d % 7) + 1).name("type").value((String) YearKt.codes.get(work.getType())).name("minutes").value(work.getMinutes()).name("note").value(work.getNote());
                if (work.getCustom()) {
                    w.name("custom").value(true);
                }
                if (work.getKm() > 0.0d) {
                    w.name("distanceKm").value(work.getKm());
                }
                if (!work.getIntervals().isEmpty()) {
                    w.name("intervals").beginArray();
                    for (RepeatPair pair : work.getIntervals()) {
                        JsonWriter jsonWriterName = w.beginObject().name("repeats").value(pair.getRepeats()).name("work");
                        Intrinsics.checkNotNullExpressionValue(jsonWriterName, "name(...)");
                        YearKt.leg(jsonWriterName, pair.getWork());
                        JsonWriter jsonWriterName2 = w.name("rest");
                        Intrinsics.checkNotNullExpressionValue(jsonWriterName2, "name(...)");
                        YearKt.leg(jsonWriterName2, pair.getRest());
                        w.endObject();
                    }
                    w.endArray();
                }
                if (!work.getGroups().isEmpty()) {
                    w.name("sets").beginArray();
                    for (Circuit g : work.getGroups()) {
                        w.beginObject().name("reps").value(g.getRounds()).name("restSeconds").value(g.getRestSeconds()).name("exercises").beginArray();
                        for (Exercise e : g.getMoves()) {
                            w.beginObject().name("name").value(e.getName()).name("reps").value(e.getReps()).endObject();
                        }
                        w.endArray().endObject();
                    }
                    w.endArray();
                }
                w.name("exercises").beginArray();
                for (Exercise e2 : work.getExercises()) {
                    w.beginObject().name("name").value(e2.getName()).name("sets").value(e2.getSets()).name("reps").value(e2.getReps()).endObject();
                }
                w.endArray().endObject();
            }
        }
        w.endArray().endObject().close();
        String string = out.toString();
        Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
        return string;
    }
}
