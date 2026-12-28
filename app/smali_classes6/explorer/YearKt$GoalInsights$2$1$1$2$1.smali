.class final Lexplorer/YearKt$GoalInsights$2$1$1$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$GoalInsights$2;->invoke(Landroidx/compose/foundation/pager/PagerScope;ILandroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalInsights$2$1$1$2$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 6 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 7 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 8 Offset.kt\nandroidx/compose/ui/geometry/Offset\n*L\n1#1,5557:1\n61#2:5558\n57#2:5562\n57#2:5571\n61#2:5585\n61#2:5595\n70#3:5559\n60#3:5563\n53#3,3:5568\n60#3:5572\n53#3,3:5574\n60#3:5583\n70#3:5586\n60#3:5588\n70#3:5591\n60#3:5593\n70#3:5596\n53#3,3:5604\n22#4:5560\n22#4:5564\n22#4:5573\n22#4:5584\n22#4:5589\n22#4:5594\n113#5:5561\n113#5:5565\n113#5:5566\n113#5:5597\n113#5:5598\n113#5:5599\n113#5:5600\n113#5:5601\n113#5:5602\n30#6:5567\n30#6:5603\n1573#7:5577\n1604#7,4:5578\n65#8:5582\n65#8:5587\n69#8:5590\n65#8:5592\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalInsights$2$1$1$2$1\n*L\n1689#1:5558\n1690#1:5562\n1693#1:5571\n1697#1:5585\n1699#1:5595\n1689#1:5559\n1690#1:5563\n1693#1:5568,3\n1693#1:5572\n1693#1:5574,3\n1697#1:5583\n1697#1:5586\n1698#1:5588\n1698#1:5591\n1699#1:5593\n1699#1:5596\n1692#1:5604,3\n1689#1:5560\n1690#1:5564\n1693#1:5573\n1697#1:5584\n1698#1:5589\n1699#1:5594\n1689#1:5561\n1690#1:5565\n1693#1:5566\n1701#1:5597\n1705#1:5598\n1706#1:5599\n1708#1:5600\n1709#1:5601\n1692#1:5602\n1693#1:5567\n1692#1:5603\n1695#1:5577\n1695#1:5578,4\n1697#1:5582\n1698#1:5587\n1698#1:5590\n1699#1:5592\n*E\n"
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
.field final synthetic $days:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $eta:Ljava/lang/Long;

.field final synthetic $scores:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $tint:J


# direct methods
.method constructor <init>(Ljava/util/List;Ljava/util/List;JLjava/lang/Long;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Double;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;J",
            "Ljava/lang/Long;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$scores:Ljava/util/List;

    iput-object p2, p0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$days:Ljava/util/List;

    iput-wide p3, p0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$tint:J

    iput-object p5, p0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$eta:Ljava/lang/Long;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method

.method private static final invoke$point(Landroidx/compose/ui/graphics/drawscope/DrawScope;FLjava/util/List;Ljava/lang/Long;FDJD)J
    .locals 13
    .param p0, "$this_Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;
    .param p1, "w"    # F
    .param p2, "days"    # Ljava/util/List;
    .param p3, "eta"    # Ljava/lang/Long;
    .param p4, "h"    # F
    .param p5, "low"    # D
    .param p7, "day"    # J
    .param p9, "v"    # D
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
            "F",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/lang/Long;",
            "FDJD)J"
        }
    .end annotation

    .line 1692
    move-object v0, p0

    const/4 v1, 0x5

    .local v1, "$this$dp$iv":I
    const/4 v2, 0x0

    .line 5602
    .local v2, "$i$f$getDp":I
    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1692
    .end local v1    # "$this$dp$iv":I
    .end local v2    # "$i$f$getDp":I
    invoke-interface {p0, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v1

    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    sub-long v2, p7, v2

    long-to-float v2, v2

    mul-float/2addr v2, p1

    if-eqz p3, :cond_0

    invoke-virtual/range {p3 .. p3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    goto :goto_0

    :cond_0
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    :goto_0
    invoke-static {p2}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x1

    invoke-static {v5, v6, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    long-to-float v3, v3

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    const/4 v2, 0x6

    .local v2, "$this$dp$iv":I
    const/4 v3, 0x0

    .line 5602
    .local v3, "$i$f$getDp":I
    int-to-float v4, v2

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 1692
    .end local v2    # "$this$dp$iv":I
    .end local v3    # "$i$f$getDp":I
    invoke-interface {p0, v2}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v2

    const/4 v3, 0x1

    int-to-double v3, v3

    sub-double v5, v3, p9

    sub-double v3, v3, p5

    div-double/2addr v5, v3

    double-to-float v3, v5

    mul-float v3, v3, p4

    add-float/2addr v2, v3

    .local v1, "x$iv":F
    .local v2, "y$iv":F
    const/4 v3, 0x0

    .line 5603
    .local v3, "$i$f$Offset":I
    const/4 v4, 0x0

    .line 5604
    .local v4, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    .line 5605
    .local v5, "v1$iv$iv":J
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 5606
    .local v7, "v2$iv$iv":J
    const/16 v9, 0x20

    shl-long v9, v5, v9

    const-wide v11, 0xffffffffL

    and-long/2addr v11, v7

    or-long v4, v9, v11

    .line 5603
    .end local v4    # "$i$f$packFloats":I
    .end local v5    # "v1$iv$iv":J
    .end local v7    # "v2$iv$iv":J
    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v1

    .line 1692
    .end local v1    # "x$iv":F
    .end local v2    # "y$iv":F
    .end local v3    # "$i$f$Offset":I
    return-wide v1
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1688
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 36
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    const-string v1, "$this$Canvas"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1689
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
    const-wide v16, 0xffffffffL

    and-long v7, v4, v16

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

    .line 1689
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getHeight-impl":I
    const/16 v1, 0xc

    .local v1, "$this$dp$iv":I
    const/4 v2, 0x0

    .line 5561
    .local v2, "$i$f$getDp":I
    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1689
    .end local v1    # "$this$dp$iv":I
    .end local v2    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v1

    sub-float v18, v7, v1

    .line 1690
    .local v18, "h":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v3, 0x0

    .line 5562
    .local v3, "$i$f$getWidth-impl":I
    move-wide v4, v1

    .restart local v4    # "value$iv$iv":J
    const/4 v6, 0x0

    .line 5563
    .local v6, "$i$f$unpackFloat1":I
    const/16 v19, 0x20

    shr-long v7, v4, v19

    long-to-int v7, v7

    .restart local v7    # "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5564
    .restart local v8    # "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5563
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5562
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat1":I
    nop

    .line 1690
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getWidth-impl":I
    const/16 v1, 0xa

    .local v1, "$this$dp$iv":I
    const/4 v2, 0x0

    .line 5565
    .restart local v2    # "$i$f$getDp":I
    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1690
    .end local v1    # "$this$dp$iv":I
    .end local v2    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v1

    sub-float v20, v7, v1

    .line 1691
    .local v20, "w":F
    iget-object v1, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$scores:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->minOrNull(Ljava/lang/Iterable;)Ljava/lang/Double;

    move-result-object v1

    const-wide/16 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    goto :goto_0

    :cond_0
    move-wide v4, v2

    :goto_0
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(DD)D

    move-result-wide v21

    .line 1693
    .local v21, "low":D
    const/4 v1, 0x0

    move v14, v1

    .local v14, "k":I
    :goto_1
    const/4 v1, 0x5

    if-ge v14, v1, :cond_2

    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v2

    if-nez v14, :cond_1

    const v1, 0x3ed70a3d    # 0.42f

    goto :goto_2

    :cond_1
    const v1, 0x3db851ec    # 0.09f

    :goto_2
    move v4, v1

    const/16 v8, 0xe

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v2

    const/4 v1, 0x6

    .restart local v1    # "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5566
    .local v4, "$i$f$getDp":I
    int-to-float v5, v1

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1693
    .end local v1    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v1

    int-to-float v4, v14

    mul-float v4, v4, v18

    const/4 v5, 0x4

    int-to-float v5, v5

    div-float/2addr v4, v5

    add-float/2addr v1, v4

    .local v1, "y$iv":F
    const/4 v4, 0x0

    .local v4, "x$iv":F
    const/4 v6, 0x0

    .line 5567
    .local v6, "$i$f$Offset":I
    const/4 v7, 0x0

    .line 5568
    .local v7, "$i$f$packFloats":I
    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5569
    .local v8, "v1$iv$iv":J
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    .line 5570
    .local v10, "v2$iv$iv":J
    shl-long v12, v8, v19

    and-long v23, v10, v16

    or-long v7, v12, v23

    .line 5567
    .end local v7    # "$i$f$packFloats":I
    .end local v8    # "v1$iv$iv":J
    .end local v10    # "v2$iv$iv":J
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v6

    .line 1693
    .end local v1    # "y$iv":F
    .end local v4    # "x$iv":F
    .end local v6    # "$i$f$Offset":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v8

    .local v8, "arg0$iv":J
    const/4 v1, 0x0

    .line 5571
    .local v1, "$i$f$getWidth-impl":I
    move-wide v10, v8

    .local v10, "value$iv$iv":J
    const/4 v4, 0x0

    .line 5572
    .local v4, "$i$f$unpackFloat1":I
    shr-long v12, v10, v19

    long-to-int v12, v12

    .local v12, "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5573
    .local v13, "$i$f$floatFromBits":I
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 5572
    .end local v12    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5571
    .end local v4    # "$i$f$unpackFloat1":I
    .end local v10    # "value$iv$iv":J
    nop

    .line 1693
    .end local v1    # "$i$f$getWidth-impl":I
    .end local v8    # "arg0$iv":J
    const/4 v1, 0x6

    .local v1, "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5566
    .local v4, "$i$f$getDp":I
    int-to-float v8, v1

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1693
    .end local v1    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v1

    int-to-float v4, v14

    mul-float v4, v4, v18

    div-float/2addr v4, v5

    add-float/2addr v1, v4

    .local v1, "y$iv":F
    move v4, v12

    .local v4, "x$iv":F
    const/4 v5, 0x0

    .line 5567
    .local v5, "$i$f$Offset":I
    const/4 v8, 0x0

    .line 5574
    .local v8, "$i$f$packFloats":I
    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    .line 5575
    .local v9, "v1$iv$iv":J
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v11

    int-to-long v11, v11

    .line 5576
    .local v11, "v2$iv$iv":J
    shl-long v23, v9, v19

    and-long v25, v11, v16

    or-long v8, v23, v25

    .line 5567
    .end local v8    # "$i$f$packFloats":I
    .end local v9    # "v1$iv$iv":J
    .end local v11    # "v2$iv$iv":J
    invoke-static {v8, v9}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v8

    .line 1693
    .end local v1    # "y$iv":F
    .end local v4    # "x$iv":F
    .end local v5    # "$i$f$Offset":I
    const/4 v1, 0x1

    .local v1, "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5566
    .local v4, "$i$f$getDp":I
    int-to-float v5, v1

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1693
    .end local v1    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v10

    const/16 v23, 0x1f0

    const/16 v24, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v1, p1

    move-wide v4, v6

    move-wide v6, v8

    move v8, v10

    move v9, v11

    move-object v10, v12

    move v11, v13

    move-object/from16 v12, v25

    move/from16 v13, v26

    move/from16 v25, v14

    .end local v14    # "k":I
    .local v25, "k":I
    move/from16 v14, v23

    move-object/from16 v15, v24

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    add-int/lit8 v14, v25, 0x1

    move-object/from16 v15, p1

    .end local v25    # "k":I
    .restart local v14    # "k":I
    goto/16 :goto_1

    :cond_2
    move/from16 v25, v14

    .line 1694
    .end local v14    # "k":I
    iget-object v1, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$days:Ljava/util/List;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    const/4 v15, 0x1

    xor-int/2addr v1, v15

    if-eqz v1, :cond_9

    .line 1695
    iget-object v1, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$days:Ljava/util/List;

    move-object v12, v1

    check-cast v12, Ljava/lang/Iterable;

    .local v12, "$this$mapIndexed$iv":Ljava/lang/Iterable;
    iget-object v13, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$scores:Ljava/util/List;

    iget-object v14, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$days:Ljava/util/List;

    iget-object v10, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$eta:Ljava/lang/Long;

    const/16 v23, 0x0

    .line 5577
    .local v23, "$i$f$mapIndexed":I
    new-instance v1, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v12, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .local v1, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v24, v12

    .local v24, "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    move-object v8, v1

    .end local v1    # "destination$iv$iv":Ljava/util/Collection;
    .local v8, "destination$iv$iv":Ljava/util/Collection;
    const/16 v25, 0x0

    .line 5578
    .local v25, "$i$f$mapIndexedTo":I
    const/4 v1, 0x0

    .line 5579
    .local v1, "index$iv$iv":I
    invoke-interface/range {v24 .. v24}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v26

    :goto_3
    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface/range {v26 .. v26}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v27

    .line 5580
    .local v27, "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v28, v1, 0x1

    .end local v1    # "index$iv$iv":I
    .local v28, "index$iv$iv":I
    if-gez v1, :cond_3

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_3
    move-object/from16 v2, v27

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v29

    .local v29, "d":J
    move v9, v1

    .local v9, "j":I
    const/16 v31, 0x0

    .line 1695
    .local v31, "$i$a$-mapIndexed-YearKt$GoalInsights$2$1$1$2$1$pts$1":I
    invoke-interface {v13, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v32

    move-object/from16 v1, p1

    move/from16 v2, v20

    move-object v3, v14

    move-object v4, v10

    move/from16 v5, v18

    move-wide/from16 v6, v21

    move-object v15, v8

    move/from16 v34, v9

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "j":I
    .local v15, "destination$iv$iv":Ljava/util/Collection;
    .local v34, "j":I
    move-wide/from16 v8, v29

    move-object/from16 v35, v10

    move-wide/from16 v10, v32

    invoke-static/range {v1 .. v11}, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->invoke$point(Landroidx/compose/ui/graphics/drawscope/DrawScope;FLjava/util/List;Ljava/lang/Long;FDJD)J

    move-result-wide v1

    .end local v29    # "d":J
    .end local v31    # "$i$a$-mapIndexed-YearKt$GoalInsights$2$1$1$2$1$pts$1":I
    .end local v34    # "j":I
    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Offset;->box-impl(J)Landroidx/compose/ui/geometry/Offset;

    move-result-object v1

    .line 5580
    invoke-interface {v15, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v8, v15

    move/from16 v1, v28

    move-object/from16 v10, v35

    const/16 v11, 0xa

    const/4 v15, 0x1

    goto :goto_3

    .line 5581
    .end local v15    # "destination$iv$iv":Ljava/util/Collection;
    .end local v27    # "item$iv$iv":Ljava/lang/Object;
    .end local v28    # "index$iv$iv":I
    .restart local v1    # "index$iv$iv":I
    .restart local v8    # "destination$iv$iv":Ljava/util/Collection;
    :cond_4
    move-object v15, v8

    .end local v1    # "index$iv$iv":I
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v24    # "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v25    # "$i$f$mapIndexedTo":I
    move-object v1, v15

    check-cast v1, Ljava/util/List;

    .line 5577
    nop

    .line 1695
    .end local v12    # "$this$mapIndexed$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$mapIndexed":I
    move-object v15, v1

    .line 1696
    .local v15, "pts":Ljava/util/List;
    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v14

    .line 1697
    .local v14, "area":Landroidx/compose/ui/graphics/Path;
    invoke-static {v15}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v3, 0x0

    .line 5582
    .local v3, "$i$f$getX-impl":I
    move-wide v4, v1

    .local v4, "value$iv$iv":J
    const/4 v6, 0x0

    .line 5583
    .local v6, "$i$f$unpackFloat1":I
    shr-long v7, v4, v19

    long-to-int v7, v7

    .local v7, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5584
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5583
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5582
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat1":I
    nop

    .line 1697
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getX-impl":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .restart local v1    # "arg0$iv":J
    const/4 v3, 0x0

    .line 5585
    .local v3, "$i$f$getHeight-impl":I
    move-wide v4, v1

    .restart local v4    # "value$iv$iv":J
    const/4 v6, 0x0

    .line 5586
    .local v6, "$i$f$unpackFloat2":I
    and-long v8, v4, v16

    long-to-int v8, v8

    .local v8, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5584
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5586
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5585
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat2":I
    nop

    .line 1697
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getHeight-impl":I
    invoke-interface {v14, v7, v8}, Landroidx/compose/ui/graphics/Path;->moveTo(FF)V

    .line 1698
    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v2}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v2

    .local v2, "p":J
    const/4 v4, 0x0

    .line 5587
    .local v4, "$i$f$getX-impl":I
    move-wide v5, v2

    .local v5, "value$iv$iv":J
    const/4 v7, 0x0

    .line 5588
    .local v7, "$i$f$unpackFloat1":I
    shr-long v8, v5, v19

    long-to-int v8, v8

    .restart local v8    # "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5589
    .restart local v9    # "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5588
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5587
    .end local v5    # "value$iv$iv":J
    .end local v7    # "$i$f$unpackFloat1":I
    nop

    .line 1698
    .end local v4    # "$i$f$getX-impl":I
    const/4 v4, 0x0

    .line 5590
    .local v4, "$i$f$getY-impl":I
    nop

    .restart local v5    # "value$iv$iv":J
    const/4 v7, 0x0

    .line 5591
    .local v7, "$i$f$unpackFloat2":I
    and-long v9, v5, v16

    long-to-int v9, v9

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5589
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5591
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5590
    .end local v5    # "value$iv$iv":J
    .end local v7    # "$i$f$unpackFloat2":I
    nop

    .line 1698
    .end local v4    # "$i$f$getY-impl":I
    invoke-interface {v14, v8, v9}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    .end local v2    # "p":J
    goto :goto_4

    .line 1699
    :cond_5
    invoke-static {v15}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v1

    .restart local v1    # "arg0$iv":J
    const/4 v3, 0x0

    .line 5592
    .local v3, "$i$f$getX-impl":I
    move-wide v4, v1

    .local v4, "value$iv$iv":J
    const/4 v6, 0x0

    .line 5593
    .local v6, "$i$f$unpackFloat1":I
    shr-long v7, v4, v19

    long-to-int v7, v7

    .local v7, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5594
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5593
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5592
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat1":I
    nop

    .line 1699
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getX-impl":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .restart local v1    # "arg0$iv":J
    const/4 v3, 0x0

    .line 5595
    .local v3, "$i$f$getHeight-impl":I
    move-wide v4, v1

    .restart local v4    # "value$iv$iv":J
    const/4 v6, 0x0

    .line 5596
    .local v6, "$i$f$unpackFloat2":I
    and-long v8, v4, v16

    long-to-int v8, v8

    .local v8, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5594
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5596
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5595
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat2":I
    nop

    .line 1699
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getHeight-impl":I
    invoke-interface {v14, v7, v8}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    invoke-interface {v14}, Landroidx/compose/ui/graphics/Path;->close()V

    .line 1700
    sget-object v23, Landroidx/compose/ui/graphics/Brush;->Companion:Landroidx/compose/ui/graphics/Brush$Companion;

    const/4 v1, 0x2

    new-array v1, v1, [Landroidx/compose/ui/graphics/Color;

    iget-wide v2, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$tint:J

    const/16 v8, 0xe

    const/4 v9, 0x0

    const v4, 0x3f051eb8    # 0.52f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v2 .. v9}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    iget-wide v4, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$tint:J

    const/16 v10, 0xe

    const/4 v11, 0x0

    const v6, 0x3c23d70a    # 0.01f

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v2

    const/16 v16, 0x1

    aput-object v2, v1, v16

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v24

    const/16 v28, 0xe

    const/16 v29, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    invoke-static/range {v23 .. v29}, Landroidx/compose/ui/graphics/Brush$Companion;->verticalGradient-8A-3gB4$default(Landroidx/compose/ui/graphics/Brush$Companion;Ljava/util/List;FFIILjava/lang/Object;)Landroidx/compose/ui/graphics/Brush;

    move-result-object v3

    const/16 v8, 0x3c

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object/from16 v1, p1

    move-object v2, v14

    invoke-static/range {v1 .. v9}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-GBMwjPU$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;Landroidx/compose/ui/graphics/Brush;FLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 1701
    const/4 v1, 0x1

    .local v1, "j":I
    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v13

    move v12, v1

    .end local v1    # "j":I
    .local v12, "j":I
    :goto_5
    if-ge v12, v13, :cond_6

    iget-wide v2, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$tint:J

    add-int/lit8 v1, v12, -0x1

    invoke-interface {v15, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v4

    invoke-interface {v15, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v6

    const/4 v1, 0x3

    .local v1, "$this$dp$iv":I
    const/4 v8, 0x0

    .line 5597
    .local v8, "$i$f$getDp":I
    int-to-float v9, v1

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1701
    .end local v1    # "$this$dp$iv":I
    .end local v8    # "$i$f$getDp":I
    move-object/from16 v11, p1

    invoke-interface {v11, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v8

    sget-object v1, Landroidx/compose/ui/graphics/StrokeCap;->Companion:Landroidx/compose/ui/graphics/StrokeCap$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/StrokeCap$Companion;->getRound-KaPHkGw()I

    move-result v9

    const/16 v17, 0x1e0

    const/16 v19, 0x0

    const/4 v10, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v1, p1

    move/from16 v11, v23

    move/from16 v23, v12

    .end local v12    # "j":I
    .local v23, "j":I
    move-object/from16 v12, v24

    move/from16 v24, v13

    move/from16 v13, v25

    move-object/from16 v25, v14

    .end local v14    # "area":Landroidx/compose/ui/graphics/Path;
    .local v25, "area":Landroidx/compose/ui/graphics/Path;
    move/from16 v14, v17

    move-object/from16 v16, v15

    .end local v15    # "pts":Ljava/util/List;
    .local v16, "pts":Ljava/util/List;
    move-object/from16 v15, v19

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    add-int/lit8 v12, v23, 0x1

    move-object/from16 v15, v16

    move/from16 v13, v24

    move-object/from16 v14, v25

    const/16 v16, 0x1

    .end local v23    # "j":I
    .restart local v12    # "j":I
    goto :goto_5

    .end local v16    # "pts":Ljava/util/List;
    .end local v25    # "area":Landroidx/compose/ui/graphics/Path;
    .restart local v14    # "area":Landroidx/compose/ui/graphics/Path;
    .restart local v15    # "pts":Ljava/util/List;
    :cond_6
    move/from16 v23, v12

    move-object/from16 v25, v14

    move-object/from16 v16, v15

    .line 1702
    .end local v12    # "j":I
    .end local v14    # "area":Landroidx/compose/ui/graphics/Path;
    .end local v15    # "pts":Ljava/util/List;
    .restart local v16    # "pts":Ljava/util/List;
    .restart local v25    # "area":Landroidx/compose/ui/graphics/Path;
    iget-object v1, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$eta:Ljava/lang/Long;

    if-eqz v1, :cond_8

    .line 1703
    iget-object v3, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$days:Ljava/util/List;

    iget-object v4, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$eta:Ljava/lang/Long;

    iget-object v1, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$eta:Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    move-object/from16 v1, p1

    move/from16 v2, v20

    move/from16 v5, v18

    move-wide/from16 v6, v21

    invoke-static/range {v1 .. v11}, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->invoke$point(Landroidx/compose/ui/graphics/drawscope/DrawScope;FLjava/util/List;Ljava/lang/Long;FDJD)J

    move-result-wide v14

    .line 1704
    .local v14, "end":J
    invoke-static/range {v16 .. v16}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v1

    invoke-static {v14, v15, v1, v2}, Landroidx/compose/ui/geometry/Offset;->minus-MK-Hz9U(JJ)J

    move-result-wide v1

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v1, v2, v3}, Landroidx/compose/ui/geometry/Offset;->div-tuRUvjQ(JF)J

    move-result-wide v12

    .line 1705
    .local v12, "delta":J
    const/4 v1, 0x0

    move v11, v1

    .local v11, "j":I
    :goto_6
    const/16 v10, 0xa

    if-ge v11, v10, :cond_7

    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v2

    invoke-static/range {v16 .. v16}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v4

    int-to-float v1, v11

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v1, v6

    invoke-static {v12, v13, v1}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v7

    invoke-static {v4, v5, v7, v8}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v4

    invoke-static/range {v16 .. v16}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v7

    int-to-float v1, v11

    mul-float/2addr v1, v6

    const/4 v9, 0x1

    int-to-float v6, v9

    add-float/2addr v1, v6

    invoke-static {v12, v13, v1}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v9

    invoke-static {v7, v8, v9, v10}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v6

    const/4 v1, 0x2

    .restart local v1    # "$this$dp$iv":I
    const/4 v8, 0x0

    .line 5598
    .restart local v8    # "$i$f$getDp":I
    int-to-float v9, v1

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1705
    .end local v1    # "$this$dp$iv":I
    .end local v8    # "$i$f$getDp":I
    move-object/from16 v10, p1

    invoke-interface {v10, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v8

    sget-object v1, Landroidx/compose/ui/graphics/StrokeCap;->Companion:Landroidx/compose/ui/graphics/StrokeCap$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/StrokeCap$Companion;->getRound-KaPHkGw()I

    move-result v9

    const/16 v17, 0x1e0

    const/16 v19, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v1, p1

    const/16 v28, 0x1

    const/16 v29, 0xa

    move-object/from16 v10, v23

    move/from16 v23, v11

    .end local v11    # "j":I
    .restart local v23    # "j":I
    move/from16 v11, v24

    move-wide/from16 v30, v12

    .end local v12    # "delta":J
    .local v30, "delta":J
    move-object/from16 v12, v26

    move/from16 v13, v27

    move-wide/from16 v26, v14

    .end local v14    # "end":J
    .local v26, "end":J
    move/from16 v14, v17

    move-object/from16 v15, v19

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    add-int/lit8 v11, v23, 0x1

    move-wide/from16 v14, v26

    move-wide/from16 v12, v30

    .end local v23    # "j":I
    .restart local v11    # "j":I
    goto :goto_6

    .end local v26    # "end":J
    .end local v30    # "delta":J
    .restart local v12    # "delta":J
    .restart local v14    # "end":J
    :cond_7
    move/from16 v23, v11

    move-wide/from16 v30, v12

    move-wide/from16 v26, v14

    .line 1706
    .end local v11    # "j":I
    .end local v12    # "delta":J
    .end local v14    # "end":J
    .restart local v26    # "end":J
    .restart local v30    # "delta":J
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v2

    const/4 v1, 0x4

    .restart local v1    # "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5599
    .local v4, "$i$f$getDp":I
    int-to-float v5, v1

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1706
    .end local v1    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    move-object/from16 v13, p1

    invoke-interface {v13, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v4

    const/16 v11, 0x78

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    move-wide/from16 v5, v26

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_7

    .line 1702
    .end local v26    # "end":J
    .end local v30    # "delta":J
    :cond_8
    move-object/from16 v13, p1

    .line 1708
    :goto_7
    iget-wide v2, v0, Lexplorer/YearKt$GoalInsights$2$1$1$2$1;->$tint:J

    const/4 v1, 0x5

    .restart local v1    # "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5600
    .restart local v4    # "$i$f$getDp":I
    int-to-float v5, v1

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1708
    .end local v1    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {v13, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v4

    invoke-static/range {v16 .. v16}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v5

    const/16 v11, 0x78

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 1709
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getBlack-0d7_KjU()J

    move-result-wide v2

    const/4 v1, 0x2

    .restart local v1    # "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5601
    .restart local v4    # "$i$f$getDp":I
    int-to-float v5, v1

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 1709
    .end local v1    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {v13, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v4

    invoke-static/range {v16 .. v16}, Lkotlin/collections/CollectionsKt;->last(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v5

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_8

    .line 1694
    .end local v16    # "pts":Ljava/util/List;
    .end local v25    # "area":Landroidx/compose/ui/graphics/Path;
    :cond_9
    move-object/from16 v13, p1

    .line 1711
    :goto_8
    return-void
.end method
