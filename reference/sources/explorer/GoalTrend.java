package explorer;

import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010 \n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0006\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0011\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\b\u0082\b\u0018\u00002\u00020\u0001B5\u0012\f\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003\u0012\f\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00060\u0003\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\u0004\u0012\u0006\u0010\b\u001a\u00020\t¢\u0006\u0004\b\n\u0010\u000bJ\u000f\u0010\u0014\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003HÆ\u0003J\u000f\u0010\u0015\u001a\b\u0012\u0004\u0012\u00020\u00060\u0003HÆ\u0003J\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0004HÆ\u0003¢\u0006\u0002\u0010\u0010J\t\u0010\u0017\u001a\u00020\tHÆ\u0003JD\u0010\u0018\u001a\u00020\u00002\u000e\b\u0002\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u00032\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00060\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00042\b\b\u0002\u0010\b\u001a\u00020\tHÆ\u0001¢\u0006\u0002\u0010\u0019J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\u001eHÖ\u0001J\t\u0010\u001f\u001a\u00020\tHÖ\u0001R\u0017\u0010\u0002\u001a\b\u0012\u0004\u0012\u00020\u00040\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00060\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\rR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0004¢\u0006\n\n\u0002\u0010\u0011\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\b\u001a\u00020\t¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013"}, d2 = {"Lexplorer/GoalTrend;", "", "days", "", "", "scores", "", "eta", "message", "", "<init>", "(Ljava/util/List;Ljava/util/List;Ljava/lang/Long;Ljava/lang/String;)V", "getDays", "()Ljava/util/List;", "getScores", "getEta", "()Ljava/lang/Long;", "Ljava/lang/Long;", "getMessage", "()Ljava/lang/String;", "component1", "component2", "component3", "component4", "copy", "(Ljava/util/List;Ljava/util/List;Ljava/lang/Long;Ljava/lang/String;)Lexplorer/GoalTrend;", "equals", "", "other", "hashCode", "", "toString"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class GoalTrend {
    private final List<Long> days;
    private final Long eta;
    private final String message;
    private final List<Double> scores;

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ GoalTrend copy$default(GoalTrend goalTrend, List list, List list2, Long l, String str, int i, Object obj) {
        if ((i & 1) != 0) {
            list = goalTrend.days;
        }
        if ((i & 2) != 0) {
            list2 = goalTrend.scores;
        }
        if ((i & 4) != 0) {
            l = goalTrend.eta;
        }
        if ((i & 8) != 0) {
            str = goalTrend.message;
        }
        return goalTrend.copy(list, list2, l, str);
    }

    public final List<Long> component1() {
        return this.days;
    }

    public final List<Double> component2() {
        return this.scores;
    }

    /* renamed from: component3, reason: from getter */
    public final Long getEta() {
        return this.eta;
    }

    /* renamed from: component4, reason: from getter */
    public final String getMessage() {
        return this.message;
    }

    public final GoalTrend copy(List<Long> days, List<Double> scores, Long eta, String message) {
        Intrinsics.checkNotNullParameter(days, "days");
        Intrinsics.checkNotNullParameter(scores, "scores");
        Intrinsics.checkNotNullParameter(message, "message");
        return new GoalTrend(days, scores, eta, message);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof GoalTrend)) {
            return false;
        }
        GoalTrend goalTrend = (GoalTrend) other;
        return Intrinsics.areEqual(this.days, goalTrend.days) && Intrinsics.areEqual(this.scores, goalTrend.scores) && Intrinsics.areEqual(this.eta, goalTrend.eta) && Intrinsics.areEqual(this.message, goalTrend.message);
    }

    public int hashCode() {
        return (((((this.days.hashCode() * 31) + this.scores.hashCode()) * 31) + (this.eta == null ? 0 : this.eta.hashCode())) * 31) + this.message.hashCode();
    }

    public String toString() {
        return "GoalTrend(days=" + this.days + ", scores=" + this.scores + ", eta=" + this.eta + ", message=" + this.message + ')';
    }

    public GoalTrend(List<Long> list, List<Double> list2, Long eta, String message) {
        Intrinsics.checkNotNullParameter(list, "days");
        Intrinsics.checkNotNullParameter(list2, "scores");
        Intrinsics.checkNotNullParameter(message, "message");
        this.days = list;
        this.scores = list2;
        this.eta = eta;
        this.message = message;
    }

    public final List<Long> getDays() {
        return this.days;
    }

    public final Long getEta() {
        return this.eta;
    }

    public final String getMessage() {
        return this.message;
    }

    public final List<Double> getScores() {
        return this.scores;
    }
}
