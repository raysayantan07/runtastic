.class final Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$HeatGrid$1$1$2$1$1;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n113#2:5558\n113#2:5559\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1\n*L\n793#1:5558\n807#1:5559\n*E\n"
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
.field final synthetic $current:Z

.field final synthetic $dx:F

.field final synthetic $dy:F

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

.field final synthetic $h:F

.field final synthetic $index:I

.field final synthetic $lag:F

.field final synthetic $opacity$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scatter:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $targetRow:I

.field final synthetic $w:F


# direct methods
.method constructor <init>(ZIILandroidx/compose/animation/core/Animatable;Lkotlin/jvm/functions/Function0;FFFFFLandroidx/compose/runtime/State;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZII",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Float;",
            ">;FFFFF",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$current:Z

    iput p2, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$index:I

    iput p3, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$targetRow:I

    iput-object p4, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$fold:Landroidx/compose/animation/core/Animatable;

    iput-object p5, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$scatter:Lkotlin/jvm/functions/Function0;

    iput p6, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$lag:F

    iput p7, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$w:F

    iput p8, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$dx:F

    iput p9, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$h:F

    iput p10, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$dy:F

    iput-object p11, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$opacity$delegate:Landroidx/compose/runtime/State;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 792
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V
    .locals 10
    .param p1, "$this$graphicsLayer"    # Landroidx/compose/ui/graphics/GraphicsLayerScope;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 793
    iget-boolean v0, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$current:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    .local v0, "$this$dp$iv":I
    const/4 v1, 0x0

    .line 5558
    .local v1, "$i$f$getDp":I
    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 793
    .end local v0    # "$this$dp$iv":I
    .end local v1    # "$i$f$getDp":I
    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v0

    invoke-interface {p1, v0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setShadowElevation(F)V

    .line 796
    :cond_0
    iget v0, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$index:I

    iget v1, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$targetRow:I

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    if-ne v0, v1, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$fold:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v0}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    sub-float v0, v3, v0

    .line 797
    .local v0, "sectionFlight":F
    :goto_0
    iget-object v1, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$scatter:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget v4, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$lag:F

    sub-float/2addr v1, v4

    const/4 v4, 0x1

    int-to-float v4, v4

    iget v5, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$lag:F

    sub-float/2addr v4, v5

    div-float/2addr v1, v4

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    .line 799
    .local v1, "t":F
    mul-float v4, v1, v1

    .line 800
    .local v4, "q":F
    const v5, 0x3f90a3d7    # 1.13f

    mul-float/2addr v5, v1

    const/high16 v6, 0x40300000    # 2.75f

    sub-float/2addr v6, v5

    mul-float/2addr v6, v4

    const v5, 0x3d4ccccd    # 0.05f

    mul-float/2addr v5, v1

    sub-float/2addr v6, v5

    .line 801
    .local v6, "a":F
    iget v5, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$w:F

    iget v7, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$dx:F

    mul-float/2addr v5, v7

    mul-float/2addr v5, v6

    invoke-interface {p1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationX(F)V

    .line 802
    iget v5, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$h:F

    iget v7, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$dy:F

    mul-float/2addr v5, v7

    mul-float/2addr v5, v6

    invoke-interface {p1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 803
    iget v5, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$dx:F

    const/high16 v7, 0x43180000    # 152.0f

    mul-float/2addr v5, v7

    mul-float/2addr v5, v6

    invoke-interface {p1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationZ(F)V

    .line 804
    const v5, 0x3e6147ae    # 0.22f

    mul-float/2addr v5, v1

    add-float/2addr v5, v3

    const v7, 0x3f75c28f    # 0.96f

    mul-float/2addr v7, v4

    sub-float/2addr v5, v7

    invoke-static {v5, v2}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v5

    invoke-interface {p1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 805
    iget-boolean v5, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$current:Z

    if-eqz v5, :cond_2

    .line 806
    invoke-interface {p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getScaleX()F

    move-result v5

    const v7, 0x3f85c28f    # 1.045f

    mul-float/2addr v5, v7

    invoke-interface {p1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 807
    invoke-interface {p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getTranslationY()F

    move-result v5

    const/4 v7, 0x1

    .local v7, "$this$dp$iv":I
    const/4 v8, 0x0

    .line 5559
    .local v8, "$i$f$getDp":I
    int-to-float v9, v7

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v7

    .line 807
    .end local v7    # "$this$dp$iv":I
    .end local v8    # "$i$f$getDp":I
    invoke-interface {p1, v7}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v7

    sub-float/2addr v5, v7

    invoke-interface {p1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 809
    :cond_2
    invoke-interface {p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getScaleX()F

    move-result v5

    invoke-interface {p1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 811
    nop

    .line 812
    cmpl-float v3, v1, v3

    if-ltz v3, :cond_3

    goto :goto_1

    .line 813
    :cond_3
    iget v2, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$index:I

    iget v3, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$targetRow:I

    if-ne v2, v3, :cond_4

    iget-object v2, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$opacity$delegate:Landroidx/compose/runtime/State;

    invoke-static {v2}, Lexplorer/YearKt$HeatGrid$1$1$2$1$1;->access$invoke$lambda$12$lambda$11$lambda$5(Landroidx/compose/runtime/State;)F

    move-result v2

    iget-object v3, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$fold:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v3}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3

    const v5, 0x3f570a3d    # 0.84f

    sub-float/2addr v3, v5

    const v5, 0x3e19999a    # 0.15f

    div-float/2addr v3, v5

    invoke-static {v3}, Lexplorer/YearKt;->access$glassEase(F)F

    move-result v3

    mul-float/2addr v2, v3

    goto :goto_1

    .line 814
    :cond_4
    iget-object v2, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$1$1;->$opacity$delegate:Landroidx/compose/runtime/State;

    invoke-static {v2}, Lexplorer/YearKt$HeatGrid$1$1$2$1$1;->access$invoke$lambda$12$lambda$11$lambda$5(Landroidx/compose/runtime/State;)F

    move-result v2

    .line 811
    :goto_1
    invoke-interface {p1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setAlpha(F)V

    .line 816
    return-void
.end method
