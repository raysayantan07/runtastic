package explorer;

import kotlin.Metadata;
import kotlin.enums.EnumEntries;
import kotlin.enums.EnumEntriesKt;

/* compiled from: Workout.kt */
@Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\b\n\b\u0086\u0081\u0002\u0018\u00002\b\u0012\u0004\u0012\u00020\u00000\u0001B\u0011\b\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007j\u0002\b\bj\u0002\b\tj\u0002\b\nj\u0002\b\u000bj\u0002\b\f¨\u0006\r"}, d2 = {"Lexplorer/ActivityKind;", "", "label", "", "<init>", "(Ljava/lang/String;ILjava/lang/String;)V", "getLabel", "()Ljava/lang/String;", "Run", "Strength", "PB", "Race", "Rest", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public enum ActivityKind {
    Run("Run"),
    Strength("Strength training"),
    PB("PB attempt"),
    Race("Race"),
    Rest("Rest");

    private final String label;
    private static final /* synthetic */ EnumEntries $ENTRIES = EnumEntriesKt.enumEntries($VALUES);

    ActivityKind(String label) {
        this.label = label;
    }

    public final String getLabel() {
        return this.label;
    }

    public static EnumEntries<ActivityKind> getEntries() {
        return $ENTRIES;
    }
}
