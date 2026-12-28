package explorer;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\b\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0006\u0010\u0007R\u0019\u0010\b\u001a\n \t*\u0004\u0018\u00010\u00030\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u0007"}, d2 = {"Lexplorer/RaceGlass;", "", "poster", "Landroid/graphics/Bitmap;", "<init>", "(Landroid/graphics/Bitmap;)V", "getPoster", "()Landroid/graphics/Bitmap;", "mirror", "kotlin.jvm.PlatformType", "getMirror"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class RaceGlass {
    private final Bitmap mirror;
    private final Bitmap poster;

    public RaceGlass(Bitmap poster) {
        Intrinsics.checkNotNullParameter(poster, "poster");
        this.poster = poster;
        this.mirror = Bitmap.createBitmap(40, 50, Bitmap.Config.ARGB_8888);
        Bitmap small = this.poster;
        Iterator it = CollectionsKt.listOf(new Integer[]{360, 180, 88, 44, 20}).iterator();
        while (it.hasNext()) {
            int n = ((Number) it.next()).intValue();
            Bitmap bitmapCreateScaledBitmap = Bitmap.createScaledBitmap(small, n, (n * 5) / 4, true);
            Intrinsics.checkNotNullExpressionValue(bitmapCreateScaledBitmap, "createScaledBitmap(...)");
            small = bitmapCreateScaledBitmap;
        }
        Canvas c = new Canvas(this.mirror);
        Paint p = new Paint(3);
        c.drawBitmap(small, (Rect) null, new RectF(0.0f, 0.0f, 40.0f, 50.0f), p);
        p.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        c.scale(1.0f, 1.25f);
        p.setShader(new RadialGradient(20.0f, 20.0f, 19.0f, new int[]{-1, -1056964609, 0}, new float[]{0.0f, 0.54f, 1.0f}, Shader.TileMode.CLAMP));
        c.drawRect(0.0f, 0.0f, 40.0f, 40.0f, p);
    }

    public final Bitmap getPoster() {
        return this.poster;
    }

    public final Bitmap getMirror() {
        return this.mirror;
    }
}
