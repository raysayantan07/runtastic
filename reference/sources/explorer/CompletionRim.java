package explorer;

import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.SweepGradient;
import kotlin.Metadata;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000N\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\b\u0002\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J0\u0010\b\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\rH\u0002J6\u0010\u001f\u001a\u00020\t2\u0006\u0010 \u001a\u00020\u000b2\u0006\u0010!\u001a\u00020\r2\u0006\u0010\"\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\rR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\rX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e¢\u0006\u0002\n\u0000"}, d2 = {"Lexplorer/CompletionRim;", "", "<init>", "()V", "dots", "Landroid/graphics/Paint;", "colors", "", "drawDots", "", "c", "Landroid/graphics/Canvas;", "mid", "", "dp", "pulse", "phase", "paint", "bounds", "Landroid/graphics/RectF;", "rotation", "Landroid/graphics/Matrix;", "spectrum", "Landroid/graphics/SweepGradient;", "widths", "", "strengths", "span", "corner", "mask", "Landroid/graphics/LinearGradient;", "draw", "canvas", "w", "h"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class CompletionRim {
    private final RectF bounds;
    private float corner;
    private LinearGradient mask;
    private final Paint paint;
    private final Matrix rotation;
    private float span;
    private final SweepGradient spectrum;
    private final float[] strengths;
    private final float[] widths;
    private final Paint dots = new Paint(1);
    private final int[] colors = {-23468, -36196, -4484609, -9117697, -2872};

    public CompletionRim() {
        Paint $this$paint_u24lambda_u240 = new Paint(1);
        $this$paint_u24lambda_u240.setStyle(Paint.Style.STROKE);
        this.paint = $this$paint_u24lambda_u240;
        this.bounds = new RectF();
        this.rotation = new Matrix();
        this.spectrum = new SweepGradient(0.0f, 0.0f, new int[]{-1, -1, -12703, -42968, -13560532, -15593182, -14396673, -10424321, -4199, -41671, -14347230, -15921119, -13419009, -10822145, -1}, new float[]{0.0f, 0.036f, 0.066f, 0.083f, 0.103f, 0.3f, 0.36f, 0.397f, 0.445f, 0.48f, 0.52f, 0.78f, 0.87f, 0.94f, 1.0f});
        this.widths = new float[]{30.0f, 20.0f, 12.0f, 7.0f, 4.0f, 2.3f};
        this.strengths = new float[]{0.055f, 0.09f, 0.14f, 0.23f, 0.38f, 1.0f};
    }

    private final void drawDots(Canvas c, float mid, float dp, float pulse, float phase) {
        int rows;
        float step;
        float depth;
        float dy;
        float time = 6.2831855f * phase;
        float pitch = Math.max(3.55f * dp, mid / 15.0f);
        int rows2 = Math.max(1, MathKt.roundToInt((mid * 2.0f) / pitch));
        float step2 = (mid * 2.0f) / rows2;
        float depth2 = this.span * 0.78f;
        for (int row = 0; row < rows2; row++) {
            float f = 0.5f;
            float y = ((row + 0.5f) * step2) - mid;
            float dy2 = Math.max(0.0f, (Math.abs(y) - mid) + this.corner);
            float edge = this.corner - ((float) Math.sqrt(Math.max(0.0f, (this.corner * this.corner) - (dy2 * dy2))));
            float drift = ((float) Math.sin((row * 0.32f) + time)) * 0.38f;
            int col = 0;
            int i = (int) (depth2 / pitch);
            while (col < i) {
                float x = (dp * 4.0f) + ((col + f + ((row % 2) * f) + drift) * pitch);
                float fade = RangesKt.coerceIn(1.0f - (x / depth2), 0.0f, 1.0f);
                float edge2 = edge;
                float wave = (((float) Math.sin(((time * 2.0f) + (row * 0.41f)) - (col * 0.52f))) * 0.5f) + 0.5f;
                float light = fade * pulse * ((0.68f * wave) + 0.32f);
                if (light >= 0.025f) {
                    int seed = (((row * 13) + (col * 7)) + (row * col)) % 17;
                    rows = rows2;
                    step = step2;
                    depth = depth2;
                    this.dots.setColor(this.colors[(((row + col) / 3) + (seed % 2)) % this.colors.length]);
                    this.dots.setAlpha((int) (((seed * 4.0f) + 135.0f) * light));
                    float edge3 = col;
                    dy = dy2;
                    c.drawCircle((-edge2) - x, (0.15f * pitch * ((float) Math.sin((edge3 * 0.35f) + time))) + y, ((0.115f * fade) + 0.105f + (0.065f * wave)) * pitch, this.dots);
                } else {
                    rows = rows2;
                    step = step2;
                    depth = depth2;
                    dy = dy2;
                }
                col++;
                dy2 = dy;
                edge = edge2;
                rows2 = rows;
                step2 = step;
                depth2 = depth;
                f = 0.5f;
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:11:0x0045  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void draw(android.graphics.Canvas r23, float r24, float r25, float r26, float r27, float r28) {
        /*
            Method dump skipped, instructions count: 277
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.CompletionRim.draw(android.graphics.Canvas, float, float, float, float, float):void");
    }
}
