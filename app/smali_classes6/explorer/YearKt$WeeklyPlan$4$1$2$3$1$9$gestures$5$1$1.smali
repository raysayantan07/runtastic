.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/geometry/Offset;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0004\u0008\u0004\u0010\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroidx/compose/ui/geometry/Offset;",
        "invoke-k-4lQ0M",
        "(J)V"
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
.field final synthetic $date:Ljava/time/LocalDate;

.field final synthetic $days:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $detail:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/DayEdit;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $draft$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $editing:Z

.field final synthetic $i:I

.field final synthetic $item:Lexplorer/WeekSession;

.field final synthetic $save:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Lkotlin/jvm/functions/Function1;Ljava/time/LocalDate;Lexplorer/WeekSession;Ljava/util/List;ZLkotlin/jvm/functions/Function1;ILandroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/DayEdit;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/time/LocalDate;",
            "Lexplorer/WeekSession;",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Lkotlin/Unit;",
            ">;I",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$view:Landroid/view/View;

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$detail:Lkotlin/jvm/functions/Function1;

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$date:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$item:Lexplorer/WeekSession;

    iput-object p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$days:Ljava/util/List;

    iput-boolean p6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$editing:Z

    iput-object p7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$save:Lkotlin/jvm/functions/Function1;

    iput p8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$i:I

    iput-object p9, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2278
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->invoke-k-4lQ0M(J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-k-4lQ0M(J)V
    .locals 9
    .param p1, "it"    # J

    .line 2278
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$view:Landroid/view/View;

    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$detail:Lkotlin/jvm/functions/Function1;

    iget-object v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$date:Ljava/time/LocalDate;

    iget-object v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$item:Lexplorer/WeekSession;

    iget-object v4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$days:Ljava/util/List;

    iget-boolean v5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$editing:Z

    iget-object v6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$save:Lkotlin/jvm/functions/Function1;

    iget v7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$i:I

    iget-object v8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static/range {v0 .. v8}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$94$showEditor(Landroid/view/View;Lkotlin/jvm/functions/Function1;Ljava/time/LocalDate;Lexplorer/WeekSession;Ljava/util/List;ZLkotlin/jvm/functions/Function1;ILandroidx/compose/runtime/MutableState;)V

    return-void
.end method
