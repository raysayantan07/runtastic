.class final Lexplorer/YearKt$GoalShelf$4$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->GoalShelf-942rkJo(Lexplorer/GoalBook;Ljava/util/List;FZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $grid$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pull$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $yJob$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$GoalShelf$4$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lexplorer/YearKt$GoalShelf$4$1;->$yJob$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lexplorer/YearKt$GoalShelf$4$1;->$grid$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lexplorer/YearKt$GoalShelf$4$1;->$pull$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 1116
    invoke-virtual {p0}, Lexplorer/YearKt$GoalShelf$4$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 4

    .line 1116
    iget-object v0, p0, Lexplorer/YearKt$GoalShelf$4$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lexplorer/YearKt$GoalShelf$4$1;->$yJob$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lexplorer/YearKt$GoalShelf$4$1;->$grid$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lexplorer/YearKt$GoalShelf$4$1;->$pull$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v0, v1, v2, v3}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$collapse(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;)V

    return-void
.end method
