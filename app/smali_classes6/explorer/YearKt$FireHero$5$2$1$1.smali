.class final Lexplorer/YearKt$FireHero$5$2$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->FireHero-XO-JAsU(Lexplorer/Consistency;Lexplorer/BreakDays;JLandroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$FireHero$5$2$1$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n*L\n1#1,5557:1\n57#2:5558\n60#3:5559\n53#3,3:5562\n22#4:5560\n30#5:5561\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$FireHero$5$2$1$1\n*L\n3557#1:5558\n3557#1:5559\n3563#1:5562,3\n3557#1:5560\n3563#1:5561\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $hot:J

.field final synthetic $ice:Z

.field final synthetic $outer:J

.field final synthetic $paint:Landroid/graphics/Paint;

.field final synthetic $path:Landroid/graphics/Path;

.field final synthetic $time:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $tint:J


# direct methods
.method constructor <init>(Landroidx/compose/animation/core/Animatable;JJZJLandroid/graphics/Path;Landroid/graphics/Paint;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;JJZJ",
            "Landroid/graphics/Path;",
            "Landroid/graphics/Paint;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$FireHero$5$2$1$1;->$time:Landroidx/compose/animation/core/Animatable;

    iput-wide p2, p0, Lexplorer/YearKt$FireHero$5$2$1$1;->$tint:J

    iput-wide p4, p0, Lexplorer/YearKt$FireHero$5$2$1$1;->$outer:J

    iput-boolean p6, p0, Lexplorer/YearKt$FireHero$5$2$1$1;->$ice:Z

    iput-wide p7, p0, Lexplorer/YearKt$FireHero$5$2$1$1;->$hot:J

    iput-object p9, p0, Lexplorer/YearKt$FireHero$5$2$1$1;->$path:Landroid/graphics/Path;

    iput-object p10, p0, Lexplorer/YearKt$FireHero$5$2$1$1;->$paint:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method

.method private static final invoke$layer(Landroid/graphics/Canvas;FLandroid/graphics/Path;FLandroid/graphics/Paint;FJF)V
    .locals 16
    .param p0, "canvas"    # Landroid/graphics/Canvas;
    .param p1, "t"    # F
    .param p2, "path"    # Landroid/graphics/Path;
    .param p3, "wave"    # F
    .param p4, "paint"    # Landroid/graphics/Paint;
    .param p5, "k"    # F
    .param p6, "shade"    # J
    .param p8, "shift"    # F

    .line 3568
    move-object/from16 v0, p0

    move-object/from16 v8, p2

    move-object/from16 v9, p4

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->save()I

    .line 3569
    const/high16 v1, 0x3f000000    # 0.5f

    const v2, 0x3f71eb85    # 0.945f

    move/from16 v10, p5

    invoke-virtual {v0, v10, v10, v1, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 3570
    const/4 v1, 0x6

    int-to-float v1, v1

    mul-float v1, v1, p1

    add-float v1, v1, p8

    float-to-double v1, v1

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    const v2, 0x3d343958    # 0.044f

    mul-float v11, v1, v2

    .line 3571
    .local v11, "dx":F
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Path;->reset()V

    .line 3572
    const v12, 0x3eeb851f    # 0.46f

    add-float v1, v11, v12

    const v13, 0x3cb43958    # 0.022f

    mul-float v2, p3, v13

    const v14, 0x3d6147ae    # 0.055f

    add-float/2addr v2, v14

    invoke-virtual {v8, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 3573
    const v1, 0x3f07ae14    # 0.53f

    add-float v2, v11, v1

    const v6, 0x3ea3d70a    # 0.32f

    const v7, 0x3f07ae14    # 0.53f

    const v3, 0x3e947ae1    # 0.29f

    const v4, 0x3e9eb852    # 0.31f

    const v5, 0x3e8a3d71    # 0.27f

    move-object/from16 v1, p2

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 3574
    const v1, 0x3ebd70a4    # 0.37f

    add-float/2addr v1, v11

    const v2, 0x3e6b851f    # 0.23f

    const v15, 0x3ef5c28f    # 0.48f

    const v3, 0x3e6147ae    # 0.22f

    invoke-virtual {v8, v2, v15, v3, v1}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 3575
    const v6, 0x3f5c28f6    # 0.86f

    const v7, 0x3f1eb852    # 0.62f

    const v2, -0x421eb852    # -0.11f

    const v3, 0x3f7d70a4    # 0.99f

    const v4, 0x3f59999a    # 0.85f

    const v5, 0x3f91eb85    # 1.14f

    move-object/from16 v1, p2

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 3576
    const v1, 0x3e8a3d71    # 0.27f

    sub-float/2addr v1, v11

    const v2, 0x3f5eb852    # 0.87f

    const v3, 0x3f3851ec    # 0.72f

    invoke-virtual {v8, v2, v15, v3, v1}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 3577
    const v1, 0x3f28f5c3    # 0.66f

    const v2, 0x3ee147ae    # 0.44f

    const/high16 v3, 0x3f400000    # 0.75f

    const v4, 0x3ec7ae14    # 0.39f

    invoke-virtual {v8, v3, v4, v1, v2}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 3578
    add-float/2addr v12, v11

    mul-float v1, p3, v13

    add-float/2addr v1, v14

    const v2, 0x3f2e147b    # 0.68f

    const v3, 0x3e4ccccd    # 0.2f

    invoke-virtual {v8, v2, v3, v12, v1}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 3579
    invoke-static/range {p6 .. p7}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v1

    invoke-virtual {v9, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3580
    invoke-virtual {v0, v8, v9}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3581
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Canvas;->restore()V

    .line 3582
    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 3555
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$FireHero$5$2$1$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 26
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    const-string v1, "$this$Canvas"

    move-object/from16 v14, p1

    invoke-static {v14, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3556
    iget-object v1, v0, Lexplorer/YearKt$FireHero$5$2$1$1;->$time:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    .line 3557
    .local v1, "t":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    .local v2, "arg0$iv":J
    const/4 v4, 0x0

    .line 5558
    .local v4, "$i$f$getWidth-impl":I
    move-wide v5, v2

    .local v5, "value$iv$iv":J
    const/4 v7, 0x0

    .line 5559
    .local v7, "$i$f$unpackFloat1":I
    const/16 v15, 0x20

    shr-long v8, v5, v15

    long-to-int v8, v8

    .local v8, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5560
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5559
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v5    # "value$iv$iv":J
    .end local v7    # "$i$f$unpackFloat1":I
    nop

    .line 3557
    .end local v2    # "arg0$iv":J
    .end local v4    # "$i$f$getWidth-impl":I
    move v13, v8

    .line 3558
    .local v13, "w":F
    const-wide v2, 0x403921fb54442d18L    # 25.132741228718345

    float-to-double v4, v1

    mul-double/2addr v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v12, v2

    .line 3559
    .local v12, "wave":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v2

    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v2

    invoke-static {v2}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v11

    .line 3560
    .local v11, "canvas":Landroid/graphics/Canvas;
    const/4 v2, 0x0

    move v10, v2

    .local v10, "i":I
    :goto_0
    const/16 v2, 0xe

    if-ge v10, v2, :cond_1

    .line 3561
    rem-int/lit8 v2, v10, 0x3

    add-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    int-to-float v3, v10

    const v4, 0x3ebdf3b6    # 0.371f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    rem-float v9, v2, v3

    .line 3562
    .local v9, "u":F
    rem-int/lit8 v2, v10, 0x2

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, -0x1

    :goto_1
    int-to-float v2, v2

    const v3, 0x3e23d70a    # 0.16f

    mul-float/2addr v3, v9

    const v4, 0x3e947ae1    # 0.29f

    add-float/2addr v3, v4

    const/4 v4, 0x4

    int-to-float v4, v4

    mul-float/2addr v4, v1

    int-to-float v5, v10

    add-float/2addr v4, v5

    float-to-double v4, v4

    const-wide v6, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3d23d70a    # 0.04f

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    add-float v16, v2, v3

    .line 3563
    .local v16, "x":F
    iget-wide v2, v0, Lexplorer/YearKt$FireHero$5$2$1$1;->$tint:J

    float-to-double v4, v9

    mul-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    double-to-float v4, v4

    const v5, 0x3f59999a    # 0.85f

    mul-float v19, v4, v5

    const/16 v23, 0xe

    const/16 v24, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    move-wide/from16 v17, v2

    invoke-static/range {v17 .. v24}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v3

    rem-int/lit8 v2, v10, 0x3

    int-to-float v2, v2

    const v5, 0x3b449ba6    # 0.003f

    mul-float/2addr v2, v5

    const v5, 0x3ba3d70a    # 0.005f

    add-float/2addr v2, v5

    mul-float v5, v13, v2

    mul-float v2, v13, v16

    .local v2, "x$iv":F
    const v6, 0x3f570a3d    # 0.84f

    mul-float/2addr v6, v9

    const v7, 0x3f6147ae    # 0.88f

    sub-float/2addr v7, v6

    mul-float/2addr v7, v13

    .local v7, "y$iv":F
    move v6, v7

    .end local v7    # "y$iv":F
    .local v6, "y$iv":F
    const/4 v7, 0x0

    .line 5561
    .local v7, "$i$f$Offset":I
    const/4 v8, 0x0

    .line 5562
    .local v8, "$i$f$packFloats":I
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v15

    move/from16 v18, v7

    move/from16 v19, v8

    .end local v7    # "$i$f$Offset":I
    .end local v8    # "$i$f$packFloats":I
    .local v18, "$i$f$Offset":I
    .local v19, "$i$f$packFloats":I
    int-to-long v7, v15

    .line 5563
    .local v7, "v1$iv$iv":J
    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v15

    move/from16 v21, v9

    move/from16 v20, v10

    .end local v9    # "u":F
    .end local v10    # "i":I
    .local v20, "i":I
    .local v21, "u":F
    int-to-long v9, v15

    .line 5564
    .local v9, "v2$iv$iv":J
    const/16 v15, 0x20

    shl-long v22, v7, v15

    const-wide v24, 0xffffffffL

    and-long v24, v9, v24

    or-long v7, v22, v24

    .line 5561
    .end local v7    # "v1$iv$iv":J
    .end local v9    # "v2$iv$iv":J
    .end local v19    # "$i$f$packFloats":I
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v6

    .line 3563
    .end local v2    # "x$iv":F
    .end local v6    # "y$iv":F
    .end local v18    # "$i$f$Offset":I
    const/16 v17, 0x78

    const/16 v18, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v19, 0x0

    move-object/from16 v2, p1

    move-object/from16 v22, v11

    .end local v11    # "canvas":Landroid/graphics/Canvas;
    .local v22, "canvas":Landroid/graphics/Canvas;
    move/from16 v11, v19

    move/from16 v19, v12

    .end local v12    # "wave":F
    .local v19, "wave":F
    move/from16 v12, v17

    move v15, v13

    .end local v13    # "w":F
    .local v15, "w":F
    move-object/from16 v13, v18

    invoke-static/range {v2 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 3560
    .end local v16    # "x":F
    .end local v21    # "u":F
    add-int/lit8 v10, v20, 0x1

    move v13, v15

    move/from16 v12, v19

    move-object/from16 v11, v22

    const/16 v15, 0x20

    .end local v20    # "i":I
    .restart local v10    # "i":I
    goto/16 :goto_0

    .end local v15    # "w":F
    .end local v19    # "wave":F
    .end local v22    # "canvas":Landroid/graphics/Canvas;
    .restart local v11    # "canvas":Landroid/graphics/Canvas;
    .restart local v12    # "wave":F
    .restart local v13    # "w":F
    :cond_1
    move/from16 v20, v10

    move-object/from16 v22, v11

    move/from16 v19, v12

    move v15, v13

    .line 3565
    .end local v10    # "i":I
    .end local v11    # "canvas":Landroid/graphics/Canvas;
    .end local v12    # "wave":F
    .end local v13    # "w":F
    .restart local v15    # "w":F
    .restart local v19    # "wave":F
    .restart local v22    # "canvas":Landroid/graphics/Canvas;
    invoke-virtual/range {v22 .. v22}, Landroid/graphics/Canvas;->save()I

    .line 3566
    nop

    .end local v22    # "canvas":Landroid/graphics/Canvas;
    .restart local v11    # "canvas":Landroid/graphics/Canvas;
    invoke-virtual {v11, v15, v15}, Landroid/graphics/Canvas;->scale(FF)V

    .line 3583
    iget-object v4, v0, Lexplorer/YearKt$FireHero$5$2$1$1;->$path:Landroid/graphics/Path;

    iget-object v6, v0, Lexplorer/YearKt$FireHero$5$2$1$1;->$paint:Landroid/graphics/Paint;

    iget-wide v8, v0, Lexplorer/YearKt$FireHero$5$2$1$1;->$outer:J

    const/4 v10, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    move-object v2, v11

    move v3, v1

    move/from16 v5, v19

    invoke-static/range {v2 .. v10}, Lexplorer/YearKt$FireHero$5$2$1$1;->invoke$layer(Landroid/graphics/Canvas;FLandroid/graphics/Path;FLandroid/graphics/Paint;FJF)V

    .line 3584
    iget-object v4, v0, Lexplorer/YearKt$FireHero$5$2$1$1;->$path:Landroid/graphics/Path;

    iget-object v6, v0, Lexplorer/YearKt$FireHero$5$2$1$1;->$paint:Landroid/graphics/Paint;

    const v2, 0x3ccccccd    # 0.025f

    mul-float v12, v19, v2

    const v2, 0x3f547ae1    # 0.83f

    add-float v7, v12, v2

    iget-boolean v2, v0, Lexplorer/YearKt$FireHero$5$2$1$1;->$ice:Z

    if-eqz v2, :cond_2

    iget-wide v2, v0, Lexplorer/YearKt$FireHero$5$2$1$1;->$tint:J

    goto :goto_2

    :cond_2
    const-wide v2, 0xffff9215L

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v2

    :goto_2
    move-wide v8, v2

    const v10, 0x3f0ccccd    # 0.55f

    move-object v2, v11

    move v3, v1

    move/from16 v5, v19

    invoke-static/range {v2 .. v10}, Lexplorer/YearKt$FireHero$5$2$1$1;->invoke$layer(Landroid/graphics/Canvas;FLandroid/graphics/Path;FLandroid/graphics/Paint;FJF)V

    .line 3585
    iget-object v4, v0, Lexplorer/YearKt$FireHero$5$2$1$1;->$path:Landroid/graphics/Path;

    iget-object v6, v0, Lexplorer/YearKt$FireHero$5$2$1$1;->$paint:Landroid/graphics/Paint;

    const v2, 0x3c75c28f    # 0.015f

    mul-float v12, v19, v2

    const v2, 0x3f266666    # 0.65f

    sub-float v7, v2, v12

    iget-wide v8, v0, Lexplorer/YearKt$FireHero$5$2$1$1;->$hot:J

    const/high16 v10, 0x3f800000    # 1.0f

    move-object v2, v11

    invoke-static/range {v2 .. v10}, Lexplorer/YearKt$FireHero$5$2$1$1;->invoke$layer(Landroid/graphics/Canvas;FLandroid/graphics/Path;FLandroid/graphics/Paint;FJF)V

    .line 3586
    invoke-virtual {v11}, Landroid/graphics/Canvas;->restore()V

    .line 3587
    return-void
.end method
