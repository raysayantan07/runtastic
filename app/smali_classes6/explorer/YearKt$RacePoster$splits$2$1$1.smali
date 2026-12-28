.class final Lexplorer/YearKt$RacePoster$splits$2$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RacePoster$splits$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Lexplorer/RaceKm;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RacePoster$splits$2$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,5557:1\n1#2:5558\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lexplorer/RaceKm;",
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
    c = "explorer.YearKt$RacePoster$splits$2$1$1"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $ref:Lexplorer/SessionRef;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lexplorer/SessionRef;Lexplorer/RaceBook;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/SessionRef;",
            "Lexplorer/RaceBook;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$RacePoster$splits$2$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RacePoster$splits$2$1$1;->$ref:Lexplorer/SessionRef;

    iput-object p2, p0, Lexplorer/YearKt$RacePoster$splits$2$1$1;->$book:Lexplorer/RaceBook;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance v0, Lexplorer/YearKt$RacePoster$splits$2$1$1;

    iget-object v1, p0, Lexplorer/YearKt$RacePoster$splits$2$1$1;->$ref:Lexplorer/SessionRef;

    iget-object v2, p0, Lexplorer/YearKt$RacePoster$splits$2$1$1;->$book:Lexplorer/RaceBook;

    invoke-direct {v0, v1, v2, p2}, Lexplorer/YearKt$RacePoster$splits$2$1$1;-><init>(Lexplorer/SessionRef;Lexplorer/RaceBook;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lexplorer/YearKt$RacePoster$splits$2$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RacePoster$splits$2$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lexplorer/RaceKm;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RacePoster$splits$2$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$RacePoster$splits$2$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$RacePoster$splits$2$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 4598
    iget v0, p0, Lexplorer/YearKt$RacePoster$splits$2$1$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .local p1, "$result":Ljava/lang/Object;
    iget-object v0, p0, Lexplorer/YearKt$RacePoster$splits$2$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    .line 4599
    .local v0, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v1, p0, Lexplorer/YearKt$RacePoster$splits$2$1$1;->$ref:Lexplorer/SessionRef;

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-object v3, p0, Lexplorer/YearKt$RacePoster$splits$2$1$1;->$book:Lexplorer/RaceBook;

    .line 5558
    .local v1, "it":Lexplorer/SessionRef;
    const/4 v4, 0x0

    .line 4599
    .local v4, "$i$a$-let-YearKt$RacePoster$splits$2$1$1$1":I
    nop

    .end local v0    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 5558
    const/4 v0, 0x0

    .line 4599
    .local v0, "$i$a$-runCatching-YearKt$RacePoster$splits$2$1$1$1$1":I
    invoke-virtual {v3}, Lexplorer/RaceBook;->getApp()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lexplorer/RecordedRunKt;->androidWorkoutCache(Landroid/content/Context;)Lexplorer/WorkoutCache;

    move-result-object v3

    invoke-virtual {v3, v1}, Lexplorer/WorkoutCache;->detail(Lexplorer/SessionRef;)Lexplorer/CalendarRead;

    move-result-object v3

    invoke-virtual {v3}, Lexplorer/CalendarRead;->getRun()Lexplorer/Run;

    move-result-object v3

    if-eqz v3, :cond_0

    move-object v1, v3

    .line 5558
    .local v1, "p0":Lexplorer/Run;
    const/4 v3, 0x0

    .line 4599
    .local v3, "$i$a$-let-YearKt$RacePoster$splits$2$1$1$1$1$1":I
    invoke-static {v1}, Lexplorer/YearKt;->access$raceKm(Lexplorer/Run;)Ljava/util/List;

    move-result-object v5

    .end local v1    # "p0":Lexplorer/Run;
    .end local v3    # "$i$a$-let-YearKt$RacePoster$splits$2$1$1$1$1$1":I
    goto :goto_0

    :cond_0
    move-object v5, v2

    .end local v0    # "$i$a$-runCatching-YearKt$RacePoster$splits$2$1$1$1$1":I
    :goto_0
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    move-object v2, v0

    :goto_2
    check-cast v2, Ljava/util/List;

    .end local v4    # "$i$a$-let-YearKt$RacePoster$splits$2$1$1$1":I
    nop

    :cond_2
    if-nez v2, :cond_3

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    :cond_3
    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
