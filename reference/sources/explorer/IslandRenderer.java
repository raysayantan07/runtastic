package explorer;

import android.content.Context;
import android.opengl.GLES20;
import android.opengl.GLSurfaceView;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.collections.CollectionsKt;
import kotlin.collections.MapsKt;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.TextStreamsKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlin.text.Charsets;
import kotlin.text.StringsKt;

/* compiled from: RunnerHome.kt */
@Metadata(d1 = {"\u0000f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000b\n\u0002\b\u0005\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\b\n\u0002\b\u0003\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\b\u000b\b\u0002\u0018\u00002\u00020\u0001:\u00011B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\u0018\u0010\u001b\u001a\u00020\u00152\u0006\u0010\u001c\u001a\u00020\u00152\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J\u001c\u0010\u001f\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\"2\b\u0010#\u001a\u0004\u0018\u00010$H\u0016J\"\u0010/\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\"2\u0006\u0010,\u001a\u00020\u00152\u0006\u0010-\u001a\u00020\u0015H\u0016J\u0012\u00100\u001a\u00020 2\b\u0010!\u001a\u0004\u0018\u00010\"H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0002\n\u0000R\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\b\u0010\tR\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b\f\u0010\r\"\u0004\b\u000e\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u0014\u0010\u0018\u001a\b\u0012\u0004\u0012\u00020\u001a0\u0019X\u0082\u0004¢\u0006\u0002\n\u0000R&\u0010%\u001a\u000e\u0012\u0004\u0012\u00020'\u0012\u0004\u0012\u00020'0&X\u0086\u000e¢\u0006\u000e\n\u0000\u001a\u0004\b(\u0010)\"\u0004\b*\u0010+R\u000e\u0010,\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0015X\u0082\u000e¢\u0006\u0002\n\u0000¨\u00062"}, d2 = {"Lexplorer/IslandRenderer;", "Landroid/opengl/GLSurfaceView$Renderer;", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "table", "Lexplorer/Turntable;", "getTable", "()Lexplorer/Turntable;", "drag", "", "getDrag", "()Z", "setDrag", "(Z)V", "last", "", "elapsed", "", "program", "", "model", "outline", "parts", "", "Lexplorer/IslandRenderer$Part;", "shader", "kind", "file", "", "onSurfaceCreated", "", "gl", "Ljavax/microedition/khronos/opengles/GL10;", "config", "Ljavax/microedition/khronos/egl/EGLConfig;", "layout", "Lkotlin/Pair;", "", "getLayout", "()Lkotlin/Pair;", "setLayout", "(Lkotlin/Pair;)V", "width", "height", "scaleLocation", "onSurfaceChanged", "onDrawFrame", "Part", "app_debug"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
final class IslandRenderer implements GLSurfaceView.Renderer {
    private final Context context;
    private boolean drag;
    private double elapsed;
    private int height;
    private long last;
    private volatile Pair<Float, Float> layout;
    private int model;
    private int outline;
    private final List<Part> parts;
    private int program;
    private int scaleLocation;
    private final Turntable table;
    private int width;

    public IslandRenderer(Context context) {
        Intrinsics.checkNotNullParameter(context, "context");
        this.context = context;
        this.table = new Turntable();
        this.parts = new ArrayList();
        Float fValueOf = Float.valueOf(0.0f);
        this.layout = TuplesKt.to(fValueOf, fValueOf);
        this.width = 1;
        this.height = 1;
    }

    public final Turntable getTable() {
        return this.table;
    }

    public final boolean getDrag() {
        return this.drag;
    }

    public final void setDrag(boolean z) {
        this.drag = z;
    }

    /* compiled from: RunnerHome.kt */
    @Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\b\n\u0002\b\r\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0082\b\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0005HÆ\u0003J\t\u0010\u0012\u001a\u00020\u0007HÆ\u0003J'\u0010\u0013\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u0007HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0007HÖ\u0001J\t\u0010\u0018\u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000f¨\u0006\u0019"}, d2 = {"Lexplorer/IslandRenderer$Part;", "", "name", "", "buffers", "", "count", "", "<init>", "(Ljava/lang/String;[II)V", "getName", "()Ljava/lang/String;", "getBuffers", "()[I", "getCount", "()I", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "toString", "app_debug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    private static final /* data */ class Part {
        private final int[] buffers;
        private final int count;
        private final String name;

        public static /* synthetic */ Part copy$default(Part part, String str, int[] iArr, int i, int i2, Object obj) {
            if ((i2 & 1) != 0) {
                str = part.name;
            }
            if ((i2 & 2) != 0) {
                iArr = part.buffers;
            }
            if ((i2 & 4) != 0) {
                i = part.count;
            }
            return part.copy(str, iArr, i);
        }

        /* renamed from: component1, reason: from getter */
        public final String getName() {
            return this.name;
        }

        /* renamed from: component2, reason: from getter */
        public final int[] getBuffers() {
            return this.buffers;
        }

        /* renamed from: component3, reason: from getter */
        public final int getCount() {
            return this.count;
        }

        public final Part copy(String name, int[] buffers, int count) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(buffers, "buffers");
            return new Part(name, buffers, count);
        }

        public boolean equals(Object other) {
            if (this == other) {
                return true;
            }
            if (!(other instanceof Part)) {
                return false;
            }
            Part part = (Part) other;
            return Intrinsics.areEqual(this.name, part.name) && Intrinsics.areEqual(this.buffers, part.buffers) && this.count == part.count;
        }

        public int hashCode() {
            return (((this.name.hashCode() * 31) + Arrays.hashCode(this.buffers)) * 31) + Integer.hashCode(this.count);
        }

        public String toString() {
            return "Part(name=" + this.name + ", buffers=" + Arrays.toString(this.buffers) + ", count=" + this.count + ")";
        }

        public Part(String name, int[] buffers, int count) {
            Intrinsics.checkNotNullParameter(name, "name");
            Intrinsics.checkNotNullParameter(buffers, "buffers");
            this.name = name;
            this.buffers = buffers;
            this.count = count;
        }

        public final int[] getBuffers() {
            return this.buffers;
        }

        public final int getCount() {
            return this.count;
        }

        public final String getName() {
            return this.name;
        }
    }

    private final int shader(int kind, String file) throws IOException {
        int id = GLES20.glCreateShader(kind);
        InputStream inputStreamOpen = this.context.getAssets().open(file);
        Intrinsics.checkNotNullExpressionValue(inputStreamOpen, "open(...)");
        Reader inputStreamReader = new InputStreamReader(inputStreamOpen, Charsets.UTF_8);
        BufferedReader bufferedReader = inputStreamReader instanceof BufferedReader ? (BufferedReader) inputStreamReader : new BufferedReader(inputStreamReader, 8192);
        try {
            String text = TextStreamsKt.readText(bufferedReader);
            CloseableKt.closeFinally(bufferedReader, (Throwable) null);
            GLES20.glShaderSource(id, text);
            GLES20.glCompileShader(id);
            int[] status = new int[1];
            GLES20.glGetShaderiv(id, 35713, status, 0);
            if (!(status[0] != 0)) {
                String strGlGetShaderInfoLog = GLES20.glGetShaderInfoLog(id);
                Intrinsics.checkNotNullExpressionValue(strGlGetShaderInfoLog, "glGetShaderInfoLog(...)");
                throw new IllegalStateException(strGlGetShaderInfoLog.toString());
            }
            return id;
        } finally {
        }
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onSurfaceCreated(GL10 gl, EGLConfig config) throws IOException {
        this.program = GLES20.glCreateProgram();
        int[] iArr = {shader(35633, "runner.vert"), shader(35632, "runner.frag")};
        for (int i = 0; i < 2; i++) {
            int id = iArr[i];
            GLES20.glAttachShader(this.program, id);
            GLES20.glDeleteShader(id);
        }
        int i2 = 0;
        for (Object obj : CollectionsKt.listOf(new String[]{"position", "normal", "pigment"})) {
            int i3 = i2 + 1;
            if (i2 < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            GLES20.glBindAttribLocation(this.program, i2, (String) obj);
            i2 = i3;
        }
        GLES20.glLinkProgram(this.program);
        int[] status = new int[1];
        GLES20.glGetProgramiv(this.program, 35714, status, 0);
        if (!(status[0] != 0)) {
            String strGlGetProgramInfoLog = GLES20.glGetProgramInfoLog(this.program);
            Intrinsics.checkNotNullExpressionValue(strGlGetProgramInfoLog, "glGetProgramInfoLog(...)");
            throw new IllegalStateException(strGlGetProgramInfoLog.toString());
        }
        GLES20.glUseProgram(this.program);
        this.model = GLES20.glGetUniformLocation(this.program, "model");
        this.outline = GLES20.glGetUniformLocation(this.program, "outline");
        GLES20.glClearColor(0.87058824f, 0.9019608f, 0.8117647f, 1.0f);
        GLES20.glEnable(2929);
        GLES20.glEnable(2884);
        for (int i4 = 0; i4 < 3; i4++) {
            GLES20.glEnableVertexAttribArray(i4);
        }
        this.parts.clear();
        InputStream inputStreamOpen = this.context.getAssets().open("runner.mesh");
        try {
            InputStream inputStream = inputStreamOpen;
            Intrinsics.checkNotNull(inputStream);
            byte[] bytes = ByteStreamsKt.readBytes(inputStream);
            CloseableKt.closeFinally(inputStreamOpen, (Throwable) null);
            ByteBuffer src = ByteBuffer.allocateDirect(bytes.length).order(ByteOrder.LITTLE_ENDIAN);
            src.put(bytes);
            src.rewind();
            while (src.hasRemaining()) {
                byte[] text = new byte[16];
                src.get(text);
                int vertices = src.getInt();
                int count = src.getInt();
                int[] buffers = new int[2];
                GLES20.glGenBuffers(2, buffers, 0);
                onSurfaceCreated$upload(src, 34962, buffers[0], vertices * 40);
                onSurfaceCreated$upload(src, 34963, buffers[1], count * 2);
                this.parts.add(new Part(StringsKt.trimEnd(new String(text, Charsets.US_ASCII), new char[]{0}), buffers, count));
            }
        } finally {
        }
    }

    private static final void onSurfaceCreated$upload(ByteBuffer src, int target, int id, int size) {
        GLES20.glBindBuffer(target, id);
        GLES20.glBufferData(target, size, src.slice().order(ByteOrder.nativeOrder()), 35044);
        src.position(src.position() + size);
    }

    public final Pair<Float, Float> getLayout() {
        return this.layout;
    }

    public final void setLayout(Pair<Float, Float> pair) {
        Intrinsics.checkNotNullParameter(pair, "<set-?>");
        this.layout = pair;
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onSurfaceChanged(GL10 gl, int width, int height) {
        this.width = width;
        this.height = height;
        this.scaleLocation = GLES20.glGetUniformLocation(this.program, "scale");
    }

    @Override // android.opengl.GLSurfaceView.Renderer
    public void onDrawFrame(GL10 gl) {
        IslandRenderer islandRenderer = this;
        Pair<Float, Float> pair = islandRenderer.layout;
        float progress = ((Number) pair.component1()).floatValue();
        float covered = ((Number) pair.component2()).floatValue();
        int visible = RangesKt.coerceAtLeast(MathKt.roundToInt(islandRenderer.height * (1 - covered)), 1);
        float full = Math.min(islandRenderer.width / 6.42f, islandRenderer.height / 9.42f);
        float small = Math.min(0.64f * full, (islandRenderer.height * 0.42f) / 9.42f);
        float unit = Math.min(visible / 9.42f, ((small - full) * progress) + full);
        GLES20.glViewport(0, islandRenderer.height - visible, islandRenderer.width, visible);
        float f = 2;
        GLES20.glUniform2f(islandRenderer.scaleLocation, (f * unit) / islandRenderer.width, (f * unit) / visible);
        GLES20.glClearColor((222 + (33 * progress)) / 255.0f, (230 - (183 * progress)) / 255.0f, (207 - (36 * progress)) / 255.0f, 1.0f);
        long now = System.nanoTime();
        double dt = RangesKt.coerceIn((now - islandRenderer.last) * 1.0E-9d, 0.0d, 0.06d);
        islandRenderer.last = now;
        islandRenderer.elapsed += dt;
        if (!islandRenderer.drag) {
            islandRenderer.table.step(dt);
        }
        GLES20.glClear(16640);
        Map mapPose = RunnerKt.pose(islandRenderer.elapsed, islandRenderer.table.getAngle(), islandRenderer.table.getTilt());
        Map matrices = new LinkedHashMap(MapsKt.mapCapacity(mapPose.size()));
        for (Object obj : mapPose.entrySet()) {
            matrices.put(((Map.Entry) obj).getKey(), ((Frame) ((Map.Entry) obj).getValue()).matrix());
            covered = covered;
        }
        int pass = 1;
        while (-1 < pass) {
            GLES20.glCullFace(pass == 1 ? 1028 : 1029);
            GLES20.glUniform1f(islandRenderer.outline, pass);
            for (Part part : islandRenderer.parts) {
                GLES20.glUniformMatrix4fv(islandRenderer.model, 1, false, (float[]) MapsKt.getValue(matrices, part.getName()), 0);
                GLES20.glBindBuffer(34962, part.getBuffers()[0]);
                GLES20.glBindBuffer(34963, part.getBuffers()[1]);
                GLES20.glVertexAttribPointer(0, 3, 5126, false, 40, 0);
                GLES20.glVertexAttribPointer(1, 3, 5126, false, 40, 12);
                GLES20.glVertexAttribPointer(2, 4, 5126, false, 40, 24);
                GLES20.glDrawElements(4, part.getCount(), 5123, 0);
                islandRenderer = this;
                pass = pass;
            }
            pass--;
            islandRenderer = this;
        }
    }
}
