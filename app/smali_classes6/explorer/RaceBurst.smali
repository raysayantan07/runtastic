.class final Lexplorer/RaceBurst;
.super Ljava/lang/Object;
.source "Year.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0007\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J.\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u0011J\u001e\u0010\u0014\u001a\u00020\u00072\u0006\u0010\u0015\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u00112\u0006\u0010\u0017\u001a\u00020\u0011J.\u0010\u0018\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u0015\u001a\u00020\u00112\u0006\u0010\u0016\u001a\u00020\u00112\u0006\u0010\u0017\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u0011R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000"
    }
    d2 = {
        "Lexplorer/RaceBurst;",
        "",
        "<init>",
        "()V",
        "ink",
        "Landroid/graphics/Paint;",
        "path",
        "Landroid/graphics/Path;",
        "tones",
        "",
        "cover",
        "",
        "c",
        "Landroid/graphics/Canvas;",
        "face",
        "Landroid/graphics/Bitmap;",
        "w",
        "",
        "h",
        "t",
        "window",
        "x",
        "y",
        "r",
        "front"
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
.field private final ink:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final tones:[I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 4174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4175
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    .line 4176
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lexplorer/RaceBurst;->path:Landroid/graphics/Path;

    .line 4177
    const/4 v0, -0x1

    const/16 v1, -0x7521

    const v2, -0x8c1301

    filled-new-array {v2, v0, v1}, [I

    move-result-object v0

    iput-object v0, p0, Lexplorer/RaceBurst;->tones:[I

    .line 4174
    return-void
.end method


# virtual methods
.method public final cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V
    .locals 18
    .param p1, "c"    # Landroid/graphics/Canvas;
    .param p2, "face"    # Landroid/graphics/Bitmap;
    .param p3, "w"    # F
    .param p4, "h"    # F
    .param p5, "t"    # F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "c"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "face"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4179
    const v3, 0x3ecccccd    # 0.4f

    sub-float v3, p5, v3

    const v4, 0x3e8f5c29    # 0.28f

    div-float/2addr v3, v4

    invoke-static {v3}, Lexplorer/YearKt;->access$glassEase(F)F

    move-result v3

    .line 4180
    .local v3, "charge":F
    iget-object v4, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4181
    iget-object v4, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 4182
    iget-object v4, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    const/4 v6, -0x1

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 4183
    const v4, 0x3f7ae148    # 0.98f

    cmpl-float v4, v3, v4

    if-lez v4, :cond_0

    const/high16 v4, -0x1000000

    invoke-virtual {v1, v4}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 4184
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    .line 4185
    const/high16 v4, 0x44340000    # 720.0f

    div-float v7, p3, v4

    const/high16 v8, 0x44610000    # 900.0f

    div-float v9, p4, v8

    invoke-virtual {v1, v7, v9}, Landroid/graphics/Canvas;->scale(FF)V

    .line 4186
    iget-object v7, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    const/4 v9, 0x0

    invoke-virtual {v1, v2, v9, v9, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 4187
    iget-object v7, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    new-instance v17, Landroid/graphics/RadialGradient;

    const v10, -0x4b1301

    const v11, 0x55ef78ff

    filled-new-array {v6, v10, v11}, [I

    move-result-object v14

    const/4 v15, 0x0

    sget-object v16, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v11, 0x43b40000    # 360.0f

    const/high16 v12, 0x43e10000    # 450.0f

    const v13, 0x44188000    # 610.0f

    move-object/from16 v10, v17

    invoke-direct/range {v10 .. v16}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v6, v17

    check-cast v6, Landroid/graphics/Shader;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 4188
    iget-object v6, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    const/16 v7, 0xe0

    int-to-float v7, v7

    mul-float/2addr v7, v3

    float-to-int v7, v7

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4189
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6, v9, v9, v4, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    const/high16 v7, 0x42b60000    # 91.0f

    invoke-virtual {v1, v6, v7, v7, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 4190
    iget-object v4, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 4191
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 4192
    return-void
.end method

.method public final front(Landroid/graphics/Canvas;FFFF)V
    .locals 17
    .param p1, "c"    # Landroid/graphics/Canvas;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "r"    # F
    .param p5, "t"    # F

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    const-string v5, "c"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4199
    const v5, 0x40490fda

    mul-float v6, p5, v5

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v6, v7, v8}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v6

    .line 4200
    .local v6, "strength":F
    iget-object v7, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4201
    const/4 v7, 0x6

    .local v7, "k":I
    :goto_0
    const/4 v9, -0x1

    if-ge v9, v7, :cond_0

    .line 4202
    iget-object v9, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    iget-object v10, v0, Lexplorer/RaceBurst;->tones:[I

    rem-int/lit8 v11, v7, 0x3

    aget v10, v10, v11

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 4203
    iget-object v9, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    const/16 v10, 0xf2

    int-to-float v10, v10

    mul-float/2addr v10, v6

    add-int/lit8 v11, v7, 0x1

    int-to-float v11, v11

    div-float/2addr v10, v11

    float-to-int v10, v10

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4204
    iget-object v9, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    const v10, 0x3c1374bc    # 0.009f

    int-to-float v11, v7

    mul-float/2addr v11, v10

    int-to-float v10, v7

    mul-float/2addr v11, v10

    const v10, 0x3c03126f    # 0.008f

    add-float/2addr v11, v10

    mul-float v10, v2, v11

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 4205
    iget-object v9, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4201
    add-int/lit8 v7, v7, -0x1

    goto :goto_0

    .line 4207
    .end local v7    # "k":I
    :cond_0
    iget-object v7, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4208
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_1
    const/16 v9, 0x90

    if-ge v7, v9, :cond_1

    .line 4209
    int-to-float v9, v7

    const v10, 0x401998f2    # 2.39996f

    mul-float/2addr v9, v10

    const v10, 0x3e4ccccd    # 0.2f

    mul-float v10, v10, p5

    add-float/2addr v9, v10

    .line 4210
    .local v9, "a":F
    int-to-float v10, v7

    const v11, 0x3f1e377a

    mul-float/2addr v10, v11

    const/4 v11, 0x2

    int-to-float v11, v11

    mul-float v11, v11, p5

    add-float/2addr v10, v11

    rem-float/2addr v10, v8

    .line 4211
    .local v10, "life":F
    const v11, 0x3eb33333    # 0.35f

    sub-float v11, v10, v11

    mul-float/2addr v11, v2

    const v12, 0x3eb851ec    # 0.36f

    mul-float/2addr v11, v12

    add-float/2addr v11, v4

    .line 4212
    .local v11, "dist":F
    iget-object v12, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    iget-object v13, v0, Lexplorer/RaceBurst;->tones:[I

    rem-int/lit8 v14, v7, 0x3

    aget v13, v13, v14

    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 4213
    iget-object v12, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    const/16 v13, 0xff

    int-to-float v14, v13

    mul-float/2addr v14, v6

    mul-float v15, v10, v5

    move/from16 v16, v6

    .end local v6    # "strength":F
    .local v16, "strength":F
    float-to-double v5, v15

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v14, v5

    float-to-int v5, v14

    const/4 v6, 0x0

    invoke-static {v5, v6, v13}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v5

    invoke-virtual {v12, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4214
    float-to-double v5, v9

    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float/2addr v5, v11

    add-float/2addr v5, v2

    float-to-double v12, v9

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v6, v12

    mul-float/2addr v6, v11

    add-float/2addr v6, v3

    rem-int/lit8 v12, v7, 0x4

    int-to-float v12, v12

    const v13, 0x3b03126f    # 0.002f

    mul-float/2addr v12, v13

    const v13, 0x3b449ba6    # 0.003f

    add-float/2addr v12, v13

    mul-float/2addr v12, v2

    iget-object v13, v0, Lexplorer/RaceBurst;->ink:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v12, v13}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 4208
    .end local v9    # "a":F
    .end local v10    # "life":F
    .end local v11    # "dist":F
    add-int/lit8 v7, v7, 0x1

    move/from16 v6, v16

    const v5, 0x40490fda

    goto :goto_1

    .line 4216
    .end local v7    # "i":I
    .end local v16    # "strength":F
    .restart local v6    # "strength":F
    :cond_1
    return-void
.end method

.method public final window(FFF)Landroid/graphics/Path;
    .locals 2
    .param p1, "x"    # F
    .param p2, "y"    # F
    .param p3, "r"    # F

    .line 4194
    iget-object v0, p0, Lexplorer/RaceBurst;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->rewind()V

    .line 4195
    iget-object v0, p0, Lexplorer/RaceBurst;->path:Landroid/graphics/Path;

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p1, p2, p3, v1}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 4196
    iget-object v0, p0, Lexplorer/RaceBurst;->path:Landroid/graphics/Path;

    return-object v0
.end method
