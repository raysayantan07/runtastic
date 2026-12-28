package explorer;

import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\b\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0003\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u000e\u001a\u00020\u0003HÆ\u0003J\t\u0010\u000f\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J'\u0010\u0011\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u0012\u001a\u00020\u00132\b\u0010\u0014\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0015\u001a\u00020\u0005HÖ\u0001J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n"}, d2 = {"Lexplorer/Exercise;", "", "name", "", "sets", "", "reps", "<init>", "(Ljava/lang/String;ILjava/lang/String;)V", "getName", "()Ljava/lang/String;", "getSets", "()I", "getReps", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "toString"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class Exercise {
    private final String name;
    private final String reps;
    private final int sets;

    public static /* synthetic */ Exercise copy$default(Exercise exercise, String str, int i, String str2, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            str = exercise.name;
        }
        if ((i2 & 2) != 0) {
            i = exercise.sets;
        }
        if ((i2 & 4) != 0) {
            str2 = exercise.reps;
        }
        return exercise.copy(str, i, str2);
    }

    /* renamed from: component1, reason: from getter */
    public final String getName() {
        return this.name;
    }

    /* renamed from: component2, reason: from getter */
    public final int getSets() {
        return this.sets;
    }

    /* renamed from: component3, reason: from getter */
    public final String getReps() {
        return this.reps;
    }

    public final Exercise copy(String name, int sets, String reps) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(reps, "reps");
        return new Exercise(name, sets, reps);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Exercise)) {
            return false;
        }
        Exercise exercise = (Exercise) other;
        return Intrinsics.areEqual(this.name, exercise.name) && this.sets == exercise.sets && Intrinsics.areEqual(this.reps, exercise.reps);
    }

    public int hashCode() {
        return (((this.name.hashCode() * 31) + Integer.hashCode(this.sets)) * 31) + this.reps.hashCode();
    }

    public String toString() {
        return "Exercise(name=" + this.name + ", sets=" + this.sets + ", reps=" + this.reps + ')';
    }

    public Exercise(String name, int sets, String reps) {
        Intrinsics.checkNotNullParameter(name, "name");
        Intrinsics.checkNotNullParameter(reps, "reps");
        this.name = name;
        this.sets = sets;
        this.reps = reps;
    }

    public final String getName() {
        return this.name;
    }

    public final String getReps() {
        return this.reps;
    }

    public final int getSets() {
        return this.sets;
    }
}
