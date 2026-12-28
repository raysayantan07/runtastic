package explorer;

import androidx.compose.ui.geometry.Rect;
import java.time.LocalDate;
import java.util.List;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000b\b\u0002\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\f\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0006\u0010\u0007\u001a\u00020\b\u0012\u0006\u0010\t\u001a\u00020\n¢\u0006\u0004\b\u000b\u0010\fR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0017\u0010\u0004\u001a\b\u0012\u0004\u0012\u00020\u00060\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\b¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u0011\u0010\t\u001a\u00020\n¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014¨\u0006\u0015"}, d2 = {"Lexplorer/PreviewTarget;", "", "date", "Ljava/time/LocalDate;", "sessions", "", "Lexplorer/SessionRef;", "tile", "Landroidx/compose/ui/geometry/Rect;", "mark", "Lexplorer/Mark;", "<init>", "(Ljava/time/LocalDate;Ljava/util/List;Landroidx/compose/ui/geometry/Rect;Lexplorer/Mark;)V", "getDate", "()Ljava/time/LocalDate;", "getSessions", "()Ljava/util/List;", "getTile", "()Landroidx/compose/ui/geometry/Rect;", "getMark", "()Lexplorer/Mark;", "app_debug"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
final class PreviewTarget {
    private final LocalDate date;
    private final Mark mark;
    private final List<SessionRef> sessions;
    private final Rect tile;

    public PreviewTarget(LocalDate date, List<SessionRef> list, Rect tile, Mark mark) {
        Intrinsics.checkNotNullParameter(date, "date");
        Intrinsics.checkNotNullParameter(list, "sessions");
        Intrinsics.checkNotNullParameter(tile, "tile");
        Intrinsics.checkNotNullParameter(mark, "mark");
        this.date = date;
        this.sessions = list;
        this.tile = tile;
        this.mark = mark;
    }

    public final LocalDate getDate() {
        return this.date;
    }

    public final Mark getMark() {
        return this.mark;
    }

    public final List<SessionRef> getSessions() {
        return this.sessions;
    }

    public final Rect getTile() {
        return this.tile;
    }
}
