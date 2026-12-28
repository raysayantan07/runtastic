.class final Lexplorer/YearKt$RacePage$3$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RacePage(Lexplorer/RaceBook;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RacePage$3$1\n+ 2 Rect.kt\nandroidx/compose/ui/geometry/Rect\n+ 3 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 6 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 7 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n56#2:5558\n61#2:5562\n57#3:5559\n61#3:5563\n57#3:5569\n61#3:5573\n61#3:5574\n60#4:5560\n70#4:5564\n60#4:5567\n70#4:5571\n70#4:5575\n22#5:5561\n22#5:5565\n22#5:5568\n22#5:5572\n22#5:5576\n65#6:5566\n69#6:5570\n123#7:5577\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$RacePage$3$1\n*L\n4274#1:5558\n4275#1:5562\n4274#1:5559\n4275#1:5563\n4276#1:5569\n4277#1:5573\n4278#1:5574\n4274#1:5560\n4275#1:5564\n4276#1:5567\n4277#1:5571\n4278#1:5575\n4274#1:5561\n4275#1:5565\n4276#1:5568\n4277#1:5572\n4278#1:5576\n4276#1:5566\n4277#1:5570\n4279#1:5577\n*E\n"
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
.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $face:Landroid/graphics/Bitmap;

.field final synthetic $fromCard:Z

.field final synthetic $reveal:Landroidx/compose/animation/core/Animatable;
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
.method constructor <init>(ZLandroidx/compose/animation/core/Animatable;Lexplorer/RaceBook;Landroid/graphics/Bitmap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lexplorer/RaceBook;",
            "Landroid/graphics/Bitmap;",
            ")V"
        }
    .end annotation

    iput-boolean p1, p0, Lexplorer/YearKt$RacePage$3$1;->$fromCard:Z

    iput-object p2, p0, Lexplorer/YearKt$RacePage$3$1;->$reveal:Landroidx/compose/animation/core/Animatable;

    iput-object p3, p0, Lexplorer/YearKt$RacePage$3$1;->$book:Lexplorer/RaceBook;

    iput-object p4, p0, Lexplorer/YearKt$RacePage$3$1;->$face:Landroid/graphics/Bitmap;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4269
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$RacePage$3$1;->invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V
    .locals 19
    .param p1, "$this$graphicsLayer"    # Landroidx/compose/ui/graphics/GraphicsLayerScope;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "$this$graphicsLayer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4270
    iget-boolean v2, v0, Lexplorer/YearKt$RacePage$3$1;->$fromCard:Z

    const v3, 0x3ecccccd    # 0.4f

    if-eqz v2, :cond_0

    iget-object v2, v0, Lexplorer/YearKt$RacePage$3$1;->$reveal:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v2}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    sub-float/2addr v2, v3

    const v4, 0x3ea3d70a    # 0.32f

    div-float/2addr v2, v4

    invoke-static {v2}, Lexplorer/YearKt;->access$glassEase(F)F

    move-result v2

    goto :goto_0

    :cond_0
    iget-object v2, v0, Lexplorer/YearKt$RacePage$3$1;->$reveal:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v2}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    .line 4271
    .local v2, "p":F
    :goto_0
    iget-object v4, v0, Lexplorer/YearKt$RacePage$3$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v4}, Lexplorer/RaceBook;->getOrigin()Landroidx/compose/ui/geometry/Rect;

    move-result-object v4

    .line 4272
    .local v4, "origin":Landroidx/compose/ui/geometry/Rect;
    iget-boolean v5, v0, Lexplorer/YearKt$RacePage$3$1;->$fromCard:Z

    const/4 v6, 0x0

    const/4 v7, 0x2

    if-eqz v5, :cond_1

    iget-object v5, v0, Lexplorer/YearKt$RacePage$3$1;->$face:Landroid/graphics/Bitmap;

    if-eqz v5, :cond_1

    iget-object v5, v0, Lexplorer/YearKt$RacePage$3$1;->$reveal:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v5}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    sub-float/2addr v5, v3

    const v3, 0x3d3851ec    # 0.045f

    div-float/2addr v5, v3

    invoke-static {v5}, Lexplorer/YearKt;->access$glassEase(F)F

    move-result v3

    goto :goto_1

    :cond_1
    int-to-float v3, v7

    mul-float/2addr v3, v2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v3, v6, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    :goto_1
    invoke-interface {v1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setAlpha(F)V

    .line 4273
    sget-object v3, Landroidx/compose/ui/geometry/Rect;->Companion:Landroidx/compose/ui/geometry/Rect$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/geometry/Rect$Companion;->getZero()Landroidx/compose/ui/geometry/Rect;

    move-result-object v3

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-wide v8, 0xffffffffL

    const/4 v5, 0x1

    if-nez v3, :cond_2

    .line 4274
    int-to-float v3, v5

    sub-float v10, v3, v2

    const v11, 0x3f9ae148    # 1.21f

    mul-float/2addr v10, v11

    move-object v12, v4

    .local v12, "this_$iv":Landroidx/compose/ui/geometry/Rect;
    const/4 v13, 0x0

    .line 5558
    .local v13, "$i$f$getWidth":I
    invoke-virtual {v12}, Landroidx/compose/ui/geometry/Rect;->getRight()F

    move-result v14

    invoke-virtual {v12}, Landroidx/compose/ui/geometry/Rect;->getLeft()F

    move-result v15

    sub-float/2addr v14, v15

    .line 4274
    .end local v12    # "this_$iv":Landroidx/compose/ui/geometry/Rect;
    .end local v13    # "$i$f$getWidth":I
    mul-float/2addr v10, v14

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v12

    .local v12, "arg0$iv":J
    const/4 v14, 0x0

    .line 5559
    .local v14, "$i$f$getWidth-impl":I
    move-wide v15, v12

    .local v15, "value$iv$iv":J
    const/16 v17, 0x0

    .line 5560
    .local v17, "$i$f$unpackFloat1":I
    const/16 v18, 0x20

    shr-long v5, v15, v18

    long-to-int v5, v5

    .local v5, "bits$iv$iv$iv":I
    const/4 v6, 0x0

    .line 5561
    .local v6, "$i$f$floatFromBits":I
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 5560
    .end local v5    # "bits$iv$iv$iv":I
    .end local v6    # "$i$f$floatFromBits":I
    nop

    .line 5559
    .end local v15    # "value$iv$iv":J
    .end local v17    # "$i$f$unpackFloat1":I
    nop

    .line 4274
    .end local v12    # "arg0$iv":J
    .end local v14    # "$i$f$getWidth-impl":I
    div-float/2addr v10, v5

    add-float/2addr v10, v2

    invoke-interface {v1, v10}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 4275
    sub-float v5, v3, v2

    mul-float/2addr v5, v11

    move-object v6, v4

    .local v6, "this_$iv":Landroidx/compose/ui/geometry/Rect;
    const/4 v10, 0x0

    .line 5562
    .local v10, "$i$f$getHeight":I
    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getBottom()F

    move-result v11

    invoke-virtual {v6}, Landroidx/compose/ui/geometry/Rect;->getTop()F

    move-result v12

    sub-float/2addr v11, v12

    .line 4275
    .end local v6    # "this_$iv":Landroidx/compose/ui/geometry/Rect;
    .end local v10    # "$i$f$getHeight":I
    mul-float/2addr v5, v11

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v10

    .local v10, "arg0$iv":J
    const/4 v6, 0x0

    .line 5563
    .local v6, "$i$f$getHeight-impl":I
    move-wide v12, v10

    .local v12, "value$iv$iv":J
    const/4 v14, 0x0

    .line 5564
    .local v14, "$i$f$unpackFloat2":I
    move-wide v15, v10

    .end local v10    # "arg0$iv":J
    .local v15, "arg0$iv":J
    and-long v10, v12, v8

    long-to-int v10, v10

    .local v10, "bits$iv$iv$iv":I
    const/4 v11, 0x0

    .line 5565
    .local v11, "$i$f$floatFromBits":I
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    .line 5564
    .end local v10    # "bits$iv$iv$iv":I
    .end local v11    # "$i$f$floatFromBits":I
    nop

    .line 5563
    .end local v12    # "value$iv$iv":J
    .end local v14    # "$i$f$unpackFloat2":I
    nop

    .line 4275
    .end local v6    # "$i$f$getHeight-impl":I
    .end local v15    # "arg0$iv":J
    div-float/2addr v5, v10

    add-float/2addr v5, v2

    invoke-interface {v1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 4276
    invoke-virtual {v4}, Landroidx/compose/ui/geometry/Rect;->getCenter-F1C5BW0()J

    move-result-wide v5

    .local v5, "arg0$iv":J
    const/4 v10, 0x0

    .line 5566
    .local v10, "$i$f$getX-impl":I
    move-wide v11, v5

    .local v11, "value$iv$iv":J
    const/4 v13, 0x0

    .line 5567
    .local v13, "$i$f$unpackFloat1":I
    shr-long v14, v11, v18

    long-to-int v14, v14

    .local v14, "bits$iv$iv$iv":I
    const/4 v15, 0x0

    .line 5568
    .local v15, "$i$f$floatFromBits":I
    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    .line 5567
    .end local v14    # "bits$iv$iv$iv":I
    .end local v15    # "$i$f$floatFromBits":I
    nop

    .line 5566
    .end local v11    # "value$iv$iv":J
    .end local v13    # "$i$f$unpackFloat1":I
    nop

    .line 4276
    .end local v5    # "arg0$iv":J
    .end local v10    # "$i$f$getX-impl":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .restart local v5    # "arg0$iv":J
    const/4 v10, 0x0

    .line 5569
    .local v10, "$i$f$getWidth-impl":I
    move-wide v11, v5

    .restart local v11    # "value$iv$iv":J
    const/4 v13, 0x0

    .line 5567
    .restart local v13    # "$i$f$unpackFloat1":I
    shr-long v8, v11, v18

    long-to-int v8, v8

    .local v8, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5568
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5567
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5569
    .end local v11    # "value$iv$iv":J
    .end local v13    # "$i$f$unpackFloat1":I
    nop

    .line 4276
    .end local v5    # "arg0$iv":J
    .end local v10    # "$i$f$getWidth-impl":I
    int-to-float v5, v7

    div-float/2addr v8, v5

    sub-float/2addr v14, v8

    sub-float v6, v3, v2

    mul-float/2addr v14, v6

    invoke-interface {v1, v14}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationX(F)V

    .line 4277
    invoke-virtual {v4}, Landroidx/compose/ui/geometry/Rect;->getCenter-F1C5BW0()J

    move-result-wide v6

    .local v6, "arg0$iv":J
    const/4 v8, 0x0

    .line 5570
    .local v8, "$i$f$getY-impl":I
    move-wide v9, v6

    .local v9, "value$iv$iv":J
    const/4 v11, 0x0

    .line 5571
    .local v11, "$i$f$unpackFloat2":I
    const-wide v12, 0xffffffffL

    and-long v14, v9, v12

    move-wide v12, v14

    long-to-int v12, v12

    .local v12, "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5572
    .local v13, "$i$f$floatFromBits":I
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 5571
    .end local v12    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5570
    .end local v9    # "value$iv$iv":J
    .end local v11    # "$i$f$unpackFloat2":I
    nop

    .line 4277
    .end local v6    # "arg0$iv":J
    .end local v8    # "$i$f$getY-impl":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .restart local v6    # "arg0$iv":J
    const/4 v8, 0x0

    .line 5573
    .local v8, "$i$f$getHeight-impl":I
    move-wide v9, v6

    .restart local v9    # "value$iv$iv":J
    const/4 v11, 0x0

    .line 5571
    .restart local v11    # "$i$f$unpackFloat2":I
    const-wide v13, 0xffffffffL

    and-long/2addr v13, v9

    long-to-int v13, v13

    .local v13, "bits$iv$iv$iv":I
    const/4 v14, 0x0

    .line 5572
    .local v14, "$i$f$floatFromBits":I
    invoke-static {v13}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    .line 5571
    .end local v13    # "bits$iv$iv$iv":I
    .end local v14    # "$i$f$floatFromBits":I
    nop

    .line 5573
    .end local v9    # "value$iv$iv":J
    .end local v11    # "$i$f$unpackFloat2":I
    nop

    .line 4277
    .end local v6    # "arg0$iv":J
    .end local v8    # "$i$f$getHeight-impl":I
    div-float/2addr v13, v5

    sub-float/2addr v12, v13

    sub-float/2addr v3, v2

    mul-float/2addr v12, v3

    invoke-interface {v1, v12}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    goto :goto_2

    .line 4278
    :cond_2
    const/4 v3, 0x1

    int-to-float v5, v3

    sub-float/2addr v5, v2

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .restart local v6    # "arg0$iv":J
    const/4 v3, 0x0

    .line 5574
    .local v3, "$i$f$getHeight-impl":I
    move-wide v8, v6

    .local v8, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5575
    .local v10, "$i$f$unpackFloat2":I
    const-wide v11, 0xffffffffL

    and-long/2addr v11, v8

    long-to-int v11, v11

    .local v11, "bits$iv$iv$iv":I
    const/4 v12, 0x0

    .line 5576
    .local v12, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5575
    .end local v11    # "bits$iv$iv$iv":I
    .end local v12    # "$i$f$floatFromBits":I
    nop

    .line 5574
    .end local v8    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat2":I
    nop

    .line 4278
    .end local v3    # "$i$f$getHeight-impl":I
    .end local v6    # "arg0$iv":J
    mul-float/2addr v5, v11

    invoke-interface {v1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 4279
    :goto_2
    const/4 v3, 0x1

    int-to-float v5, v3

    sub-float/2addr v5, v2

    const/high16 v3, 0x41c00000    # 24.0f

    mul-float/2addr v5, v3

    const/4 v3, 0x0

    invoke-static {v5, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v3

    .local v3, "$this$dp$iv":F
    const/4 v5, 0x0

    .line 5577
    .local v5, "$i$f$getDp":I
    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 4279
    .end local v3    # "$this$dp$iv":F
    .end local v5    # "$i$f$getDp":I
    invoke-static {v3}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v3

    check-cast v3, Landroidx/compose/ui/graphics/Shape;

    invoke-interface {v1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setShape(Landroidx/compose/ui/graphics/Shape;)V

    const/4 v3, 0x1

    invoke-interface {v1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setClip(Z)V

    .line 4280
    return-void
.end method
