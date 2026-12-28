.class final Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$13$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $departing$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $i:I

.field final synthetic $page$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $periodJob$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $today$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(ILkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$i:I

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$periodJob$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$page$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p6, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$departing$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p7, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p8, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$view:Landroid/view/View;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 615
    invoke-virtual {p0}, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 11

    .line 615
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$periodJob$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$page$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$departing$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v5, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v6, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$view:Landroid/view/View;

    iget v7, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$4$2$1;->$i:I

    const/16 v9, 0x100

    const/4 v10, 0x0

    const/4 v8, 0x0

    invoke-static/range {v0 .. v10}, Lexplorer/YearKt$YearScreen$13$1;->invoke$lambda$115$movePeriod$default(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;IFILjava/lang/Object;)V

    return-void
.end method
