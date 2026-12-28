.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4$1$2;->invoke$lambda$96$lambda$95$bend(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;F)Landroidx/compose/ui/Modifier;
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n113#2:5558\n113#2:5559\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1\n*L\n2124#1:5558\n2125#1:5559\n*E\n"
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
.field final synthetic $corePull$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $rimPull$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $side:F

.field final synthetic $trailPull$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(FLandroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$side:F

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$rimPull$delegate:Landroidx/compose/runtime/State;

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$trailPull$delegate:Landroidx/compose/runtime/State;

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$corePull$delegate:Landroidx/compose/runtime/State;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2117
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V
    .locals 6
    .param p1, "$this$graphicsLayer"    # Landroidx/compose/ui/graphics/GraphicsLayerScope;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2118
    nop

    .line 2119
    iget v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$side:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$rimPull$delegate:Landroidx/compose/runtime/State;

    invoke-static {v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$38(Landroidx/compose/runtime/State;)F

    move-result v0

    goto :goto_0

    .line 2120
    :cond_0
    iget v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$side:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$trailPull$delegate:Landroidx/compose/runtime/State;

    invoke-static {v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$40(Landroidx/compose/runtime/State;)F

    move-result v0

    goto :goto_0

    .line 2121
    :cond_1
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$corePull$delegate:Landroidx/compose/runtime/State;

    invoke-static {v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$39(Landroidx/compose/runtime/State;)F

    move-result v0

    .line 2118
    :goto_0
    nop

    .line 2123
    .local v0, "force":F
    iget v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$side:F

    cmpg-float v1, v2, v1

    if-nez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 2124
    .local v1, "middle":Z
    :goto_1
    iget v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$side:F

    neg-float v2, v2

    const/4 v3, 0x7

    .local v3, "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5558
    .local v4, "$i$f$getDp":I
    int-to-float v5, v3

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 2124
    .end local v3    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {p1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v3

    mul-float/2addr v2, v3

    mul-float/2addr v2, v0

    invoke-interface {p1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationX(F)V

    .line 2125
    if-eqz v1, :cond_3

    const/4 v2, 0x4

    .local v2, "$this$dp$iv":I
    const/4 v3, 0x0

    .line 5559
    .local v3, "$i$f$getDp":I
    int-to-float v4, v2

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .end local v2    # "$this$dp$iv":I
    .end local v3    # "$i$f$getDp":I
    goto :goto_2

    .line 2125
    :cond_3
    const/4 v2, 0x1

    .restart local v2    # "$this$dp$iv":I
    const/4 v3, 0x0

    .line 5559
    .restart local v3    # "$i$f$getDp":I
    int-to-float v4, v2

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    move v2, v4

    .line 2125
    .end local v2    # "$this$dp$iv":I
    .end local v3    # "$i$f$getDp":I
    :goto_2
    invoke-interface {p1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v2

    mul-float/2addr v2, v0

    invoke-interface {p1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 2126
    if-eqz v1, :cond_4

    const v2, 0x3d6147ae    # 0.055f

    goto :goto_3

    :cond_4
    const v2, 0x3dae147b    # 0.085f

    :goto_3
    mul-float/2addr v2, v0

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v2, v3, v2

    invoke-interface {p1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 2127
    if-eqz v1, :cond_5

    const v2, -0x421eb852    # -0.11f

    goto :goto_4

    :cond_5
    const v2, 0x3d8f5c29    # 0.07f

    :goto_4
    mul-float/2addr v2, v0

    add-float/2addr v2, v3

    invoke-interface {p1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 2128
    if-eqz v1, :cond_6

    const v2, 0x40266666    # 2.6f

    goto :goto_5

    :cond_6
    iget v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$side:F

    neg-float v2, v2

    const v3, 0x40a66666    # 5.2f

    mul-float/2addr v2, v3

    :goto_5
    mul-float/2addr v2, v0

    invoke-interface {p1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationZ(F)V

    .line 2129
    const/high16 v2, 0x41880000    # 17.0f

    mul-float/2addr v2, v0

    invoke-interface {p1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationX(F)V

    .line 2130
    iget v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$bend$1;->$side:F

    neg-float v2, v2

    mul-float/2addr v2, v0

    const/high16 v3, 0x41300000    # 11.0f

    mul-float/2addr v2, v3

    invoke-interface {p1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationY(F)V

    .line 2131
    return-void
.end method
