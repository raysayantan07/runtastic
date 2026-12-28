.class final Lexplorer/YearKt$RaceShelf$2$3$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceShelf-uFdPcIQ(Lexplorer/RaceBook;FZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "explorer.YearKt$RaceShelf$2$3$2$1"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $direction$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $first:I

.field final synthetic $outgoing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pager:Landroidx/compose/foundation/pager/PagerState;

.field final synthetic $view:Landroid/view/View;

.field label:I


# direct methods
.method constructor <init>(ILandroidx/compose/foundation/pager/PagerState;Lexplorer/RaceBook;Landroid/view/View;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/foundation/pager/PagerState;",
            "Lexplorer/RaceBook;",
            "Landroid/view/View;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$RaceShelf$2$3$2$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$first:I

    iput-object p2, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$pager:Landroidx/compose/foundation/pager/PagerState;

    iput-object p3, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$book:Lexplorer/RaceBook;

    iput-object p4, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$view:Landroid/view/View;

    iput-object p5, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$direction$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p6, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$outgoing$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v8, Lexplorer/YearKt$RaceShelf$2$3$2$1;

    iget v1, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$first:I

    iget-object v2, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$pager:Landroidx/compose/foundation/pager/PagerState;

    iget-object v3, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$book:Lexplorer/RaceBook;

    iget-object v4, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$view:Landroid/view/View;

    iget-object v5, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$direction$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v6, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$outgoing$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lexplorer/YearKt$RaceShelf$2$3$2$1;-><init>(ILandroidx/compose/foundation/pager/PagerState;Lexplorer/RaceBook;Landroid/view/View;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RaceShelf$2$3$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RaceShelf$2$3$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$RaceShelf$2$3$2$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$RaceShelf$2$3$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 3968
    iget v0, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3969
    .local p1, "$result":Ljava/lang/Object;
    iget v0, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$first:I

    iget-object v1, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$pager:Landroidx/compose/foundation/pager/PagerState;

    invoke-virtual {v1}, Landroidx/compose/foundation/pager/PagerState;->getCurrentPage()I

    move-result v1

    add-int/2addr v0, v1

    .line 3970
    .local v0, "selected":I
    iget-object v1, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v1}, Lexplorer/RaceBook;->getYear()I

    move-result v1

    if-eq v1, v0, :cond_1

    iget-object v1, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$direction$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v2, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v2}, Lexplorer/RaceBook;->getYear()I

    move-result v2

    if-le v0, v2, :cond_0

    const/high16 v2, -0x40800000    # -1.0f

    goto :goto_0

    :cond_0
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    invoke-static {v1, v2}, Lexplorer/YearKt;->access$RaceShelf_uFdPcIQ$lambda$632(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v1, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$outgoing$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v2}, Lexplorer/RaceBook;->getYear()I

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$RaceShelf_uFdPcIQ$lambda$635(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V

    iget-object v1, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v1, v0}, Lexplorer/RaceBook;->setYear(I)V

    iget-object v1, p0, Lexplorer/YearKt$RaceShelf$2$3$2$1;->$view:Landroid/view/View;

    invoke-static {v1}, Lexplorer/YearKt;->access$selectionTick(Landroid/view/View;)V

    .line 3971
    .end local v0    # "selected":I
    :cond_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
