.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4$1$2;->invoke(Landroidx/compose/foundation/pager/PagerScope;ILandroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 6 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n57#2:5564\n57#2:5568\n57#2:5576\n61#2:5579\n60#3:5559\n70#3:5562\n60#3:5565\n60#3:5569\n53#3,3:5572\n60#3:5577\n70#3:5580\n53#3,3:5582\n22#4:5560\n22#4:5566\n22#4:5570\n22#4:5578\n113#5:5563\n113#5:5567\n113#5:5575\n30#6:5571\n30#6:5581\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1\n*L\n2201#1:5558\n2201#1:5561\n2205#1:5564\n2208#1:5568\n2209#1:5576\n2209#1:5579\n2201#1:5559\n2201#1:5562\n2205#1:5565\n2208#1:5569\n2208#1:5572,3\n2209#1:5577\n2209#1:5580\n2209#1:5582,3\n2201#1:5560\n2205#1:5566\n2208#1:5570\n2209#1:5578\n2201#1:5563\n2208#1:5567\n2209#1:5575\n2208#1:5571\n2209#1:5581\n*E\n"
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
.field final synthetic $foldRest:F

.field final synthetic $glow:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pause:Lexplorer/BreakDays;

.field final synthetic $rim:Lexplorer/CompletionRim;

.field final synthetic $turn:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(FLandroidx/compose/animation/core/Animatable;Lexplorer/BreakDays;Lexplorer/CompletionRim;Landroidx/compose/animation/core/Animatable;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lexplorer/BreakDays;",
            "Lexplorer/CompletionRim;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$foldRest:F

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$glow:Landroidx/compose/animation/core/Animatable;

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$pause:Lexplorer/BreakDays;

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$rim:Lexplorer/CompletionRim;

    iput-object p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$turn:Landroidx/compose/animation/core/Animatable;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2198
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 23
    .param p1, "$this$drawBehind"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    move-object/from16 v13, p1

    const-string v1, "$this$drawBehind"

    invoke-static {v13, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2199
    iget v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$foldRest:F

    const v2, 0x3f7d70a4    # 0.99f

    cmpl-float v1, v1, v2

    if-ltz v1, :cond_0

    return-void

    .line 2200
    :cond_0
    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$glow:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    const/4 v14, 0x2

    const-wide v15, 0xffffffffL

    const/16 v17, 0x20

    if-lez v1, :cond_2

    .line 2201
    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$pause:Lexplorer/BreakDays;

    if-nez v1, :cond_1

    iget-object v2, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$rim:Lexplorer/CompletionRim;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v1

    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v1

    invoke-static {v1}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v3

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    .local v4, "arg0$iv":J
    const/4 v1, 0x0

    .line 5558
    .local v1, "$i$f$getWidth-impl":I
    move-wide v6, v4

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5559
    .local v8, "$i$f$unpackFloat1":I
    shr-long v9, v6, v17

    long-to-int v9, v9

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5560
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5559
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat1":I
    nop

    .line 2201
    .end local v1    # "$i$f$getWidth-impl":I
    .end local v4    # "arg0$iv":J
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    .restart local v4    # "arg0$iv":J
    const/4 v1, 0x0

    .line 5561
    .local v1, "$i$f$getHeight-impl":I
    move-wide v6, v4

    .restart local v6    # "value$iv$iv":J
    const/4 v8, 0x0

    .line 5562
    .local v8, "$i$f$unpackFloat2":I
    and-long v10, v6, v15

    long-to-int v10, v10

    .local v10, "bits$iv$iv$iv":I
    const/4 v11, 0x0

    .line 5560
    .local v11, "$i$f$floatFromBits":I
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    .line 5562
    .end local v10    # "bits$iv$iv$iv":I
    .end local v11    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 2201
    .end local v1    # "$i$f$getHeight-impl":I
    .end local v4    # "arg0$iv":J
    const/4 v1, 0x1

    .local v1, "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5563
    .local v4, "$i$f$getDp":I
    int-to-float v5, v1

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 2201
    .end local v1    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {v13, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v6

    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$glow:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v7

    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$turn:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v8

    move v4, v9

    move v5, v10

    invoke-virtual/range {v2 .. v8}, Lexplorer/CompletionRim;->draw(Landroid/graphics/Canvas;FFFFF)V

    goto/16 :goto_0

    .line 2203
    :cond_1
    const-wide v1, 0xff39baffL

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v18

    .line 2204
    .local v18, "ice":J
    sget-object v1, Landroidx/compose/ui/graphics/Brush;->Companion:Landroidx/compose/ui/graphics/Brush$Companion;

    const/4 v2, 0x3

    new-array v2, v2, [Landroidx/compose/ui/graphics/Color;

    const/16 v9, 0xe

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-wide/from16 v3, v18

    invoke-static/range {v3 .. v10}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v3

    invoke-static {v3, v4}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const v5, 0x3e99999a    # 0.3f

    move-wide/from16 v3, v18

    invoke-static/range {v3 .. v10}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v3

    invoke-static {v3, v4}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-static/range {v18 .. v19}, Landroidx/compose/ui/graphics/Color;->box-impl(J)Landroidx/compose/ui/graphics/Color;

    move-result-object v3

    aput-object v3, v2, v14

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 2205
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0$iv":J
    const/4 v5, 0x0

    .line 5564
    .local v5, "$i$f$getWidth-impl":I
    move-wide v6, v3

    .restart local v6    # "value$iv$iv":J
    const/4 v8, 0x0

    .line 5565
    .local v8, "$i$f$unpackFloat1":I
    shr-long v9, v6, v17

    long-to-int v9, v9

    .restart local v9    # "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5566
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5565
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5564
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat1":I
    nop

    .line 2205
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getWidth-impl":I
    const v3, 0x3f1c28f6    # 0.61f

    mul-float/2addr v3, v9

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    .local v4, "arg0$iv":J
    const/4 v6, 0x0

    .line 5564
    .local v6, "$i$f$getWidth-impl":I
    move-wide v7, v4

    .local v7, "value$iv$iv":J
    const/4 v9, 0x0

    .line 5565
    .local v9, "$i$f$unpackFloat1":I
    shr-long v10, v7, v17

    long-to-int v10, v10

    .local v10, "bits$iv$iv$iv":I
    const/4 v11, 0x0

    .line 5566
    .restart local v11    # "$i$f$floatFromBits":I
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    .line 5565
    .end local v10    # "bits$iv$iv$iv":I
    .end local v11    # "$i$f$floatFromBits":I
    nop

    .line 5564
    .end local v7    # "value$iv$iv":J
    .end local v9    # "$i$f$unpackFloat1":I
    nop

    .line 2204
    .end local v4    # "arg0$iv":J
    .end local v6    # "$i$f$getWidth-impl":I
    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v5, 0x0

    move v4, v10

    invoke-static/range {v1 .. v7}, Landroidx/compose/ui/graphics/Brush$Companion;->horizontalGradient-8A-3gB4$default(Landroidx/compose/ui/graphics/Brush$Companion;Ljava/util/List;FFIILjava/lang/Object;)Landroidx/compose/ui/graphics/Brush;

    move-result-object v2

    .line 2205
    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$glow:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    const v3, 0x3eae147b    # 0.34f

    mul-float v7, v1, v3

    .line 2204
    const/16 v11, 0x76

    const/4 v12, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-AsUm42w$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Brush;JJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 2208
    .end local v18    # "ice":J
    :cond_2
    :goto_0
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getBlack-0d7_KjU()J

    move-result-wide v2

    const/4 v1, 0x6

    .restart local v1    # "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5567
    .local v4, "$i$f$getDp":I
    int-to-float v5, v1

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 2208
    .end local v1    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {v13, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v1

    iget v4, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$foldRest:F

    const/high16 v18, 0x3f800000    # 1.0f

    sub-float v4, v18, v4

    mul-float/2addr v4, v1

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .local v5, "arg0$iv":J
    const/4 v1, 0x0

    .line 5568
    .local v1, "$i$f$getWidth-impl":I
    move-wide v7, v5

    .restart local v7    # "value$iv$iv":J
    const/4 v9, 0x0

    .line 5569
    .restart local v9    # "$i$f$unpackFloat1":I
    shr-long v10, v7, v17

    long-to-int v10, v10

    .restart local v10    # "bits$iv$iv$iv":I
    const/4 v11, 0x0

    .line 5570
    .restart local v11    # "$i$f$floatFromBits":I
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    .line 5569
    .end local v10    # "bits$iv$iv$iv":I
    .end local v11    # "$i$f$floatFromBits":I
    nop

    .line 5568
    .end local v7    # "value$iv$iv":J
    .end local v9    # "$i$f$unpackFloat1":I
    nop

    .line 2208
    .end local v1    # "$i$f$getWidth-impl":I
    .end local v5    # "arg0$iv":J
    int-to-float v14, v14

    div-float/2addr v10, v14

    .local v10, "x$iv":F
    const/4 v1, 0x0

    .local v1, "y$iv":F
    const/4 v5, 0x0

    .line 5571
    .local v5, "$i$f$Offset":I
    const/4 v6, 0x0

    .line 5572
    .local v6, "$i$f$packFloats":I
    invoke-static {v10}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 5573
    .local v7, "v1$iv$iv":J
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v11, v9

    .line 5574
    .local v11, "v2$iv$iv":J
    shl-long v19, v7, v17

    and-long v21, v11, v15

    or-long v6, v19, v21

    .line 5571
    .end local v6    # "$i$f$packFloats":I
    .end local v7    # "v1$iv$iv":J
    .end local v11    # "v2$iv$iv":J
    invoke-static {v6, v7}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v5

    .line 2208
    .end local v1    # "y$iv":F
    .end local v5    # "$i$f$Offset":I
    .end local v10    # "x$iv":F
    const/16 v11, 0x78

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 2209
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getBlack-0d7_KjU()J

    move-result-wide v2

    const/4 v1, 0x6

    .local v1, "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5575
    .restart local v4    # "$i$f$getDp":I
    int-to-float v5, v1

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 2209
    .end local v1    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {v13, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v1

    iget v4, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$7$1;->$foldRest:F

    sub-float v18, v18, v4

    mul-float v4, v1, v18

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .local v5, "arg0$iv":J
    const/4 v1, 0x0

    .line 5576
    .local v1, "$i$f$getWidth-impl":I
    move-wide v7, v5

    .local v7, "value$iv$iv":J
    const/4 v9, 0x0

    .line 5577
    .restart local v9    # "$i$f$unpackFloat1":I
    shr-long v10, v7, v17

    long-to-int v10, v10

    .local v10, "bits$iv$iv$iv":I
    const/4 v11, 0x0

    .line 5578
    .local v11, "$i$f$floatFromBits":I
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    .line 5577
    .end local v10    # "bits$iv$iv$iv":I
    .end local v11    # "$i$f$floatFromBits":I
    nop

    .line 5576
    .end local v7    # "value$iv$iv":J
    .end local v9    # "$i$f$unpackFloat1":I
    nop

    .line 2209
    .end local v1    # "$i$f$getWidth-impl":I
    .end local v5    # "arg0$iv":J
    div-float/2addr v10, v14

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .restart local v5    # "arg0$iv":J
    const/4 v1, 0x0

    .line 5579
    .local v1, "$i$f$getHeight-impl":I
    move-wide v7, v5

    .restart local v7    # "value$iv$iv":J
    const/4 v9, 0x0

    .line 5580
    .local v9, "$i$f$unpackFloat2":I
    and-long v11, v7, v15

    long-to-int v11, v11

    .local v11, "bits$iv$iv$iv":I
    const/4 v12, 0x0

    .line 5578
    .local v12, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5580
    .end local v11    # "bits$iv$iv$iv":I
    .end local v12    # "$i$f$floatFromBits":I
    nop

    .line 5579
    .end local v7    # "value$iv$iv":J
    .end local v9    # "$i$f$unpackFloat2":I
    nop

    .line 2209
    .end local v1    # "$i$f$getHeight-impl":I
    .end local v5    # "arg0$iv":J
    move v1, v10

    .local v1, "x$iv":F
    move v5, v11

    .local v5, "y$iv":F
    const/4 v6, 0x0

    .line 5581
    .local v6, "$i$f$Offset":I
    const/4 v7, 0x0

    .line 5582
    .local v7, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5583
    .local v8, "v1$iv$iv":J
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    .line 5584
    .local v10, "v2$iv$iv":J
    shl-long v17, v8, v17

    and-long v14, v10, v15

    or-long v7, v17, v14

    .line 5581
    .end local v7    # "$i$f$packFloats":I
    .end local v8    # "v1$iv$iv":J
    .end local v10    # "v2$iv$iv":J
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v5

    .line 2209
    .end local v1    # "x$iv":F
    .end local v5    # "y$iv":F
    .end local v6    # "$i$f$Offset":I
    const/16 v11, 0x78

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 2210
    return-void
.end method
