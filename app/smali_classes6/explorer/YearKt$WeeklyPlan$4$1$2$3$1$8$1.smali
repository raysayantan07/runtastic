.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$8$1;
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
        "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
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
.field final synthetic $charge$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $manualDone$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $ripple:Landroidx/compose/animation/core/Animatable;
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
.method constructor <init>(Landroidx/compose/animation/core/Animatable;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$8$1;->$ripple:Landroidx/compose/animation/core/Animatable;

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$8$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$8$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2210
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$8$1;->invoke(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V
    .locals 10
    .param p1, "$this$drawWithContent"    # Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    const-string v0, "$this$drawWithContent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2211
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    .line 2212
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$8$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$28(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_0

    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$8$1;->$ripple:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v0}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_1

    .line 2213
    :cond_0
    move-object v1, p1

    check-cast v1, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$8$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$28(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v2

    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$8$1;->$ripple:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v0}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v3

    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$8$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$25(Landroidx/compose/runtime/MutableState;)Z

    move-result v0

    xor-int/lit8 v4, v0, 0x1

    const/16 v8, 0x38

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v9}, Lexplorer/YearKt;->ticketWave$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;FFZFFZILjava/lang/Object;)V

    .line 2215
    :cond_1
    return-void
.end method
