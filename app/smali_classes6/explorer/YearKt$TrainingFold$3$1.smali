.class final Lexplorer/YearKt$TrainingFold$3$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->TrainingFold-Z3Oy47U(FLexplorer/TrainingBounds;Landroidx/compose/animation/core/Animatable;Ljava/time/LocalDate;ILandroidx/compose/foundation/lazy/LazyListState;Ljava/util/Map;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/time/LocalDate;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$TrainingFold$3$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 6 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 7 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 8 Rect.kt\nandroidx/compose/ui/geometry/Rect\n+ 9 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 10 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 11 Size.kt\nandroidx/compose/ui/geometry/SizeKt\n+ 12 CornerRadius.kt\nandroidx/compose/ui/geometry/CornerRadiusKt\n*L\n1#1,5557:1\n295#2,2:5558\n61#3:5560\n70#4:5561\n60#4:5572\n60#4:5575\n70#4:5578\n53#4,3:5584\n53#4,3:5589\n22#5:5562\n22#5:5573\n22#5:5576\n22#5:5579\n113#6:5563\n113#6:5582\n1#7:5564\n56#8,6:5565\n56#8:5580\n61#8:5581\n65#9:5571\n65#9:5574\n69#9:5577\n30#10:5583\n33#11:5587\n33#12:5588\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$TrainingFold$3$1\n*L\n5112#1:5558,2\n5114#1:5560\n5114#1:5561\n5128#1:5572\n5129#1:5575\n5130#1:5578\n5144#1:5584,3\n5145#1:5589,3\n5114#1:5562\n5128#1:5573\n5129#1:5576\n5130#1:5579\n5114#1:5563\n5133#1:5582\n5122#1:5565,6\n5131#1:5580\n5132#1:5581\n5128#1:5571\n5129#1:5574\n5130#1:5577\n5144#1:5583\n5144#1:5587\n5145#1:5588\n*E\n"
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
.field final synthetic $bounds:Lexplorer/TrainingBounds;

.field final synthetic $first:Ljava/time/LocalDate;

.field final synthetic $fold:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $last:Ljava/time/LocalDate;

.field final synthetic $loaded:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $row:I

.field final synthetic $shown:Ljava/time/LocalDate;

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $weeks:Landroidx/compose/foundation/lazy/LazyListState;


# direct methods
.method constructor <init>(Landroidx/compose/foundation/lazy/LazyListState;Landroidx/compose/animation/core/Animatable;Ljava/time/LocalDate;Lexplorer/TrainingBounds;Ljava/util/Map;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/time/LocalDate;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/lazy/LazyListState;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Ljava/time/LocalDate;",
            "Lexplorer/TrainingBounds;",
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "+",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "I)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$TrainingFold$3$1;->$weeks:Landroidx/compose/foundation/lazy/LazyListState;

    iput-object p2, p0, Lexplorer/YearKt$TrainingFold$3$1;->$fold:Landroidx/compose/animation/core/Animatable;

    iput-object p3, p0, Lexplorer/YearKt$TrainingFold$3$1;->$shown:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/YearKt$TrainingFold$3$1;->$bounds:Lexplorer/TrainingBounds;

    iput-object p5, p0, Lexplorer/YearKt$TrainingFold$3$1;->$loaded:Ljava/util/Map;

    iput-object p6, p0, Lexplorer/YearKt$TrainingFold$3$1;->$first:Ljava/time/LocalDate;

    iput-object p7, p0, Lexplorer/YearKt$TrainingFold$3$1;->$last:Ljava/time/LocalDate;

    iput-object p8, p0, Lexplorer/YearKt$TrainingFold$3$1;->$today:Ljava/time/LocalDate;

    iput p9, p0, Lexplorer/YearKt$TrainingFold$3$1;->$row:I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 5110
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$TrainingFold$3$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 51
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    const-string v1, "$this$Canvas"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5111
    iget-object v1, v0, Lexplorer/YearKt$TrainingFold$3$1;->$weeks:Landroidx/compose/foundation/lazy/LazyListState;

    invoke-virtual {v1}, Landroidx/compose/foundation/lazy/LazyListState;->getLayoutInfo()Landroidx/compose/foundation/lazy/LazyListLayoutInfo;

    move-result-object v16

    .line 5112
    .local v16, "layout":Landroidx/compose/foundation/lazy/LazyListLayoutInfo;
    invoke-interface/range {v16 .. v16}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getVisibleItemsInfo()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    iget v2, v0, Lexplorer/YearKt$TrainingFold$3$1;->$row:I

    const/4 v3, 0x0

    .line 5558
    .local v3, "$i$f$firstOrNull":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/16 v17, 0x0

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Landroidx/compose/foundation/lazy/LazyListItemInfo;

    .local v6, "it":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    const/4 v7, 0x0

    .line 5112
    .local v7, "$i$a$-firstOrNull-YearKt$TrainingFold$3$1$cell$1":I
    invoke-interface {v6}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getIndex()I

    move-result v8

    if-ne v8, v2, :cond_1

    const/4 v8, 0x1

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    .line 5558
    .end local v6    # "it":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    .end local v7    # "$i$a$-firstOrNull-YearKt$TrainingFold$3$1$cell$1":I
    :goto_0
    if-eqz v8, :cond_0

    goto :goto_1

    .line 5559
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_2
    move-object/from16 v5, v17

    .line 5112
    .end local v1    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$firstOrNull":I
    :goto_1
    check-cast v5, Landroidx/compose/foundation/lazy/LazyListItemInfo;

    if-nez v5, :cond_3

    return-void

    :cond_3
    move-object/from16 v18, v5

    .line 5113
    .local v18, "cell":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    invoke-interface/range {v18 .. v18}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getSize()I

    move-result v1

    int-to-float v14, v1

    .line 5114
    .local v14, "side":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v3, 0x0

    .line 5560
    .local v3, "$i$f$getHeight-impl":I
    move-wide v4, v1

    .local v4, "value$iv$iv":J
    const/4 v6, 0x0

    .line 5561
    .local v6, "$i$f$unpackFloat2":I
    const-wide v19, 0xffffffffL

    and-long v7, v4, v19

    long-to-int v7, v7

    .local v7, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5562
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5561
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5560
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat2":I
    nop

    .line 5114
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getHeight-impl":I
    const/16 v1, 0x1e

    .local v1, "$this$dp$iv":I
    const/4 v2, 0x0

    .line 5563
    .local v2, "$i$f$getDp":I
    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 5114
    .end local v1    # "$this$dp$iv":I
    .end local v2    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->roundToPx-0680j_4(F)I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v7, v1

    const/16 v1, 0x16

    .restart local v1    # "$this$dp$iv":I
    const/4 v2, 0x0

    .line 5563
    .restart local v2    # "$i$f$getDp":I
    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 5114
    .end local v1    # "$this$dp$iv":I
    .end local v2    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->roundToPx-0680j_4(F)I

    move-result v1

    int-to-float v1, v1

    sub-float v21, v7, v1

    .line 5115
    .local v21, "bottom":F
    invoke-interface/range {v18 .. v18}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getOffset()I

    move-result v1

    int-to-float v1, v1

    sub-float v1, v21, v1

    const/4 v2, 0x2

    int-to-float v13, v2

    div-float v2, v14, v13

    sub-float v22, v1, v2

    .line 5116
    .local v22, "destY":F
    iget-object v1, v0, Lexplorer/YearKt$TrainingFold$3$1;->$fold:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v23

    .line 5117
    .local v23, "progress":F
    const v1, 0x3e428f5c    # 0.19f

    div-float v1, v23, v1

    invoke-static {v1}, Lexplorer/YearKt;->access$glassEase(F)F

    move-result v1

    const v2, 0x3f59999a    # 0.85f

    sub-float v2, v23, v2

    const v3, 0x3e19999a    # 0.15f

    div-float/2addr v2, v3

    invoke-static {v2}, Lexplorer/YearKt;->access$glassEase(F)F

    move-result v2

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float v2, v12, v2

    mul-float v24, v1, v2

    .line 5118
    .local v24, "opacity":F
    const/4 v1, 0x0

    move v11, v1

    .local v11, "i":I
    :goto_2
    const/4 v1, 0x7

    if-ge v11, v1, :cond_10

    .line 5119
    iget-object v1, v0, Lexplorer/YearKt$TrainingFold$3$1;->$shown:Ljava/time/LocalDate;

    int-to-long v2, v11

    invoke-virtual {v1, v2, v3}, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;

    move-result-object v10

    .line 5120
    .local v10, "date":Ljava/time/LocalDate;
    iget-object v1, v0, Lexplorer/YearKt$TrainingFold$3$1;->$bounds:Lexplorer/TrainingBounds;

    invoke-virtual {v1}, Lexplorer/TrainingBounds;->getRows()[Lkotlin/Triple;

    move-result-object v1

    aget-object v1, v1, v11

    if-eqz v1, :cond_f

    move-object v2, v1

    .line 5564
    .local v2, "it":Lkotlin/Triple;
    const/4 v3, 0x0

    .line 5120
    .local v3, "$i$a$-takeIf-YearKt$TrainingFold$3$1$source$1":I
    invoke-virtual {v2}, Lkotlin/Triple;->getFirst()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    .end local v2    # "it":Lkotlin/Triple;
    .end local v3    # "$i$a$-takeIf-YearKt$TrainingFold$3$1$source$1":I
    if-eqz v2, :cond_4

    goto :goto_3

    :cond_4
    move-object/from16 v1, v17

    :goto_3
    if-nez v1, :cond_5

    move-object/from16 v47, v10

    move/from16 v48, v11

    move/from16 v41, v12

    move/from16 v42, v13

    move/from16 v44, v14

    goto/16 :goto_8

    :cond_5
    move-object/from16 v25, v1

    .line 5121
    .local v25, "source":Lkotlin/Triple;
    invoke-virtual/range {v25 .. v25}, Lkotlin/Triple;->getSecond()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v26, v1

    check-cast v26, Landroidx/compose/ui/geometry/Rect;

    .line 5122
    .local v26, "box":Landroidx/compose/ui/geometry/Rect;
    move-object/from16 v1, v26

    .local v1, "this_$iv":Landroidx/compose/ui/geometry/Rect;
    const/4 v2, 0x0

    .line 5565
    .local v2, "$i$f$getWidth":I
    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v3

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v4

    sub-float/2addr v3, v4

    .line 5122
    .end local v1    # "this_$iv":Landroidx/compose/ui/geometry/Rect;
    .end local v2    # "$i$f$getWidth":I
    const/4 v1, 0x0

    cmpg-float v2, v3, v1

    if-lez v2, :cond_e

    move-object/from16 v2, v26

    .local v2, "this_$iv":Landroidx/compose/ui/geometry/Rect;
    const/4 v3, 0x0

    .line 5570
    .local v3, "$i$f$getHeight":I
    invoke-virtual {v2}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v4

    invoke-virtual {v2}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v5

    sub-float/2addr v4, v5

    .line 5122
    .end local v2    # "this_$iv":Landroidx/compose/ui/geometry/Rect;
    .end local v3    # "$i$f$getHeight":I
    cmpg-float v2, v4, v1

    if-gtz v2, :cond_6

    move/from16 v48, v11

    move/from16 v41, v12

    move/from16 v42, v13

    move/from16 v44, v14

    goto/16 :goto_8

    .line 5123
    :cond_6
    invoke-virtual/range {v26 .. v26}, Landroidx/compose/ui/geometry/Rect;->getCenter-F1C5BW0()J

    move-result-wide v2

    iget-object v4, v0, Lexplorer/YearKt$TrainingFold$3$1;->$bounds:Lexplorer/TrainingBounds;

    invoke-virtual {v4}, Lexplorer/TrainingBounds;->getOrigin-F1C5BW0()J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Landroidx/compose/ui/geometry/Offset;->minus-MK-Hz9U(JJ)J

    move-result-wide v27

    .line 5124
    .local v27, "home":J
    const v2, 0x3d8f5c29    # 0.07f

    sub-float v2, v23, v2

    rsub-int/lit8 v3, v11, 0x3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3cd4fdf4    # 0.026f

    mul-float/2addr v3, v4

    sub-float/2addr v2, v3

    const v3, 0x3f30a3d7    # 0.69f

    div-float/2addr v2, v3

    invoke-static {v2, v1, v12}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v29

    .line 5125
    .local v29, "t":F
    const v1, 0x3fdc28f6    # 1.72f

    mul-float v1, v1, v29

    invoke-static {v1}, Lexplorer/YearKt;->access$glassEase(F)F

    move-result v30

    .line 5126
    .local v30, "shrink":F
    const v1, 0x3e3851ec    # 0.18f

    sub-float v1, v29, v1

    const v2, 0x3f51eb85    # 0.82f

    div-float/2addr v1, v2

    invoke-static {v1}, Lexplorer/YearKt;->access$glassEase(F)F

    move-result v31

    .line 5127
    .local v31, "move":F
    const v1, 0x40490fdb    # (float)Math.PI

    mul-float v1, v1, v31

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    sub-float v2, v12, v31

    mul-float v32, v1, v2

    .line 5128
    .local v32, "settle":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getCenter-F1C5BW0()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v3, 0x0

    .line 5571
    .local v3, "$i$f$getX-impl":I
    move-wide v4, v1

    .restart local v4    # "value$iv$iv":J
    const/4 v6, 0x0

    .line 5572
    .local v6, "$i$f$unpackFloat1":I
    const/16 v7, 0x20

    shr-long v8, v4, v7

    long-to-int v8, v8

    .local v8, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5573
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5572
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5571
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat1":I
    nop

    .line 5128
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getX-impl":I
    add-int/lit8 v1, v11, -0x3

    int-to-float v1, v1

    mul-float/2addr v1, v14

    add-float v33, v8, v1

    .line 5129
    .local v33, "destX":F
    const/4 v1, 0x0

    .line 5574
    .local v1, "$i$f$getX-impl":I
    move-wide/from16 v2, v27

    .local v2, "value$iv$iv":J
    const/4 v4, 0x0

    .line 5575
    .local v4, "$i$f$unpackFloat1":I
    shr-long v5, v2, v7

    long-to-int v5, v5

    .local v5, "bits$iv$iv$iv":I
    const/4 v6, 0x0

    .line 5576
    .local v6, "$i$f$floatFromBits":I
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 5575
    .end local v5    # "bits$iv$iv$iv":I
    .end local v6    # "$i$f$floatFromBits":I
    nop

    .line 5574
    .end local v2    # "value$iv$iv":J
    .end local v4    # "$i$f$unpackFloat1":I
    nop

    .line 5129
    .end local v1    # "$i$f$getX-impl":I
    const/4 v1, 0x0

    .line 5574
    .restart local v1    # "$i$f$getX-impl":I
    nop

    .restart local v2    # "value$iv$iv":J
    const/4 v4, 0x0

    .line 5575
    .restart local v4    # "$i$f$unpackFloat1":I
    shr-long v8, v2, v7

    long-to-int v6, v8

    .local v6, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5576
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 5575
    .end local v6    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5574
    .end local v2    # "value$iv$iv":J
    .end local v4    # "$i$f$unpackFloat1":I
    nop

    .line 5129
    .end local v1    # "$i$f$getX-impl":I
    sub-float v1, v33, v6

    mul-float v1, v1, v31

    add-float/2addr v5, v1

    add-int/lit8 v1, v11, -0x3

    int-to-float v1, v1

    mul-float/2addr v1, v14

    const v2, 0x3e75c28f    # 0.24f

    mul-float/2addr v1, v2

    mul-float v1, v1, v32

    add-float v34, v5, v1

    .line 5130
    .local v34, "x":F
    const/4 v1, 0x0

    .line 5577
    .local v1, "$i$f$getY-impl":I
    move-wide/from16 v2, v27

    .restart local v2    # "value$iv$iv":J
    const/4 v4, 0x0

    .line 5578
    .local v4, "$i$f$unpackFloat2":I
    and-long v5, v2, v19

    long-to-int v5, v5

    .restart local v5    # "bits$iv$iv$iv":I
    const/4 v6, 0x0

    .line 5579
    .local v6, "$i$f$floatFromBits":I
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 5578
    .end local v5    # "bits$iv$iv$iv":I
    .end local v6    # "$i$f$floatFromBits":I
    nop

    .line 5577
    .end local v2    # "value$iv$iv":J
    .end local v4    # "$i$f$unpackFloat2":I
    nop

    .line 5130
    .end local v1    # "$i$f$getY-impl":I
    const/4 v1, 0x0

    .line 5577
    .restart local v1    # "$i$f$getY-impl":I
    nop

    .restart local v2    # "value$iv$iv":J
    const/4 v4, 0x0

    .line 5578
    .restart local v4    # "$i$f$unpackFloat2":I
    and-long v8, v2, v19

    long-to-int v6, v8

    .local v6, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5579
    .restart local v8    # "$i$f$floatFromBits":I
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 5578
    .end local v6    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5577
    .end local v2    # "value$iv$iv":J
    .end local v4    # "$i$f$unpackFloat2":I
    nop

    .line 5130
    .end local v1    # "$i$f$getY-impl":I
    sub-float v1, v22, v6

    mul-float v1, v1, v31

    add-float/2addr v5, v1

    mul-float v1, v14, v32

    sub-float v35, v5, v1

    .line 5131
    .local v35, "y":F
    move-object/from16 v1, v26

    .local v1, "this_$iv":Landroidx/compose/ui/geometry/Rect;
    const/4 v2, 0x0

    .line 5580
    .local v2, "$i$f$getWidth":I
    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v3

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v4

    sub-float/2addr v3, v4

    .line 5131
    .end local v1    # "this_$iv":Landroidx/compose/ui/geometry/Rect;
    .end local v2    # "$i$f$getWidth":I
    nop

    .restart local v1    # "this_$iv":Landroidx/compose/ui/geometry/Rect;
    const/4 v2, 0x0

    .line 5580
    .restart local v2    # "$i$f$getWidth":I
    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v4

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v5

    sub-float/2addr v4, v5

    .line 5131
    .end local v1    # "this_$iv":Landroidx/compose/ui/geometry/Rect;
    .end local v2    # "$i$f$getWidth":I
    sub-float v1, v14, v4

    mul-float v1, v1, v30

    add-float v36, v3, v1

    .line 5132
    .local v36, "w":F
    move-object/from16 v1, v26

    .restart local v1    # "this_$iv":Landroidx/compose/ui/geometry/Rect;
    const/4 v2, 0x0

    .line 5581
    .local v2, "$i$f$getHeight":I
    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v3

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v4

    sub-float/2addr v3, v4

    .line 5132
    .end local v1    # "this_$iv":Landroidx/compose/ui/geometry/Rect;
    .end local v2    # "$i$f$getHeight":I
    nop

    .restart local v1    # "this_$iv":Landroidx/compose/ui/geometry/Rect;
    const/4 v2, 0x0

    .line 5581
    .restart local v2    # "$i$f$getHeight":I
    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v4

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v5

    sub-float/2addr v4, v5

    .line 5132
    .end local v1    # "this_$iv":Landroidx/compose/ui/geometry/Rect;
    .end local v2    # "$i$f$getHeight":I
    sub-float v1, v14, v4

    mul-float v1, v1, v30

    add-float v37, v3, v1

    .line 5133
    .local v37, "h":F
    const/16 v1, 0x13

    .local v1, "$this$dp$iv":I
    const/4 v2, 0x0

    .line 5582
    .local v2, "$i$f$getDp":I
    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 5133
    .end local v1    # "$this$dp$iv":I
    .end local v2    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v1

    sub-float v2, v12, v31

    mul-float v38, v1, v2

    .line 5134
    .local v38, "radius":F
    iget-object v1, v0, Lexplorer/YearKt$TrainingFold$3$1;->$loaded:Ljava/util/Map;

    move-object v2, v10

    check-cast v2, Ljava/time/temporal/TemporalAccessor;

    invoke-static {v2}, Ljava/time/YearMonth;->from(Ljava/time/temporal/TemporalAccessor;)Ljava/time/YearMonth;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Ljava/util/Map;

    .line 5135
    .local v8, "month":Ljava/util/Map;
    if-eqz v8, :cond_7

    invoke-interface {v8, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lexplorer/DayRuns;

    goto :goto_4

    :cond_7
    move-object/from16 v1, v17

    :goto_4
    move-object/from16 v39, v1

    .line 5136
    .local v39, "data":Lexplorer/DayRuns;
    nop

    .line 5137
    iget-object v1, v0, Lexplorer/YearKt$TrainingFold$3$1;->$first:Ljava/time/LocalDate;

    check-cast v1, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {v10, v1}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v1

    if-ltz v1, :cond_d

    iget-object v1, v0, Lexplorer/YearKt$TrainingFold$3$1;->$last:Ljava/time/LocalDate;

    check-cast v1, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {v10, v1}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v1

    if-lez v1, :cond_8

    goto :goto_6

    .line 5138
    :cond_8
    iget-object v1, v0, Lexplorer/YearKt$TrainingFold$3$1;->$today:Ljava/time/LocalDate;

    check-cast v1, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {v10, v1}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v1

    if-lez v1, :cond_9

    const-wide v1, 0xff101012L

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    goto :goto_7

    .line 5139
    :cond_9
    if-nez v8, :cond_a

    const-wide v1, 0xff19191cL

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    goto :goto_7

    .line 5140
    :cond_a
    if-eqz v39, :cond_c

    invoke-virtual/range {v39 .. v39}, Lexplorer/DayRuns;->getRunCount()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_5

    .line 5141
    :cond_b
    invoke-virtual/range {v39 .. v39}, Lexplorer/DayRuns;->getColor-0d7_KjU()J

    move-result-wide v1

    goto :goto_7

    .line 5140
    :cond_c
    :goto_5
    const-wide v1, 0xff27272aL

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    goto :goto_7

    .line 5137
    :cond_d
    :goto_6
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getBlack-0d7_KjU()J

    move-result-wide v1

    .line 5136
    :goto_7
    move-wide v4, v1

    .line 5143
    .local v4, "color":J
    invoke-virtual/range {v25 .. v25}, Lkotlin/Triple;->getThird()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/graphics/Color;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v1

    const v3, 0x3ec28f5c    # 0.38f

    sub-float v3, v29, v3

    const v6, 0x3f1eb852    # 0.62f

    div-float/2addr v3, v6

    invoke-static {v3}, Lexplorer/YearKt;->access$glassEase(F)F

    move-result v3

    invoke-static {v1, v2, v4, v5, v3}, Landroidx/compose/ui/graphics/ColorKt;->lerp-jxsXWHM(JJF)J

    move-result-wide v2

    .line 5144
    div-float v1, v36, v13

    sub-float v1, v34, v1

    .local v1, "x$iv":F
    div-float v6, v37, v13

    sub-float v6, v35, v6

    .local v6, "y$iv":F
    const/4 v9, 0x0

    .line 5583
    .local v9, "$i$f$Offset":I
    const/16 v40, 0x0

    .line 5584
    .local v40, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    move-object/from16 v43, v8

    .end local v8    # "month":Ljava/util/Map;
    .local v43, "month":Ljava/util/Map;
    int-to-long v7, v12

    .line 5585
    .local v7, "v1$iv$iv":J
    invoke-static {v6}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    move/from16 v44, v1

    .end local v1    # "x$iv":F
    .local v44, "x$iv":F
    int-to-long v0, v12

    .line 5586
    .local v0, "v2$iv$iv":J
    const/16 v12, 0x20

    shl-long v45, v7, v12

    and-long v47, v0, v19

    or-long v0, v45, v47

    .line 5583
    .end local v0    # "v2$iv$iv":J
    .end local v7    # "v1$iv$iv":J
    .end local v40    # "$i$f$packFloats":I
    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v6

    .line 5144
    .end local v6    # "y$iv":F
    .end local v9    # "$i$f$Offset":I
    .end local v44    # "x$iv":F
    const/4 v0, 0x0

    .line 5587
    .local v0, "$i$f$Size":I
    const/4 v1, 0x0

    .line 5584
    .local v1, "$i$f$packFloats":I
    invoke-static/range {v36 .. v36}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5585
    .local v8, "v1$iv$iv":J
    invoke-static/range {v37 .. v37}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    move/from16 v40, v0

    move/from16 v44, v1

    .end local v0    # "$i$f$Size":I
    .end local v1    # "$i$f$packFloats":I
    .local v40, "$i$f$Size":I
    .local v44, "$i$f$packFloats":I
    int-to-long v0, v12

    .line 5586
    .local v0, "v2$iv$iv":J
    const/16 v12, 0x20

    shl-long v45, v8, v12

    and-long v47, v0, v19

    or-long v0, v45, v47

    .line 5587
    .end local v0    # "v2$iv$iv":J
    .end local v8    # "v1$iv$iv":J
    .end local v44    # "$i$f$packFloats":I
    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v8

    .line 5145
    .end local v40    # "$i$f$Size":I
    const/4 v0, 0x0

    .line 5588
    .local v0, "$i$f$CornerRadius":I
    const/4 v1, 0x0

    .line 5589
    .restart local v1    # "$i$f$packFloats":I
    invoke-static/range {v38 .. v38}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    move/from16 v40, v0

    move/from16 v44, v1

    .end local v0    # "$i$f$CornerRadius":I
    .end local v1    # "$i$f$packFloats":I
    .local v40, "$i$f$CornerRadius":I
    .restart local v44    # "$i$f$packFloats":I
    int-to-long v0, v12

    .line 5590
    .local v0, "v1$iv$iv":J
    invoke-static/range {v38 .. v38}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    move-wide/from16 v45, v4

    .end local v4    # "color":J
    .local v45, "color":J
    int-to-long v4, v12

    .line 5591
    .local v4, "v2$iv$iv":J
    const/16 v12, 0x20

    shl-long v47, v0, v12

    and-long v49, v4, v19

    or-long v0, v47, v49

    .line 5588
    .end local v0    # "v1$iv$iv":J
    .end local v4    # "v2$iv$iv":J
    .end local v44    # "$i$f$packFloats":I
    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/CornerRadius;->constructor-impl(J)J

    move-result-wide v47

    .line 5143
    .end local v40    # "$i$f$CornerRadius":I
    nop

    .line 5145
    nop

    .line 5143
    const/16 v0, 0xd0

    const/16 v40, 0x0

    const/4 v12, 0x0

    const/16 v42, 0x0

    const/16 v44, 0x0

    move-object/from16 v1, p1

    move-wide v4, v6

    move-wide v6, v8

    move-wide/from16 v8, v47

    move-object/from16 v47, v10

    .end local v10    # "date":Ljava/time/LocalDate;
    .local v47, "date":Ljava/time/LocalDate;
    move-object v10, v12

    move/from16 v48, v11

    .end local v11    # "i":I
    .local v48, "i":I
    move/from16 v11, v24

    const/high16 v41, 0x3f800000    # 1.0f

    move-object/from16 v12, v42

    move/from16 v42, v13

    move/from16 v13, v44

    move/from16 v44, v14

    .end local v14    # "side":F
    .local v44, "side":F
    move v14, v0

    move-object/from16 v15, v40

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRoundRect-u-Aw5IA$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJJLandroidx/compose/ui/graphics/drawscope/DrawStyle;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_8

    .line 5122
    .end local v27    # "home":J
    .end local v29    # "t":F
    .end local v30    # "shrink":F
    .end local v31    # "move":F
    .end local v32    # "settle":F
    .end local v33    # "destX":F
    .end local v34    # "x":F
    .end local v35    # "y":F
    .end local v36    # "w":F
    .end local v37    # "h":F
    .end local v38    # "radius":F
    .end local v39    # "data":Lexplorer/DayRuns;
    .end local v43    # "month":Ljava/util/Map;
    .end local v44    # "side":F
    .end local v45    # "color":J
    .end local v47    # "date":Ljava/time/LocalDate;
    .end local v48    # "i":I
    .restart local v10    # "date":Ljava/time/LocalDate;
    .restart local v11    # "i":I
    .restart local v14    # "side":F
    :cond_e
    move-object/from16 v47, v10

    move/from16 v48, v11

    move/from16 v41, v12

    move/from16 v42, v13

    move/from16 v44, v14

    .end local v10    # "date":Ljava/time/LocalDate;
    .end local v11    # "i":I
    .end local v14    # "side":F
    .restart local v44    # "side":F
    .restart local v47    # "date":Ljava/time/LocalDate;
    .restart local v48    # "i":I
    goto :goto_8

    .line 5120
    .end local v25    # "source":Lkotlin/Triple;
    .end local v26    # "box":Landroidx/compose/ui/geometry/Rect;
    .end local v44    # "side":F
    .end local v47    # "date":Ljava/time/LocalDate;
    .end local v48    # "i":I
    .restart local v10    # "date":Ljava/time/LocalDate;
    .restart local v11    # "i":I
    .restart local v14    # "side":F
    :cond_f
    move-object/from16 v47, v10

    move/from16 v48, v11

    move/from16 v41, v12

    move/from16 v42, v13

    move/from16 v44, v14

    .line 5118
    .end local v10    # "date":Ljava/time/LocalDate;
    .end local v11    # "i":I
    .end local v14    # "side":F
    .restart local v44    # "side":F
    .restart local v48    # "i":I
    :goto_8
    add-int/lit8 v11, v48, 0x1

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    move/from16 v12, v41

    move/from16 v13, v42

    move/from16 v14, v44

    .end local v48    # "i":I
    .restart local v11    # "i":I
    goto/16 :goto_2

    .line 5147
    .end local v11    # "i":I
    .end local v44    # "side":F
    .restart local v14    # "side":F
    :cond_10
    return-void
.end method
