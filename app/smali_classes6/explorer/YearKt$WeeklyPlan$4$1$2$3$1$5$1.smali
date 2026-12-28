.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$5$1;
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
        "Landroidx/compose/ui/layout/LayoutCoordinates;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroidx/compose/ui/layout/LayoutCoordinates;",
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

.field final synthetic $date:Ljava/time/LocalDate;

.field final synthetic $i:I

.field final synthetic $isCurrent:Z

.field final synthetic $item:Lexplorer/WeekSession;


# direct methods
.method constructor <init>(ZLexplorer/TrainingBounds;ILjava/time/LocalDate;Lexplorer/WeekSession;)V
    .locals 1

    iput-boolean p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$5$1;->$isCurrent:Z

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$5$1;->$bounds:Lexplorer/TrainingBounds;

    iput p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$5$1;->$i:I

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$5$1;->$date:Ljava/time/LocalDate;

    iput-object p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$5$1;->$item:Lexplorer/WeekSession;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2176
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/layout/LayoutCoordinates;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$5$1;->invoke(Landroidx/compose/ui/layout/LayoutCoordinates;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/layout/LayoutCoordinates;)V
    .locals 7
    .param p1, "it"    # Landroidx/compose/ui/layout/LayoutCoordinates;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2176
    iget-boolean v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$5$1;->$isCurrent:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$5$1;->$bounds:Lexplorer/TrainingBounds;

    invoke-virtual {v0}, Lexplorer/TrainingBounds;->getRows()[Lkotlin/Triple;

    move-result-object v0

    iget v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$5$1;->$i:I

    new-instance v2, Lkotlin/Triple;

    iget-object v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$5$1;->$date:Ljava/time/LocalDate;

    invoke-static {p1}, Landroidx/compose/ui/layout/LayoutCoordinatesKt;->boundsInRoot(Landroidx/compose/ui/layout/LayoutCoordinates;)Landroidx/compose/ui/geometry/Rect;

    move-result-object v4

    invoke-static {}, Lexplorer/YearKt;->access$getTicketColors$p()Ljava/util/List;

    move-result-object v5

    iget-object v6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$5$1;->$item:Lexplorer/WeekSession;

    invoke-virtual {v6}, Lexplorer/WeekSession;->getType()I

    move-result v6

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-direct {v2, v3, v4, v5}, Lkotlin/Triple;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v2, v0, v1

    :cond_0
    return-void
.end method
