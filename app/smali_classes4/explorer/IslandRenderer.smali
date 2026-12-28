.class final Lexplorer/IslandRenderer;
.super Ljava/lang/Object;
.source "RunnerHome.kt"

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lexplorer/IslandRenderer$Part;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRunnerHome.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RunnerHome.kt\nexplorer/IslandRenderer\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,380:1\n1#2:381\n1878#3,3:382\n1252#3,4:387\n465#4:385\n415#4:386\n*S KotlinDebug\n*F\n+ 1 RunnerHome.kt\nexplorer/IslandRenderer\n*L\n302#1:382,3\n364#1:387,4\n364#1:385\n364#1:386\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000f\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0006\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u000b\u0008\u0002\u0018\u00002\u00020\u0001:\u00011B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0018\u0010\u001b\u001a\u00020\u00152\u0006\u0010\u001c\u001a\u00020\u00152\u0006\u0010\u001d\u001a\u00020\u001eH\u0002J\u001c\u0010\u001f\u001a\u00020 2\u0008\u0010!\u001a\u0004\u0018\u00010\"2\u0008\u0010#\u001a\u0004\u0018\u00010$H\u0016J\"\u0010/\u001a\u00020 2\u0008\u0010!\u001a\u0004\u0018\u00010\"2\u0006\u0010,\u001a\u00020\u00152\u0006\u0010-\u001a\u00020\u0015H\u0016J\u0012\u00100\u001a\u00020 2\u0008\u0010!\u001a\u0004\u0018\u00010\"H\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u000bX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000c\u0010\r\"\u0004\u0008\u000e\u0010\u000fR\u000e\u0010\u0010\u001a\u00020\u0011X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u0018\u001a\u0008\u0012\u0004\u0012\u00020\u001a0\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R&\u0010%\u001a\u000e\u0012\u0004\u0012\u00020\'\u0012\u0004\u0012\u00020\'0&X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008(\u0010)\"\u0004\u0008*\u0010+R\u000e\u0010,\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u00062"
    }
    d2 = {
        "Lexplorer/IslandRenderer;",
        "Landroid/opengl/GLSurfaceView$Renderer;",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "table",
        "Lexplorer/Turntable;",
        "getTable",
        "()Lexplorer/Turntable;",
        "drag",
        "",
        "getDrag",
        "()Z",
        "setDrag",
        "(Z)V",
        "last",
        "",
        "elapsed",
        "",
        "program",
        "",
        "model",
        "outline",
        "parts",
        "",
        "Lexplorer/IslandRenderer$Part;",
        "shader",
        "kind",
        "file",
        "",
        "onSurfaceCreated",
        "",
        "gl",
        "Ljavax/microedition/khronos/opengles/GL10;",
        "config",
        "Ljavax/microedition/khronos/egl/EGLConfig;",
        "layout",
        "Lkotlin/Pair;",
        "",
        "getLayout",
        "()Lkotlin/Pair;",
        "setLayout",
        "(Lkotlin/Pair;)V",
        "width",
        "height",
        "scaleLocation",
        "onSurfaceChanged",
        "onDrawFrame",
        "Part",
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
.field private final context:Landroid/content/Context;

.field private drag:Z

.field private elapsed:D

.field private height:I

.field private last:J

.field private volatile layout:Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private model:I

.field private outline:I

.field private final parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/IslandRenderer$Part;",
            ">;"
        }
    .end annotation
.end field

.field private program:I

.field private scaleLocation:I

.field private final table:Lexplorer/Turntable;

.field private width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/IslandRenderer;->context:Landroid/content/Context;

    .line 270
    new-instance v0, Lexplorer/Turntable;

    invoke-direct {v0}, Lexplorer/Turntable;-><init>()V

    iput-object v0, p0, Lexplorer/IslandRenderer;->table:Lexplorer/Turntable;

    .line 280
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    iput-object v0, p0, Lexplorer/IslandRenderer;->parts:Ljava/util/List;

    .line 339
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-static {v0, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    iput-object v0, p0, Lexplorer/IslandRenderer;->layout:Lkotlin/Pair;

    .line 340
    const/4 v0, 0x1

    iput v0, p0, Lexplorer/IslandRenderer;->width:I

    .line 341
    iput v0, p0, Lexplorer/IslandRenderer;->height:I

    .line 269
    return-void
.end method

.method private static final onSurfaceCreated$upload(Ljava/nio/ByteBuffer;III)V
    .locals 2
    .param p0, "src"    # Ljava/nio/ByteBuffer;
    .param p1, "target"    # I
    .param p2, "id"    # I
    .param p3, "size"    # I

    .line 322
    invoke-static {p1, p2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 323
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    check-cast v0, Ljava/nio/Buffer;

    const v1, 0x88e4

    invoke-static {p1, p3, v0, v1}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    .line 324
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    add-int/2addr v0, p3

    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 325
    return-void
.end method

.method private final shader(ILjava/lang/String;)I
    .locals 5
    .param p1, "kind"    # I
    .param p2, "file"    # Ljava/lang/String;

    .line 283
    invoke-static {p1}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result v0

    .line 284
    .local v0, "id":I
    iget-object v1, p0, Lexplorer/IslandRenderer;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    const-string v2, "open(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v3, Ljava/io/Reader;

    instance-of v1, v3, Ljava/io/BufferedReader;

    if-eqz v1, :cond_0

    check-cast v3, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/BufferedReader;

    const/16 v2, 0x2000

    invoke-direct {v1, v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v3, v1

    :goto_0
    check-cast v3, Ljava/io/Closeable;

    :try_start_0
    move-object v1, v3

    check-cast v1, Ljava/io/BufferedReader;

    .line 381
    .local v1, "it\\1":Ljava/io/BufferedReader;
    const/4 v2, 0x0

    .line 284
    .local v2, "$i$a$-use-IslandRenderer$shader$1\\1\\284\\0":I
    move-object v4, v1

    check-cast v4, Ljava/io/Reader;

    invoke-static {v4}, Lkotlin/io/TextStreamsKt;->readText(Ljava/io/Reader;)Ljava/lang/String;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v1    # "it\\1":Ljava/io/BufferedReader;
    .end local v2    # "$i$a$-use-IslandRenderer$shader$1\\1\\284\\0":I
    const/4 v1, 0x0

    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-static {v0, v4}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    .line 285
    invoke-static {v0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    .line 286
    const/4 v1, 0x1

    new-array v2, v1, [I

    .line 287
    .local v2, "status":[I
    const v3, 0x8b81

    const/4 v4, 0x0

    invoke-static {v0, v3, v2, v4}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 288
    aget v3, v2, v4

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move v1, v4

    :goto_1
    if-eqz v1, :cond_2

    .line 289
    return v0

    .line 381
    :cond_2
    const/4 v1, 0x0

    .line 288
    .local v1, "$i$a$-check-IslandRenderer$shader$2\\2\\288\\0":I
    invoke-static {v0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "glGetShaderInfoLog(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .end local v1    # "$i$a$-check-IslandRenderer$shader$2\\2\\288\\0":I
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 284
    .end local v2    # "status":[I
    :catchall_0
    move-exception v1

    .end local v0    # "id":I
    .end local p0    # "this":Lexplorer/IslandRenderer;
    .end local p1    # "kind":I
    .end local p2    # "file":Ljava/lang/String;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v0    # "id":I
    .restart local p0    # "this":Lexplorer/IslandRenderer;
    .restart local p1    # "kind":I
    .restart local p2    # "file":Ljava/lang/String;
    :catchall_1
    move-exception v2

    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
.end method


# virtual methods
.method public final getDrag()Z
    .locals 1

    .line 271
    iget-boolean v0, p0, Lexplorer/IslandRenderer;->drag:Z

    return v0
.end method

.method public final getLayout()Lkotlin/Pair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    .line 339
    iget-object v0, p0, Lexplorer/IslandRenderer;->layout:Lkotlin/Pair;

    return-object v0
.end method

.method public final getTable()Lexplorer/Turntable;
    .locals 1

    .line 270
    iget-object v0, p0, Lexplorer/IslandRenderer;->table:Lexplorer/Turntable;

    return-object v0
.end method

.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 32
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;

    .line 350
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/IslandRenderer;->layout:Lkotlin/Pair;

    invoke-virtual {v1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    .local v2, "progress":F
    invoke-virtual {v1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    .line 351
    .local v1, "covered":F
    iget v3, v0, Lexplorer/IslandRenderer;->height:I

    int-to-float v3, v3

    const/4 v4, 0x1

    int-to-float v5, v4

    sub-float/2addr v5, v1

    mul-float/2addr v3, v5

    invoke-static {v3}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v3

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    .line 352
    .local v3, "visible":I
    iget v5, v0, Lexplorer/IslandRenderer;->width:I

    int-to-float v5, v5

    const v6, 0x40cd70a4    # 6.42f

    div-float/2addr v5, v6

    iget v6, v0, Lexplorer/IslandRenderer;->height:I

    int-to-float v6, v6

    const v7, 0x4116b852    # 9.42f

    div-float/2addr v6, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 353
    .local v5, "full":F
    const v6, 0x3f23d70a    # 0.64f

    mul-float/2addr v6, v5

    iget v8, v0, Lexplorer/IslandRenderer;->height:I

    int-to-float v8, v8

    const v9, 0x3ed70a3d    # 0.42f

    mul-float/2addr v8, v9

    div-float/2addr v8, v7

    invoke-static {v6, v8}, Ljava/lang/Math;->min(FF)F

    move-result v6

    .line 354
    .local v6, "small":F
    int-to-float v8, v3

    div-float/2addr v8, v7

    sub-float v7, v6, v5

    mul-float/2addr v7, v2

    add-float/2addr v7, v5

    invoke-static {v8, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 355
    .local v7, "unit":F
    iget v8, v0, Lexplorer/IslandRenderer;->height:I

    sub-int/2addr v8, v3

    iget v9, v0, Lexplorer/IslandRenderer;->width:I

    const/4 v10, 0x0

    invoke-static {v10, v8, v9, v3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    .line 356
    iget v8, v0, Lexplorer/IslandRenderer;->scaleLocation:I

    const/4 v9, 0x2

    int-to-float v9, v9

    mul-float v11, v9, v7

    iget v12, v0, Lexplorer/IslandRenderer;->width:I

    int-to-float v12, v12

    div-float/2addr v11, v12

    mul-float/2addr v9, v7

    int-to-float v12, v3

    div-float/2addr v9, v12

    invoke-static {v8, v11, v9}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    .line 357
    const/16 v8, 0xde

    int-to-float v8, v8

    const/16 v9, 0x21

    int-to-float v9, v9

    mul-float/2addr v9, v2

    add-float/2addr v8, v9

    const/high16 v9, 0x437f0000    # 255.0f

    div-float/2addr v8, v9

    const/16 v11, 0xe6

    int-to-float v11, v11

    const/16 v12, 0xb7

    int-to-float v12, v12

    mul-float/2addr v12, v2

    sub-float/2addr v11, v12

    div-float/2addr v11, v9

    const/16 v12, 0xcf

    int-to-float v12, v12

    const/16 v13, 0x24

    int-to-float v13, v13

    mul-float/2addr v13, v2

    sub-float/2addr v12, v13

    div-float/2addr v12, v9

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v8, v11, v12, v9}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 358
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    .line 359
    .local v8, "now":J
    iget-wide v11, v0, Lexplorer/IslandRenderer;->last:J

    sub-long v11, v8, v11

    long-to-double v11, v11

    const-wide v13, 0x3e112e0be826d695L    # 1.0E-9

    mul-double v15, v11, v13

    const-wide/16 v17, 0x0

    const-wide v19, 0x3faeb851eb851eb8L    # 0.06

    invoke-static/range {v15 .. v20}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v11

    .line 360
    .local v11, "dt":D
    iput-wide v8, v0, Lexplorer/IslandRenderer;->last:J

    .line 361
    iget-wide v13, v0, Lexplorer/IslandRenderer;->elapsed:D

    add-double/2addr v13, v11

    iput-wide v13, v0, Lexplorer/IslandRenderer;->elapsed:D

    .line 362
    iget-boolean v13, v0, Lexplorer/IslandRenderer;->drag:Z

    if-nez v13, :cond_0

    iget-object v13, v0, Lexplorer/IslandRenderer;->table:Lexplorer/Turntable;

    invoke-virtual {v13, v11, v12}, Lexplorer/Turntable;->step(D)V

    .line 363
    :cond_0
    const/16 v13, 0x4100

    invoke-static {v13}, Landroid/opengl/GLES20;->glClear(I)V

    .line 364
    iget-wide v14, v0, Lexplorer/IslandRenderer;->elapsed:D

    iget-object v13, v0, Lexplorer/IslandRenderer;->table:Lexplorer/Turntable;

    invoke-virtual {v13}, Lexplorer/Turntable;->getAngle()D

    move-result-wide v16

    iget-object v13, v0, Lexplorer/IslandRenderer;->table:Lexplorer/Turntable;

    invoke-virtual {v13}, Lexplorer/Turntable;->getTilt()D

    move-result-wide v18

    invoke-static/range {v14 .. v19}, Lexplorer/RunnerKt;->pose(DDD)Ljava/util/Map;

    move-result-object v13

    .local v13, "$this$mapValues\\1":Ljava/util/Map;
    const/4 v14, 0x0

    .line 385
    .local v14, "$i$f$mapValues\\1\\364":I
    new-instance v15, Ljava/util/LinkedHashMap;

    invoke-interface {v13}, Ljava/util/Map;->size()I

    move-result v16

    invoke-static/range {v16 .. v16}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v10

    invoke-direct {v15, v10}, Ljava/util/LinkedHashMap;-><init>(I)V

    move-object v10, v15

    check-cast v10, Ljava/util/Map;

    .local v10, "destination\\2":Ljava/util/Map;
    move-object v15, v13

    .local v15, "$this$mapValuesTo\\2":Ljava/util/Map;
    const/16 v16, 0x0

    .line 386
    .local v16, "$i$f$mapValuesTo\\2\\385":I
    invoke-interface {v15}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v18

    check-cast v18, Ljava/lang/Iterable;

    .local v18, "$this$associateByTo\\3":Ljava/lang/Iterable;
    const/16 v19, 0x0

    .line 387
    .local v19, "$i$f$associateByTo\\3\\386":I
    invoke-interface/range {v18 .. v18}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_0
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_1

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    .line 388
    .local v21, "element\\3":Ljava/lang/Object;
    move-object/from16 v22, v21

    check-cast v22, Ljava/util/Map$Entry;

    .local v22, "it\\4":Ljava/util/Map$Entry;
    const/16 v23, 0x0

    .line 386
    .local v23, "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1\\4\\388\\2":I
    invoke-interface/range {v22 .. v22}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    .line 388
    .end local v22    # "it\\4":Ljava/util/Map$Entry;
    .end local v23    # "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1\\4\\388\\2":I
    move-object/from16 v22, v21

    check-cast v22, Ljava/util/Map$Entry;

    .local v22, "it\\5":Ljava/util/Map$Entry;
    const/16 v23, 0x0

    .line 364
    .local v23, "$i$a$-mapValues-IslandRenderer$onDrawFrame$matrices$1\\5\\388\\0":I
    invoke-interface/range {v22 .. v22}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v24

    check-cast v24, Lexplorer/Frame;

    move/from16 v25, v1

    .end local v1    # "covered":F
    .local v25, "covered":F
    invoke-virtual/range {v24 .. v24}, Lexplorer/Frame;->matrix()[F

    move-result-object v1

    .line 388
    .end local v22    # "it\\5":Ljava/util/Map$Entry;
    .end local v23    # "$i$a$-mapValues-IslandRenderer$onDrawFrame$matrices$1\\5\\388\\0":I
    invoke-interface {v10, v4, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v1, v25

    const/4 v4, 0x1

    goto :goto_0

    .line 390
    .end local v21    # "element\\3":Ljava/lang/Object;
    .end local v25    # "covered":F
    .restart local v1    # "covered":F
    :cond_1
    move/from16 v25, v1

    .line 386
    .end local v1    # "covered":F
    .end local v18    # "$this$associateByTo\\3":Ljava/lang/Iterable;
    .end local v19    # "$i$f$associateByTo\\3\\386":I
    .restart local v25    # "covered":F
    nop

    .line 385
    .end local v10    # "destination\\2":Ljava/util/Map;
    .end local v15    # "$this$mapValuesTo\\2":Ljava/util/Map;
    .end local v16    # "$i$f$mapValuesTo\\2\\385":I
    nop

    .line 364
    .end local v13    # "$this$mapValues\\1":Ljava/util/Map;
    .end local v14    # "$i$f$mapValues\\1\\364":I
    nop

    .line 365
    .local v10, "matrices":Ljava/util/Map;
    const/4 v1, 0x1

    .local v1, "pass":I
    :goto_1
    const/4 v4, -0x1

    if-ge v4, v1, :cond_4

    .line 366
    const/4 v4, 0x1

    if-ne v1, v4, :cond_2

    const/16 v4, 0x404

    goto :goto_2

    :cond_2
    const/16 v4, 0x405

    :goto_2
    invoke-static {v4}, Landroid/opengl/GLES20;->glCullFace(I)V

    .line 367
    iget v4, v0, Lexplorer/IslandRenderer;->outline:I

    int-to-float v13, v1

    invoke-static {v4, v13}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 368
    iget-object v4, v0, Lexplorer/IslandRenderer;->parts:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lexplorer/IslandRenderer$Part;

    .line 369
    .local v13, "part":Lexplorer/IslandRenderer$Part;
    iget v14, v0, Lexplorer/IslandRenderer;->model:I

    invoke-virtual {v13}, Lexplorer/IslandRenderer$Part;->getName()Ljava/lang/String;

    move-result-object v15

    invoke-static {v10, v15}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [F

    move/from16 v16, v1

    const/4 v0, 0x1

    const/4 v1, 0x0

    .end local v1    # "pass":I
    .local v16, "pass":I
    invoke-static {v14, v0, v1, v15, v1}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 370
    invoke-virtual {v13}, Lexplorer/IslandRenderer$Part;->getBuffers()[I

    move-result-object v14

    aget v14, v14, v1

    const v1, 0x8892

    invoke-static {v1, v14}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 371
    invoke-virtual {v13}, Lexplorer/IslandRenderer$Part;->getBuffers()[I

    move-result-object v1

    aget v1, v1, v0

    const v14, 0x8893

    invoke-static {v14, v1}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 372
    const/16 v22, 0x28

    const/16 v23, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x3

    const/16 v20, 0x1406

    const/16 v21, 0x0

    invoke-static/range {v18 .. v23}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    .line 373
    const/16 v30, 0x28

    const/16 v31, 0xc

    const/16 v26, 0x1

    const/16 v27, 0x3

    const/16 v28, 0x1406

    const/16 v29, 0x0

    invoke-static/range {v26 .. v31}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    .line 374
    const/16 v23, 0x18

    const/16 v18, 0x2

    const/16 v19, 0x4

    invoke-static/range {v18 .. v23}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    .line 375
    invoke-virtual {v13}, Lexplorer/IslandRenderer$Part;->getCount()I

    move-result v1

    const/16 v14, 0x1403

    const/4 v15, 0x4

    const/4 v0, 0x0

    invoke-static {v15, v1, v14, v0}, Landroid/opengl/GLES20;->glDrawElements(IIII)V

    move-object/from16 v0, p0

    move/from16 v1, v16

    .end local v13    # "part":Lexplorer/IslandRenderer$Part;
    goto :goto_3

    .line 365
    .end local v16    # "pass":I
    .restart local v1    # "pass":I
    :cond_3
    move/from16 v16, v1

    const/4 v0, 0x0

    .end local v1    # "pass":I
    .restart local v16    # "pass":I
    add-int/lit8 v1, v16, -0x1

    move-object/from16 v0, p0

    .end local v16    # "pass":I
    .restart local v1    # "pass":I
    goto/16 :goto_1

    .line 378
    .end local v1    # "pass":I
    :cond_4
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 2
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "width"    # I
    .param p3, "height"    # I

    .line 344
    iput p2, p0, Lexplorer/IslandRenderer;->width:I

    .line 345
    iput p3, p0, Lexplorer/IslandRenderer;->height:I

    .line 346
    iget v0, p0, Lexplorer/IslandRenderer;->program:I

    const-string v1, "scale"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lexplorer/IslandRenderer;->scaleLocation:I

    .line 347
    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 14
    .param p1, "gl"    # Ljavax/microedition/khronos/opengles/GL10;
    .param p2, "config"    # Ljavax/microedition/khronos/egl/EGLConfig;

    .line 293
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v0

    iput v0, p0, Lexplorer/IslandRenderer;->program:I

    .line 296
    const v0, 0x8b31

    const-string v1, "runner.vert"

    invoke-direct {p0, v0, v1}, Lexplorer/IslandRenderer;->shader(ILjava/lang/String;)I

    move-result v0

    .line 297
    const v1, 0x8b30

    const-string v2, "runner.frag"

    invoke-direct {p0, v1, v2}, Lexplorer/IslandRenderer;->shader(ILjava/lang/String;)I

    move-result v1

    filled-new-array {v0, v1}, [I

    move-result-object v0

    .line 296
    const/4 v1, 0x0

    move v2, v1

    .line 294
    :goto_0
    nop

    .line 295
    nop

    .line 294
    const/4 v3, 0x2

    if-ge v2, v3, :cond_0

    .line 295
    aget v3, v0, v2

    .line 294
    nop

    .line 299
    .local v3, "id":I
    iget v4, p0, Lexplorer/IslandRenderer;->program:I

    invoke-static {v4, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 300
    invoke-static {v3}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 295
    .end local v3    # "id":I
    nop

    .line 296
    nop

    .line 295
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 302
    :cond_0
    const/4 v0, 0x3

    new-array v2, v0, [Ljava/lang/String;

    const-string v4, "position"

    aput-object v4, v2, v1

    const-string v4, "normal"

    const/4 v5, 0x1

    aput-object v4, v2, v5

    const-string v4, "pigment"

    aput-object v4, v2, v3

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEachIndexed\\1":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 382
    .local v4, "$i$f$forEachIndexed\\1\\302":I
    const/4 v6, 0x0

    .line 383
    .local v6, "index\\1":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "item\\1":Ljava/lang/Object;
    add-int/lit8 v9, v6, 0x1

    .end local v6    # "index\\1":I
    .local v9, "index\\1":I
    if-gez v6, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object v10, v8

    check-cast v10, Ljava/lang/String;

    .local v6, "i\\2":I
    .local v10, "name\\2":Ljava/lang/String;
    const/4 v11, 0x0

    .line 303
    .local v11, "$i$a$-forEachIndexed-IslandRenderer$onSurfaceCreated$1\\2\\383\\0":I
    iget v12, p0, Lexplorer/IslandRenderer;->program:I

    invoke-static {v12, v6, v10}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    .line 304
    nop

    .line 383
    .end local v6    # "i\\2":I
    .end local v10    # "name\\2":Ljava/lang/String;
    .end local v11    # "$i$a$-forEachIndexed-IslandRenderer$onSurfaceCreated$1\\2\\383\\0":I
    move v6, v9

    .end local v8    # "item\\1":Ljava/lang/Object;
    goto :goto_1

    .line 384
    .end local v9    # "index\\1":I
    .local v6, "index\\1":I
    :cond_2
    nop

    .line 305
    .end local v2    # "$this$forEachIndexed\\1":Ljava/lang/Iterable;
    .end local v4    # "$i$f$forEachIndexed\\1\\302":I
    .end local v6    # "index\\1":I
    iget v2, p0, Lexplorer/IslandRenderer;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    .line 306
    new-array v2, v5, [I

    .line 307
    .local v2, "status":[I
    iget v4, p0, Lexplorer/IslandRenderer;->program:I

    const v6, 0x8b82

    invoke-static {v4, v6, v2, v1}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    .line 308
    aget v4, v2, v1

    if-eqz v4, :cond_3

    move v4, v5

    goto :goto_2

    :cond_3
    move v4, v1

    :goto_2
    if-eqz v4, :cond_6

    .line 309
    iget v4, p0, Lexplorer/IslandRenderer;->program:I

    invoke-static {v4}, Landroid/opengl/GLES20;->glUseProgram(I)V

    .line 310
    iget v4, p0, Lexplorer/IslandRenderer;->program:I

    const-string v6, "model"

    invoke-static {v4, v6}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v4

    iput v4, p0, Lexplorer/IslandRenderer;->model:I

    .line 311
    iget v4, p0, Lexplorer/IslandRenderer;->program:I

    const-string v6, "outline"

    invoke-static {v4, v6}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v4

    iput v4, p0, Lexplorer/IslandRenderer;->outline:I

    .line 312
    const v4, 0x3f4fcfd0

    const/high16 v6, 0x3f800000    # 1.0f

    const v7, 0x3f5ededf

    const v8, 0x3f66e6e7

    invoke-static {v7, v8, v4, v6}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 313
    const/16 v4, 0xb71

    invoke-static {v4}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 314
    const/16 v4, 0xb44

    invoke-static {v4}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 315
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_3
    if-ge v4, v0, :cond_4

    invoke-static {v4}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 316
    .end local v4    # "i":I
    :cond_4
    iget-object v0, p0, Lexplorer/IslandRenderer;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 317
    iget-object v0, p0, Lexplorer/IslandRenderer;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v4, "runner.mesh"

    invoke-virtual {v0, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v4

    check-cast v0, Ljava/io/InputStream;

    .line 381
    .local v0, "it\\4":Ljava/io/InputStream;
    const/4 v6, 0x0

    .line 317
    .local v6, "$i$a$-use-IslandRenderer$onSurfaceCreated$bytes$1\\4\\317\\0":I
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v0    # "it\\4":Ljava/io/InputStream;
    .end local v6    # "$i$a$-use-IslandRenderer$onSurfaceCreated$bytes$1\\4\\317\\0":I
    const/4 v0, 0x0

    invoke-static {v4, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 318
    .local v7, "bytes":[B
    array-length v0, v7

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    sget-object v4, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 319
    .local v0, "src":Ljava/nio/ByteBuffer;
    invoke-virtual {v0, v7}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 320
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 326
    :goto_4
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 327
    const/16 v4, 0x10

    new-array v4, v4, [B

    .line 328
    .local v4, "text":[B
    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;

    .line 329
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v6

    .line 330
    .local v6, "vertices":I
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->getInt()I

    move-result v8

    .line 331
    .local v8, "count":I
    new-array v9, v3, [I

    .line 332
    .local v9, "buffers":[I
    invoke-static {v3, v9, v1}, Landroid/opengl/GLES20;->glGenBuffers(I[II)V

    .line 333
    aget v10, v9, v1

    mul-int/lit8 v11, v6, 0x28

    const v12, 0x8892

    invoke-static {v0, v12, v10, v11}, Lexplorer/IslandRenderer;->onSurfaceCreated$upload(Ljava/nio/ByteBuffer;III)V

    .line 334
    aget v10, v9, v5

    mul-int/lit8 v11, v8, 0x2

    const v12, 0x8893

    invoke-static {v0, v12, v10, v11}, Lexplorer/IslandRenderer;->onSurfaceCreated$upload(Ljava/nio/ByteBuffer;III)V

    .line 335
    iget-object v10, p0, Lexplorer/IslandRenderer;->parts:Ljava/util/List;

    check-cast v10, Ljava/util/Collection;

    new-instance v11, Lexplorer/IslandRenderer$Part;

    new-instance v12, Ljava/lang/String;

    sget-object v13, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v12, v4, v13}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    new-array v13, v5, [C

    aput-char v1, v13, v1

    invoke-static {v12, v13}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v11, v12, v9, v8}, Lexplorer/IslandRenderer$Part;-><init>(Ljava/lang/String;[II)V

    invoke-interface {v10, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 337
    .end local v4    # "text":[B
    .end local v6    # "vertices":I
    .end local v8    # "count":I
    .end local v9    # "buffers":[I
    :cond_5
    return-void

    .line 317
    .end local v0    # "src":Ljava/nio/ByteBuffer;
    .end local v7    # "bytes":[B
    :catchall_0
    move-exception v0

    move-object v1, v0

    .end local v2    # "status":[I
    .end local p0    # "this":Lexplorer/IslandRenderer;
    .end local p1    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .end local p2    # "config":Ljavax/microedition/khronos/egl/EGLConfig;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local v2    # "status":[I
    .restart local p0    # "this":Lexplorer/IslandRenderer;
    .restart local p1    # "gl":Ljavax/microedition/khronos/opengles/GL10;
    .restart local p2    # "config":Ljavax/microedition/khronos/egl/EGLConfig;
    :catchall_1
    move-exception v0

    invoke-static {v4, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    .line 381
    :cond_6
    const/4 v0, 0x0

    .line 308
    .local v0, "$i$a$-check-IslandRenderer$onSurfaceCreated$2\\3\\308\\0":I
    iget v1, p0, Lexplorer/IslandRenderer;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "glGetProgramInfoLog(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .end local v0    # "$i$a$-check-IslandRenderer$onSurfaceCreated$2\\3\\308\\0":I
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final setDrag(Z)V
    .locals 0
    .param p1, "<set-?>"    # Z

    .line 271
    iput-boolean p1, p0, Lexplorer/IslandRenderer;->drag:Z

    return-void
.end method

.method public final setLayout(Lkotlin/Pair;)V
    .locals 1
    .param p1, "<set-?>"    # Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/Pair<",
            "Ljava/lang/Float;",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 339
    iput-object p1, p0, Lexplorer/IslandRenderer;->layout:Lkotlin/Pair;

    return-void
.end method
