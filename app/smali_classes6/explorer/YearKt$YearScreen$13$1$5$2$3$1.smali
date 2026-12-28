.class final Lexplorer/YearKt$YearScreen$13$1$5$2$3$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$13$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$13$1$5$2$3$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 6 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 7 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 8 Size.kt\nandroidx/compose/ui/geometry/SizeKt\n*L\n1#1,5557:1\n113#2:5558\n113#2:5562\n113#2:5569\n57#3:5559\n60#4:5560\n70#4:5564\n53#4,3:5566\n53#4,3:5571\n53#4,3:5576\n53#4,3:5580\n53#4,3:5584\n22#5:5561\n69#6:5563\n30#7:5565\n30#7:5570\n30#7:5575\n30#7:5579\n30#7:5583\n33#8:5574\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$13$1$5$2$3$1\n*L\n504#1:5558\n505#1:5562\n507#1:5569\n505#1:5559\n505#1:5560\n505#1:5564\n505#1:5566,3\n508#1:5571,3\n509#1:5576,3\n510#1:5580,3\n511#1:5584,3\n505#1:5561\n505#1:5563\n505#1:5565\n508#1:5570\n509#1:5575\n510#1:5579\n511#1:5583\n508#1:5574\n*E\n"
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
.field final synthetic $busy$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$13$1$5$2$3$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 503
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$YearScreen$13$1$5$2$3$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 31
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v15, p1

    const-string v0, "$this$Canvas"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 504
    const/16 v0, 0x8

    .local v0, "$this$dp$iv":I
    const/4 v1, 0x0

    .line 5558
    .local v1, "$i$f$getDp":I
    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 504
    .end local v0    # "$this$dp$iv":I
    .end local v1    # "$i$f$getDp":I
    invoke-interface {v15, v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v18

    .line 505
    .local v18, "r":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v0

    .local v0, "arg0$iv":J
    const/4 v2, 0x0

    .line 5559
    .local v2, "$i$f$getWidth-impl":I
    move-wide v3, v0

    .local v3, "value$iv$iv":J
    const/4 v5, 0x0

    .line 5560
    .local v5, "$i$f$unpackFloat1":I
    const/16 v19, 0x20

    shr-long v6, v3, v19

    long-to-int v6, v6

    .local v6, "bits$iv$iv$iv":I
    const/4 v7, 0x0

    .line 5561
    .local v7, "$i$f$floatFromBits":I
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 5560
    .end local v6    # "bits$iv$iv$iv":I
    .end local v7    # "$i$f$floatFromBits":I
    nop

    .line 5559
    .end local v3    # "value$iv$iv":J
    .end local v5    # "$i$f$unpackFloat1":I
    nop

    .line 505
    .end local v0    # "arg0$iv":J
    .end local v2    # "$i$f$getWidth-impl":I
    sub-float v6, v6, v18

    const/4 v0, 0x2

    .local v0, "$this$dp$iv":I
    const/4 v1, 0x0

    .line 5562
    .restart local v1    # "$i$f$getDp":I
    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 505
    .end local v0    # "$this$dp$iv":I
    .end local v1    # "$i$f$getDp":I
    invoke-interface {v15, v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v0

    sub-float/2addr v6, v0

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getCenter-F1C5BW0()J

    move-result-wide v0

    .local v0, "arg0$iv":J
    const/4 v2, 0x0

    .line 5563
    .local v2, "$i$f$getY-impl":I
    move-wide v3, v0

    .restart local v3    # "value$iv$iv":J
    const/4 v5, 0x0

    .line 5564
    .local v5, "$i$f$unpackFloat2":I
    const-wide v20, 0xffffffffL

    and-long v7, v3, v20

    long-to-int v7, v7

    .local v7, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5561
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5564
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5563
    .end local v3    # "value$iv$iv":J
    .end local v5    # "$i$f$unpackFloat2":I
    nop

    .line 505
    .end local v0    # "arg0$iv":J
    .end local v2    # "$i$f$getY-impl":I
    move v0, v7

    .local v0, "y$iv":F
    move v1, v6

    .local v1, "x$iv":F
    const/4 v2, 0x0

    .line 5565
    .local v2, "$i$f$Offset":I
    const/4 v3, 0x0

    .line 5566
    .local v3, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    .line 5567
    .local v4, "v1$iv$iv":J
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    .line 5568
    .local v6, "v2$iv$iv":J
    shl-long v8, v4, v19

    and-long v10, v6, v20

    or-long v3, v8, v10

    .line 5565
    .end local v3    # "$i$f$packFloats":I
    .end local v4    # "v1$iv$iv":J
    .end local v6    # "v2$iv$iv":J
    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v0

    .line 505
    .end local v0    # "y$iv":F
    .end local v1    # "x$iv":F
    .end local v2    # "$i$f$Offset":I
    move-wide v13, v0

    .line 506
    .local v13, "c":J
    move-object/from16 v12, p0

    iget-object v0, v12, Lexplorer/YearKt$YearScreen$13$1$5$2$3$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lexplorer/YearKt;->access$YearScreen$lambda$59(Landroidx/compose/runtime/MutableState;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lexplorer/YearKt;->access$getGray$p()J

    move-result-wide v0

    goto :goto_0

    :cond_0
    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v0

    :goto_0
    move-wide v1, v0

    .line 507
    .local v1, "ink":J
    new-instance v0, Landroidx/compose/ui/graphics/drawscope/Stroke;

    const/4 v3, 0x2

    .local v3, "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5569
    .local v4, "$i$f$getDp":I
    int-to-float v5, v3

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 507
    .end local v3    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {v15, v3}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v4

    sget-object v3, Landroidx/compose/ui/graphics/StrokeCap;->Companion:Landroidx/compose/ui/graphics/StrokeCap$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/graphics/StrokeCap$Companion;->getRound-KaPHkGw()I

    move-result v6

    const/16 v9, 0x1a

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, v0

    invoke-direct/range {v3 .. v10}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object/from16 v22, v0

    .line 508
    .local v22, "pen":Landroidx/compose/ui/graphics/drawscope/Stroke;
    const/4 v0, 0x0

    .line 5570
    .local v0, "$i$f$Offset":I
    const/4 v3, 0x0

    .line 5571
    .local v3, "$i$f$packFloats":I
    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    .line 5572
    .local v4, "v1$iv$iv":J
    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    .line 5573
    .restart local v6    # "v2$iv$iv":J
    shl-long v8, v4, v19

    and-long v10, v6, v20

    or-long v3, v8, v10

    .line 5570
    .end local v3    # "$i$f$packFloats":I
    .end local v4    # "v1$iv$iv":J
    .end local v6    # "v2$iv$iv":J
    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v3

    .line 508
    .end local v0    # "$i$f$Offset":I
    invoke-static {v13, v14, v3, v4}, Landroidx/compose/ui/geometry/Offset;->minus-MK-Hz9U(JJ)J

    move-result-wide v6

    const/4 v0, 0x2

    int-to-float v0, v0

    mul-float v3, v0, v18

    .local v3, "width$iv":F
    mul-float v0, v0, v18

    .local v0, "height$iv":F
    const/4 v4, 0x0

    .line 5574
    .local v4, "$i$f$Size":I
    const/4 v5, 0x0

    .line 5571
    .local v5, "$i$f$packFloats":I
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5572
    .local v8, "v1$iv$iv":J
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    .line 5573
    .local v10, "v2$iv$iv":J
    shl-long v16, v8, v19

    and-long v23, v10, v20

    or-long v8, v16, v23

    .line 5574
    .end local v5    # "$i$f$packFloats":I
    .end local v8    # "v1$iv$iv":J
    .end local v10    # "v2$iv$iv":J
    invoke-static {v8, v9}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v8

    .line 508
    .end local v0    # "height$iv":F
    .end local v3    # "width$iv":F
    .end local v4    # "$i$f$Size":I
    move-object/from16 v11, v22

    check-cast v11, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v16, 0x340

    const/16 v17, 0x0

    const/high16 v3, 0x41000000    # 8.0f

    const/high16 v4, 0x43970000    # 302.0f

    const/4 v5, 0x0

    const/4 v10, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v0, p1

    move-object/from16 v12, v23

    move-wide/from16 v25, v13

    .end local v13    # "c":J
    .local v25, "c":J
    move/from16 v13, v24

    move/from16 v14, v16

    move-object/from16 v15, v17

    invoke-static/range {v0 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawArc-yD3GUKo$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFFZJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 509
    const v0, 0x3f3851ec    # 0.72f

    mul-float v0, v0, v18

    .local v0, "x$iv":F
    const v3, -0x40d47ae1    # -0.67f

    mul-float v3, v3, v18

    .local v3, "y$iv":F
    const/4 v4, 0x0

    .line 5575
    .local v4, "$i$f$Offset":I
    const/4 v5, 0x0

    .line 5576
    .restart local v5    # "$i$f$packFloats":I
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    .line 5577
    .local v6, "v1$iv$iv":J
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5578
    .local v8, "v2$iv$iv":J
    shl-long v10, v6, v19

    and-long v12, v8, v20

    or-long v5, v10, v12

    .line 5575
    .end local v5    # "$i$f$packFloats":I
    .end local v6    # "v1$iv$iv":J
    .end local v8    # "v2$iv$iv":J
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v3

    .line 509
    .end local v0    # "x$iv":F
    .end local v3    # "y$iv":F
    .end local v4    # "$i$f$Offset":I
    move-wide/from16 v14, v25

    .end local v25    # "c":J
    .local v14, "c":J
    invoke-static {v14, v15, v3, v4}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v12

    .line 510
    .local v12, "tip":J
    const/4 v0, 0x0

    .restart local v0    # "x$iv":F
    const v23, 0x3f2147ae    # 0.63f

    mul-float v3, v18, v23

    .restart local v3    # "y$iv":F
    const/4 v4, 0x0

    .line 5579
    .restart local v4    # "$i$f$Offset":I
    const/4 v5, 0x0

    .line 5580
    .restart local v5    # "$i$f$packFloats":I
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    .line 5581
    .restart local v6    # "v1$iv$iv":J
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5582
    .restart local v8    # "v2$iv$iv":J
    shl-long v10, v6, v19

    and-long v16, v8, v20

    or-long v5, v10, v16

    .line 5579
    .end local v5    # "$i$f$packFloats":I
    .end local v6    # "v1$iv$iv":J
    .end local v8    # "v2$iv$iv":J
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v3

    .line 510
    .end local v0    # "x$iv":F
    .end local v3    # "y$iv":F
    .end local v4    # "$i$f$Offset":I
    invoke-static {v12, v13, v3, v4}, Landroidx/compose/ui/geometry/Offset;->minus-MK-Hz9U(JJ)J

    move-result-wide v8

    invoke-virtual/range {v22 .. v22}, Landroidx/compose/ui/graphics/drawscope/Stroke;->getWidth()F

    move-result v10

    sget-object v0, Landroidx/compose/ui/graphics/StrokeCap;->Companion:Landroidx/compose/ui/graphics/StrokeCap$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/StrokeCap$Companion;->getRound-KaPHkGw()I

    move-result v11

    const/16 v16, 0x1e0

    const/16 v17, 0x0

    const/4 v0, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v3, p1

    move-wide v4, v1

    move-wide v6, v12

    move-wide/from16 v27, v12

    .end local v12    # "tip":J
    .local v27, "tip":J
    move-object v12, v0

    move/from16 v13, v24

    move-wide/from16 v29, v14

    .end local v14    # "c":J
    .local v29, "c":J
    move-object/from16 v14, v25

    move/from16 v15, v26

    invoke-static/range {v3 .. v17}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 511
    mul-float v23, v23, v18

    .local v23, "x$iv":F
    const/4 v0, 0x0

    .local v0, "y$iv":F
    const/4 v3, 0x0

    .line 5583
    .local v3, "$i$f$Offset":I
    const/4 v4, 0x0

    .line 5584
    .local v4, "$i$f$packFloats":I
    invoke-static/range {v23 .. v23}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    .line 5585
    .local v5, "v1$iv$iv":J
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 5586
    .local v7, "v2$iv$iv":J
    shl-long v9, v5, v19

    and-long v11, v7, v20

    or-long v4, v9, v11

    .line 5583
    .end local v4    # "$i$f$packFloats":I
    .end local v5    # "v1$iv$iv":J
    .end local v7    # "v2$iv$iv":J
    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v3

    .line 511
    .end local v0    # "y$iv":F
    .end local v3    # "$i$f$Offset":I
    .end local v23    # "x$iv":F
    move-wide/from16 v14, v27

    .end local v27    # "tip":J
    .local v14, "tip":J
    invoke-static {v14, v15, v3, v4}, Landroidx/compose/ui/geometry/Offset;->minus-MK-Hz9U(JJ)J

    move-result-wide v8

    invoke-virtual/range {v22 .. v22}, Landroidx/compose/ui/graphics/drawscope/Stroke;->getWidth()F

    move-result v10

    sget-object v0, Landroidx/compose/ui/graphics/StrokeCap;->Companion:Landroidx/compose/ui/graphics/StrokeCap$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/StrokeCap$Companion;->getRound-KaPHkGw()I

    move-result v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v0, 0x0

    const/16 v19, 0x0

    move-object/from16 v3, p1

    move-wide v4, v1

    move-wide v6, v14

    move-wide/from16 v20, v14

    .end local v14    # "tip":J
    .local v20, "tip":J
    move-object v14, v0

    move/from16 v15, v19

    invoke-static/range {v3 .. v17}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 512
    return-void
.end method
