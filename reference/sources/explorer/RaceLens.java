package explorer;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000`\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0005\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\b\u0002\u0018\u00002\u00020\u0001B\u0007¢\u0006\u0004\b\u0002\u0010\u0003J>\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00132\u0006\u0010\u0014\u001a\u00020\u00132\u0006\u0010\u0015\u001a\u00020\u00132\u0006\u0010\u0016\u001a\u00020\u00132\u0006\u0010\u0017\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u0019JN\u0010#\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010$\u001a\u00020%2\u0006\u0010\u0014\u001a\u00020\u00132\u0006\u0010&\u001a\u00020\u00132\u0006\u0010'\u001a\u00020\u00132\u0006\u0010(\u001a\u00020\u00132\u0006\u0010)\u001a\u00020\u00132\u0006\u0010*\u001a\u00020\u00132\u0006\u0010+\u001a\u00020\u0013R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\b\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\rX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u001bX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\u0019X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0019X\u0082D¢\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\tX\u0082\u0004¢\u0006\u0002\n\u0000R\u000e\u0010\u001f\u001a\u00020\u000bX\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010 \u001a\b\u0012\u0004\u0012\u00020\"0!X\u0082\u0004¢\u0006\u0002\n\u0000"}, d2 = {"Lexplorer/RaceLens;", "", "<init>", "()V", "rim", "Landroid/graphics/Path;", "track", "Landroid/graphics/PathMeasure;", "point", "", "lamp", "Landroid/graphics/Paint;", "prism", "", "illuminate", "", "c", "Landroid/graphics/Canvas;", "x", "", "w", "off", "velocity", "time", "tint", "", "blue", "Landroid/graphics/RadialGradient;", "cols", "rows", "points", "paint", "filters", "", "Landroid/graphics/PorterDuffColorFilter;", "draw", "glass", "Lexplorer/RaceGlass;", "h", "screen", "viewport", "offset", "speed", "pulse"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class RaceLens {
    private final RadialGradient blue;
    private final int cols;
    private final List<PorterDuffColorFilter> filters;
    private final Paint lamp;
    private final Paint paint;
    private final float[] point;
    private final float[] points;
    private final int[] prism;
    private final Path rim;
    private final int rows;
    private final PathMeasure track;

    public RaceLens() {
        Path $this$rim_u24lambda_u240 = new Path();
        $this$rim_u24lambda_u240.addRoundRect(new RectF(-357.0f, -447.0f, 357.0f, 447.0f), 88.0f, 88.0f, Path.Direction.CW);
        this.rim = $this$rim_u24lambda_u240;
        this.track = new PathMeasure(this.rim, true);
        this.point = new float[2];
        this.lamp = new Paint(3);
        this.prism = new int[]{-46707, -11932161, -1};
        this.blue = new RadialGradient(0.0f, 0.0f, 1.0f, -11289857, 4350719, Shader.TileMode.CLAMP);
        this.cols = 36;
        this.rows = 16;
        this.points = new float[(this.cols + 1) * (this.rows + 1) * 2];
        this.paint = new Paint(3);
        Iterable $this$map$iv = CollectionsKt.listOf(new Long[]{4294915934L, 4282966015L});
        Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$map$iv, 10));
        for (Object item$iv$iv : $this$map$iv) {
            long it = ((Number) item$iv$iv).longValue();
            destination$iv$iv.add(new PorterDuffColorFilter((int) it, PorterDuff.Mode.MULTIPLY));
        }
        this.filters = (List) destination$iv$iv;
    }

    public final void illuminate(Canvas c, float x, float w, float off, float velocity, float time, int tint) {
        Intrinsics.checkNotNullParameter(c, "c");
        int i = 1;
        float f = 1;
        float weight = f - YearKt.glassEase(Math.abs(off) / 0.66f);
        if (weight <= 0.0f) {
            return;
        }
        c.save();
        c.translate(x, 0.0f);
        c.scale(w / 720.0f, w / 720.0f);
        float angle = 6.283185f * time;
        float breath = (float) Math.sin(angle);
        this.lamp.setStyle(Paint.Style.FILL);
        float focus = f - YearKt.glassEase(Math.abs(off) / 0.28f);
        if (focus > 0.0f) {
            this.lamp.setShader(new RadialGradient(190.0f * ((float) Math.cos(angle)), (-100.0f) + (140.0f * breath), 455.0f + (65.0f * breath), tint, 0, Shader.TileMode.CLAMP));
            this.lamp.setAlpha((int) ((48 + (21 * breath)) * focus));
            c.drawPath(this.rim, this.lamp);
            this.lamp.setShader(new RadialGradient((-225.0f) * ((float) Math.cos(angle)), (-195.0f) - (130.0f * breath), 380.0f, -4719873, 0, Shader.TileMode.CLAMP));
            this.lamp.setAlpha((int) ((41 - (14 * breath)) * focus));
            c.drawPath(this.rim, this.lamp);
        }
        float shift = (555.0f * off) + (19.0f * velocity) + (88.0f * breath);
        float strength = ((((float) Math.cos(2 * angle)) * 0.13f) + 0.79f + (Math.min(1.0f, Math.abs(velocity)) * 0.08f)) * weight;
        int end = 0;
        for (int i2 = 2; end < i2; i2 = 2) {
            float arc = (end * this.track.getLength() * 0.5f) + 607.0f + shift;
            int channel = 0;
            int length = this.prism.length;
            while (channel < length) {
                switch (channel) {
                    case 0:
                        i = -1;
                        break;
                    case 1:
                        break;
                    default:
                        i = 0;
                        break;
                }
                float split = i * ((Math.abs(velocity) * 7.0f) + 17.0f);
                float focus2 = focus;
                this.track.getPosTan(((arc + split) + this.track.getLength()) % this.track.getLength(), this.point, null);
                boolean core = channel == 2;
                this.lamp.setShader(new RadialGradient(this.point[0], this.point[1], core ? 72.0f : 143.0f, this.prism[channel], 0, Shader.TileMode.CLAMP));
                this.lamp.setStyle(Paint.Style.FILL);
                this.lamp.setAlpha((int) ((core ? 190 : 153) * strength));
                float weight2 = weight;
                c.drawCircle(this.point[0], this.point[1], 144.0f, this.lamp);
                this.lamp.setStyle(Paint.Style.STROKE);
                this.lamp.setStrokeWidth(core ? 6.0f : 13.0f);
                this.lamp.setAlpha((int) (255 * strength));
                c.drawPath(this.rim, this.lamp);
                channel++;
                weight = weight2;
                focus = focus2;
                i = 1;
            }
            end++;
            i = 1;
        }
        c.restore();
    }

    public final void draw(Canvas c, RaceGlass glass, float w, float h, float screen, float viewport, float offset, float speed, float pulse) {
        float reach;
        float boundary;
        float distance;
        float bend;
        int i;
        float f;
        float room;
        float reach2;
        float boundary2;
        int j;
        int i2;
        Intrinsics.checkNotNullParameter(c, "c");
        Intrinsics.checkNotNullParameter(glass, "glass");
        float distance2 = Math.abs(offset);
        float bend2 = YearKt.glassEase(distance2 / 0.84f);
        float x0 = (screen * 0.5f) + (w * offset * 1.205f);
        float split = w * ((0.016f * bend2) + (0.035f * pulse));
        float room2 = Math.max(0.0f, ((0.91f * viewport) / h) - 1.0f);
        float gap = (((screen * 0.5f) - Math.abs(x0 - (screen * 0.5f))) - (w * 0.5f)) / w;
        float approach = YearKt.glassEase((0.35f - gap) / 0.31f) * YearKt.glassEase(distance2 / 0.23f);
        float merge = YearKt.glassEase((0.19f - gap) / 0.29f);
        float side = Math.signum(offset);
        float boundary3 = side < 0.0f ? 0.0f : screen;
        float reach3 = w * ((0.31f * merge) + 0.19f);
        float f2 = 1;
        float reflection = approach * (f2 - YearKt.glassEase((distance2 - 1.0f) / 0.33f));
        if (reflection > 0.0f) {
            this.paint.setColorFilter(null);
            this.paint.setAlpha((int) ((100 + (122 * merge)) * reflection));
            c.save();
            c.translate(boundary3, 0.0f);
            c.scale(-1.0f, 1.0f);
            float ry = Math.min(0.49f * viewport, h * ((merge * 0.24f) + 0.62f));
            c.drawBitmap(glass.getMirror(), (Rect) null, new RectF(-reach3, -ry, reach3, ry), this.paint);
            c.restore();
        }
        int pass = -1;
        while (pass < 2) {
            int i3 = 0;
            int j2 = 0;
            int i4 = this.rows;
            if (0 <= i4) {
                while (true) {
                    float v = (j2 / this.rows) - 0.5f;
                    int k = 0;
                    int i5 = i3;
                    int i6 = this.cols;
                    if (0 <= i6) {
                        while (true) {
                            reach = reach3;
                            boundary = boundary3;
                            float u = (k / this.cols) - 0.5f;
                            float inset = 0.14f * w * bend2 * side;
                            float base = (x0 + (w * u)) - inset;
                            float f3 = 2;
                            float edge = (Math.abs(base - (screen * 0.5f)) * f3) / screen;
                            distance = distance2;
                            bend = bend2;
                            float t = RangesKt.coerceIn((edge - 0.53f) / 0.47f, 0.0f, 1.0f);
                            float flare = t * t * t * approach;
                            float f4 = 4;
                            float pinch = (f2 - ((f4 * v) * v)) * pulse * (f2 - ((f3 * u) * u));
                            float pull = side * w * flare * ((Math.abs(speed) * 0.009f) + 0.082f);
                            float x = (base + pull) - ((((0.34f * u) * pinch) + ((0.012f * speed) * (f2 - ((f4 * v) * v)))) * w);
                            int i7 = i5 + 1;
                            j = j2;
                            i2 = i4;
                            this.points[i5] = x + (pass * split * Math.min(1.0f, edge));
                            float stretch = Math.min(room2, 1.48f) * flare;
                            i5 = i7 + 1;
                            i = 1065353216;
                            this.points[i7] = (h * v * (stretch + 1.0f + (pulse * 0.24f * (f2 - ((f4 * u) * u))))) + (pass * split * ((f3 * v) + pulse));
                            if (k == i6) {
                                break;
                            }
                            k++;
                            bend2 = bend;
                            reach3 = reach;
                            boundary3 = boundary;
                            distance2 = distance;
                            j2 = j;
                            i4 = i2;
                        }
                    } else {
                        reach = reach3;
                        boundary = boundary3;
                        j = j2;
                        i2 = i4;
                        distance = distance2;
                        bend = bend2;
                        i = 1065353216;
                    }
                    i3 = i5;
                    int j3 = j;
                    int i8 = i2;
                    if (j3 == i8) {
                        break;
                    }
                    j2 = j3 + 1;
                    i4 = i8;
                    bend2 = bend;
                    reach3 = reach;
                    boundary3 = boundary;
                    distance2 = distance;
                }
            } else {
                reach = reach3;
                boundary = boundary3;
                distance = distance2;
                bend = bend2;
                i = 1065353216;
            }
            this.paint.setColorFilter(pass == 0 ? null : this.filters.get((pass + 1) / 2));
            float bend3 = bend;
            float intensity = Math.max(bend3, pulse);
            this.paint.setAlpha((int) (pass == 0 ? 255 - (108 * intensity) : 145 * intensity));
            if (this.paint.getAlpha() == 0) {
                f = f2;
                room = room2;
                reach2 = reach;
                boundary2 = boundary;
            } else {
                f = f2;
                reach2 = reach;
                boundary2 = boundary;
                room = room2;
                c.drawBitmapMesh(glass.getPoster(), this.cols, this.rows, this.points, 0, null, 0, this.paint);
            }
            pass++;
            room2 = room;
            f2 = f;
            distance2 = distance;
            reach3 = reach2;
            boundary3 = boundary2;
            bend2 = bend3;
        }
        float reach4 = reach3;
        float boundary4 = boundary3;
        if (reflection > 0.0f) {
            this.paint.setColorFilter(null);
            float f5 = 65;
            this.paint.setAlpha((int) ((f5 + (f5 * merge)) * reflection));
            c.save();
            c.translate(boundary4, 0.0f);
            c.scale(reach4, Math.min(0.48f * viewport, 0.77f * h));
            this.paint.setShader(this.blue);
            c.drawCircle(0.0f, 0.0f, 1.0f, this.paint);
            this.paint.setShader(null);
            c.restore();
        }
    }
}
