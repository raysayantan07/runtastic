package explorer;

import java.time.Duration;
import java.time.Instant;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Model.kt */
@Metadata(d1 = {"\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0019\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001BK\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u000e\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\b\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u000b\u0012\b\u0010\f\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\r\u001a\u00020\u000e¢\u0006\u0004\b\u000f\u0010\u0010J\t\u0010\u001e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u001f\u001a\u00020\u0003HÆ\u0003J\t\u0010 \u001a\u00020\u0006HÆ\u0003J\u0011\u0010!\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\bHÆ\u0003J\u0010\u0010\"\u001a\u0004\u0018\u00010\u000bHÆ\u0003¢\u0006\u0002\u0010\u0019J\u000b\u0010#\u001a\u0004\u0018\u00010\u0006HÆ\u0003J\t\u0010$\u001a\u00020\u000eHÆ\u0003J`\u0010%\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00062\u0010\b\u0002\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\b2\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\u00062\b\b\u0002\u0010\r\u001a\u00020\u000eHÆ\u0001¢\u0006\u0002\u0010&J\u0013\u0010'\u001a\u00020(2\b\u0010)\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010*\u001a\u00020\u000bHÖ\u0001J\t\u0010+\u001a\u00020,HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u0011\u0010\u0005\u001a\u00020\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015R\u0019\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\b¢\u0006\b\n\u0000\u001a\u0004\b\u0016\u0010\u0017R\u0015\u0010\n\u001a\u0004\u0018\u00010\u000b¢\u0006\n\n\u0002\u0010\u001a\u001a\u0004\b\u0018\u0010\u0019R\u0013\u0010\f\u001a\u0004\u0018\u00010\u0006¢\u0006\b\n\u0000\u001a\u0004\b\u001b\u0010\u0015R\u0011\u0010\r\u001a\u00020\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u001c\u0010\u001d¨\u0006-"}, d2 = {"Lexplorer/Sleep;", "", "start", "Ljava/time/Instant;", "end", "duration", "Ljava/time/Duration;", "stages", "", "Lexplorer/Stage;", "score", "", "recordDuration", "origin", "Lexplorer/Origin;", "<init>", "(Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/util/List;Ljava/lang/Integer;Ljava/time/Duration;Lexplorer/Origin;)V", "getStart", "()Ljava/time/Instant;", "getEnd", "getDuration", "()Ljava/time/Duration;", "getStages", "()Ljava/util/List;", "getScore", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "getRecordDuration", "getOrigin", "()Lexplorer/Origin;", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "(Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/util/List;Ljava/lang/Integer;Ljava/time/Duration;Lexplorer/Origin;)Lexplorer/Sleep;", "equals", "", "other", "hashCode", "toString", "", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Sleep {
    private final Duration duration;
    private final Instant end;
    private final Origin origin;
    private final Duration recordDuration;
    private final Integer score;
    private final List<Stage> stages;
    private final Instant start;

    public static /* synthetic */ Sleep copy$default(Sleep sleep, Instant instant, Instant instant2, Duration duration, List list, Integer num, Duration duration2, Origin origin, int i, Object obj) {
        if ((i & 1) != 0) {
            instant = sleep.start;
        }
        if ((i & 2) != 0) {
            instant2 = sleep.end;
        }
        if ((i & 4) != 0) {
            duration = sleep.duration;
        }
        if ((i & 8) != 0) {
            list = sleep.stages;
        }
        if ((i & 16) != 0) {
            num = sleep.score;
        }
        if ((i & 32) != 0) {
            duration2 = sleep.recordDuration;
        }
        if ((i & 64) != 0) {
            origin = sleep.origin;
        }
        Duration duration3 = duration2;
        Origin origin2 = origin;
        Integer num2 = num;
        Duration duration4 = duration;
        return sleep.copy(instant, instant2, duration4, list, num2, duration3, origin2);
    }

    /* renamed from: component1, reason: from getter */
    public final Instant getStart() {
        return this.start;
    }

    /* renamed from: component2, reason: from getter */
    public final Instant getEnd() {
        return this.end;
    }

    /* renamed from: component3, reason: from getter */
    public final Duration getDuration() {
        return this.duration;
    }

    public final List<Stage> component4() {
        return this.stages;
    }

    /* renamed from: component5, reason: from getter */
    public final Integer getScore() {
        return this.score;
    }

    /* renamed from: component6, reason: from getter */
    public final Duration getRecordDuration() {
        return this.recordDuration;
    }

    /* renamed from: component7, reason: from getter */
    public final Origin getOrigin() {
        return this.origin;
    }

    public final Sleep copy(Instant start, Instant end, Duration duration, List<Stage> stages, Integer score, Duration recordDuration, Origin origin) {
        Intrinsics.checkNotNullParameter(start, "start");
        Intrinsics.checkNotNullParameter(end, "end");
        Intrinsics.checkNotNullParameter(duration, "duration");
        Intrinsics.checkNotNullParameter(origin, "origin");
        return new Sleep(start, end, duration, stages, score, recordDuration, origin);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Sleep)) {
            return false;
        }
        Sleep sleep = (Sleep) other;
        return Intrinsics.areEqual(this.start, sleep.start) && Intrinsics.areEqual(this.end, sleep.end) && Intrinsics.areEqual(this.duration, sleep.duration) && Intrinsics.areEqual(this.stages, sleep.stages) && Intrinsics.areEqual(this.score, sleep.score) && Intrinsics.areEqual(this.recordDuration, sleep.recordDuration) && Intrinsics.areEqual(this.origin, sleep.origin);
    }

    public int hashCode() {
        return (((((((((((this.start.hashCode() * 31) + this.end.hashCode()) * 31) + this.duration.hashCode()) * 31) + (this.stages == null ? 0 : this.stages.hashCode())) * 31) + (this.score == null ? 0 : this.score.hashCode())) * 31) + (this.recordDuration != null ? this.recordDuration.hashCode() : 0)) * 31) + this.origin.hashCode();
    }

    public String toString() {
        return "Sleep(start=" + this.start + ", end=" + this.end + ", duration=" + this.duration + ", stages=" + this.stages + ", score=" + this.score + ", recordDuration=" + this.recordDuration + ", origin=" + this.origin + ")";
    }

    public Sleep(Instant start, Instant end, Duration duration, List<Stage> list, Integer score, Duration recordDuration, Origin origin) {
        Intrinsics.checkNotNullParameter(start, "start");
        Intrinsics.checkNotNullParameter(end, "end");
        Intrinsics.checkNotNullParameter(duration, "duration");
        Intrinsics.checkNotNullParameter(origin, "origin");
        this.start = start;
        this.end = end;
        this.duration = duration;
        this.stages = list;
        this.score = score;
        this.recordDuration = recordDuration;
        this.origin = origin;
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

    public final List<Stage> getStages() {
        return this.stages;
    }

    public final Integer getScore() {
        return this.score;
    }

    public final Duration getRecordDuration() {
        return this.recordDuration;
    }

    public final Origin getOrigin() {
        return this.origin;
    }
}
