.class final Lexplorer/IslandView;
.super Landroid/opengl/GLSurfaceView;
.source "RunnerHome.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000I\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0006\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000*\u0001\u0010\u0008\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0008\u0010\u0012\u001a\u00020\u0013H\u0014J\u0008\u0010\u0014\u001a\u00020\u0013H\u0016J\u0008\u0010\u0015\u001a\u00020\u0013H\u0016J\u0008\u0010\u0016\u001a\u00020\u0013H\u0014J\u0016\u0010\u0017\u001a\u00020\u00132\u0006\u0010\u0018\u001a\u00020\u000b2\u0006\u0010\u0019\u001a\u00020\u000bJ\u000e\u0010\u001a\u001a\u00020\u00132\u0006\u0010\u001b\u001a\u00020\u001cJ\u0010\u0010\u001d\u001a\u00020\u000e2\u0006\u0010\u001e\u001a\u00020\u001fH\u0016R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u00020\u0010X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u0011\u00a8\u0006 "
    }
    d2 = {
        "Lexplorer/IslandView;",
        "Landroid/opengl/GLSurfaceView;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "scene",
        "Lexplorer/IslandRenderer;",
        "tracker",
        "Landroid/view/VelocityTracker;",
        "lastX",
        "",
        "lastY",
        "running",
        "",
        "redraw",
        "explorer/IslandView$redraw$1",
        "Lexplorer/IslandView$redraw$1;",
        "onAttachedToWindow",
        "",
        "onResume",
        "onPause",
        "onDetachedFromWindow",
        "plan",
        "t",
        "covered",
        "turn",
        "radians",
        "",
        "onTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private lastX:F

.field private lastY:F

.field private final redraw:Lexplorer/IslandView$redraw$1;

.field private running:Z

.field private final scene:Lexplorer/IslandRenderer;

.field private tracker:Landroid/view/VelocityTracker;


# direct methods
.method public static synthetic $r8$lambda$8Manhx68-e5kCPz73-SP-xsnNT4(Lexplorer/IslandView;)V
    .locals 0

    invoke-static {p0}, Lexplorer/IslandView;->onTouchEvent$lambda$2(Lexplorer/IslandView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EIAjOA4rgGCttEZRGk6uLwQXgqE(Lexplorer/IslandView;DF)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lexplorer/IslandView;->onTouchEvent$lambda$4(Lexplorer/IslandView;DF)V

    return-void
.end method

.method public static synthetic $r8$lambda$Sl-y5_x83br9HzYgJO6JlPLCikE(Lexplorer/IslandView;DD)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lexplorer/IslandView;->onTouchEvent$lambda$3(Lexplorer/IslandView;DD)V

    return-void
.end method

.method public static synthetic $r8$lambda$h7k2m3VyuJ7Uc1ER9w5FrO1Be28(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;
    .locals 0

    invoke-static {p0, p1}, Lexplorer/IslandView;->_init_$lambda$0(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$z3DON69GnOMbazYin03RxGlV8ro(Lexplorer/IslandView;D)V
    .locals 0

    invoke-static {p0, p1, p2}, Lexplorer/IslandView;->turn$lambda$1(Lexplorer/IslandView;D)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 133
    invoke-direct {p0, p1}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;)V

    .line 134
    new-instance v0, Lexplorer/IslandRenderer;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "getApplicationContext(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Lexplorer/IslandRenderer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lexplorer/IslandView;->scene:Lexplorer/IslandRenderer;

    .line 140
    new-instance v0, Lexplorer/IslandView$redraw$1;

    invoke-direct {v0, p0}, Lexplorer/IslandView$redraw$1;-><init>(Lexplorer/IslandView;)V

    iput-object v0, p0, Lexplorer/IslandView;->redraw:Lexplorer/IslandView$redraw$1;

    .line 148
    nop

    .line 149
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lexplorer/IslandView;->setEGLContextClientVersion(I)V

    .line 150
    new-instance v0, Lexplorer/IslandView$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lexplorer/IslandView$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, v0}, Lexplorer/IslandView;->setEGLConfigChooser(Landroid/opengl/GLSurfaceView$EGLConfigChooser;)V

    .line 181
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lexplorer/IslandView;->setPreserveEGLContextOnPause(Z)V

    .line 182
    iget-object v0, p0, Lexplorer/IslandView;->scene:Lexplorer/IslandRenderer;

    check-cast v0, Landroid/opengl/GLSurfaceView$Renderer;

    invoke-virtual {p0, v0}, Lexplorer/IslandView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 183
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lexplorer/IslandView;->setRenderMode(I)V

    .line 184
    nop

    .line 133
    return-void
.end method

.method private static final _init_$lambda$0(Ljavax/microedition/khronos/egl/EGL10;Ljavax/microedition/khronos/egl/EGLDisplay;)Ljavax/microedition/khronos/egl/EGLConfig;
    .locals 20
    .param p0, "egl"    # Ljavax/microedition/khronos/egl/EGL10;
    .param p1, "display"    # Ljavax/microedition/khronos/egl/EGLDisplay;

    .line 152
    const/4 v0, 0x0

    .line 153
    .local v0, "selected":Ljavax/microedition/khronos/egl/EGLConfig;
    const/4 v1, 0x4

    const/4 v2, 0x2

    const/4 v3, 0x0

    filled-new-array {v1, v2, v3}, [I

    move-result-object v1

    move v2, v3

    :goto_0
    const/4 v4, 0x3

    if-ge v2, v4, :cond_1

    aget v18, v1, v2

    .line 156
    .local v18, "samples":I
    nop

    .line 157
    nop

    .line 156
    nop

    .line 158
    nop

    .line 156
    nop

    .line 159
    nop

    .line 156
    nop

    .line 160
    nop

    .line 156
    nop

    .line 161
    nop

    .line 156
    nop

    .line 162
    nop

    .line 156
    nop

    .line 163
    nop

    .line 156
    nop

    .line 164
    nop

    .line 156
    nop

    .line 165
    nop

    .line 156
    nop

    .line 166
    nop

    .line 156
    nop

    .line 167
    nop

    .line 156
    nop

    .line 168
    nop

    .line 156
    nop

    .line 169
    nop

    .line 156
    nop

    .line 170
    const/16 v19, 0x3038

    const/16 v5, 0x3024

    const/16 v6, 0x8

    const/16 v7, 0x3023

    const/16 v8, 0x8

    const/16 v9, 0x3022

    const/16 v10, 0x8

    const/16 v11, 0x3025

    const/16 v12, 0x10

    const/16 v13, 0x3033

    const/4 v14, 0x4

    const/16 v15, 0x3040

    const/16 v16, 0x4

    const/16 v17, 0x3031

    filled-new-array/range {v5 .. v19}, [I

    move-result-object v4

    .line 156
    nop

    .line 154
    move-object v7, v4

    .line 172
    .local v7, "spec":[I
    const/4 v4, 0x1

    new-array v8, v4, [Ljavax/microedition/khronos/egl/EGLConfig;

    .line 173
    .local v8, "configs":[Ljavax/microedition/khronos/egl/EGLConfig;
    new-array v10, v4, [I

    .line 174
    .local v10, "count":[I
    const/4 v9, 0x1

    move-object/from16 v5, p0

    move-object/from16 v6, p1

    invoke-interface/range {v5 .. v10}, Ljavax/microedition/khronos/egl/EGL10;->eglChooseConfig(Ljavax/microedition/khronos/egl/EGLDisplay;[I[Ljavax/microedition/khronos/egl/EGLConfig;I[I)Z

    move-result v4

    if-eqz v4, :cond_0

    aget v4, v10, v3

    if-lez v4, :cond_0

    .line 175
    aget-object v0, v8, v3

    .line 176
    goto :goto_1

    .line 153
    .end local v7    # "spec":[I
    .end local v8    # "configs":[Ljavax/microedition/khronos/egl/EGLConfig;
    .end local v10    # "count":[I
    .end local v18    # "samples":I
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 179
    :cond_1
    :goto_1
    if-eqz v0, :cond_2

    return-object v0

    :cond_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Required value was null."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public static final synthetic access$getRunning$p(Lexplorer/IslandView;)Z
    .locals 1
    .param p0, "$this"    # Lexplorer/IslandView;

    .line 133
    iget-boolean v0, p0, Lexplorer/IslandView;->running:Z

    return v0
.end method

.method private static final onTouchEvent$lambda$2(Lexplorer/IslandView;)V
    .locals 3
    .param p0, "this$0"    # Lexplorer/IslandView;

    .line 226
    iget-object v0, p0, Lexplorer/IslandView;->scene:Lexplorer/IslandRenderer;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lexplorer/IslandRenderer;->setDrag(Z)V

    .line 227
    iget-object v0, p0, Lexplorer/IslandView;->scene:Lexplorer/IslandRenderer;

    invoke-virtual {v0}, Lexplorer/IslandRenderer;->getTable()Lexplorer/Turntable;

    move-result-object v0

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lexplorer/Turntable;->setVelocity(D)V

    .line 228
    iget-object v0, p0, Lexplorer/IslandView;->scene:Lexplorer/IslandRenderer;

    invoke-virtual {v0}, Lexplorer/IslandRenderer;->getTable()Lexplorer/Turntable;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Lexplorer/Turntable;->setPitchSpeed(D)V

    .line 229
    return-void
.end method

.method private static final onTouchEvent$lambda$3(Lexplorer/IslandView;DD)V
    .locals 9
    .param p0, "this$0"    # Lexplorer/IslandView;
    .param p1, "$dx"    # D
    .param p3, "$dy"    # D

    .line 237
    iget-object v0, p0, Lexplorer/IslandView;->scene:Lexplorer/IslandRenderer;

    invoke-virtual {v0}, Lexplorer/IslandRenderer;->getTable()Lexplorer/Turntable;

    move-result-object v0

    invoke-virtual {v0}, Lexplorer/Turntable;->getAngle()D

    move-result-wide v1

    add-double/2addr v1, p1

    invoke-virtual {v0, v1, v2}, Lexplorer/Turntable;->setAngle(D)V

    .line 238
    iget-object v0, p0, Lexplorer/IslandView;->scene:Lexplorer/IslandRenderer;

    invoke-virtual {v0}, Lexplorer/IslandRenderer;->getTable()Lexplorer/Turntable;

    move-result-object v0

    iget-object v1, p0, Lexplorer/IslandView;->scene:Lexplorer/IslandRenderer;

    invoke-virtual {v1}, Lexplorer/IslandRenderer;->getTable()Lexplorer/Turntable;

    move-result-object v1

    invoke-virtual {v1}, Lexplorer/Turntable;->getTilt()D

    move-result-wide v1

    add-double v3, v1, p3

    const-wide v5, 0x3fa999999999999aL    # 0.05

    const-wide v7, 0x3feae147ae147ae1L    # 0.84

    invoke-static/range {v3 .. v8}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lexplorer/Turntable;->setTilt(D)V

    .line 239
    return-void
.end method

.method private static final onTouchEvent$lambda$4(Lexplorer/IslandView;DF)V
    .locals 9
    .param p0, "this$0"    # Lexplorer/IslandView;
    .param p1, "$k"    # D
    .param p3, "$v"    # F

    .line 258
    iget-object v0, p0, Lexplorer/IslandView;->scene:Lexplorer/IslandRenderer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lexplorer/IslandRenderer;->setDrag(Z)V

    .line 259
    iget-object v0, p0, Lexplorer/IslandView;->scene:Lexplorer/IslandRenderer;

    invoke-virtual {v0}, Lexplorer/IslandRenderer;->getTable()Lexplorer/Turntable;

    move-result-object v0

    float-to-double v1, p3

    mul-double v3, p1, v1

    const-wide/high16 v5, -0x3fe0000000000000L    # -8.0

    const-wide/high16 v7, 0x4020000000000000L    # 8.0

    invoke-static/range {v3 .. v8}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lexplorer/Turntable;->setVelocity(D)V

    .line 260
    return-void
.end method

.method private static final turn$lambda$1(Lexplorer/IslandView;D)V
    .locals 3
    .param p0, "this$0"    # Lexplorer/IslandView;
    .param p1, "$radians"    # D

    .line 216
    iget-object v0, p0, Lexplorer/IslandView;->scene:Lexplorer/IslandRenderer;

    invoke-virtual {v0}, Lexplorer/IslandRenderer;->getTable()Lexplorer/Turntable;

    move-result-object v0

    invoke-virtual {v0}, Lexplorer/Turntable;->getAngle()D

    move-result-wide v1

    add-double/2addr v1, p1

    invoke-virtual {v0, v1, v2}, Lexplorer/Turntable;->setAngle(D)V

    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    .line 187
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onAttachedToWindow()V

    .line 188
    iget-boolean v0, p0, Lexplorer/IslandView;->running:Z

    if-eqz v0, :cond_0

    .line 189
    iget-object v0, p0, Lexplorer/IslandView;->redraw:Lexplorer/IslandView$redraw$1;

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lexplorer/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 190
    iget-object v0, p0, Lexplorer/IslandView;->redraw:Lexplorer/IslandView$redraw$1;

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lexplorer/IslandView;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 192
    :cond_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 208
    iget-object v0, p0, Lexplorer/IslandView;->redraw:Lexplorer/IslandView$redraw$1;

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lexplorer/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 209
    iget-object v0, p0, Lexplorer/IslandView;->tracker:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    .line 210
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lexplorer/IslandView;->tracker:Landroid/view/VelocityTracker;

    .line 211
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onDetachedFromWindow()V

    .line 212
    return-void
.end method

.method public onPause()V
    .locals 1

    .line 202
    const/4 v0, 0x0

    iput-boolean v0, p0, Lexplorer/IslandView;->running:Z

    .line 203
    iget-object v0, p0, Lexplorer/IslandView;->redraw:Lexplorer/IslandView$redraw$1;

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lexplorer/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 204
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onPause()V

    .line 205
    return-void
.end method

.method public onResume()V
    .locals 1

    .line 195
    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onResume()V

    .line 196
    const/4 v0, 0x1

    iput-boolean v0, p0, Lexplorer/IslandView;->running:Z

    .line 197
    iget-object v0, p0, Lexplorer/IslandView;->redraw:Lexplorer/IslandView$redraw$1;

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lexplorer/IslandView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 198
    iget-object v0, p0, Lexplorer/IslandView;->redraw:Lexplorer/IslandView$redraw$1;

    check-cast v0, Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lexplorer/IslandView;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 199
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 14
    .param p1, "event"    # Landroid/view/MotionEvent;

    const-string v0, "event"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 219
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 220
    .local v0, "x":F
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 221
    .local v1, "y":F
    invoke-virtual {p0}, Lexplorer/IslandView;->getWidth()I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    int-to-double v4, v2

    const-wide v6, 0x4012cccccccccccdL    # 4.7

    div-double/2addr v6, v4

    .line 222
    .local v6, "k":D
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    if-nez v2, :cond_1

    .line 223
    iget-object v2, p0, Lexplorer/IslandView;->tracker:Landroid/view/VelocityTracker;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->recycle()V

    .line 224
    :cond_0
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v2

    iput-object v2, p0, Lexplorer/IslandView;->tracker:Landroid/view/VelocityTracker;

    .line 225
    new-instance v2, Lexplorer/IslandView$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0}, Lexplorer/IslandView$$ExternalSyntheticLambda2;-><init>(Lexplorer/IslandView;)V

    invoke-virtual {p0, v2}, Lexplorer/IslandView;->queueEvent(Ljava/lang/Runnable;)V

    .line 231
    :cond_1
    iget-object v2, p0, Lexplorer/IslandView;->tracker:Landroid/view/VelocityTracker;

    if-eqz v2, :cond_2

    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    .line 232
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    move-object v9, p0

    goto :goto_1

    .line 243
    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v2

    if-nez v2, :cond_3

    .line 244
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    iput v2, p0, Lexplorer/IslandView;->lastX:F

    .line 245
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v2

    iput v2, p0, Lexplorer/IslandView;->lastY:F

    .line 246
    return v3

    .line 243
    :cond_3
    move-object v9, p0

    goto :goto_1

    .line 234
    :pswitch_2
    iget v2, p0, Lexplorer/IslandView;->lastX:F

    sub-float v2, v0, v2

    float-to-double v4, v2

    mul-double v10, v4, v6

    .line 235
    .local v10, "dx":D
    iget v2, p0, Lexplorer/IslandView;->lastY:F

    sub-float v2, v1, v2

    float-to-double v4, v2

    mul-double/2addr v4, v6

    const-wide v8, 0x3fd147ae147ae148L    # 0.27

    mul-double v12, v4, v8

    .line 236
    .local v12, "dy":D
    new-instance v8, Lexplorer/IslandView$$ExternalSyntheticLambda3;

    move-object v9, p0

    invoke-direct/range {v8 .. v13}, Lexplorer/IslandView$$ExternalSyntheticLambda3;-><init>(Lexplorer/IslandView;DD)V

    invoke-virtual {p0, v8}, Lexplorer/IslandView;->queueEvent(Ljava/lang/Runnable;)V

    .line 240
    invoke-virtual {p0}, Lexplorer/IslandView;->requestRender()V

    .end local v10    # "dx":D
    .end local v12    # "dy":D
    goto :goto_1

    .line 251
    :pswitch_3
    move-object v9, p0

    iget-object v2, v9, Lexplorer/IslandView;->tracker:Landroid/view/VelocityTracker;

    if-eqz v2, :cond_4

    const/16 v4, 0x3e8

    invoke-virtual {v2, v4}, Landroid/view/VelocityTracker;->computeCurrentVelocity(I)V

    .line 253
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v4, 0x0

    if-ne v2, v3, :cond_5

    iget-object v2, v9, Lexplorer/IslandView;->tracker:Landroid/view/VelocityTracker;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v4

    goto :goto_0

    .line 254
    :cond_5
    nop

    .line 253
    :cond_6
    :goto_0
    nop

    .line 252
    nop

    .line 255
    .local v4, "v":F
    iget-object v2, v9, Lexplorer/IslandView;->tracker:Landroid/view/VelocityTracker;

    if-eqz v2, :cond_7

    invoke-virtual {v2}, Landroid/view/VelocityTracker;->recycle()V

    .line 256
    :cond_7
    const/4 v2, 0x0

    iput-object v2, v9, Lexplorer/IslandView;->tracker:Landroid/view/VelocityTracker;

    .line 257
    new-instance v2, Lexplorer/IslandView$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v6, v7, v4}, Lexplorer/IslandView$$ExternalSyntheticLambda4;-><init>(Lexplorer/IslandView;DF)V

    invoke-virtual {p0, v2}, Lexplorer/IslandView;->queueEvent(Ljava/lang/Runnable;)V

    .line 263
    .end local v4    # "v":F
    :goto_1
    iput v0, v9, Lexplorer/IslandView;->lastX:F

    .line 264
    iput v1, v9, Lexplorer/IslandView;->lastY:F

    .line 265
    return v3

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public final plan(FF)V
    .locals 3
    .param p1, "t"    # F
    .param p2, "covered"    # F

    .line 214
    iget-object v0, p0, Lexplorer/IslandView;->scene:Lexplorer/IslandRenderer;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-virtual {v0, v1}, Lexplorer/IslandRenderer;->setLayout(Lkotlin/Pair;)V

    return-void
.end method

.method public final turn(D)V
    .locals 1
    .param p1, "radians"    # D

    .line 216
    new-instance v0, Lexplorer/IslandView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2}, Lexplorer/IslandView$$ExternalSyntheticLambda1;-><init>(Lexplorer/IslandView;D)V

    invoke-virtual {p0, v0}, Lexplorer/IslandView;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method
