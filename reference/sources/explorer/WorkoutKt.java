package explorer;

import java.time.LocalDate;
import java.time.YearMonth;
import java.time.chrono.ChronoLocalDate;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.Regex;
import kotlin.text.StringsKt;

/* compiled from: Workout.kt */
@Metadata(d1 = {"\u0000:\n\u0000\n\u0002\u0010\b\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010\u000e\n\u0002\b\r\u001a.\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u0001\u001a\u000e\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n\u001a\u0016\u0010\u000b\u001a\u00020\u00012\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\f\u001a\u00020\r\u001a2\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\b2\u000e\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0014\u0018\u00010\u00132\b\u0010\u0015\u001a\u0004\u0018\u00010\u000f\u001a\u0016\u0010\u0016\u001a\u00020\r2\u0006\u0010\u0017\u001a\u00020\b2\u0006\u0010\u0018\u001a\u00020\b\u001a&\u0010\u001f\u001a\u00020\u000f2\u0006\u0010 \u001a\u00020\u001a2\u0006\u0010!\u001a\u00020\u001a2\u0006\u0010\"\u001a\u00020\u001a2\u0006\u0010#\u001a\u00020\r\u001a\u001a\u0010$\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\b2\u0006\u0010\u0011\u001a\u00020\b\u001a\u0010\u0010%\u001a\u00020\u001a2\b\u0010&\u001a\u0004\u0018\u00010\u001a\"\u0017\u0010\u0019\u001a\b\u0012\u0004\u0012\u00020\u001a0\u0013¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u001c\"\u0017\u0010\u001d\u001a\b\u0012\u0004\u0012\u00020\u001a0\u0013¢\u0006\b\n\u0000\u001a\u0004\b\u001e\u0010\u001c¨\u0006'"}, d2 = {"planCellSize", "", "width", "height", "rows", "gap", "labels", "planStart", "Ljava/time/LocalDate;", "month", "Ljava/time/YearMonth;", "planRows", "inner", "", "calendarMark", "Lexplorer/Mark;", "day", "today", "sessions", "", "Lexplorer/SessionRef;", "manual", "sameWeek", "a", "b", "runOptions", "", "getRunOptions", "()Ljava/util/List;", "strengthOptions", "getStrengthOptions", "workoutPlan", "option", "km", "note", "filled", "forDay", "initialKm", "plan", "core"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final class WorkoutKt {
    private static final List<String> runOptions = CollectionsKt.listOf(new String[]{"Easy", "Long", "Tempo", "Intervals", "PB"});
    private static final List<String> strengthOptions = CollectionsKt.listOf(new String[]{"Upper", "Lower"});

    public static final int planCellSize(int width, int height, int rows, int gap, int labels) {
        return RangesKt.coerceAtLeast(Math.min((width - (gap * 6)) / 7, ((height - labels) - ((rows - 1) * gap)) / rows), 1);
    }

    public static final LocalDate planStart(YearMonth month) {
        Intrinsics.checkNotNullParameter(month, "month");
        LocalDate localDateMinusDays = month.atDay(1).minusDays(month.atDay(1).getDayOfWeek().getValue() - 1);
        Intrinsics.checkNotNullExpressionValue(localDateMinusDays, "minusDays(...)");
        return localDateMinusDays;
    }

    public static final int planRows(YearMonth month, boolean inner) {
        Intrinsics.checkNotNullParameter(month, "month");
        if (inner) {
            return 5;
        }
        return (((month.atDay(1).getDayOfWeek().getValue() - 1) + month.lengthOfMonth()) + 6) / 7;
    }

    /* JADX WARN: Removed duplicated region for block: B:27:0x006b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final explorer.Mark calendarMark(java.time.LocalDate r10, java.time.LocalDate r11, java.util.List<explorer.SessionRef> r12, explorer.Mark r13) {
        /*
            Method dump skipped, instructions count: 277
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.WorkoutKt.calendarMark(java.time.LocalDate, java.time.LocalDate, java.util.List, explorer.Mark):explorer.Mark");
    }

    public static final boolean sameWeek(LocalDate a, LocalDate b) {
        Intrinsics.checkNotNullParameter(a, "a");
        Intrinsics.checkNotNullParameter(b, "b");
        return a.toEpochDay() - ((long) a.getDayOfWeek().getValue()) == b.toEpochDay() - ((long) b.getDayOfWeek().getValue());
    }

    public static final List<String> getRunOptions() {
        return runOptions;
    }

    public static final List<String> getStrengthOptions() {
        return strengthOptions;
    }

    public static final Mark workoutPlan(String option, String km, String note, boolean filled) throws NumberFormatException {
        Intrinsics.checkNotNullParameter(option, "option");
        Intrinsics.checkNotNullParameter(km, "km");
        Intrinsics.checkNotNullParameter(note, "note");
        if (strengthOptions.contains(option)) {
            return new Mark(ActivityKind.Strength, filled, option + " body", StringsKt.trim(note).toString());
        }
        if (!runOptions.contains(option)) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        String distance = StringsKt.replace$default(StringsKt.trim(km).toString(), ',', '.', false, 4, (Object) null);
        boolean z = false;
        if (new Regex("[0-9]+([.][0-9]+)?").matches(distance)) {
            double it = Double.parseDouble(distance);
            if (((!((Math.abs(it) > Double.MAX_VALUE ? 1 : (Math.abs(it) == Double.MAX_VALUE ? 0 : -1)) <= 0) || it <= 0.0d) ? 0 : 1) != 0) {
                z = true;
            }
        }
        if (!z) {
            throw new IllegalArgumentException("Failed requirement.".toString());
        }
        return new Mark(Intrinsics.areEqual(option, "PB") ? ActivityKind.PB : ActivityKind.Run, filled, distance + "K " + option, StringsKt.trim(note).toString());
    }

    public static final Mark forDay(Mark $this$forDay, LocalDate day, LocalDate today) {
        Intrinsics.checkNotNullParameter($this$forDay, "<this>");
        Intrinsics.checkNotNullParameter(day, "day");
        Intrinsics.checkNotNullParameter(today, "today");
        return (day.compareTo((ChronoLocalDate) today) <= 0 || !$this$forDay.getFilled()) ? $this$forDay : Mark.copy$default($this$forDay, null, false, null, null, 13, null);
    }

    public static final String initialKm(String plan) {
        String it;
        if (plan != null && (it = StringsKt.substringBefore(plan, "K ", "")) != null) {
            Double doubleOrNull = StringsKt.toDoubleOrNull(it);
            boolean z = false;
            if (doubleOrNull != null) {
                double value = doubleOrNull.doubleValue();
                if (((!((Math.abs(value) > Double.MAX_VALUE ? 1 : (Math.abs(value) == Double.MAX_VALUE ? 0 : -1)) <= 0) || value <= 0.0d) ? 0 : 1) == 1) {
                    z = true;
                }
            }
            if (!z) {
                it = null;
            }
            if (it != null) {
                return it;
            }
        }
        return "5";
    }
}
