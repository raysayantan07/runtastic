package explorer;

import androidx.compose.ui.geometry.Rect;
import java.util.Map;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: PlanHome.kt */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u000b\b\u0002\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0012\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t¢\u0006\u0004\b\f\u0010\rR\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u0013R\u001d\u0010\b\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u0015¨\u0006\u0016"}, d2 = {"Lexplorer/OpenDay;", "", "target", "Lexplorer/PreviewTarget;", "index", "", "rect", "Landroidx/compose/ui/geometry/Rect;", "reads", "", "Lexplorer/SessionRef;", "Lexplorer/CalendarRead;", "<init>", "(Lexplorer/PreviewTarget;ILandroidx/compose/ui/geometry/Rect;Ljava/util/Map;)V", "getTarget", "()Lexplorer/PreviewTarget;", "getIndex", "()I", "getRect", "()Landroidx/compose/ui/geometry/Rect;", "getReads", "()Ljava/util/Map;", "app_debug"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
final class OpenDay {
    private final int index;
    private final Map<SessionRef, CalendarRead> reads;
    private final Rect rect;
    private final PreviewTarget target;

    public OpenDay(PreviewTarget target, int index, Rect rect, Map<SessionRef, CalendarRead> map) {
        Intrinsics.checkNotNullParameter(target, "target");
        Intrinsics.checkNotNullParameter(rect, "rect");
        Intrinsics.checkNotNullParameter(map, "reads");
        this.target = target;
        this.index = index;
        this.rect = rect;
        this.reads = map;
    }

    public final int getIndex() {
        return this.index;
    }

    public final Map<SessionRef, CalendarRead> getReads() {
        return this.reads;
    }

    public final Rect getRect() {
        return this.rect;
    }

    public final PreviewTarget getTarget() {
        return this.target;
    }
}
