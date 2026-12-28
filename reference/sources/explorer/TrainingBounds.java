package explorer;

import androidx.compose.ui.geometry.Offset;
import androidx.compose.ui.geometry.Rect;
import androidx.compose.ui.graphics.Color;
import java.time.LocalDate;
import kotlin.Metadata;
import kotlin.Triple;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0005\b\u0002\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003R-\u0010\u0004\u001a\u001c\u0012\u0018\u0012\u0016\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\b\u0012\u0004\u0012\u00020\t\u0018\u00010\u00060\u0005¢\u0006\n\n\u0002\u0010\f\u001a\u0004\b\n\u0010\u000bR\u001c\u0010\r\u001a\u00020\u000eX\u0086\u000e¢\u0006\u0010\n\u0002\u0010\u0013\u001a\u0004\b\u000f\u0010\u0010\"\u0004\b\u0011\u0010\u0012"}, d2 = {"Lexplorer/TrainingBounds;", "", "<init>", "()V", "rows", "", "Lkotlin/Triple;", "Ljava/time/LocalDate;", "Landroidx/compose/ui/geometry/Rect;", "Landroidx/compose/ui/graphics/Color;", "getRows", "()[Lkotlin/Triple;", "[Lkotlin/Triple;", "origin", "Landroidx/compose/ui/geometry/Offset;", "getOrigin-F1C5BW0", "()J", "setOrigin-k-4lQ0M", "(J)V", "J"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class TrainingBounds {
    private final Triple<LocalDate, Rect, Color>[] rows = new Triple[7];
    private long origin = Offset.Companion.getZero-F1C5BW0();

    public final Triple<LocalDate, Rect, Color>[] getRows() {
        return this.rows;
    }

    /* renamed from: getOrigin-F1C5BW0, reason: not valid java name and from getter */
    public final long getOrigin() {
        return this.origin;
    }

    /* renamed from: setOrigin-k-4lQ0M, reason: not valid java name */
    public final void m107setOrigink4lQ0M(long j) {
        this.origin = j;
    }
}
