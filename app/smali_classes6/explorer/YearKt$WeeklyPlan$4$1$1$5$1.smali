.class final Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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

.field final synthetic $edit:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $editing:Z

.field final synthetic $jump$delegate:Landroidx/compose/runtime/MutableFloatState;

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

.field final synthetic $saving$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;ZLkotlin/jvm/functions/Function1;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$view:Landroid/view/View;

    iput-boolean p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$editing:Z

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$edit:Lkotlin/jvm/functions/Function1;

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$saving$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$save:Lkotlin/jvm/functions/Function1;

    iput-object p7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$jump$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 2003
    invoke-virtual {p0}, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 9

    .line 2004
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$view:Landroid/view/View;

    invoke-static {v0}, Lexplorer/YearKt;->access$actionTap(Landroid/view/View;)V

    .line 2005
    iget-boolean v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$editing:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$edit:Lkotlin/jvm/functions/Function1;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 2006
    :cond_0
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$saving$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$WeeklyPlan$lambda$299(Landroidx/compose/runtime/MutableState;Z)V

    .line 2007
    iget-object v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1$1;

    iget-object v4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$save:Lkotlin/jvm/functions/Function1;

    iget-object v5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$jump$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1;->$saving$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v8, 0x0

    move-object v3, v0

    invoke-direct/range {v3 .. v8}, Lexplorer/YearKt$WeeklyPlan$4$1$1$5$1$1;-><init>(Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 2017
    :goto_0
    return-void
.end method
