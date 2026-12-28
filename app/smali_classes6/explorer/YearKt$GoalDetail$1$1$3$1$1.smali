.class final Lexplorer/YearKt$GoalDetail$1$1$3$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$GoalDetail$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalDetail$1$1$3$1$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 6 Size.kt\nandroidx/compose/ui/geometry/SizeKt\n+ 7 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 8 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5565\n61#2:5572\n61#2:5575\n61#2:5578\n61#2:5586\n57#2:5590\n57#2:5597\n60#3:5559\n53#3,3:5562\n70#3:5566\n53#3,3:5569\n70#3:5573\n70#3:5576\n70#3:5579\n53#3,3:5582\n70#3:5587\n60#3:5591\n53#3,3:5594\n60#3:5598\n53#3,3:5600\n22#4:5560\n22#4:5567\n22#4:5574\n22#4:5577\n22#4:5580\n22#4:5588\n22#4:5592\n22#4:5599\n30#5:5561\n30#5:5581\n30#5:5593\n33#6:5568\n33#6:5585\n1#7:5589\n113#8:5603\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalDetail$1$1$3$1$1\n*L\n1587#1:5558\n1589#1:5565\n1598#1:5572\n1599#1:5575\n1600#1:5578\n1602#1:5586\n1603#1:5590\n1604#1:5597\n1587#1:5559\n1589#1:5562,3\n1589#1:5566\n1589#1:5569,3\n1598#1:5573\n1599#1:5576\n1600#1:5579\n1600#1:5582,3\n1602#1:5587\n1603#1:5591\n1604#1:5594,3\n1604#1:5598\n1604#1:5600,3\n1587#1:5560\n1589#1:5567\n1598#1:5574\n1599#1:5577\n1600#1:5580\n1602#1:5588\n1603#1:5592\n1604#1:5599\n1589#1:5561\n1600#1:5581\n1604#1:5593\n1589#1:5568\n1600#1:5585\n1604#1:5603\n*E\n"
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
.field final synthetic $g:Lexplorer/RunAim;

.field final synthetic $high:D

.field final synthetic $low:D

.field final synthetic $points:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/GoalSample;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Lexplorer/RunAim;DD)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lexplorer/GoalSample;",
            ">;",
            "Lexplorer/RunAim;",
            "DD)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$points:Ljava/util/List;

    iput-object p2, p0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$g:Lexplorer/RunAim;

    iput-wide p3, p0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$low:D

    iput-wide p5, p0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$high:D

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1586
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 38
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    const-string v1, "$this$Canvas"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1587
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
    const/16 v14, 0x20

    shr-long v7, v4, v14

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

    .line 1587
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getWidth-impl":I
    const/high16 v1, 0x41500000    # 13.0f

    div-float v16, v7, v1

    .line 1588
    .local v16, "step":F
    iget-object v1, v0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$points:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/4 v13, 0x1

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$points:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v13

    const/4 v2, 0x6

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_0
    move v12, v1

    .line 1589
    .local v12, "xCurrent":I
    const-wide v17, 0xffffffffL

    if-ltz v12, :cond_1

    const-wide v1, 0xff252527L

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v2

    int-to-float v1, v12

    mul-float v1, v1, v16

    .local v1, "x$iv":F
    const/4 v4, 0x0

    .local v4, "y$iv":F
    const/4 v5, 0x0

    .line 5561
    .local v5, "$i$f$Offset":I
    const/4 v6, 0x0

    .line 5562
    .local v6, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 5563
    .local v7, "v1$iv$iv":J
    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    .line 5564
    .local v9, "v2$iv$iv":J
    shl-long v19, v7, v14

    and-long v21, v9, v17

    or-long v6, v19, v21

    .line 5561
    .end local v6    # "$i$f$packFloats":I
    .end local v7    # "v1$iv$iv":J
    .end local v9    # "v2$iv$iv":J
    invoke-static {v6, v7}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v4

    .line 1589
    .end local v1    # "x$iv":F
    .end local v4    # "y$iv":F
    .end local v5    # "$i$f$Offset":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .local v6, "arg0$iv":J
    const/4 v1, 0x0

    .line 5565
    .local v1, "$i$f$getHeight-impl":I
    move-wide v8, v6

    .local v8, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5566
    .local v10, "$i$f$unpackFloat2":I
    and-long v13, v8, v17

    long-to-int v11, v13

    .local v11, "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5567
    .local v13, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5566
    .end local v11    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5565
    .end local v8    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat2":I
    nop

    .line 1589
    .end local v1    # "$i$f$getHeight-impl":I
    .end local v6    # "arg0$iv":J
    move v1, v11

    .local v1, "height$iv":F
    const/4 v6, 0x0

    .line 5568
    .local v6, "$i$f$Size":I
    const/4 v7, 0x0

    .line 5569
    .local v7, "$i$f$packFloats":I
    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5570
    .local v8, "v1$iv$iv":J
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    .line 5571
    .local v10, "v2$iv$iv":J
    const/16 v13, 0x20

    shl-long v21, v8, v13

    and-long v13, v10, v17

    or-long v7, v21, v13

    .line 5568
    .end local v7    # "$i$f$packFloats":I
    .end local v8    # "v1$iv$iv":J
    .end local v10    # "v2$iv$iv":J
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v6

    .line 1589
    .end local v1    # "height$iv":F
    .end local v6    # "$i$f$Size":I
    const/16 v13, 0x78

    const/4 v14, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v1, p1

    move/from16 v23, v12

    .end local v12    # "xCurrent":I
    .local v23, "xCurrent":I
    move v12, v13

    const/4 v15, 0x1

    move-object v13, v14

    invoke-static/range {v1 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-n-J9OG0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_1

    .end local v23    # "xCurrent":I
    .restart local v12    # "xCurrent":I
    :cond_1
    move/from16 v23, v12

    move v15, v13

    .line 1590
    .end local v12    # "xCurrent":I
    .restart local v23    # "xCurrent":I
    :goto_1
    const/4 v1, 0x0

    move v13, v1

    .local v13, "i":I
    :goto_2
    const/16 v1, 0xd

    const/4 v2, 0x0

    if-ge v13, v1, :cond_5

    .line 1591
    iget-object v1, v0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$points:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v15

    move/from16 v14, v23

    .end local v23    # "xCurrent":I
    .local v14, "xCurrent":I
    sub-int v12, v14, v13

    sub-int v12, v1, v12

    .line 1592
    .local v12, "j":I
    iget-object v1, v0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$points:Ljava/util/List;

    invoke-static {v1, v12}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v20, v1

    check-cast v20, Lexplorer/GoalSample;

    .line 1593
    .local v20, "pt":Lexplorer/GoalSample;
    nop

    .line 1594
    const/4 v1, 0x2

    if-nez v20, :cond_2

    invoke-static {}, Lexplorer/YearKt;->access$getSurface$p()J

    move-result-wide v3

    move-wide/from16 v21, v3

    goto :goto_3

    .line 1595
    :cond_2
    if-ne v13, v14, :cond_3

    sget-object v3, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v3

    move-wide/from16 v21, v3

    goto :goto_3

    .line 1596
    :cond_3
    invoke-static {}, Lexplorer/YearKt;->access$getPalette$p()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/compose/ui/graphics/Color;

    invoke-virtual {v3}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v3

    invoke-static {}, Lexplorer/YearKt;->access$getPalette$p()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/compose/ui/graphics/Color;

    invoke-virtual {v5}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v5

    int-to-float v7, v12

    iget-object v8, v0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$points:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    sub-int/2addr v8, v15

    invoke-static {v15, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    invoke-static {v3, v4, v5, v6, v7}, Landroidx/compose/ui/graphics/ColorKt;->lerp-jxsXWHM(JJF)J

    move-result-wide v3

    move-wide/from16 v21, v3

    .line 1593
    :goto_3
    nop

    .line 1598
    .local v21, "ink":J
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0$iv":J
    const/4 v5, 0x0

    .local v5, "$i$f$getHeight-impl":I
    if-nez v20, :cond_4

    .line 5572
    move-wide v6, v3

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5573
    .local v8, "$i$f$unpackFloat2":I
    and-long v9, v6, v17

    long-to-int v9, v9

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5574
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5573
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5572
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 1598
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    const v3, 0x3d0f5c29    # 0.035f

    goto :goto_4

    .line 5572
    .restart local v3    # "arg0$iv":J
    .restart local v5    # "$i$f$getHeight-impl":I
    :cond_4
    move-wide v6, v3

    .restart local v6    # "value$iv$iv":J
    const/4 v8, 0x0

    .line 5573
    .restart local v8    # "$i$f$unpackFloat2":I
    and-long v9, v6, v17

    long-to-int v9, v9

    .restart local v9    # "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5574
    .restart local v10    # "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5573
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5572
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 1598
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    iget-wide v3, v0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$low:D

    iget-wide v5, v0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$high:D

    invoke-virtual/range {v20 .. v20}, Lexplorer/GoalSample;->getValue()D

    move-result-wide v27

    move-wide/from16 v23, v3

    move-wide/from16 v25, v5

    invoke-static/range {v23 .. v28}, Lexplorer/YearKt$GoalDetail$1;->access$invoke$lambda$10$level(DDD)F

    move-result v3

    :goto_4
    mul-float/2addr v9, v3

    move/from16 v29, v9

    .line 1599
    .local v29, "h":F
    sget-object v3, Landroidx/compose/ui/graphics/Brush;->Companion:Landroidx/compose/ui/graphics/Brush$Companion;

    const/4 v4, 0x3

    new-array v4, v4, [Landroidx/compose/ui/graphics/Color;

    invoke-static/range {v21 .. v22}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v5

    aput-object v5, v4, v2

    const/16 v27, 0xe

    const/16 v28, 0x0

    const/high16 v23, 0x3f400000    # 0.75f

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-static/range {v21 .. v28}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v5

    invoke-static {v5, v6}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v2

    aput-object v2, v4, v15

    const/16 v36, 0xe

    const/16 v37, 0x0

    const v32, 0x3d75c28f    # 0.06f

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    move-wide/from16 v30, v21

    invoke-static/range {v30 .. v37}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v5

    invoke-static {v5, v6}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v2

    aput-object v2, v4, v1

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v5, 0x0

    .line 5575
    .restart local v5    # "$i$f$getHeight-impl":I
    move-wide v6, v1

    .restart local v6    # "value$iv$iv":J
    const/4 v8, 0x0

    .line 5576
    .restart local v8    # "$i$f$unpackFloat2":I
    and-long v9, v6, v17

    long-to-int v9, v9

    .restart local v9    # "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5577
    .restart local v10    # "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5576
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5575
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 1599
    .end local v1    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    sub-float v5, v9, v29

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .restart local v1    # "arg0$iv":J
    const/4 v6, 0x0

    .line 5575
    .local v6, "$i$f$getHeight-impl":I
    move-wide v7, v1

    .local v7, "value$iv$iv":J
    const/4 v9, 0x0

    .line 5576
    .local v9, "$i$f$unpackFloat2":I
    and-long v10, v7, v17

    long-to-int v10, v10

    .local v10, "bits$iv$iv$iv":I
    const/4 v11, 0x0

    .line 5577
    .local v11, "$i$f$floatFromBits":I
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    .line 5576
    .end local v10    # "bits$iv$iv$iv":I
    .end local v11    # "$i$f$floatFromBits":I
    nop

    .line 5575
    .end local v7    # "value$iv$iv":J
    .end local v9    # "$i$f$unpackFloat2":I
    nop

    .line 1599
    .end local v1    # "arg0$iv":J
    .end local v6    # "$i$f$getHeight-impl":I
    const/16 v8, 0x8

    const/4 v9, 0x0

    const/4 v7, 0x0

    move v6, v10

    invoke-static/range {v3 .. v9}, Landroidx/compose/ui/graphics/Brush$Companion;->verticalGradient-8A-3gB4$default(Landroidx/compose/ui/graphics/Brush$Companion;Ljava/util/List;FFIILjava/lang/Object;)Landroidx/compose/ui/graphics/Brush;

    move-result-object v2

    .line 1600
    int-to-float v1, v13

    mul-float v1, v1, v16

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .restart local v3    # "arg0$iv":J
    const/4 v5, 0x0

    .line 5578
    .restart local v5    # "$i$f$getHeight-impl":I
    move-wide v6, v3

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5579
    .restart local v8    # "$i$f$unpackFloat2":I
    and-long v9, v6, v17

    long-to-int v9, v9

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5580
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5579
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5578
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 1600
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    sub-float v9, v9, v29

    .local v1, "x$iv":F
    .local v9, "y$iv":F
    const/4 v3, 0x0

    .line 5581
    .local v3, "$i$f$Offset":I
    const/4 v4, 0x0

    .line 5582
    .local v4, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    .line 5583
    .local v5, "v1$iv$iv":J
    invoke-static {v9}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 5584
    .local v7, "v2$iv$iv":J
    const/16 v10, 0x20

    shl-long v23, v5, v10

    and-long v10, v7, v17

    or-long v4, v23, v10

    .line 5581
    .end local v4    # "$i$f$packFloats":I
    .end local v5    # "v1$iv$iv":J
    .end local v7    # "v2$iv$iv":J
    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v3

    .line 1600
    .end local v1    # "x$iv":F
    .end local v3    # "$i$f$Offset":I
    .end local v9    # "y$iv":F
    const v1, 0x3ecccccd    # 0.4f

    add-float v1, v16, v1

    .local v1, "width$iv":F
    const/4 v5, 0x0

    .line 5585
    .local v5, "$i$f$Size":I
    const/4 v6, 0x0

    .line 5582
    .local v6, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 5583
    .local v7, "v1$iv$iv":J
    invoke-static/range {v29 .. v29}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    .line 5584
    .local v9, "v2$iv$iv":J
    const/16 v11, 0x20

    shl-long v23, v7, v11

    and-long v25, v9, v17

    or-long v6, v23, v25

    .line 5585
    .end local v6    # "$i$f$packFloats":I
    .end local v7    # "v1$iv$iv":J
    .end local v9    # "v2$iv$iv":J
    invoke-static {v6, v7}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v5

    .line 1599
    .end local v1    # "width$iv":F
    .end local v5    # "$i$f$Size":I
    const/16 v11, 0x78

    const/16 v23, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    move/from16 v24, v12

    .end local v12    # "j":I
    .local v24, "j":I
    move-object/from16 v12, v23

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-AsUm42w$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Brush;JJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 1590
    .end local v20    # "pt":Lexplorer/GoalSample;
    .end local v21    # "ink":J
    .end local v24    # "j":I
    .end local v29    # "h":F
    add-int/lit8 v13, v13, 0x1

    move/from16 v23, v14

    goto/16 :goto_2

    .end local v14    # "xCurrent":I
    .restart local v23    # "xCurrent":I
    :cond_5
    move/from16 v14, v23

    .line 1602
    .end local v13    # "i":I
    .end local v23    # "xCurrent":I
    .restart local v14    # "xCurrent":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0$iv":J
    const/4 v1, 0x0

    .line 5586
    .local v1, "$i$f$getHeight-impl":I
    move-wide v5, v3

    .local v5, "value$iv$iv":J
    const/4 v7, 0x0

    .line 5587
    .local v7, "$i$f$unpackFloat2":I
    and-long v8, v5, v17

    long-to-int v8, v8

    .local v8, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5588
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5587
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5586
    .end local v5    # "value$iv$iv":J
    .end local v7    # "$i$f$unpackFloat2":I
    nop

    .line 1602
    .end local v1    # "$i$f$getHeight-impl":I
    .end local v3    # "arg0$iv":J
    int-to-float v1, v15

    iget-wide v3, v0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$low:D

    iget-wide v5, v0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$high:D

    iget-object v7, v0, Lexplorer/YearKt$GoalDetail$1$1$3$1$1;->$g:Lexplorer/RunAim;

    invoke-virtual {v7}, Lexplorer/RunAim;->getTarget()D

    move-result-wide v24

    move-wide/from16 v20, v3

    move-wide/from16 v22, v5

    invoke-static/range {v20 .. v25}, Lexplorer/YearKt$GoalDetail$1;->access$invoke$lambda$10$level(DDD)F

    move-result v3

    sub-float/2addr v1, v3

    mul-float v20, v8, v1

    .line 1603
    .local v20, "y":F
    move v15, v2

    :goto_5
    const/16 v1, 0x20

    if-ge v15, v1, :cond_6

    move v13, v15

    .line 5589
    .restart local v13    # "i":I
    const/16 v21, 0x0

    .line 1603
    .local v21, "$i$a$-repeat-YearKt$GoalDetail$1$1$3$1$1$1":I
    int-to-float v1, v13

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    .local v2, "arg0$iv":J
    const/4 v4, 0x0

    .line 5590
    .local v4, "$i$f$getWidth-impl":I
    move-wide v5, v2

    .restart local v5    # "value$iv$iv":J
    const/4 v7, 0x0

    .line 5591
    .local v7, "$i$f$unpackFloat1":I
    const/16 v8, 0x20

    shr-long v9, v5, v8

    long-to-int v9, v9

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5592
    .restart local v10    # "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5591
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5590
    .end local v5    # "value$iv$iv":J
    .end local v7    # "$i$f$unpackFloat1":I
    nop

    .line 1603
    .end local v2    # "arg0$iv":J
    .end local v4    # "$i$f$getWidth-impl":I
    mul-float/2addr v1, v9

    int-to-float v2, v8

    div-float v22, v1, v2

    .line 1604
    .local v22, "x":F
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v2

    const/16 v8, 0xe

    const/4 v9, 0x0

    const v4, 0x3f4ccccd    # 0.8f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v2

    const/4 v1, 0x0

    .line 5593
    .local v1, "$i$f$Offset":I
    const/4 v4, 0x0

    .line 5594
    .local v4, "$i$f$packFloats":I
    invoke-static/range {v22 .. v22}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    .line 5595
    .local v5, "v1$iv$iv":J
    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 5596
    .local v7, "v2$iv$iv":J
    const/16 v9, 0x20

    shl-long v10, v5, v9

    and-long v23, v7, v17

    or-long v4, v10, v23

    .line 5593
    .end local v4    # "$i$f$packFloats":I
    .end local v5    # "v1$iv$iv":J
    .end local v7    # "v2$iv$iv":J
    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v4

    .line 1604
    .end local v1    # "$i$f$Offset":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .local v6, "arg0$iv":J
    const/4 v1, 0x0

    .line 5597
    .local v1, "$i$f$getWidth-impl":I
    move-wide v8, v6

    .local v8, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5598
    .local v10, "$i$f$unpackFloat1":I
    move v12, v1

    const/16 v11, 0x20

    .end local v1    # "$i$f$getWidth-impl":I
    .local v12, "$i$f$getWidth-impl":I
    shr-long v0, v8, v11

    long-to-int v0, v0

    .local v0, "bits$iv$iv$iv":I
    const/4 v1, 0x0

    .line 5599
    .local v1, "$i$f$floatFromBits":I
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 5598
    .end local v0    # "bits$iv$iv$iv":I
    .end local v1    # "$i$f$floatFromBits":I
    nop

    .line 5597
    .end local v8    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat1":I
    nop

    .line 1604
    .end local v6    # "arg0$iv":J
    .end local v12    # "$i$f$getWidth-impl":I
    const/16 v1, 0x3c

    int-to-float v1, v1

    div-float/2addr v0, v1

    add-float v0, v22, v0

    .local v0, "x$iv":F
    const/4 v1, 0x0

    .line 5593
    .local v1, "$i$f$Offset":I
    const/4 v6, 0x0

    .line 5600
    .local v6, "$i$f$packFloats":I
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 5601
    .local v7, "v1$iv$iv":J
    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    .line 5602
    .local v9, "v2$iv$iv":J
    const/16 v19, 0x20

    shl-long v11, v7, v19

    and-long v23, v9, v17

    or-long v6, v11, v23

    .line 5593
    .end local v6    # "$i$f$packFloats":I
    .end local v7    # "v1$iv$iv":J
    .end local v9    # "v2$iv$iv":J
    invoke-static {v6, v7}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v6

    .line 1604
    .end local v0    # "x$iv":F
    .end local v1    # "$i$f$Offset":I
    const/4 v0, 0x1

    .local v0, "$this$dp$iv":I
    const/4 v1, 0x0

    .line 5603
    .local v1, "$i$f$getDp":I
    int-to-float v8, v0

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 1604
    .end local v0    # "$this$dp$iv":I
    .end local v1    # "$i$f$getDp":I
    move-object/from16 v12, p1

    invoke-interface {v12, v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v8

    const/16 v0, 0x1f0

    const/16 v23, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v1, p1

    move-object/from16 v12, v24

    move/from16 v24, v13

    .end local v13    # "i":I
    .local v24, "i":I
    move/from16 v13, v25

    move/from16 v25, v19

    move/from16 v19, v14

    .end local v14    # "xCurrent":I
    .local v19, "xCurrent":I
    move v14, v0

    move v0, v15

    move-object/from16 v15, v23

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 1603
    .end local v21    # "$i$a$-repeat-YearKt$GoalDetail$1$1$3$1$1$1":I
    .end local v22    # "x":F
    .end local v24    # "i":I
    add-int/lit8 v15, v0, 0x1

    move-object/from16 v0, p0

    move/from16 v14, v19

    goto/16 :goto_5

    .line 1605
    .end local v19    # "xCurrent":I
    .restart local v14    # "xCurrent":I
    :cond_6
    return-void
.end method
