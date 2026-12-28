.class final Lexplorer/CompletionRim;
.super Ljava/lang/Object;
.source "Year.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/CompletionRim\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,5557:1\n1#2:5558\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0014\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J0\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\rH\u0002J6\u0010\u001f\u001a\u00020\t2\u0006\u0010 \u001a\u00020\u000b2\u0006\u0010!\u001a\u00020\r2\u0006\u0010\"\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\r2\u0006\u0010\u000f\u001a\u00020\r2\u0006\u0010\u0010\u001a\u00020\rR\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0017X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0018\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001a\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001b\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001c\u001a\u00020\rX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001d\u001a\u0004\u0018\u00010\u001eX\u0082\u000e\u00a2\u0006\u0002\n\u0000"
    }
    d2 = {
        "Lexplorer/CompletionRim;",
        "",
        "<init>",
        "()V",
        "dots",
        "Landroid/graphics/Paint;",
        "colors",
        "",
        "drawDots",
        "",
        "c",
        "Landroid/graphics/Canvas;",
        "mid",
        "",
        "dp",
        "pulse",
        "phase",
        "paint",
        "bounds",
        "Landroid/graphics/RectF;",
        "rotation",
        "Landroid/graphics/Matrix;",
        "spectrum",
        "Landroid/graphics/SweepGradient;",
        "widths",
        "",
        "strengths",
        "span",
        "corner",
        "mask",
        "Landroid/graphics/LinearGradient;",
        "draw",
        "canvas",
        "w",
        "h"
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
.field private final bounds:Landroid/graphics/RectF;

.field private final colors:[I

.field private corner:F

.field private final dots:Landroid/graphics/Paint;

.field private mask:Landroid/graphics/LinearGradient;

.field private final paint:Landroid/graphics/Paint;

.field private final rotation:Landroid/graphics/Matrix;

.field private span:F

.field private final spectrum:Landroid/graphics/SweepGradient;

.field private final strengths:[F

.field private final widths:[F


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 1848
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1849
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lexplorer/CompletionRim;->dots:Landroid/graphics/Paint;

    .line 1850
    const v0, -0x8b2001

    const/16 v2, -0xb38

    const/16 v3, -0x5bac

    const v4, -0x8d64

    const v5, -0x446e01

    filled-new-array {v3, v4, v5, v0, v2}, [I

    move-result-object v0

    iput-object v0, p0, Lexplorer/CompletionRim;->colors:[I

    .line 1879
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 5558
    move-object v1, v0

    .local v1, "$this$paint_u24lambda_u240":Landroid/graphics/Paint;
    const/4 v2, 0x0

    .line 1879
    .local v2, "$i$a$-apply-CompletionRim$paint$1":I
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .end local v1    # "$this$paint_u24lambda_u240":Landroid/graphics/Paint;
    .end local v2    # "$i$a$-apply-CompletionRim$paint$1":I
    iput-object v0, p0, Lexplorer/CompletionRim;->paint:Landroid/graphics/Paint;

    .line 1880
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lexplorer/CompletionRim;->bounds:Landroid/graphics/RectF;

    .line 1881
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lexplorer/CompletionRim;->rotation:Landroid/graphics/Matrix;

    .line 1882
    new-instance v0, Landroid/graphics/SweepGradient;

    .line 1883
    nop

    .line 1884
    nop

    .line 1883
    nop

    .line 1884
    nop

    .line 1883
    nop

    .line 1884
    nop

    .line 1883
    nop

    .line 1884
    nop

    .line 1883
    nop

    .line 1885
    nop

    .line 1883
    nop

    .line 1885
    nop

    .line 1883
    nop

    .line 1885
    nop

    .line 1883
    nop

    .line 1885
    nop

    .line 1883
    nop

    .line 1886
    nop

    .line 1883
    nop

    .line 1886
    const/16 v1, 0xf

    new-array v2, v1, [I

    fill-array-data v2, :array_0

    .line 1883
    nop

    .line 1887
    new-array v1, v1, [F

    fill-array-data v1, :array_1

    .line 1882
    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v2, v1}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    iput-object v0, p0, Lexplorer/CompletionRim;->spectrum:Landroid/graphics/SweepGradient;

    .line 1888
    const/4 v0, 0x6

    new-array v1, v0, [F

    fill-array-data v1, :array_2

    iput-object v1, p0, Lexplorer/CompletionRim;->widths:[F

    .line 1889
    new-array v0, v0, [F

    fill-array-data v0, :array_3

    iput-object v0, p0, Lexplorer/CompletionRim;->strengths:[F

    .line 1848
    return-void

    :array_0
    .array-data 4
        -0x1
        -0x1
        -0x319f
        -0xa7d8
        -0xceead4
        -0xedeede
        -0xdbad01
        -0x9f1001
        -0x1067
        -0xa2c7
        -0xdaebde
        -0xf2efdf
        -0xccc201
        -0xa52201
        -0x1
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3d1374bc    # 0.036f
        0x3d872b02    # 0.066f
        0x3da9fbe7    # 0.083f
        0x3dd2f1aa    # 0.103f
        0x3e99999a    # 0.3f
        0x3eb851ec    # 0.36f
        0x3ecb4396    # 0.397f
        0x3ee3d70a    # 0.445f
        0x3ef5c28f    # 0.48f
        0x3f051eb8    # 0.52f
        0x3f47ae14    # 0.78f
        0x3f5eb852    # 0.87f
        0x3f70a3d7    # 0.94f
        0x3f800000    # 1.0f
    .end array-data

    :array_2
    .array-data 4
        0x41f00000    # 30.0f
        0x41a00000    # 20.0f
        0x41400000    # 12.0f
        0x40e00000    # 7.0f
        0x40800000    # 4.0f
        0x40133333    # 2.3f
    .end array-data

    :array_3
    .array-data 4
        0x3d6147ae    # 0.055f
        0x3db851ec    # 0.09f
        0x3e0f5c29    # 0.14f
        0x3e6b851f    # 0.23f
        0x3ec28f5c    # 0.38f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private final drawDots(Landroid/graphics/Canvas;FFFF)V
    .locals 26
    .param p1, "c"    # Landroid/graphics/Canvas;
    .param p2, "mid"    # F
    .param p3, "dp"    # F
    .param p4, "pulse"    # F
    .param p5, "phase"    # F

    .line 1854
    move-object/from16 v0, p0

    const v1, 0x40c90fdb

    mul-float v1, v1, p5

    .line 1855
    .local v1, "time":F
    const v2, 0x40633333    # 3.55f

    mul-float v2, v2, p3

    const/high16 v3, 0x41700000    # 15.0f

    div-float v3, p2, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 1856
    .local v2, "pitch":F
    const/high16 v3, 0x40000000    # 2.0f

    mul-float v4, p2, v3

    div-float/2addr v4, v2

    invoke-static {v4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 1857
    .local v4, "rows":I
    mul-float v5, p2, v3

    int-to-float v6, v4

    div-float/2addr v5, v6

    .line 1858
    .local v5, "step":F
    iget v6, v0, Lexplorer/CompletionRim;->span:F

    const v7, 0x3f47ae14    # 0.78f

    mul-float/2addr v6, v7

    .line 1859
    .local v6, "depth":F
    const/4 v7, 0x0

    .local v7, "row":I
    :goto_0
    if-ge v7, v4, :cond_2

    .line 1860
    int-to-float v8, v7

    const/high16 v9, 0x3f000000    # 0.5f

    add-float/2addr v8, v9

    mul-float/2addr v8, v5

    sub-float v8, v8, p2

    .line 1861
    .local v8, "y":F
    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v10

    sub-float v10, v10, p2

    iget v11, v0, Lexplorer/CompletionRim;->corner:F

    add-float/2addr v10, v11

    const/4 v11, 0x0

    invoke-static {v11, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    .line 1862
    .local v10, "dy":F
    iget v12, v0, Lexplorer/CompletionRim;->corner:F

    iget v13, v0, Lexplorer/CompletionRim;->corner:F

    iget v14, v0, Lexplorer/CompletionRim;->corner:F

    mul-float/2addr v13, v14

    mul-float v14, v10, v10

    sub-float/2addr v13, v14

    invoke-static {v11, v13}, Ljava/lang/Math;->max(FF)F

    move-result v13

    float-to-double v13, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v13

    double-to-float v13, v13

    sub-float/2addr v12, v13

    .line 1863
    .local v12, "edge":F
    int-to-float v13, v7

    const v14, 0x3ea3d70a    # 0.32f

    mul-float/2addr v13, v14

    add-float/2addr v13, v1

    float-to-double v14, v13

    invoke-static {v14, v15}, Ljava/lang/Math;->sin(D)D

    move-result-wide v13

    double-to-float v13, v13

    const v14, 0x3ec28f5c    # 0.38f

    mul-float/2addr v13, v14

    .line 1864
    .local v13, "drift":F
    const/4 v14, 0x0

    .local v14, "col":I
    div-float v15, v6, v2

    float-to-int v15, v15

    :goto_1
    if-ge v14, v15, :cond_1

    .line 1865
    const/high16 v17, 0x40800000    # 4.0f

    mul-float v18, p3, v17

    int-to-float v3, v14

    add-float/2addr v3, v9

    rem-int/lit8 v11, v7, 0x2

    int-to-float v11, v11

    mul-float/2addr v11, v9

    add-float/2addr v3, v11

    add-float/2addr v3, v13

    mul-float/2addr v3, v2

    add-float v18, v18, v3

    .line 1866
    .local v18, "x":F
    div-float v3, v18, v6

    const/high16 v11, 0x3f800000    # 1.0f

    sub-float v3, v11, v3

    const/4 v9, 0x0

    invoke-static {v3, v9, v11}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    .line 1867
    .local v3, "fade":F
    const/high16 v11, 0x40000000    # 2.0f

    mul-float v19, v1, v11

    int-to-float v9, v7

    const v21, 0x3ed1eb85    # 0.41f

    mul-float v9, v9, v21

    add-float v19, v19, v9

    int-to-float v9, v14

    const v21, 0x3f051eb8    # 0.52f

    mul-float v9, v9, v21

    sub-float v9, v19, v9

    move/from16 v19, v12

    .end local v12    # "edge":F
    .local v19, "edge":F
    float-to-double v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->sin(D)D

    move-result-wide v11

    double-to-float v9, v11

    const/high16 v11, 0x3f000000    # 0.5f

    mul-float/2addr v9, v11

    add-float/2addr v9, v11

    .line 1868
    .local v9, "wave":F
    mul-float v12, v3, p4

    const v20, 0x3f2e147b    # 0.68f

    mul-float v20, v20, v9

    const v16, 0x3ea3d70a    # 0.32f

    add-float v20, v20, v16

    mul-float v12, v12, v20

    .line 1869
    .local v12, "light":F
    const v20, 0x3ccccccd    # 0.025f

    cmpg-float v20, v12, v20

    if-ltz v20, :cond_0

    .line 1870
    mul-int/lit8 v20, v7, 0xd

    mul-int/lit8 v22, v14, 0x7

    add-int v20, v20, v22

    mul-int v22, v7, v14

    add-int v20, v20, v22

    rem-int/lit8 v11, v20, 0x11

    .line 1871
    .local v11, "seed":I
    move/from16 v20, v4

    .end local v4    # "rows":I
    .local v20, "rows":I
    iget-object v4, v0, Lexplorer/CompletionRim;->dots:Landroid/graphics/Paint;

    move/from16 v23, v5

    .end local v5    # "step":F
    .local v23, "step":F
    iget-object v5, v0, Lexplorer/CompletionRim;->colors:[I

    add-int v24, v7, v14

    div-int/lit8 v24, v24, 0x3

    rem-int/lit8 v25, v11, 0x2

    add-int v24, v24, v25

    move/from16 v25, v6

    .end local v6    # "depth":F
    .local v25, "depth":F
    iget-object v6, v0, Lexplorer/CompletionRim;->colors:[I

    array-length v6, v6

    rem-int v24, v24, v6

    aget v5, v5, v24

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 1872
    iget-object v4, v0, Lexplorer/CompletionRim;->dots:Landroid/graphics/Paint;

    int-to-float v5, v11

    mul-float v5, v5, v17

    const/high16 v6, 0x43070000    # 135.0f

    add-float/2addr v5, v6

    mul-float/2addr v5, v12

    float-to-int v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1873
    move/from16 v4, v19

    .end local v19    # "edge":F
    .local v4, "edge":F
    neg-float v5, v4

    sub-float v5, v5, v18

    const v6, 0x3e19999a    # 0.15f

    mul-float/2addr v6, v2

    .end local v4    # "edge":F
    .restart local v19    # "edge":F
    int-to-float v4, v14

    const v17, 0x3eb33333    # 0.35f

    mul-float v4, v4, v17

    add-float/2addr v4, v1

    move/from16 v17, v10

    move/from16 v24, v11

    .end local v10    # "dy":F
    .end local v11    # "seed":I
    .local v17, "dy":F
    .local v24, "seed":I
    float-to-double v10, v4

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    double-to-float v4, v10

    mul-float/2addr v6, v4

    add-float/2addr v6, v8

    .line 1874
    const v4, 0x3deb851f    # 0.115f

    mul-float/2addr v4, v3

    const v10, 0x3dd70a3d    # 0.105f

    add-float/2addr v4, v10

    const v10, 0x3d851eb8    # 0.065f

    mul-float/2addr v10, v9

    add-float/2addr v4, v10

    mul-float/2addr v4, v2

    iget-object v10, v0, Lexplorer/CompletionRim;->dots:Landroid/graphics/Paint;

    .line 1873
    move-object/from16 v11, p1

    invoke-virtual {v11, v5, v6, v4, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_2

    .line 1869
    .end local v17    # "dy":F
    .end local v20    # "rows":I
    .end local v23    # "step":F
    .end local v24    # "seed":I
    .end local v25    # "depth":F
    .local v4, "rows":I
    .restart local v5    # "step":F
    .restart local v6    # "depth":F
    .restart local v10    # "dy":F
    :cond_0
    move-object/from16 v11, p1

    move/from16 v20, v4

    move/from16 v23, v5

    move/from16 v25, v6

    move/from16 v17, v10

    .line 1864
    .end local v3    # "fade":F
    .end local v4    # "rows":I
    .end local v5    # "step":F
    .end local v6    # "depth":F
    .end local v9    # "wave":F
    .end local v10    # "dy":F
    .end local v12    # "light":F
    .end local v18    # "x":F
    .restart local v17    # "dy":F
    .restart local v20    # "rows":I
    .restart local v23    # "step":F
    .restart local v25    # "depth":F
    :goto_2
    add-int/lit8 v14, v14, 0x1

    move/from16 v10, v17

    move/from16 v12, v19

    move/from16 v4, v20

    move/from16 v5, v23

    move/from16 v6, v25

    const/high16 v3, 0x40000000    # 2.0f

    const/high16 v9, 0x3f000000    # 0.5f

    const/4 v11, 0x0

    goto/16 :goto_1

    .end local v17    # "dy":F
    .end local v19    # "edge":F
    .end local v20    # "rows":I
    .end local v23    # "step":F
    .end local v25    # "depth":F
    .restart local v4    # "rows":I
    .restart local v5    # "step":F
    .restart local v6    # "depth":F
    .restart local v10    # "dy":F
    .local v12, "edge":F
    :cond_1
    move-object/from16 v11, p1

    move/from16 v20, v4

    move/from16 v23, v5

    move/from16 v25, v6

    move/from16 v17, v10

    move/from16 v19, v12

    .line 1859
    .end local v4    # "rows":I
    .end local v5    # "step":F
    .end local v6    # "depth":F
    .end local v8    # "y":F
    .end local v10    # "dy":F
    .end local v12    # "edge":F
    .end local v13    # "drift":F
    .end local v14    # "col":I
    .restart local v20    # "rows":I
    .restart local v23    # "step":F
    .restart local v25    # "depth":F
    add-int/lit8 v7, v7, 0x1

    const/high16 v3, 0x40000000    # 2.0f

    goto/16 :goto_0

    .line 1877
    .end local v7    # "row":I
    .end local v20    # "rows":I
    .end local v23    # "step":F
    .end local v25    # "depth":F
    .restart local v4    # "rows":I
    .restart local v5    # "step":F
    .restart local v6    # "depth":F
    :cond_2
    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;FFFFF)V
    .locals 22
    .param p1, "canvas"    # Landroid/graphics/Canvas;
    .param p2, "w"    # F
    .param p3, "h"    # F
    .param p4, "dp"    # F
    .param p5, "pulse"    # F
    .param p6, "phase"    # F

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v8, p2

    const-string v0, "canvas"

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1895
    const/high16 v0, 0x41980000    # 19.0f

    mul-float v0, v0, p4

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v2, p3, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 1896
    .local v9, "radius":F
    const v0, 0x3e9eb852    # 0.31f

    mul-float/2addr v0, v8

    const/high16 v10, 0x42c00000    # 96.0f

    mul-float v2, p4, v10

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 1897
    .local v11, "reach":F
    mul-float v12, p3, v1

    .line 1898
    .local v12, "mid":F
    const/high16 v0, 0x42000000    # 32.0f

    mul-float v0, v0, p4

    invoke-static {v0, v12}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sub-float v13, v8, v0

    .line 1899
    .local v13, "cx":F
    iget v0, v6, Lexplorer/CompletionRim;->span:F

    cmpg-float v0, v0, v11

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_2

    iget v0, v6, Lexplorer/CompletionRim;->corner:F

    cmpg-float v0, v0, v9

    if-nez v0, :cond_1

    move v1, v2

    :cond_1
    if-nez v1, :cond_3

    .line 1900
    :cond_2
    iput v9, v6, Lexplorer/CompletionRim;->corner:F

    .line 1901
    iput v11, v6, Lexplorer/CompletionRim;->span:F

    .line 1902
    new-instance v0, Landroid/graphics/LinearGradient;

    iget v1, v6, Lexplorer/CompletionRim;->span:F

    neg-float v15, v1

    neg-float v1, v9

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float v17, v1, v2

    const/16 v20, -0x1

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object v14, v0

    invoke-direct/range {v14 .. v21}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iput-object v0, v6, Lexplorer/CompletionRim;->mask:Landroid/graphics/LinearGradient;

    .line 1904
    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    move-result v14

    .line 1905
    .local v14, "save":I
    invoke-virtual {v7, v8, v12}, Landroid/graphics/Canvas;->translate(FF)V

    .line 1906
    iget v0, v6, Lexplorer/CompletionRim;->span:F

    neg-float v0, v0

    neg-float v1, v12

    const/4 v15, 0x0

    invoke-virtual {v7, v0, v1, v15, v12}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 1907
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v2, v12

    move/from16 v3, p4

    move/from16 v4, p5

    move/from16 v5, p6

    invoke-direct/range {v0 .. v5}, Lexplorer/CompletionRim;->drawDots(Landroid/graphics/Canvas;FFFF)V

    .line 1908
    const v0, 0x3fc66666    # 1.55f

    mul-float v0, v0, p4

    .line 1909
    .local v0, "inset":F
    iget-object v1, v6, Lexplorer/CompletionRim;->bounds:Landroid/graphics/RectF;

    neg-float v2, v8

    add-float/2addr v2, v0

    neg-float v3, v12

    add-float/2addr v3, v0

    neg-float v4, v0

    sub-float v5, v12, v0

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 1910
    iget-object v1, v6, Lexplorer/CompletionRim;->rotation:Landroid/graphics/Matrix;

    const/high16 v2, 0x43b40000    # 360.0f

    mul-float v2, v2, p6

    sub-float/2addr v2, v10

    invoke-virtual {v1, v2}, Landroid/graphics/Matrix;->setRotate(F)V

    .line 1911
    iget-object v1, v6, Lexplorer/CompletionRim;->rotation:Landroid/graphics/Matrix;

    sub-float v2, v13, v8

    invoke-virtual {v1, v2, v15}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    .line 1912
    iget-object v1, v6, Lexplorer/CompletionRim;->spectrum:Landroid/graphics/SweepGradient;

    iget-object v2, v6, Lexplorer/CompletionRim;->rotation:Landroid/graphics/Matrix;

    invoke-virtual {v1, v2}, Landroid/graphics/SweepGradient;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 1914
    iget-object v1, v6, Lexplorer/CompletionRim;->paint:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/ComposeShader;

    iget-object v3, v6, Lexplorer/CompletionRim;->spectrum:Landroid/graphics/SweepGradient;

    check-cast v3, Landroid/graphics/Shader;

    iget-object v4, v6, Lexplorer/CompletionRim;->mask:Landroid/graphics/LinearGradient;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v4, Landroid/graphics/Shader;

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3, v4, v5}, Landroid/graphics/ComposeShader;-><init>(Landroid/graphics/Shader;Landroid/graphics/Shader;Landroid/graphics/PorterDuff$Mode;)V

    check-cast v2, Landroid/graphics/Shader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 1915
    const v1, 0x40066666    # 2.1f

    mul-float v1, v1, p5

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 1916
    .local v1, "opacity":F
    const/4 v3, 0x0

    .local v3, "i":I
    iget-object v4, v6, Lexplorer/CompletionRim;->widths:[F

    array-length v4, v4

    :goto_1
    if-ge v3, v4, :cond_5

    .line 1917
    iget-object v5, v6, Lexplorer/CompletionRim;->paint:Landroid/graphics/Paint;

    iget-object v10, v6, Lexplorer/CompletionRim;->widths:[F

    aget v10, v10, v3

    mul-float v10, v10, p4

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 1918
    iget-object v5, v6, Lexplorer/CompletionRim;->paint:Landroid/graphics/Paint;

    iget-object v10, v6, Lexplorer/CompletionRim;->strengths:[F

    aget v10, v10, v3

    const/high16 v15, 0x437f0000    # 255.0f

    mul-float/2addr v10, v15

    mul-float/2addr v10, v1

    iget-object v15, v6, Lexplorer/CompletionRim;->widths:[F

    invoke-static {v15}, Lkotlin/collections/ArraysKt;->getLastIndex([F)I

    move-result v15

    if-ne v3, v15, :cond_4

    move v15, v2

    goto :goto_2

    :cond_4
    const v15, 0x3ecccccd    # 0.4f

    mul-float v15, v15, p5

    const v16, 0x3f266666    # 0.65f

    add-float v15, v15, v16

    :goto_2
    mul-float/2addr v10, v15

    float-to-int v10, v10

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1919
    iget-object v5, v6, Lexplorer/CompletionRim;->bounds:Landroid/graphics/RectF;

    sub-float v10, v9, v0

    sub-float v15, v9, v0

    iget-object v2, v6, Lexplorer/CompletionRim;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v5, v10, v15, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 1916
    add-int/lit8 v3, v3, 0x1

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_1

    .line 1921
    .end local v3    # "i":I
    :cond_5
    invoke-virtual {v7, v14}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 1922
    return-void
.end method
