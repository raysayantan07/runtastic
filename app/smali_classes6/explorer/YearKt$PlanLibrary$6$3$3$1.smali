.class final Lexplorer/YearKt$PlanLibrary$6$3$3$1;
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
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$PlanLibrary$6$3$3$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n57#2:5558\n57#2:5561\n61#2:5564\n61#2:5567\n60#3:5559\n60#3:5562\n70#3:5565\n70#3:5568\n22#4:5560\n22#4:5563\n22#4:5566\n22#4:5569\n113#5:5570\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$PlanLibrary$6$3$3$1\n*L\n2628#1:5558\n2633#1:5561\n2634#1:5564\n2637#1:5567\n2628#1:5559\n2633#1:5562\n2634#1:5565\n2637#1:5568\n2628#1:5560\n2633#1:5563\n2634#1:5566\n2637#1:5569\n2642#1:5570\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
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
.field final synthetic $enter:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $flight:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $focus$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $i:I

.field final synthetic $violet:Z


# direct methods
.method constructor <init>(Landroidx/compose/animation/core/Animatable;ZLandroidx/compose/animation/core/Animatable;ILandroidx/compose/runtime/MutableIntState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;Z",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;I",
            "Landroidx/compose/runtime/MutableIntState;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$enter:Landroidx/compose/animation/core/Animatable;

    iput-boolean p2, p0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$violet:Z

    iput-object p3, p0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$flight:Landroidx/compose/animation/core/Animatable;

    iput p4, p0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$i:I

    iput-object p5, p0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$focus$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2627
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V
    .locals 18
    .param p1, "$this$graphicsLayer"    # Landroidx/compose/ui/graphics/GraphicsLayerScope;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "$this$graphicsLayer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2628
    const/4 v2, 0x1

    int-to-float v3, v2

    iget-object v4, v0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$enter:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v4}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    sub-float v4, v3, v4

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .local v5, "arg0$iv":J
    const/4 v7, 0x0

    .line 5558
    .local v7, "$i$f$getWidth-impl":I
    move-wide v8, v5

    .local v8, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5559
    .local v10, "$i$f$unpackFloat1":I
    const/16 v11, 0x20

    shr-long v12, v8, v11

    long-to-int v12, v12

    .local v12, "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5560
    .local v13, "$i$f$floatFromBits":I
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 5559
    .end local v12    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v8    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat1":I
    nop

    .line 2628
    .end local v5    # "arg0$iv":J
    .end local v7    # "$i$f$getWidth-impl":I
    mul-float/2addr v4, v12

    iget-boolean v5, v0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$violet:Z

    if-eqz v5, :cond_0

    const v5, -0x40733333    # -1.1f

    goto :goto_0

    :cond_0
    const v5, 0x3f8ccccd    # 1.1f

    :goto_0
    mul-float/2addr v4, v5

    invoke-interface {v1, v4}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationX(F)V

    .line 2629
    iget-object v4, v0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$flight:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v4}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    .line 2630
    .local v4, "p":F
    iget-boolean v5, v0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$violet:Z

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v5, :cond_1

    const/high16 v5, -0x40800000    # -1.0f

    goto :goto_1

    :cond_1
    move v5, v6

    .line 2631
    .local v5, "dir":F
    :goto_1
    iget-object v7, v0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$focus$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v7}, Lexplorer/YearKt;->access$PlanLibrary$lambda$321(Landroidx/compose/runtime/MutableIntState;)I

    move-result v7

    if-ltz v7, :cond_2

    iget-object v7, v0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$focus$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v7}, Lexplorer/YearKt;->access$PlanLibrary$lambda$321(Landroidx/compose/runtime/MutableIntState;)I

    move-result v7

    iget v8, v0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$i:I

    if-eq v7, v8, :cond_2

    move v7, v2

    goto :goto_2

    :cond_2
    const/4 v7, 0x0

    .line 2632
    .local v7, "tossed":Z
    :goto_2
    if-eqz v7, :cond_3

    .line 2633
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getTranslationX()F

    move-result v3

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v12

    .local v12, "arg0$iv":J
    const/4 v6, 0x0

    .line 5561
    .local v6, "$i$f$getWidth-impl":I
    move-wide v14, v12

    .local v14, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5562
    .restart local v10    # "$i$f$unpackFloat1":I
    shr-long v8, v14, v11

    long-to-int v8, v8

    .local v8, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5563
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5562
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v10    # "$i$f$unpackFloat1":I
    .end local v14    # "value$iv$iv":J
    nop

    .line 2633
    .end local v6    # "$i$f$getWidth-impl":I
    .end local v12    # "arg0$iv":J
    mul-float/2addr v8, v5

    const v6, 0x3fab851f    # 1.34f

    mul-float/2addr v8, v6

    mul-float/2addr v8, v4

    add-float/2addr v3, v8

    invoke-interface {v1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationX(F)V

    .line 2634
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v8

    .local v8, "arg0$iv":J
    const/4 v3, 0x0

    .line 5564
    .local v3, "$i$f$getHeight-impl":I
    move-wide v10, v8

    .local v10, "value$iv$iv":J
    const/4 v6, 0x0

    .line 5565
    .local v6, "$i$f$unpackFloat2":I
    const-wide v12, 0xffffffffL

    and-long/2addr v12, v10

    long-to-int v12, v12

    .local v12, "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5566
    .restart local v13    # "$i$f$floatFromBits":I
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 5565
    .end local v12    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5564
    .end local v6    # "$i$f$unpackFloat2":I
    .end local v10    # "value$iv$iv":J
    nop

    .line 2634
    .end local v3    # "$i$f$getHeight-impl":I
    .end local v8    # "arg0$iv":J
    mul-float/2addr v12, v5

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v12, v3

    mul-float/2addr v12, v4

    invoke-interface {v1, v12}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 2635
    const/high16 v3, 0x41880000    # 17.0f

    mul-float/2addr v3, v4

    iget-object v6, v0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$flight:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v6}, Landroidx/compose/animation/core/Animatable;->getVelocity()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    const v8, 0x3f333333    # 0.7f

    mul-float/2addr v6, v8

    add-float/2addr v3, v6

    mul-float/2addr v3, v5

    invoke-interface {v1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationZ(F)V

    goto :goto_3

    .line 2637
    :cond_3
    neg-float v8, v5

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v9

    .local v9, "arg0$iv":J
    const/4 v11, 0x0

    .line 5567
    .local v11, "$i$f$getHeight-impl":I
    move-wide v12, v9

    .local v12, "value$iv$iv":J
    const/4 v14, 0x0

    .line 5568
    .local v14, "$i$f$unpackFloat2":I
    move/from16 v17, v3

    const-wide v15, 0xffffffffL

    and-long v2, v12, v15

    long-to-int v2, v2

    .local v2, "bits$iv$iv$iv":I
    const/4 v3, 0x0

    .line 5569
    .local v3, "$i$f$floatFromBits":I
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    .line 5568
    .end local v2    # "bits$iv$iv$iv":I
    .end local v3    # "$i$f$floatFromBits":I
    nop

    .line 5567
    .end local v12    # "value$iv$iv":J
    .end local v14    # "$i$f$unpackFloat2":I
    nop

    .line 2637
    .end local v9    # "arg0$iv":J
    .end local v11    # "$i$f$getHeight-impl":I
    mul-float/2addr v8, v2

    const v2, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v8, v2

    mul-float/2addr v8, v4

    invoke-interface {v1, v8}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 2638
    const v2, 0x3ccccccd    # 0.025f

    mul-float/2addr v2, v4

    add-float/2addr v2, v6

    invoke-interface {v1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 2639
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getScaleX()F

    move-result v2

    invoke-interface {v1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 2640
    iget-object v2, v0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$enter:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v2}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    sub-float v3, v17, v2

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v3, v2

    iget-object v2, v0, Lexplorer/YearKt$PlanLibrary$6$3$3$1;->$flight:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v2}, Landroidx/compose/animation/core/Animatable;->getVelocity()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    mul-float/2addr v2, v5

    const v6, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, v6

    sub-float/2addr v3, v2

    invoke-interface {v1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationZ(F)V

    .line 2642
    :goto_3
    const/16 v2, 0x1d

    .local v2, "$this$dp$iv":I
    const/4 v3, 0x0

    .line 5570
    .local v3, "$i$f$getDp":I
    int-to-float v6, v2

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 2642
    .end local v2    # "$this$dp$iv":I
    .end local v3    # "$i$f$getDp":I
    invoke-static {v2}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v2

    check-cast v2, Landroidx/compose/ui/graphics/Shape;

    invoke-interface {v1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setShape(Landroidx/compose/ui/graphics/Shape;)V

    const/4 v2, 0x1

    invoke-interface {v1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setClip(Z)V

    .line 2643
    return-void
.end method
