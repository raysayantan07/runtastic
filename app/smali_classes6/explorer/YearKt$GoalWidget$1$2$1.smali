.class final Lexplorer/YearKt$GoalWidget$1$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->GoalWidget-TDGSqEk(Lexplorer/RunAim;Ljava/util/List;FLandroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalWidget$1$2$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n57#2:5563\n61#2:5566\n60#3:5559\n70#3:5562\n60#3:5564\n70#3:5567\n53#3,3:5569\n53#3,3:5573\n53#3,3:5577\n22#4:5560\n22#4:5565\n30#5:5568\n30#5:5572\n30#5:5576\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalWidget$1$2$1\n*L\n1323#1:5558\n1323#1:5561\n1326#1:5563\n1326#1:5566\n1323#1:5559\n1323#1:5562\n1326#1:5564\n1326#1:5567\n1326#1:5569,3\n1331#1:5573,3\n1332#1:5577,3\n1323#1:5560\n1326#1:5565\n1326#1:5568\n1331#1:5572\n1332#1:5576\n*E\n"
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
.field final synthetic $fill$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $g:Lexplorer/RunAim;


# direct methods
.method constructor <init>(Lexplorer/RunAim;Landroidx/compose/runtime/State;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/RunAim;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$GoalWidget$1$2$1;->$g:Lexplorer/RunAim;

    iput-object p2, p0, Lexplorer/YearKt$GoalWidget$1$2$1;->$fill$delegate:Landroidx/compose/runtime/State;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1322
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$GoalWidget$1$2$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 33
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    const-string v1, "$this$Canvas"

    move-object/from16 v15, p1

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1323
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v3, 0x0

    .line 5558
    .local v3, "$i$f$getWidth-impl":I
    move-wide v4, v1

    .local v4, "value$iv$iv":J
    const/4 v6, 0x0

    .line 5559
    .local v6, "$i$f$unpackFloat1":I
    const/16 v17, 0x20

    shr-long v7, v4, v17

    long-to-int v7, v7

    .local v7, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5560
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5559
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat1":I
    nop

    .line 1323
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getWidth-impl":I
    const/high16 v1, 0x40e00000    # 7.0f

    div-float/2addr v7, v1

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .restart local v1    # "arg0$iv":J
    const/4 v3, 0x0

    .line 5561
    .local v3, "$i$f$getHeight-impl":I
    move-wide v4, v1

    .restart local v4    # "value$iv$iv":J
    const/4 v6, 0x0

    .line 5562
    .local v6, "$i$f$unpackFloat2":I
    const-wide v18, 0xffffffffL

    and-long v8, v4, v18

    long-to-int v8, v8

    .local v8, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5560
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5562
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat2":I
    nop

    .line 1323
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getHeight-impl":I
    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr v8, v1

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 1324
    .local v1, "step":F
    const v2, 0x3ef43958    # 0.477f

    mul-float v20, v1, v2

    .line 1325
    .local v20, "r":F
    const/4 v2, 0x0

    move v14, v2

    .local v14, "i":I
    :goto_0
    const/16 v2, 0x1c

    if-ge v14, v2, :cond_2

    .line 1326
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0$iv":J
    const/4 v5, 0x0

    .line 5563
    .local v5, "$i$f$getWidth-impl":I
    move-wide v6, v3

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5564
    .local v8, "$i$f$unpackFloat1":I
    shr-long v9, v6, v17

    long-to-int v9, v9

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5565
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5564
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5563
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat1":I
    nop

    .line 1326
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getWidth-impl":I
    const/4 v3, 0x7

    int-to-float v3, v3

    mul-float/2addr v3, v1

    sub-float/2addr v9, v3

    const/4 v3, 0x2

    int-to-float v3, v3

    div-float/2addr v9, v3

    rem-int/lit8 v3, v14, 0x7

    int-to-float v3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    mul-float/2addr v3, v1

    add-float/2addr v9, v3

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .local v5, "arg0$iv":J
    const/4 v3, 0x0

    .line 5566
    .local v3, "$i$f$getHeight-impl":I
    move-wide v7, v5

    .local v7, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5567
    .local v10, "$i$f$unpackFloat2":I
    and-long v11, v7, v18

    long-to-int v11, v11

    .local v11, "bits$iv$iv$iv":I
    const/4 v12, 0x0

    .line 5565
    .local v12, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5567
    .end local v11    # "bits$iv$iv$iv":I
    .end local v12    # "$i$f$floatFromBits":I
    nop

    .line 5566
    .end local v7    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat2":I
    nop

    .line 1326
    .end local v3    # "$i$f$getHeight-impl":I
    .end local v5    # "arg0$iv":J
    div-int/lit8 v3, v14, 0x7

    int-to-float v3, v3

    add-float/2addr v3, v4

    mul-float/2addr v3, v1

    sub-float/2addr v11, v3

    .local v11, "y$iv":F
    move v3, v9

    .local v3, "x$iv":F
    const/4 v4, 0x0

    .line 5568
    .local v4, "$i$f$Offset":I
    const/4 v5, 0x0

    .line 5569
    .local v5, "$i$f$packFloats":I
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    .line 5570
    .local v6, "v1$iv$iv":J
    invoke-static {v11}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5571
    .local v8, "v2$iv$iv":J
    shl-long v12, v6, v17

    and-long v21, v8, v18

    or-long v5, v12, v21

    .line 5568
    .end local v5    # "$i$f$packFloats":I
    .end local v6    # "v1$iv$iv":J
    .end local v8    # "v2$iv$iv":J
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v3

    .line 1326
    .end local v3    # "x$iv":F
    .end local v4    # "$i$f$Offset":I
    .end local v11    # "y$iv":F
    move-wide v12, v3

    .line 1327
    .local v12, "c":J
    iget-object v3, v0, Lexplorer/YearKt$GoalWidget$1$2$1;->$fill$delegate:Landroidx/compose/runtime/State;

    invoke-static {v3}, Lexplorer/YearKt;->access$GoalWidget_TDGSqEk$lambda$219(Landroidx/compose/runtime/State;)F

    move-result v3

    int-to-float v2, v2

    mul-float/2addr v3, v2

    invoke-static {v3}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v2

    if-ge v14, v2, :cond_0

    iget-object v2, v0, Lexplorer/YearKt$GoalWidget$1$2$1;->$g:Lexplorer/RunAim;

    invoke-virtual {v2}, Lexplorer/RunAim;->getTint-0d7_KjU()J

    move-result-wide v3

    const/16 v16, 0x78

    const/16 v21, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v2, p1

    move/from16 v5, v20

    move-wide v6, v12

    move/from16 v22, v14

    move-wide v14, v12

    .end local v12    # "c":J
    .local v14, "c":J
    .local v22, "i":I
    move/from16 v12, v16

    move-object/from16 v13, v21

    invoke-static/range {v2 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto/16 :goto_2

    .line 1328
    .end local v22    # "i":I
    .restart local v12    # "c":J
    .local v14, "i":I
    :cond_0
    move/from16 v22, v14

    move-wide v14, v12

    .end local v12    # "c":J
    .local v14, "c":J
    .restart local v22    # "i":I
    const/4 v2, -0x3

    move v13, v2

    .local v13, "j":I
    :goto_1
    const/4 v2, 0x4

    if-ge v13, v2, :cond_1

    .line 1329
    int-to-float v2, v13

    const v3, 0x3e947ae1    # 0.29f

    mul-float/2addr v2, v3

    mul-float v21, v2, v20

    .line 1330
    .local v21, "h":F
    mul-float v2, v20, v20

    mul-float v3, v21, v21

    sub-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    double-to-float v12, v2

    .line 1331
    .local v12, "w":F
    const v2, 0x3f34fdf4    # 0.707f

    mul-float v3, v21, v2

    .restart local v3    # "x$iv":F
    mul-float v4, v21, v2

    .local v4, "y$iv":F
    const/4 v5, 0x0

    .line 5572
    .local v5, "$i$f$Offset":I
    const/4 v6, 0x0

    .line 5573
    .local v6, "$i$f$packFloats":I
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 5574
    .local v7, "v1$iv$iv":J
    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    .line 5575
    .local v9, "v2$iv$iv":J
    shl-long v23, v7, v17

    and-long v25, v9, v18

    or-long v6, v23, v25

    .line 5572
    .end local v6    # "$i$f$packFloats":I
    .end local v7    # "v1$iv$iv":J
    .end local v9    # "v2$iv$iv":J
    invoke-static {v6, v7}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v3

    .line 1331
    .end local v3    # "x$iv":F
    .end local v4    # "y$iv":F
    .end local v5    # "$i$f$Offset":I
    invoke-static {v14, v15, v3, v4}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v10

    .line 1332
    .local v10, "centerLine":J
    mul-float v3, v12, v2

    .restart local v3    # "x$iv":F
    neg-float v4, v12

    mul-float/2addr v4, v2

    .restart local v4    # "y$iv":F
    const/4 v2, 0x0

    .line 5576
    .local v2, "$i$f$Offset":I
    const/4 v5, 0x0

    .line 5577
    .local v5, "$i$f$packFloats":I
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    .line 5578
    .local v6, "v1$iv$iv":J
    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5579
    .restart local v8    # "v2$iv$iv":J
    shl-long v23, v6, v17

    and-long v25, v8, v18

    or-long v5, v23, v25

    .line 5576
    .end local v5    # "$i$f$packFloats":I
    .end local v6    # "v1$iv$iv":J
    .end local v8    # "v2$iv$iv":J
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v2

    .line 1332
    .end local v2    # "$i$f$Offset":I
    .end local v3    # "x$iv":F
    .end local v4    # "y$iv":F
    move-wide v7, v2

    .line 1333
    .local v7, "axis":J
    const-wide v2, 0xffdedee2L

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v3

    invoke-static {v10, v11, v7, v8}, Landroidx/compose/ui/geometry/Offset;->minus-MK-Hz9U(JJ)J

    move-result-wide v5

    invoke-static {v10, v11, v7, v8}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v23

    const v2, 0x3e0f5c29    # 0.14f

    mul-float v9, v20, v2

    const/16 v16, 0x1f0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    move-object/from16 v2, p1

    move-wide/from16 v31, v7

    .end local v7    # "axis":J
    .local v31, "axis":J
    move-wide/from16 v7, v23

    move-wide/from16 v23, v10

    .end local v10    # "centerLine":J
    .local v23, "centerLine":J
    move/from16 v10, v26

    move-object/from16 v11, v27

    move/from16 v26, v12

    .end local v12    # "w":F
    .local v26, "w":F
    move/from16 v12, v28

    move/from16 v27, v13

    .end local v13    # "j":I
    .local v27, "j":I
    move-object/from16 v13, v29

    move-wide/from16 v28, v14

    .end local v14    # "c":J
    .local v28, "c":J
    move/from16 v14, v30

    move/from16 v15, v16

    move-object/from16 v16, v25

    invoke-static/range {v2 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 1328
    .end local v21    # "h":F
    .end local v23    # "centerLine":J
    .end local v26    # "w":F
    .end local v31    # "axis":J
    add-int/lit8 v13, v27, 0x1

    move-wide/from16 v14, v28

    .end local v27    # "j":I
    .restart local v13    # "j":I
    goto/16 :goto_1

    .end local v28    # "c":J
    .restart local v14    # "c":J
    :cond_1
    move/from16 v27, v13

    move-wide/from16 v28, v14

    .line 1325
    .end local v13    # "j":I
    .end local v14    # "c":J
    :goto_2
    add-int/lit8 v14, v22, 0x1

    move-object/from16 v15, p1

    .end local v22    # "i":I
    .local v14, "i":I
    goto/16 :goto_0

    .line 1336
    .end local v14    # "i":I
    :cond_2
    return-void
.end method
