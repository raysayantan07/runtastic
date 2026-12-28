.class final Lexplorer/YearKt$YearScreen$unfoldWeek$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->YearScreen$unfoldWeek(Lexplorer/PreviewState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;Landroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;)V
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
    c = "explorer.YearKt$YearScreen$unfoldWeek$1"
    f = "Year.kt"
    i = {}
    l = {
        0x12d,
        0x12e
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $date:Ljava/time/LocalDate;

.field final synthetic $monday:Ljava/time/LocalDate;

.field final synthetic $sections:Landroidx/compose/foundation/pager/PagerState;

.field final synthetic $weekPager:Landroidx/compose/foundation/pager/PagerState;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;Ljava/time/LocalDate;Landroidx/compose/foundation/pager/PagerState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/pager/PagerState;",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Landroidx/compose/foundation/pager/PagerState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$YearScreen$unfoldWeek$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->$weekPager:Landroidx/compose/foundation/pager/PagerState;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->$monday:Ljava/time/LocalDate;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->$date:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->$sections:Landroidx/compose/foundation/pager/PagerState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v6, Lexplorer/YearKt$YearScreen$unfoldWeek$1;

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->$weekPager:Landroidx/compose/foundation/pager/PagerState;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->$monday:Ljava/time/LocalDate;

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->$date:Ljava/time/LocalDate;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->$sections:Landroidx/compose/foundation/pager/PagerState;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/YearKt$YearScreen$unfoldWeek$1;-><init>(Landroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;Ljava/time/LocalDate;Landroidx/compose/foundation/pager/PagerState;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 300
    iget v1, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 301
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->$weekPager:Landroidx/compose/foundation/pager/PagerState;

    sget-object v2, Ljava/time/temporal/ChronoUnit;->WEEKS:Ljava/time/temporal/ChronoUnit;

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->$monday:Ljava/time/LocalDate;

    check-cast v3, Ljava/time/temporal/Temporal;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->$date:Ljava/time/LocalDate;

    check-cast v4, Ljava/time/temporal/Temporal;

    invoke-virtual {v2, v3, v4}, Ljava/time/temporal/ChronoUnit;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)J

    move-result-wide v2

    long-to-int v2, v2

    add-int/lit16 v2, v2, 0x1450

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x1

    iput v3, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->label:I

    const/4 v3, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Landroidx/compose/foundation/pager/PagerState;->scrollToPage$default(Landroidx/compose/foundation/pager/PagerState;IFLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 300
    return-object v0

    .line 302
    :cond_0
    :goto_0
    iget-object v1, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->$sections:Landroidx/compose/foundation/pager/PagerState;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x2

    iput v2, p0, Lexplorer/YearKt$YearScreen$unfoldWeek$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x6

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Landroidx/compose/foundation/pager/PagerState;->animateScrollToPage$default(Landroidx/compose/foundation/pager/PagerState;IFLandroidx/compose/animation/core/AnimationSpec;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_1

    .line 300
    return-object v0

    .line 303
    :cond_1
    :goto_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
