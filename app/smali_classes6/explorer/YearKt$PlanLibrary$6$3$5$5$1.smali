.class final Lexplorer/YearKt$PlanLibrary$6$3$5$5$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->PlanLibrary(Ljava/util/List;Ljava/time/LocalDate;Ljava/util/Map;Ljava/util/List;IILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$PlanLibrary$6$3$5$5$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n60#3:5559\n70#3:5562\n22#4:5560\n22#4:5563\n113#5:5564\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$PlanLibrary$6$3$5$5$1\n*L\n2700#1:5558\n2701#1:5561\n2700#1:5559\n2701#1:5562\n2700#1:5560\n2701#1:5563\n2704#1:5564\n*E\n"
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
.field final synthetic $bar:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $percent:I

.field final synthetic $violet:Z


# direct methods
.method constructor <init>(Landroidx/compose/animation/core/Animatable;ZI)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;ZI)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$PlanLibrary$6$3$5$5$1;->$bar:Landroidx/compose/animation/core/Animatable;

    iput-boolean p2, p0, Lexplorer/YearKt$PlanLibrary$6$3$5$5$1;->$violet:Z

    iput p3, p0, Lexplorer/YearKt$PlanLibrary$6$3$5$5$1;->$percent:I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2699
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$PlanLibrary$6$3$5$5$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 21
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "$this$Canvas"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2700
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
    const/16 v8, 0x20

    shr-long v8, v5, v8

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

    .line 2700
    .end local v2    # "arg0$iv":J
    .end local v4    # "$i$f$getWidth-impl":I
    move v2, v8

    .line 2701
    .local v2, "w":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0$iv":J
    const/4 v5, 0x0

    .line 5561
    .local v5, "$i$f$getHeight-impl":I
    move-wide v6, v3

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5562
    .local v8, "$i$f$unpackFloat2":I
    const-wide v9, 0xffffffffL

    and-long/2addr v9, v6

    long-to-int v9, v9

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5563
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5562
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 2701
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    move v3, v9

    .line 2702
    .local v3, "h":F
    const v4, 0x3db43958    # 0.088f

    mul-float/2addr v4, v2

    const v5, 0x3df3b646    # 0.119f

    mul-float/2addr v5, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 2703
    .local v4, "radius":F
    const v5, 0x3e051eb8    # 0.13f

    mul-float/2addr v5, v2

    .line 2704
    .local v5, "x":F
    const v6, 0x3e839581    # 0.257f

    mul-float/2addr v6, v3

    const/16 v7, 0x2c

    .local v7, "$this$dp$iv":I
    const/4 v8, 0x0

    .line 5564
    .local v8, "$i$f$getDp":I
    int-to-float v9, v7

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v7

    .line 2704
    .end local v7    # "$this$dp$iv":I
    .end local v8    # "$i$f$getDp":I
    invoke-interface {v1, v7}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v7

    add-float/2addr v7, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 2705
    .local v6, "y":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v7

    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v7

    invoke-static {v7}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v7

    .line 2706
    .local v7, "canvas":Landroid/graphics/Canvas;
    new-instance v8, Landroid/graphics/Paint;

    const/4 v9, 0x3

    invoke-direct {v8, v9}, Landroid/graphics/Paint;-><init>(I)V

    move-object v15, v8

    .line 2707
    .local v15, "paint":Landroid/graphics/Paint;
    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v15, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2708
    const v8, 0x3e19999a    # 0.15f

    mul-float/2addr v8, v4

    invoke-virtual {v15, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2709
    invoke-virtual {v15}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v8

    const/4 v9, 0x2

    int-to-float v14, v9

    div-float/2addr v8, v14

    sub-float v16, v4, v8

    .line 2710
    .local v16, "r":F
    new-instance v9, Landroid/graphics/RectF;

    sub-float v8, v5, v16

    sub-float v10, v6, v16

    add-float v11, v5, v16

    add-float v12, v6, v16

    invoke-direct {v9, v8, v10, v11, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2711
    .local v9, "oval":Landroid/graphics/RectF;
    const/4 v8, 0x0

    move v13, v8

    .local v13, "segment":I
    :goto_0
    const/4 v8, 0x6

    const/high16 v12, 0x3f800000    # 1.0f

    if-ge v13, v8, :cond_1

    .line 2712
    const/high16 v8, 0x42700000    # 60.0f

    int-to-float v10, v13

    mul-float/2addr v10, v8

    const/high16 v8, -0x3d490000    # -91.5f

    sub-float v17, v8, v10

    .line 2713
    .local v17, "angle":F
    const/16 v8, -0x437

    invoke-virtual {v15, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 2714
    const/16 v8, 0x7d

    invoke-virtual {v15, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2715
    const/high16 v11, -0x3d9c0000    # -57.0f

    const/16 v18, 0x0

    move-object v8, v7

    move/from16 v10, v17

    move/from16 v12, v18

    move/from16 v18, v14

    move v14, v13

    .end local v13    # "segment":I
    .local v14, "segment":I
    move-object v13, v15

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 2716
    iget-object v8, v0, Lexplorer/YearKt$PlanLibrary$6$3$5$5$1;->$bar:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v8}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    const/high16 v10, 0x40c00000    # 6.0f

    mul-float/2addr v8, v10

    int-to-float v10, v14

    sub-float/2addr v8, v10

    const/4 v10, 0x0

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v8, v10, v11}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v8

    .line 2717
    .local v8, "part":F
    cmpl-float v10, v8, v10

    if-lez v10, :cond_0

    .line 2718
    const/16 v10, -0xad6

    invoke-virtual {v15, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 2719
    const/high16 v10, -0x3d9c0000    # -57.0f

    mul-float v13, v8, v10

    const/16 v19, 0x0

    move-object v10, v7

    move-object v11, v9

    move/from16 v12, v17

    move/from16 v20, v14

    .end local v14    # "segment":I
    .local v20, "segment":I
    move/from16 v14, v19

    move-object/from16 v19, v15

    .end local v15    # "paint":Landroid/graphics/Paint;
    .local v19, "paint":Landroid/graphics/Paint;
    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_1

    .line 2717
    .end local v19    # "paint":Landroid/graphics/Paint;
    .end local v20    # "segment":I
    .restart local v14    # "segment":I
    .restart local v15    # "paint":Landroid/graphics/Paint;
    :cond_0
    move/from16 v20, v14

    move-object/from16 v19, v15

    .line 2711
    .end local v8    # "part":F
    .end local v14    # "segment":I
    .end local v15    # "paint":Landroid/graphics/Paint;
    .end local v17    # "angle":F
    .restart local v19    # "paint":Landroid/graphics/Paint;
    .restart local v20    # "segment":I
    :goto_1
    add-int/lit8 v13, v20, 0x1

    move/from16 v14, v18

    move-object/from16 v15, v19

    .end local v20    # "segment":I
    .restart local v13    # "segment":I
    goto :goto_0

    .end local v19    # "paint":Landroid/graphics/Paint;
    .restart local v15    # "paint":Landroid/graphics/Paint;
    :cond_1
    move v11, v12

    move/from16 v20, v13

    move/from16 v18, v14

    move-object/from16 v19, v15

    .line 2722
    .end local v13    # "segment":I
    .end local v15    # "paint":Landroid/graphics/Paint;
    .restart local v19    # "paint":Landroid/graphics/Paint;
    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    move-object/from16 v10, v19

    .end local v19    # "paint":Landroid/graphics/Paint;
    .local v10, "paint":Landroid/graphics/Paint;
    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2723
    iget-boolean v8, v0, Lexplorer/YearKt$PlanLibrary$6$3$5$5$1;->$violet:Z

    if-eqz v8, :cond_2

    const/4 v8, -0x1

    goto :goto_2

    :cond_2
    const v8, -0xdbeed5

    :goto_2
    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 2724
    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2725
    sget-object v8, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2726
    const v8, 0x3f147ae1    # 0.58f

    mul-float/2addr v8, v4

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2727
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget v12, v0, Lexplorer/YearKt$PlanLibrary$6$3$5$5$1;->$percent:I

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v12, 0x25

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2728
    .local v8, "label":Ljava/lang/String;
    invoke-virtual {v10}, Landroid/graphics/Paint;->getTextSize()F

    move-result v12

    const v13, 0x3fb9999a    # 1.45f

    mul-float/2addr v13, v4

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v14

    div-float/2addr v13, v14

    invoke-static {v11, v13}, Ljava/lang/Math;->min(FF)F

    move-result v11

    mul-float/2addr v12, v11

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2729
    invoke-virtual {v10}, Landroid/graphics/Paint;->ascent()F

    move-result v11

    invoke-virtual {v10}, Landroid/graphics/Paint;->descent()F

    move-result v12

    add-float/2addr v11, v12

    div-float v11, v11, v18

    sub-float v11, v6, v11

    invoke-virtual {v7, v8, v5, v11, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2730
    return-void
.end method
