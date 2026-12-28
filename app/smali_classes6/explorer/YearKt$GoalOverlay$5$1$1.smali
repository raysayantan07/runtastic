.class final Lexplorer/YearKt$GoalOverlay$5$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$GoalOverlay$5;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalOverlay$5$1$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n113#2:5558\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalOverlay$5$1$1\n*L\n1470#1:5558\n*E\n"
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
.field final synthetic $motion:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $travel:F


# direct methods
.method constructor <init>(Landroidx/compose/animation/core/Animatable;F)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;F)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$GoalOverlay$5$1$1;->$motion:Landroidx/compose/animation/core/Animatable;

    iput p2, p0, Lexplorer/YearKt$GoalOverlay$5$1$1;->$travel:F

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1466
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$GoalOverlay$5$1$1;->invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V
    .locals 11
    .param p1, "$this$graphicsLayer"    # Landroidx/compose/ui/graphics/GraphicsLayerScope;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1467
    iget-object v0, p0, Lexplorer/YearKt$GoalOverlay$5$1$1;->$motion:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v0}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const/high16 v1, 0x3f400000    # 0.75f

    div-float/2addr v0, v1

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v0, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    .line 1468
    .local v0, "t":F
    iget-object v4, p0, Lexplorer/YearKt$GoalOverlay$5$1$1;->$motion:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v4}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    move-result v4

    sub-float/2addr v4, v1

    invoke-static {v4, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v1

    const/4 v4, 0x4

    int-to-float v4, v4

    mul-float/2addr v1, v4

    .line 1469
    .local v1, "p":F
    const v5, 0x3f0ccccd    # 0.55f

    cmpg-float v6, v0, v5

    if-gez v6, :cond_0

    div-float v6, v0, v5

    goto :goto_0

    :cond_0
    sub-float v6, v0, v5

    const v7, 0x3ee66666    # 0.45f

    div-float/2addr v6, v7

    .line 1470
    .local v6, "u":F
    :goto_0
    iget v7, p0, Lexplorer/YearKt$GoalOverlay$5$1$1;->$travel:F

    invoke-interface {p1, v7}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v7

    neg-float v7, v7

    const/4 v8, 0x2

    int-to-float v8, v8

    div-float/2addr v7, v8

    mul-float/2addr v4, v6

    const/4 v8, 0x1

    int-to-float v8, v8

    sub-float v9, v8, v6

    mul-float/2addr v4, v9

    cmpg-float v5, v0, v5

    if-gez v5, :cond_1

    const/16 v5, 0x48

    .local v5, "$this$dp$iv":I
    const/4 v9, 0x0

    .line 5558
    .local v9, "$i$f$getDp":I
    int-to-float v10, v5

    invoke-static {v10}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .end local v5    # "$this$dp$iv":I
    .end local v9    # "$i$f$getDp":I
    goto :goto_1

    .line 1470
    :cond_1
    const/16 v5, 0x2c

    .restart local v5    # "$this$dp$iv":I
    const/4 v9, 0x0

    .line 5558
    .restart local v9    # "$i$f$getDp":I
    int-to-float v10, v5

    invoke-static {v10}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v10

    move v5, v10

    .line 1470
    .end local v5    # "$this$dp$iv":I
    .end local v9    # "$i$f$getDp":I
    :goto_1
    invoke-interface {p1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v5

    mul-float/2addr v4, v5

    sub-float/2addr v7, v4

    sub-float v4, v8, v1

    mul-float/2addr v7, v4

    invoke-interface {p1, v7}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 1471
    const/16 v4, 0x168

    int-to-float v4, v4

    mul-float/2addr v4, v0

    invoke-interface {p1, v4}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationZ(F)V

    .line 1472
    const/16 v4, 0xc

    int-to-float v4, v4

    mul-float/2addr v4, v1

    mul-float/2addr v4, v1

    add-float/2addr v4, v8

    invoke-interface {p1, v4}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 1473
    invoke-interface {p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getScaleX()F

    move-result v4

    invoke-interface {p1, v4}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 1474
    const v4, 0x3fe66666    # 1.8f

    mul-float/2addr v4, v1

    sub-float/2addr v8, v4

    invoke-static {v8, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    invoke-interface {p1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setAlpha(F)V

    .line 1475
    return-void
.end method
