.class final Lexplorer/YearKt$RacePoster$1$1$2$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RacePoster$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RacePoster$1$1$2$2$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 6 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 7 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 8 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n57#2:5563\n61#2:5566\n61#2:5572\n57#2:5582\n60#3:5559\n70#3:5562\n60#3:5564\n70#3:5567\n53#3,3:5569\n70#3:5573\n53#3,3:5575\n53#3,3:5579\n60#3:5583\n53#3,3:5585\n60#3:5591\n70#3:5594\n22#4:5560\n22#4:5565\n22#4:5574\n22#4:5584\n22#4:5592\n30#5:5568\n30#5:5578\n1878#6,2:5588\n1880#6:5595\n65#7:5590\n69#7:5593\n113#8:5596\n113#8:5597\n113#8:5598\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$RacePoster$1$1$2$2$1\n*L\n4671#1:5558\n4671#1:5561\n4673#1:5563\n4673#1:5566\n4674#1:5572\n4675#1:5582\n4671#1:5559\n4671#1:5562\n4673#1:5564\n4673#1:5567\n4674#1:5569,3\n4674#1:5573\n4674#1:5575,3\n4675#1:5579,3\n4675#1:5583\n4675#1:5585,3\n4680#1:5591\n4680#1:5594\n4671#1:5560\n4673#1:5565\n4674#1:5574\n4675#1:5584\n4680#1:5592\n4674#1:5568\n4675#1:5578\n4678#1:5588,2\n4678#1:5595\n4680#1:5590\n4680#1:5593\n4682#1:5596\n4683#1:5597\n4684#1:5598\n*E\n"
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
.field final synthetic $accent:J

.field final synthetic $points:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/compose/ui/geometry/Offset;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/compose/ui/geometry/Offset;",
            ">;J)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RacePoster$1$1$2$2$1;->$points:Ljava/util/List;

    iput-wide p2, p0, Lexplorer/YearKt$RacePoster$1$1$2$2$1;->$accent:J

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4670
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$RacePoster$1$1$2$2$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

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

    .line 4671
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
    const/16 v16, 0x20

    shr-long v7, v4, v16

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

    .line 4671
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getWidth-impl":I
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
    const-wide v17, 0xffffffffL

    and-long v8, v4, v17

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

    .line 4671
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getHeight-impl":I
    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v2, 0x3f4a3d71    # 0.79f

    mul-float v14, v1, v2

    .line 4672
    .local v14, "span":F
    const/4 v1, 0x1

    move v13, v1

    .local v13, "i":I
    :goto_0
    const/16 v1, 0xa

    if-ge v13, v1, :cond_0

    .line 4673
    int-to-float v2, v13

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
    shr-long v9, v6, v16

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

    .line 4673
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getWidth-impl":I
    mul-float/2addr v2, v9

    int-to-float v1, v1

    div-float v19, v2, v1

    .local v19, "x":F
    int-to-float v2, v13

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .restart local v3    # "arg0$iv":J
    const/4 v5, 0x0

    .line 5566
    .local v5, "$i$f$getHeight-impl":I
    move-wide v6, v3

    .restart local v6    # "value$iv$iv":J
    const/4 v8, 0x0

    .line 5567
    .local v8, "$i$f$unpackFloat2":I
    and-long v9, v6, v17

    long-to-int v9, v9

    .restart local v9    # "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5565
    .restart local v10    # "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5567
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5566
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 4673
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    mul-float/2addr v2, v9

    div-float v20, v2, v1

    .line 4674
    .local v20, "y":F
    const v21, 0xfffffff

    invoke-static/range {v21 .. v21}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v2

    const/4 v1, 0x0

    .local v1, "y$iv":F
    const/4 v4, 0x0

    .line 5568
    .local v4, "$i$f$Offset":I
    const/4 v5, 0x0

    .line 5569
    .local v5, "$i$f$packFloats":I
    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    .line 5570
    .local v6, "v1$iv$iv":J
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5571
    .local v8, "v2$iv$iv":J
    shl-long v10, v6, v16

    and-long v22, v8, v17

    or-long v5, v10, v22

    .line 5568
    .end local v5    # "$i$f$packFloats":I
    .end local v6    # "v1$iv$iv":J
    .end local v8    # "v2$iv$iv":J
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v4

    .line 4674
    .end local v1    # "y$iv":F
    .end local v4    # "$i$f$Offset":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .local v6, "arg0$iv":J
    const/4 v1, 0x0

    .line 5572
    .local v1, "$i$f$getHeight-impl":I
    move-wide v8, v6

    .local v8, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5573
    .local v10, "$i$f$unpackFloat2":I
    and-long v11, v8, v17

    long-to-int v11, v11

    .local v11, "bits$iv$iv$iv":I
    const/4 v12, 0x0

    .line 5574
    .local v12, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5573
    .end local v11    # "bits$iv$iv$iv":I
    .end local v12    # "$i$f$floatFromBits":I
    nop

    .line 5572
    .end local v8    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat2":I
    nop

    .line 4674
    .end local v1    # "$i$f$getHeight-impl":I
    .end local v6    # "arg0$iv":J
    move v1, v11

    .local v1, "y$iv":F
    const/4 v6, 0x0

    .line 5568
    .local v6, "$i$f$Offset":I
    const/4 v7, 0x0

    .line 5575
    .local v7, "$i$f$packFloats":I
    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5576
    .local v8, "v1$iv$iv":J
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    .line 5577
    .local v10, "v2$iv$iv":J
    shl-long v22, v8, v16

    and-long v24, v10, v17

    or-long v7, v22, v24

    .line 5568
    .end local v7    # "$i$f$packFloats":I
    .end local v8    # "v1$iv$iv":J
    .end local v10    # "v2$iv$iv":J
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v6

    .line 4674
    .end local v1    # "y$iv":F
    .end local v6    # "$i$f$Offset":I
    const/16 v22, 0x1f8

    const/16 v23, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v24, 0x0

    move-object/from16 v1, p1

    move/from16 v25, v13

    .end local v13    # "i":I
    .local v25, "i":I
    move/from16 v13, v24

    move/from16 v26, v14

    .end local v14    # "span":F
    .local v26, "span":F
    move/from16 v14, v22

    move-object/from16 v15, v23

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 4675
    invoke-static/range {v21 .. v21}, Landroidx/compose/ui/graphics/ColorKt;->Color(I)J

    move-result-wide v2

    const/4 v1, 0x0

    .local v1, "x$iv":F
    const/4 v4, 0x0

    .line 5578
    .restart local v4    # "$i$f$Offset":I
    const/4 v5, 0x0

    .line 5579
    .restart local v5    # "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    .line 5580
    .local v6, "v1$iv$iv":J
    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5581
    .local v8, "v2$iv$iv":J
    shl-long v10, v6, v16

    and-long v12, v8, v17

    or-long v5, v10, v12

    .line 5578
    .end local v5    # "$i$f$packFloats":I
    .end local v6    # "v1$iv$iv":J
    .end local v8    # "v2$iv$iv":J
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v4

    .line 4675
    .end local v1    # "x$iv":F
    .end local v4    # "$i$f$Offset":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .local v6, "arg0$iv":J
    const/4 v1, 0x0

    .line 5582
    .local v1, "$i$f$getWidth-impl":I
    move-wide v8, v6

    .local v8, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5583
    .local v10, "$i$f$unpackFloat1":I
    shr-long v11, v8, v16

    long-to-int v11, v11

    .restart local v11    # "bits$iv$iv$iv":I
    const/4 v12, 0x0

    .line 5584
    .restart local v12    # "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5583
    .end local v11    # "bits$iv$iv$iv":I
    .end local v12    # "$i$f$floatFromBits":I
    nop

    .line 5582
    .end local v8    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat1":I
    nop

    .line 4675
    .end local v1    # "$i$f$getWidth-impl":I
    .end local v6    # "arg0$iv":J
    move v1, v11

    .local v1, "x$iv":F
    const/4 v6, 0x0

    .line 5578
    .local v6, "$i$f$Offset":I
    const/4 v7, 0x0

    .line 5585
    .restart local v7    # "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5586
    .local v8, "v1$iv$iv":J
    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    .line 5587
    .local v10, "v2$iv$iv":J
    shl-long v12, v8, v16

    and-long v14, v10, v17

    or-long v7, v12, v14

    .line 5578
    .end local v7    # "$i$f$packFloats":I
    .end local v8    # "v1$iv$iv":J
    .end local v10    # "v2$iv$iv":J
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v6

    .line 4675
    .end local v1    # "x$iv":F
    .end local v6    # "$i$f$Offset":I
    const/16 v14, 0x1f8

    const/4 v15, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 4672
    .end local v19    # "x":F
    .end local v20    # "y":F
    add-int/lit8 v13, v25, 0x1

    move-object/from16 v15, p1

    move/from16 v14, v26

    .end local v25    # "i":I
    .restart local v13    # "i":I
    goto/16 :goto_0

    .end local v26    # "span":F
    .restart local v14    # "span":F
    :cond_0
    move/from16 v25, v13

    move/from16 v26, v14

    .line 4677
    .end local v13    # "i":I
    .end local v14    # "span":F
    .restart local v26    # "span":F
    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v13

    .line 4678
    .local v13, "path":Landroidx/compose/ui/graphics/Path;
    iget-object v1, v0, Lexplorer/YearKt$RacePoster$1$1$2$2$1;->$points:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 5588
    .local v2, "$i$f$forEachIndexed":I
    const/4 v3, 0x0

    .line 5589
    .local v3, "index$iv":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "item$iv":Ljava/lang/Object;
    add-int/lit8 v6, v3, 0x1

    .end local v3    # "index$iv":I
    .local v6, "index$iv":I
    if-gez v3, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object v7, v5

    check-cast v7, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v7}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v7

    .local v3, "i":I
    .local v7, "p":J
    const/4 v9, 0x0

    .line 4679
    .local v9, "$i$a$-forEachIndexed-YearKt$RacePoster$1$1$2$2$1$1":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getCenter-F1C5BW0()J

    move-result-wide v10

    move-object v12, v1

    move v15, v2

    move/from16 v14, v26

    .end local v1    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEachIndexed":I
    .end local v26    # "span":F
    .local v12, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .restart local v14    # "span":F
    .local v15, "$i$f$forEachIndexed":I
    invoke-static {v7, v8, v14}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v1

    invoke-static {v10, v11, v1, v2}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v1

    .line 4680
    .local v1, "q":J
    if-nez v3, :cond_2

    const/4 v10, 0x0

    .line 5590
    .local v10, "$i$f$getX-impl":I
    move-wide/from16 v19, v1

    .local v19, "value$iv$iv":J
    const/4 v11, 0x0

    .line 5591
    .local v11, "$i$f$unpackFloat1":I
    move/from16 v22, v3

    move-object/from16 v21, v4

    .end local v3    # "i":I
    .local v22, "i":I
    shr-long v3, v19, v16

    long-to-int v3, v3

    .local v3, "bits$iv$iv$iv":I
    const/4 v4, 0x0

    .line 5592
    .local v4, "$i$f$floatFromBits":I
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    .line 5591
    .end local v3    # "bits$iv$iv$iv":I
    .end local v4    # "$i$f$floatFromBits":I
    nop

    .line 5590
    .end local v11    # "$i$f$unpackFloat1":I
    .end local v19    # "value$iv$iv":J
    nop

    .line 4680
    .end local v10    # "$i$f$getX-impl":I
    const/4 v4, 0x0

    .line 5593
    .local v4, "$i$f$getY-impl":I
    move-wide v10, v1

    .local v10, "value$iv$iv":J
    const/16 v19, 0x0

    .line 5594
    .local v19, "$i$f$unpackFloat2":I
    move/from16 v23, v4

    move-object/from16 v20, v5

    .end local v4    # "$i$f$getY-impl":I
    .end local v5    # "item$iv":Ljava/lang/Object;
    .local v20, "item$iv":Ljava/lang/Object;
    .local v23, "$i$f$getY-impl":I
    and-long v4, v10, v17

    long-to-int v4, v4

    .local v4, "bits$iv$iv$iv":I
    const/4 v5, 0x0

    .line 5592
    .local v5, "$i$f$floatFromBits":I
    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 5594
    .end local v4    # "bits$iv$iv$iv":I
    .end local v5    # "$i$f$floatFromBits":I
    nop

    .line 5593
    .end local v10    # "value$iv$iv":J
    .end local v19    # "$i$f$unpackFloat2":I
    nop

    .line 4680
    .end local v23    # "$i$f$getY-impl":I
    invoke-interface {v13, v3, v4}, Landroidx/compose/ui/graphics/Path;->moveTo(FF)V

    move-wide/from16 v25, v1

    move v11, v6

    move-wide/from16 v23, v7

    goto :goto_2

    .end local v20    # "item$iv":Ljava/lang/Object;
    .end local v22    # "i":I
    .local v3, "i":I
    .local v5, "item$iv":Ljava/lang/Object;
    :cond_2
    move/from16 v22, v3

    move-object/from16 v21, v4

    move-object/from16 v20, v5

    .end local v3    # "i":I
    .end local v5    # "item$iv":Ljava/lang/Object;
    .restart local v20    # "item$iv":Ljava/lang/Object;
    .restart local v22    # "i":I
    const/4 v3, 0x0

    .line 5590
    .local v3, "$i$f$getX-impl":I
    move-wide v4, v1

    .local v4, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5591
    .local v10, "$i$f$unpackFloat1":I
    move v11, v6

    move-wide/from16 v23, v7

    .end local v6    # "index$iv":I
    .end local v7    # "p":J
    .local v11, "index$iv":I
    .local v23, "p":J
    shr-long v6, v4, v16

    long-to-int v6, v6

    .local v6, "bits$iv$iv$iv":I
    const/4 v7, 0x0

    .line 5592
    .local v7, "$i$f$floatFromBits":I
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 5591
    .end local v6    # "bits$iv$iv$iv":I
    .end local v7    # "$i$f$floatFromBits":I
    nop

    .line 5590
    .end local v4    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat1":I
    nop

    .line 4680
    .end local v3    # "$i$f$getX-impl":I
    const/4 v3, 0x0

    .line 5593
    .local v3, "$i$f$getY-impl":I
    nop

    .restart local v4    # "value$iv$iv":J
    const/4 v7, 0x0

    .line 5594
    .local v7, "$i$f$unpackFloat2":I
    move-wide/from16 v25, v1

    .end local v1    # "q":J
    .local v25, "q":J
    and-long v1, v4, v17

    long-to-int v1, v1

    .local v1, "bits$iv$iv$iv":I
    const/4 v2, 0x0

    .line 5592
    .local v2, "$i$f$floatFromBits":I
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 5594
    .end local v1    # "bits$iv$iv$iv":I
    .end local v2    # "$i$f$floatFromBits":I
    nop

    .line 5593
    .end local v4    # "value$iv$iv":J
    .end local v7    # "$i$f$unpackFloat2":I
    nop

    .line 4680
    .end local v3    # "$i$f$getY-impl":I
    invoke-interface {v13, v6, v1}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    .line 4681
    :goto_2
    nop

    .line 5589
    .end local v9    # "$i$a$-forEachIndexed-YearKt$RacePoster$1$1$2$2$1$1":I
    .end local v22    # "i":I
    .end local v23    # "p":J
    .end local v25    # "q":J
    move v3, v11

    move-object v1, v12

    move/from16 v26, v14

    move v2, v15

    move-object/from16 v4, v21

    .end local v20    # "item$iv":Ljava/lang/Object;
    goto/16 :goto_1

    .line 5595
    .end local v11    # "index$iv":I
    .end local v12    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v14    # "span":F
    .end local v15    # "$i$f$forEachIndexed":I
    .local v1, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .local v2, "$i$f$forEachIndexed":I
    .local v3, "index$iv":I
    .restart local v26    # "span":F
    :cond_3
    move-object v12, v1

    move v15, v2

    move/from16 v14, v26

    .line 4682
    .end local v1    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEachIndexed":I
    .end local v3    # "index$iv":I
    .end local v26    # "span":F
    .restart local v14    # "span":F
    iget-wide v3, v0, Lexplorer/YearKt$RacePoster$1$1$2$2$1;->$accent:J

    new-instance v1, Landroidx/compose/ui/graphics/drawscope/Stroke;

    const/4 v2, 0x3

    .local v2, "$this$dp$iv":I
    const/4 v5, 0x0

    .line 5596
    .local v5, "$i$f$getDp":I
    int-to-float v6, v2

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 4682
    .end local v2    # "$this$dp$iv":I
    .end local v5    # "$i$f$getDp":I
    move-object/from16 v15, p1

    invoke-interface {v15, v2}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v6

    const/16 v11, 0x1e

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v5, v1

    invoke-direct/range {v5 .. v12}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v6, v1

    check-cast v6, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v9, 0x34

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p1

    move-object v2, v13

    invoke-static/range {v1 .. v10}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-LG529CI$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 4683
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v2

    const/4 v1, 0x6

    .local v1, "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5597
    .local v4, "$i$f$getDp":I
    int-to-float v5, v1

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 4683
    .end local v1    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v4

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getCenter-F1C5BW0()J

    move-result-wide v5

    iget-object v1, v0, Lexplorer/YearKt$RacePoster$1$1$2$2$1;->$points:Ljava/util/List;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v7

    invoke-static {v7, v8, v14}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v5

    const/16 v11, 0x78

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 4684
    iget-wide v2, v0, Lexplorer/YearKt$RacePoster$1$1$2$2$1;->$accent:J

    const/4 v1, 0x4

    .restart local v1    # "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5598
    .restart local v4    # "$i$f$getDp":I
    int-to-float v5, v1

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 4684
    .end local v1    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v4

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getCenter-F1C5BW0()J

    move-result-wide v5

    iget-object v1, v0, Lexplorer/YearKt$RacePoster$1$1$2$2$1;->$points:Ljava/util/List;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v7

    invoke-static {v7, v8, v14}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 4685
    return-void
.end method
