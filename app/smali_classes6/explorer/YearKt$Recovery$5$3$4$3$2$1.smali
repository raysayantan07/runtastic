.class final Lexplorer/YearKt$Recovery$5$3$4$3$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$Recovery$5$3$4;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$Recovery$5$3$4$3$2$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 6 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n*L\n1#1,5557:1\n61#2:5558\n57#2:5561\n57#2:5569\n70#3:5559\n60#3:5562\n53#3,3:5566\n60#3:5570\n53#3,3:5572\n53#3,3:5577\n22#4:5560\n22#4:5563\n22#4:5571\n113#5:5564\n113#5:5575\n113#5:5580\n30#6:5565\n30#6:5576\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$Recovery$5$3$4$3$2$1\n*L\n3428#1:5558\n3429#1:5561\n3430#1:5569\n3428#1:5559\n3429#1:5562\n3430#1:5566,3\n3430#1:5570\n3430#1:5572,3\n3431#1:5577,3\n3428#1:5560\n3429#1:5563\n3430#1:5571\n3429#1:5564\n3430#1:5575\n3431#1:5580\n3430#1:5565\n3431#1:5576\n*E\n"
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
.field final synthetic $grow:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pair:Lkotlin/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Pair<",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $peak:D

.field final synthetic $tint:J


# direct methods
.method constructor <init>(Lkotlin/Pair;DLandroidx/compose/animation/core/Animatable;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/Pair<",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            ">;D",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;J)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$Recovery$5$3$4$3$2$1;->$pair:Lkotlin/Pair;

    iput-wide p2, p0, Lexplorer/YearKt$Recovery$5$3$4$3$2$1;->$peak:D

    iput-object p4, p0, Lexplorer/YearKt$Recovery$5$3$4$3$2$1;->$grow:Landroidx/compose/animation/core/Animatable;

    iput-wide p5, p0, Lexplorer/YearKt$Recovery$5$3$4$3$2$1;->$tint:J

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 3425
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$Recovery$5$3$4$3$2$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 27
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    const-string v1, "$this$Canvas"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3426
    const/4 v1, 0x0

    move v14, v1

    .local v14, "k":I
    :goto_0
    const/4 v1, 0x2

    if-ge v14, v1, :cond_4

    .line 3427
    iget-object v1, v0, Lexplorer/YearKt$Recovery$5$3$4$3$2$1;->$pair:Lkotlin/Pair;

    if-nez v14, :cond_0

    invoke-virtual {v1}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v1

    :goto_1
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    move-wide/from16 v16, v1

    .line 3428
    .local v16, "value":D
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v3, 0x0

    .line 5558
    .local v3, "$i$f$getHeight-impl":I
    move-wide v4, v1

    .local v4, "value$iv$iv":J
    const/4 v6, 0x0

    .line 5559
    .local v6, "$i$f$unpackFloat2":I
    const-wide v18, 0xffffffffL

    and-long v7, v4, v18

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
    .end local v6    # "$i$f$unpackFloat2":I
    nop

    .line 3428
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getHeight-impl":I
    if-nez v14, :cond_1

    const v1, 0x3e4ccccd    # 0.2f

    goto :goto_2

    :cond_1
    const v1, 0x3f4ccccd    # 0.8f

    :goto_2
    mul-float v20, v7, v1

    .line 3429
    .local v20, "y":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .restart local v1    # "arg0$iv":J
    const/4 v3, 0x0

    .line 5561
    .local v3, "$i$f$getWidth-impl":I
    move-wide v4, v1

    .restart local v4    # "value$iv$iv":J
    const/4 v6, 0x0

    .line 5562
    .local v6, "$i$f$unpackFloat1":I
    const/16 v21, 0x20

    shr-long v7, v4, v21

    long-to-int v7, v7

    .restart local v7    # "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5563
    .restart local v8    # "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5562
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat1":I
    nop

    .line 3429
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getWidth-impl":I
    const/4 v1, 0x5

    .local v1, "$this$dp$iv":I
    const/4 v2, 0x0

    .line 5564
    .local v2, "$i$f$getDp":I
    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 3429
    .end local v1    # "$this$dp$iv":I
    .end local v2    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v1

    sub-float/2addr v7, v1

    iget-wide v1, v0, Lexplorer/YearKt$Recovery$5$3$4$3$2$1;->$peak:D

    div-double v1, v16, v1

    double-to-float v1, v1

    mul-float/2addr v7, v1

    iget-object v1, v0, Lexplorer/YearKt$Recovery$5$3$4$3$2$1;->$grow:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    invoke-static {v1, v13, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    mul-float v22, v7, v1

    .line 3430
    .local v22, "x":F
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v2

    const/16 v8, 0xe

    const/4 v9, 0x0

    const v4, 0x3d8f5c29    # 0.07f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v2

    const/4 v1, 0x0

    .local v1, "x$iv":F
    const/4 v4, 0x0

    .line 5565
    .local v4, "$i$f$Offset":I
    const/4 v5, 0x0

    .line 5566
    .local v5, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    .line 5567
    .local v6, "v1$iv$iv":J
    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5568
    .local v8, "v2$iv$iv":J
    shl-long v10, v6, v21

    and-long v23, v8, v18

    or-long v5, v10, v23

    .line 5565
    .end local v5    # "$i$f$packFloats":I
    .end local v6    # "v1$iv$iv":J
    .end local v8    # "v2$iv$iv":J
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v4

    .line 3430
    .end local v1    # "x$iv":F
    .end local v4    # "$i$f$Offset":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .local v6, "arg0$iv":J
    const/4 v1, 0x0

    .line 5569
    .local v1, "$i$f$getWidth-impl":I
    move-wide v8, v6

    .local v8, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5570
    .local v10, "$i$f$unpackFloat1":I
    shr-long v11, v8, v21

    long-to-int v11, v11

    .local v11, "bits$iv$iv$iv":I
    const/4 v12, 0x0

    .line 5571
    .local v12, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5570
    .end local v11    # "bits$iv$iv$iv":I
    .end local v12    # "$i$f$floatFromBits":I
    nop

    .line 5569
    .end local v8    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat1":I
    nop

    .line 3430
    .end local v1    # "$i$f$getWidth-impl":I
    .end local v6    # "arg0$iv":J
    move v1, v11

    .local v1, "x$iv":F
    const/4 v6, 0x0

    .line 5565
    .local v6, "$i$f$Offset":I
    const/4 v7, 0x0

    .line 5572
    .local v7, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5573
    .local v8, "v1$iv$iv":J
    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    .line 5574
    .local v10, "v2$iv$iv":J
    shl-long v23, v8, v21

    and-long v25, v10, v18

    or-long v7, v23, v25

    .line 5565
    .end local v7    # "$i$f$packFloats":I
    .end local v8    # "v1$iv$iv":J
    .end local v10    # "v2$iv$iv":J
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v6

    .line 3430
    .end local v1    # "x$iv":F
    .end local v6    # "$i$f$Offset":I
    const/4 v1, 0x4

    .local v1, "$this$dp$iv":I
    const/4 v8, 0x0

    .line 5575
    .local v8, "$i$f$getDp":I
    int-to-float v9, v1

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 3430
    .end local v1    # "$this$dp$iv":I
    .end local v8    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v8

    sget-object v1, Landroidx/compose/ui/graphics/StrokeCap;->Companion:Landroidx/compose/ui/graphics/StrokeCap$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/StrokeCap$Companion;->getRound-KaPHkGw()I

    move-result v9

    const/16 v23, 0x1e0

    const/16 v24, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v25, 0x0

    move-object/from16 v1, p1

    move/from16 v26, v13

    move/from16 v13, v25

    move/from16 v25, v14

    .end local v14    # "k":I
    .local v25, "k":I
    move/from16 v14, v23

    move-object/from16 v15, v24

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 3431
    cmpl-float v1, v22, v26

    if-lez v1, :cond_3

    if-nez v25, :cond_2

    invoke-static {}, Lexplorer/YearKt;->access$getGray$p()J

    move-result-wide v1

    goto :goto_3

    :cond_2
    iget-wide v1, v0, Lexplorer/YearKt$Recovery$5$3$4$3$2$1;->$tint:J

    :goto_3
    move-wide v2, v1

    const/4 v1, 0x0

    .local v1, "x$iv":F
    const/4 v4, 0x0

    .line 5576
    .restart local v4    # "$i$f$Offset":I
    const/4 v5, 0x0

    .line 5577
    .restart local v5    # "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    .line 5578
    .local v6, "v1$iv$iv":J
    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5579
    .local v8, "v2$iv$iv":J
    shl-long v10, v6, v21

    and-long v12, v8, v18

    or-long v5, v10, v12

    .line 5576
    .end local v5    # "$i$f$packFloats":I
    .end local v6    # "v1$iv$iv":J
    .end local v8    # "v2$iv$iv":J
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v4

    .line 3431
    .end local v1    # "x$iv":F
    .end local v4    # "$i$f$Offset":I
    const/4 v1, 0x0

    .line 5576
    .local v1, "$i$f$Offset":I
    const/4 v6, 0x0

    .line 5577
    .local v6, "$i$f$packFloats":I
    invoke-static/range {v22 .. v22}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 5578
    .local v7, "v1$iv$iv":J
    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    .line 5579
    .local v9, "v2$iv$iv":J
    shl-long v11, v7, v21

    and-long v13, v9, v18

    or-long v6, v11, v13

    .line 5576
    .end local v6    # "$i$f$packFloats":I
    .end local v7    # "v1$iv$iv":J
    .end local v9    # "v2$iv$iv":J
    invoke-static {v6, v7}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v6

    .line 3431
    .end local v1    # "$i$f$Offset":I
    const/4 v1, 0x4

    .local v1, "$this$dp$iv":I
    const/4 v8, 0x0

    .line 5580
    .local v8, "$i$f$getDp":I
    int-to-float v9, v1

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 3431
    .end local v1    # "$this$dp$iv":I
    .end local v8    # "$i$f$getDp":I
    move-object/from16 v15, p1

    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v8

    sget-object v1, Landroidx/compose/ui/graphics/StrokeCap;->Companion:Landroidx/compose/ui/graphics/StrokeCap$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/StrokeCap$Companion;->getRound-KaPHkGw()I

    move-result v9

    const/16 v14, 0x1e0

    const/16 v18, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v1, p1

    move-object/from16 v15, v18

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 3426
    .end local v16    # "value":D
    .end local v20    # "y":F
    .end local v22    # "x":F
    :cond_3
    add-int/lit8 v14, v25, 0x1

    move-object/from16 v15, p1

    .end local v25    # "k":I
    .restart local v14    # "k":I
    goto/16 :goto_0

    .line 3433
    .end local v14    # "k":I
    :cond_4
    return-void
.end method
