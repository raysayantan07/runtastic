.class final Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;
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
.field final synthetic $book:Lexplorer/GoalBook;

.field final synthetic $expanded$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $i:I

.field final synthetic $kick$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $movement$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $position$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $previews:Lexplorer/PreviewState;

.field final synthetic $primary$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $races:Lexplorer/RaceBook;

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(ILexplorer/RaceBook;Lexplorer/GoalBook;Landroid/view/View;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lexplorer/PreviewState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lexplorer/RaceBook;",
            "Lexplorer/GoalBook;",
            "Landroid/view/View;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lexplorer/PreviewState;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            ")V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$i:I

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$races:Lexplorer/RaceBook;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$book:Lexplorer/GoalBook;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$view:Landroid/view/View;

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p6, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$kick$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p7, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$previews:Lexplorer/PreviewState;

    iput-object p9, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p10, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$movement$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p11, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$position$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 687
    invoke-virtual {p0}, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 12

    .line 688
    iget v0, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$i:I

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt;->access$YearScreen$lambda$87(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$kick$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$YearScreen$lambda$103(Landroidx/compose/runtime/MutableFloatState;F)V

    iget v0, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$i:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0
    invoke-static {}, Lexplorer/Achievements;->yearlySummary()Z
    move-result v0
    if-nez v0, :goto_0


    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$races:Lexplorer/RaceBook;

    invoke-virtual {v0, v2}, Lexplorer/RaceBook;->setSummary(Z)V

    goto :goto_0

    :cond_0
    iget v0, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$i:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$book:Lexplorer/GoalBook;

    invoke-virtual {v0}, Lexplorer/GoalBook;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$book:Lexplorer/GoalBook;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lexplorer/GoalBook;->open(I)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lexplorer/YearKt;->access$YearScreen$lambda$99(Landroidx/compose/runtime/MutableState;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$view:Landroid/view/View;

    invoke-static {v0}, Lexplorer/YearKt;->access$actionTap(Landroid/view/View;)V

    :cond_2
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$YearScreen$lambda$99(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    xor-int/2addr v1, v2

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$YearScreen$lambda$100(Landroidx/compose/runtime/MutableState;Z)V

    goto :goto_0

    .line 689
    :cond_3
    iget-object v2, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$previews:Lexplorer/PreviewState;

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$movement$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v6, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$position$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v7, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$view:Landroid/view/View;

    iget v8, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$2$1;->$i:I

    const/16 v10, 0x80

    const/4 v11, 0x0

    const/4 v9, 0x0

    invoke-static/range {v2 .. v11}, Lexplorer/YearKt;->YearScreen$glide$default(Lexplorer/PreviewState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;IFILjava/lang/Object;)V

    .line 690
    :goto_0
    return-void
.end method
