package explorer;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0007\b\u0002\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J.\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u0011J\u001e\u0010\u0014\u001a\u00020\u00072\u0006\u0010\u0015\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u00112\u0006\u0010\u0017\u001a\u00020\u0011J.\u0010\u0018\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u00112\u0006\u0010\u0017\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u0011R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000"}, d2 = {"Lexplorer/RaceBurst;", "", "<init>", "()V", "ink", "Landroid/graphics/Paint;", "path", "Landroid/graphics/Path;", "tones", "", "cover", "", "c", "Landroid/graphics/Canvas;", "face", "Landroid/graphics/Bitmap;", "w", "", "h", "t", "window", "x", "y", "r", "front"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class RaceBurst {
    private final Paint ink = new Paint(3);
    private final Path path = new Path();
    private final int[] tones = {-9179905, -1, -29985};

    public final void cover(Canvas c, Bitmap face, float w, float h, float t) {
        Intrinsics.checkNotNullParameter(c, "c");
        Intrinsics.checkNotNullParameter(face, "face");
        float charge = YearKt.glassEase((t - 0.4f) / 0.28f);
        this.ink.setStyle(Paint.Style.FILL);
        this.ink.setShader(null);
        this.ink.setColor(-1);
        if (charge > 0.98f) {
            c.drawColor(-16777216);
        }
        c.save();
        c.scale(w / 720.0f, h / 900.0f);
        c.drawBitmap(face, 0.0f, 0.0f, this.ink);
        this.ink.setShader(new RadialGradient(360.0f, 450.0f, 610.0f, new int[]{-1, -4920065, 1441757439}, (float[]) null, Shader.TileMode.CLAMP));
        this.ink.setAlpha((int) (224 * charge));
        c.drawRoundRect(new RectF(0.0f, 0.0f, 720.0f, 900.0f), 91.0f, 91.0f, this.ink);
        this.ink.setShader(null);
        c.restore();
    }

    public final Path window(float x, float y, float r) {
        this.path.rewind();
        this.path.addCircle(x, y, r, Path.Direction.CW);
        return this.path;
    }

    public final void front(Canvas c, float x, float y, float r, float t) {
        Intrinsics.checkNotNullParameter(c, "c");
        float f = 3.1415925f;
        float strength = RangesKt.coerceIn((float) Math.sin(t * 3.1415925f), 0.0f, 1.0f);
        this.ink.setStyle(Paint.Style.STROKE);
        for (int k = 6; -1 < k; k--) {
            this.ink.setColor(this.tones[k % 3]);
            this.ink.setAlpha((int) ((242 * strength) / (k + 1)));
            this.ink.setStrokeWidth(x * ((k * 0.009f * k) + 0.008f));
            c.drawCircle(x, y, r, this.ink);
        }
        this.ink.setStyle(Paint.Style.FILL);
        int i = 0;
        while (i < 144) {
            float a = (i * 2.39996f) + (0.2f * t);
            float life = ((i * 0.618034f) + (2 * t)) % 1.0f;
            float dist = ((life - 0.35f) * x * 0.36f) + r;
            this.ink.setColor(this.tones[i % 3]);
            this.ink.setAlpha(RangesKt.coerceIn((int) (255 * strength * ((float) Math.sin(life * f))), 0, 255));
            c.drawCircle((((float) Math.cos(a)) * dist) + x, (((float) Math.sin(a)) * dist) + y, (((i % 4) * 0.002f) + 0.003f) * x, this.ink);
            i++;
            strength = strength;
            f = 3.1415925f;
        }
    }
}
