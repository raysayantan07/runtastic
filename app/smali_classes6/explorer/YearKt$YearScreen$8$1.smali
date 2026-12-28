.class final Lexplorer/YearKt$YearScreen$8$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->YearScreen(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $expanded$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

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

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $sections:Landroidx/compose/foundation/pager/PagerState;

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableIntState;Lexplorer/PreviewState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;Landroidx/compose/foundation/pager/PagerState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Lexplorer/PreviewState;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroid/view/View;",
            "Landroidx/compose/foundation/pager/PagerState;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$8$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$8$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$8$1;->$kick$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$8$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$8$1;->$previews:Lexplorer/PreviewState;

    iput-object p6, p0, Lexplorer/YearKt$YearScreen$8$1;->$movement$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/YearKt$YearScreen$8$1;->$position$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p8, p0, Lexplorer/YearKt$YearScreen$8$1;->$view:Landroid/view/View;

    iput-object p9, p0, Lexplorer/YearKt$YearScreen$8$1;->$sections:Landroidx/compose/foundation/pager/PagerState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 318
    invoke-virtual {p0}, Lexplorer/YearKt$YearScreen$8$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 19

    .line 319
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/YearKt$YearScreen$8$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$YearScreen$lambda$99(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, v0, Lexplorer/YearKt$YearScreen$8$1;->$kick$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$YearScreen$lambda$103(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v1, v0, Lexplorer/YearKt$YearScreen$8$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$YearScreen$lambda$100(Landroidx/compose/runtime/MutableState;Z)V

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lexplorer/YearKt$YearScreen$8$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt;->access$YearScreen$lambda$87(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    iget-object v3, v0, Lexplorer/YearKt$YearScreen$8$1;->$previews:Lexplorer/PreviewState;

    iget-object v4, v0, Lexplorer/YearKt$YearScreen$8$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, v0, Lexplorer/YearKt$YearScreen$8$1;->$movement$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, v0, Lexplorer/YearKt$YearScreen$8$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v7, v0, Lexplorer/YearKt$YearScreen$8$1;->$position$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v8, v0, Lexplorer/YearKt$YearScreen$8$1;->$view:Landroid/view/View;

    const/16 v11, 0x80

    const/4 v12, 0x0

    const/4 v9, 0x1

    const/4 v10, 0x0

    invoke-static/range {v3 .. v12}, Lexplorer/YearKt;->YearScreen$glide$default(Lexplorer/PreviewState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;IFILjava/lang/Object;)V

    goto :goto_0

    :cond_1
    iget-object v13, v0, Lexplorer/YearKt$YearScreen$8$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lexplorer/YearKt$YearScreen$8$1$1;

    iget-object v2, v0, Lexplorer/YearKt$YearScreen$8$1;->$sections:Landroidx/compose/foundation/pager/PagerState;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lexplorer/YearKt$YearScreen$8$1$1;-><init>(Landroidx/compose/foundation/pager/PagerState;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v16, v1

    check-cast v16, Lkotlin/jvm/functions/Function2;

    const/16 v17, 0x3

    const/16 v18, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 320
    :goto_0
    return-void
.end method
