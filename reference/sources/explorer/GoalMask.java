package explorer;

import androidx.compose.animation.core.EasingKt;
import androidx.compose.ui.geometry.Rect;
import androidx.compose.ui.graphics.AndroidPath_androidKt;
import androidx.compose.ui.graphics.Outline;
import androidx.compose.ui.graphics.Path;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.LayoutDirection;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\b\b\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\b\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005¢\u0006\u0004\b\u0006\u0010\u0007J'\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0016¢\u0006\u0004\b\u0015\u0010\u0016R\u0013\u0010\u0002\u001a\u00020\u0003¢\u0006\n\n\u0002\u0010\n\u001a\u0004\b\b\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\f"}, d2 = {"Lexplorer/GoalMask;", "Landroidx/compose/ui/graphics/Shape;", "origin", "Landroidx/compose/ui/geometry/Offset;", "progress", "", "<init>", "(JFLkotlin/jvm/internal/DefaultConstructorMarker;)V", "getOrigin-F1C5BW0", "()J", "J", "getProgress", "()F", "createOutline", "Landroidx/compose/ui/graphics/Outline;", "size", "Landroidx/compose/ui/geometry/Size;", "layoutDirection", "Landroidx/compose/ui/unit/LayoutDirection;", "density", "Landroidx/compose/ui/unit/Density;", "createOutline-Pq9zytI", "(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class GoalMask implements Shape {
    private final long origin;
    private final float progress;

    public /* synthetic */ GoalMask(long j, float f, DefaultConstructorMarker defaultConstructorMarker) {
        this(j, f);
    }

    private GoalMask(long origin, float progress) {
        this.origin = origin;
        this.progress = progress;
    }

    /* renamed from: getOrigin-F1C5BW0, reason: not valid java name and from getter */
    public final long getOrigin() {
        return this.origin;
    }

    public final float getProgress() {
        return this.progress;
    }

    /* renamed from: createOutline-Pq9zytI, reason: not valid java name */
    public Outline m14createOutlinePq9zytI(long size, LayoutDirection layoutDirection, Density density) {
        Intrinsics.checkNotNullParameter(layoutDirection, "layoutDirection");
        Intrinsics.checkNotNullParameter(density, "density");
        long arg0$iv = this.origin;
        int bits$iv$iv$iv = (int) (arg0$iv >> 32);
        int bits$iv$iv$iv2 = (int) (size >> 32);
        float x = RangesKt.coerceIn(Float.intBitsToFloat(bits$iv$iv$iv), 0.0f, Float.intBitsToFloat(bits$iv$iv$iv2));
        long arg0$iv2 = this.origin;
        int bits$iv$iv$iv3 = (int) (arg0$iv2 & 4294967295L);
        int bits$iv$iv$iv4 = (int) (size & 4294967295L);
        float y = RangesKt.coerceIn(Float.intBitsToFloat(bits$iv$iv$iv3), 0.0f, Float.intBitsToFloat(bits$iv$iv$iv4));
        int bits$iv$iv$iv5 = (int) (size >> 32);
        int bits$iv$iv$iv6 = (int) (size & 4294967295L);
        float radius = ((float) Math.hypot(Math.max(x, Float.intBitsToFloat(bits$iv$iv$iv5) - x), Math.max(y, Float.intBitsToFloat(bits$iv$iv$iv6) - y))) * EasingKt.getFastOutSlowInEasing().transform(RangesKt.coerceIn(this.progress * 1.35f, 0.0f, 1.0f));
        Path $this$createOutline_Pq9zytI_u24lambda_u240 = AndroidPath_androidKt.Path();
        Path.addOval$default($this$createOutline_Pq9zytI_u24lambda_u240, new Rect(x - radius, y - radius, x + radius, y + radius), (Path.Direction) null, 2, (Object) null);
        return new Outline.Generic($this$createOutline_Pq9zytI_u24lambda_u240);
    }
}
