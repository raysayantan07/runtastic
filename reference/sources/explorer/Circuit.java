package explorer;

import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0010\u000b\n\u0002\b\u0003\n\u0002\u0010\u000e\b\u0082\b\u0018\u00002\u00020\u0001B+\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u000f\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\u000f\u0010\u0011\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006HÆ\u0003J-\u0010\u0012\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\u000e\b\u0002\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006HÆ\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\b\u0010\u0015\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÖ\u0001J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\u000bR\u0017\u0010\u0005\u001a\b\u0012\u0004\u0012\u00020\u00070\u0006¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000e"}, d2 = {"Lexplorer/Circuit;", "", "rounds", "", "restSeconds", "moves", "", "Lexplorer/Exercise;", "<init>", "(IILjava/util/List;)V", "getRounds", "()I", "getRestSeconds", "getMoves", "()Ljava/util/List;", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "toString", ""}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final /* data */ class Circuit {
    private final List<Exercise> moves;
    private final int restSeconds;
    private final int rounds;

    public Circuit() {
        this(0, 0, null, 7, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ Circuit copy$default(Circuit circuit, int i, int i2, List list, int i3, Object obj) {
        if ((i3 & 1) != 0) {
            i = circuit.rounds;
        }
        if ((i3 & 2) != 0) {
            i2 = circuit.restSeconds;
        }
        if ((i3 & 4) != 0) {
            list = circuit.moves;
        }
        return circuit.copy(i, i2, list);
    }

    /* renamed from: component1, reason: from getter */
    public final int getRounds() {
        return this.rounds;
    }

    /* renamed from: component2, reason: from getter */
    public final int getRestSeconds() {
        return this.restSeconds;
    }

    public final List<Exercise> component3() {
        return this.moves;
    }

    public final Circuit copy(int rounds, int restSeconds, List<Exercise> moves) {
        Intrinsics.checkNotNullParameter(moves, "moves");
        return new Circuit(rounds, restSeconds, moves);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Circuit)) {
            return false;
        }
        Circuit circuit = (Circuit) other;
        return this.rounds == circuit.rounds && this.restSeconds == circuit.restSeconds && Intrinsics.areEqual(this.moves, circuit.moves);
    }

    public int hashCode() {
        return (((Integer.hashCode(this.rounds) * 31) + Integer.hashCode(this.restSeconds)) * 31) + this.moves.hashCode();
    }

    public String toString() {
        return "Circuit(rounds=" + this.rounds + ", restSeconds=" + this.restSeconds + ", moves=" + this.moves + ')';
    }

    public Circuit(int rounds, int restSeconds, List<Exercise> list) {
        Intrinsics.checkNotNullParameter(list, "moves");
        this.rounds = rounds;
        this.restSeconds = restSeconds;
        this.moves = list;
    }

    public /* synthetic */ Circuit(int i, int i2, List list, int i3, DefaultConstructorMarker defaultConstructorMarker) {
        this((i3 & 1) != 0 ? 1 : i, (i3 & 2) != 0 ? 30 : i2, (i3 & 4) != 0 ? CollectionsKt.listOf(new Exercise("", 1, "10")) : list);
    }

    public final List<Exercise> getMoves() {
        return this.moves;
    }

    public final int getRestSeconds() {
        return this.restSeconds;
    }

    public final int getRounds() {
        return this.rounds;
    }
}
