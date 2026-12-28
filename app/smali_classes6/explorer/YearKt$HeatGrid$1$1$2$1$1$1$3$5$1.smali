.class final Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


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
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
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
.field final synthetic $data:Lexplorer/DayRuns;

.field final synthetic $date:Ljava/time/LocalDate;

.field final synthetic $previews:Lexplorer/PreviewState;

.field final synthetic $scatter:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $tile:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function0;Lexplorer/PreviewState;Ljava/time/LocalDate;Landroid/view/View;Lexplorer/DayRuns;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Float;",
            ">;",
            "Lexplorer/PreviewState;",
            "Ljava/time/LocalDate;",
            "Landroid/view/View;",
            "Lexplorer/DayRuns;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$scatter:Lkotlin/jvm/functions/Function0;

    iput-object p2, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$previews:Lexplorer/PreviewState;

    iput-object p3, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$date:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$view:Landroid/view/View;

    iput-object p5, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$data:Lexplorer/DayRuns;

    iput-object p6, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$tile:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 820
    invoke-virtual {p0}, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 10

    .line 821
    iget-object v0, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$scatter:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    const/4 v1, 0x1

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object v0, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$previews:Lexplorer/PreviewState;

    invoke-virtual {v0}, Lexplorer/PreviewState;->getPrevious()Ljava/time/LocalDate;

    move-result-object v0

    iget-object v2, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$date:Ljava/time/LocalDate;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 822
    iget-object v0, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$view:Landroid/view/View;

    invoke-static {v0}, Lexplorer/YearKt;->access$actionTap(Landroid/view/View;)V

    .line 823
    iget-object v0, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$previews:Lexplorer/PreviewState;

    new-instance v2, Lexplorer/PreviewTarget;

    iget-object v3, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$date:Ljava/time/LocalDate;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v4, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$data:Lexplorer/DayRuns;

    invoke-virtual {v4}, Lexplorer/DayRuns;->getRefs()Ljava/util/List;

    move-result-object v4

    iget-object v5, p0, Lexplorer/YearKt$HeatGrid$1$1$2$1$1$1$3$5$1;->$tile:Landroidx/compose/runtime/MutableState;

    invoke-interface {v5}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/compose/ui/geometry/Rect;

    new-instance v6, Lexplorer/Mark;

    sget-object v7, Lexplorer/ActivityKind;->Run:Lexplorer/ActivityKind;

    const/4 v8, 0x0

    const-string v9, ""

    invoke-direct {v6, v7, v1, v8, v9}, Lexplorer/Mark;-><init>(Lexplorer/ActivityKind;ZLjava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3, v4, v5, v6}, Lexplorer/PreviewTarget;-><init>(Ljava/time/LocalDate;Ljava/util/List;Landroidx/compose/ui/geometry/Rect;Lexplorer/Mark;)V

    invoke-virtual {v0, v2}, Lexplorer/PreviewState;->setTarget(Lexplorer/PreviewTarget;)V

    .line 825
    :cond_1
    return-void
.end method
