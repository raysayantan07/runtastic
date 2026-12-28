package explorer;

import android.content.Context;
import android.opengl.GLSurfaceView;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import javax.microedition.khronos.egl.EGL10;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.egl.EGLDisplay;
import kotlin.Metadata;
import kotlin.TuplesKt;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;

/* compiled from: RunnerHome.kt */
@Metadata(d1 = {"\u0000I\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\b\n\u0002\u0010\u0006\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0010\b\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003¢\u0006\u0004\b\u0004\u0010\u0005J\b\u0010\u0012\u001a\u00020\u0013H\u0014J\b\u0010\u0014\u001a\u00020\u0013H\u0016J\b\u0010\u0015\u001a\u00020\u0013H\u0016J\b\u0010\u0016\u001a\u00020\u0013H\u0014J\u0016\u0010\u0017\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u000b2\u0006\u0010\u0019\u001a\u00020\u000bJ\u000e\u0010\u001a\u001a\u00020\u00132\u0006\u0010\u001b\u001a\u00020\u001cJ\u0010\u0010\u001d\u001a\u00020\u000e2\u0006\u0010\u001e\u001a\u00020\u001fH\u0016R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004¢\u0006\u0002\n\u0000R\u0010\u0010\b\u001a\u0004\u0018\u00010\tX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\f\u001a\u00020\u000bX\u0082\u000e¢\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e¢\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u00020\u0010X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0011¨\u0006 "}, d2 = {"Lexplorer/IslandView;", "Landroid/opengl/GLSurfaceView;", "context", "Landroid/content/Context;", "<init>", "(Landroid/content/Context;)V", "scene", "Lexplorer/IslandRenderer;", "tracker", "Landroid/view/VelocityTracker;", "lastX", "", "lastY", "running", "", "redraw", "explorer/IslandView$redraw$1", "Lexplorer/IslandView$redraw$1;", "onAttachedToWindow", "", "onResume", "onPause", "onDetachedFromWindow", "plan", "t", "covered", "turn", "radians", "", "onTouchEvent", "event", "Landroid/view/MotionEvent;", "app_debug"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
final class IslandView extends GLSurfaceView {
    private float lastX;
    private float lastY;
    private final IslandView$redraw$1 redraw;
    private boolean running;
    private final IslandRenderer scene;
    private VelocityTracker tracker;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Type inference failed for: r0v2, types: [explorer.IslandView$redraw$1] */
    public IslandView(Context context) {
        super(context);
        Intrinsics.checkNotNullParameter(context, "context");
        Context applicationContext = context.getApplicationContext();
        Intrinsics.checkNotNullExpressionValue(applicationContext, "getApplicationContext(...)");
        this.scene = new IslandRenderer(applicationContext);
        this.redraw = new Runnable() { // from class: explorer.IslandView$redraw$1
            @Override // java.lang.Runnable
            public void run() {
                if (!this.this$0.running || !this.this$0.isAttachedToWindow()) {
                    return;
                }
                this.this$0.requestRender();
                this.this$0.postOnAnimation(this);
            }
        };
        setEGLContextClientVersion(2);
        setEGLConfigChooser(new GLSurfaceView.EGLConfigChooser() { // from class: explorer.IslandView$$ExternalSyntheticLambda0
            @Override // android.opengl.GLSurfaceView.EGLConfigChooser
            public final EGLConfig chooseConfig(EGL10 egl10, EGLDisplay eGLDisplay) {
                return IslandView._init_$lambda$0(egl10, eGLDisplay);
            }
        });
        setPreserveEGLContextOnPause(true);
        setRenderer(this.scene);
        setRenderMode(0);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final EGLConfig _init_$lambda$0(EGL10 egl, EGLDisplay display) {
        EGLConfig selected = null;
        int[] iArr = {4, 2, 0};
        int i = 0;
        while (true) {
            if (i >= 3) {
                break;
            }
            int samples = iArr[i];
            int[] spec = {12324, 8, 12323, 8, 12322, 8, 12325, 16, 12339, 4, 12352, 4, 12337, samples, 12344};
            EGLConfig[] configs = new EGLConfig[1];
            int[] count = new int[1];
            if (egl.eglChooseConfig(display, spec, configs, 1, count) && count[0] > 0) {
                selected = configs[0];
                break;
            }
            i++;
        }
        if (selected != null) {
            return selected;
        }
        throw new IllegalStateException("Required value was null.".toString());
    }

    @Override // android.opengl.GLSurfaceView, android.view.SurfaceView, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.running) {
            removeCallbacks(this.redraw);
            postOnAnimation(this.redraw);
        }
    }

    @Override // android.opengl.GLSurfaceView
    public void onResume() {
        super.onResume();
        this.running = true;
        removeCallbacks(this.redraw);
        postOnAnimation(this.redraw);
    }

    @Override // android.opengl.GLSurfaceView
    public void onPause() {
        this.running = false;
        removeCallbacks(this.redraw);
        super.onPause();
    }

    @Override // android.opengl.GLSurfaceView, android.view.SurfaceView, android.view.View
    protected void onDetachedFromWindow() {
        removeCallbacks(this.redraw);
        VelocityTracker velocityTracker = this.tracker;
        if (velocityTracker != null) {
            velocityTracker.recycle();
        }
        this.tracker = null;
        super.onDetachedFromWindow();
    }

    public final void plan(float t, float covered) {
        this.scene.setLayout(TuplesKt.to(Float.valueOf(t), Float.valueOf(covered)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void turn$lambda$1(IslandView this$0, double $radians) {
        Turntable table = this$0.scene.getTable();
        table.setAngle(table.getAngle() + $radians);
    }

    public final void turn(final double radians) {
        queueEvent(new Runnable() { // from class: explorer.IslandView$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                IslandView.turn$lambda$1(this.f$0, radians);
            }
        });
    }

    @Override // android.view.View
    public boolean onTouchEvent(MotionEvent event) {
        final IslandView islandView;
        VelocityTracker velocityTracker;
        Intrinsics.checkNotNullParameter(event, "event");
        float x = event.getX();
        float y = event.getY();
        final double k = 4.7d / RangesKt.coerceAtLeast(getWidth(), 1);
        if (event.getActionMasked() == 0) {
            VelocityTracker velocityTracker2 = this.tracker;
            if (velocityTracker2 != null) {
                velocityTracker2.recycle();
            }
            this.tracker = VelocityTracker.obtain();
            queueEvent(new Runnable() { // from class: explorer.IslandView$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    IslandView.onTouchEvent$lambda$2(this.f$0);
                }
            });
        }
        VelocityTracker velocityTracker3 = this.tracker;
        if (velocityTracker3 != null) {
            velocityTracker3.addMovement(event);
        }
        switch (event.getActionMasked()) {
            case 1:
            case 3:
                islandView = this;
                VelocityTracker velocityTracker4 = islandView.tracker;
                if (velocityTracker4 != null) {
                    velocityTracker4.computeCurrentVelocity(1000);
                }
                final float v = 0.0f;
                if (event.getActionMasked() == 1 && (velocityTracker = islandView.tracker) != null) {
                    v = velocityTracker.getXVelocity();
                }
                VelocityTracker velocityTracker5 = islandView.tracker;
                if (velocityTracker5 != null) {
                    velocityTracker5.recycle();
                }
                islandView.tracker = null;
                queueEvent(new Runnable() { // from class: explorer.IslandView$$ExternalSyntheticLambda4
                    @Override // java.lang.Runnable
                    public final void run() {
                        IslandView.onTouchEvent$lambda$4(this.f$0, k, v);
                    }
                });
                break;
            case 2:
                final double dx = (x - this.lastX) * k;
                final double dy = (y - this.lastY) * k * 0.27d;
                islandView = this;
                queueEvent(new Runnable() { // from class: explorer.IslandView$$ExternalSyntheticLambda3
                    @Override // java.lang.Runnable
                    public final void run() {
                        IslandView.onTouchEvent$lambda$3(this.f$0, dx, dy);
                    }
                });
                requestRender();
                break;
            case 4:
            case 5:
            default:
                islandView = this;
                break;
            case 6:
                if (event.getActionIndex() != 0) {
                    islandView = this;
                    break;
                } else {
                    this.lastX = event.getX(1);
                    this.lastY = event.getY(1);
                    return true;
                }
        }
        islandView.lastX = x;
        islandView.lastY = y;
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onTouchEvent$lambda$2(IslandView this$0) {
        this$0.scene.setDrag(true);
        this$0.scene.getTable().setVelocity(0.0d);
        this$0.scene.getTable().setPitchSpeed(0.0d);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onTouchEvent$lambda$3(IslandView this$0, double $dx, double $dy) {
        Turntable table = this$0.scene.getTable();
        table.setAngle(table.getAngle() + $dx);
        this$0.scene.getTable().setTilt(RangesKt.coerceIn(this$0.scene.getTable().getTilt() + $dy, 0.05d, 0.84d));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onTouchEvent$lambda$4(IslandView this$0, double $k, float $v) {
        this$0.scene.setDrag(false);
        this$0.scene.getTable().setVelocity(RangesKt.coerceIn($k * $v, -8.0d, 8.0d));
    }
}
