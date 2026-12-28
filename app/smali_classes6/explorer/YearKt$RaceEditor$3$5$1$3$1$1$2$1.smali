.class final Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n1374#2:5558\n1460#2,5:5559\n774#2:5564\n865#2,2:5565\n1869#2,2:5567\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1\n*L\n4565#1:5558\n4565#1:5559,5\n4566#1:5564\n4566#1:5565,2\n4566#1:5567,2\n*E\n"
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
    c = "explorer.YearKt$RaceEditor$3$5$1$3$1$1$2$1"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $f:Lexplorer/Finish;

.field final synthetic $original:Lexplorer/Finish;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lexplorer/RaceBook;Lexplorer/Finish;Lexplorer/Finish;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/RaceBook;",
            "Lexplorer/Finish;",
            "Lexplorer/Finish;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->$book:Lexplorer/RaceBook;

    iput-object p2, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->$f:Lexplorer/Finish;

    iput-object p3, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->$original:Lexplorer/Finish;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->$book:Lexplorer/RaceBook;

    iget-object v2, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->$f:Lexplorer/Finish;

    iget-object v3, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->$original:Lexplorer/Finish;

    invoke-direct {v0, v1, v2, v3, p2}, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;-><init>(Lexplorer/RaceBook;Lexplorer/Finish;Lexplorer/Finish;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 4562
    iget v0, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .local p1, "$result":Ljava/lang/Object;
    iget-object v0, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    .line 4563
    .local v0, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->$book:Lexplorer/RaceBook;

    iget-object v2, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->$f:Lexplorer/Finish;

    invoke-virtual {v1, v2}, Lexplorer/RaceBook;->store(Lexplorer/Finish;)V

    .line 4564
    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->$original:Lexplorer/Finish;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->$book:Lexplorer/RaceBook;

    iget-object v2, p0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;->$original:Lexplorer/Finish;

    .end local v0    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    const/4 v0, 0x0

    .line 4565
    .local v0, "$i$a$-runCatching-YearKt$RaceEditor$3$5$1$3$1$1$2$1$1":I
    invoke-virtual {v1}, Lexplorer/RaceBook;->read()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$flatMap$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 5558
    .local v4, "$i$f$flatMap":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v3, "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    .local v5, "destination$iv$iv":Ljava/util/Collection;
    const/4 v6, 0x0

    .line 5559
    .local v6, "$i$f$flatMapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .end local v3    # "$this$flatMapTo$iv$iv":Ljava/lang/Iterable;
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 5560
    .local v3, "element$iv$iv":Ljava/lang/Object;
    move-object v8, v3

    check-cast v8, Lexplorer/Finish;

    .local v8, "it":Lexplorer/Finish;
    const/4 v9, 0x0

    .line 4565
    .local v9, "$i$a$-flatMap-YearKt$RaceEditor$3$5$1$3$1$1$2$1$1$used$1":I
    invoke-virtual {v8}, Lexplorer/Finish;->getPhotos()Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/util/Collection;

    invoke-virtual {v8}, Lexplorer/Finish;->getBib()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    .line 5560
    .end local v8    # "it":Lexplorer/Finish;
    .end local v9    # "$i$a$-flatMap-YearKt$RaceEditor$3$5$1$3$1$1$2$1$1$used$1":I
    move-object v8, v10

    .line 5561
    .local v8, "list$iv$iv":Ljava/lang/Iterable;
    invoke-static {v5, v8}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    .end local v8    # "list$iv$iv":Ljava/lang/Iterable;
    goto :goto_0

    .line 5563
    .end local v3    # "element$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$i$f$flatMapTo":I
    move-object v3, v5

    check-cast v3, Ljava/util/List;

    .line 5558
    nop

    .end local v4    # "$i$f$flatMap":I
    check-cast v3, Ljava/lang/Iterable;

    .line 4565
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v3

    .line 4566
    .local v3, "used":Ljava/util/Set;
    invoke-virtual {v2}, Lexplorer/Finish;->getPhotos()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    invoke-virtual {v2}, Lexplorer/Finish;->getBib()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 5564
    .local v4, "$i$f$filter":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v2, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .restart local v5    # "destination$iv$iv":Ljava/util/Collection;
    const/4 v6, 0x0

    .line 5565
    .local v6, "$i$f$filterTo":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .end local v2    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_1
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .local v2, "element$iv$iv":Ljava/lang/Object;
    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    .local v8, "it":Ljava/lang/String;
    const/4 v9, 0x0

    .line 4566
    .local v9, "$i$a$-filter-YearKt$RaceEditor$3$5$1$3$1$1$2$1$1$1":I
    invoke-interface {v3, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_2

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    const/4 v10, 0x1

    goto :goto_2

    .end local v8    # "it":Ljava/lang/String;
    :cond_2
    const/4 v10, 0x0

    .line 5565
    .end local v9    # "$i$a$-filter-YearKt$RaceEditor$3$5$1$3$1$1$2$1$1$1":I
    :goto_2
    if-eqz v10, :cond_1

    invoke-interface {v5, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 5566
    .end local v2    # "element$iv$iv":Ljava/lang/Object;
    .end local v3    # "used":Ljava/util/Set;
    :cond_3
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$i$f$filterTo":I
    move-object v2, v5

    check-cast v2, Ljava/util/List;

    .line 5564
    nop

    .end local v4    # "$i$f$filter":I
    check-cast v2, Ljava/lang/Iterable;

    .line 4566
    .local v2, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 5567
    .local v3, "$i$f$forEach":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .end local v2    # "$this$forEach$iv":Ljava/lang/Iterable;
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .local v2, "element$iv":Ljava/lang/Object;
    move-object v5, v2

    check-cast v5, Ljava/lang/String;

    .local v5, "it":Ljava/lang/String;
    const/4 v6, 0x0

    .line 4566
    .local v6, "$i$a$-forEach-YearKt$RaceEditor$3$5$1$3$1$1$2$1$1$2":I
    new-instance v7, Ljava/io/File;

    invoke-virtual {v1}, Lexplorer/RaceBook;->getDir()Ljava/io/File;

    move-result-object v8

    invoke-direct {v7, v8, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->delete()Z

    .line 5567
    nop

    .end local v2    # "element$iv":Ljava/lang/Object;
    .end local v5    # "it":Ljava/lang/String;
    .end local v6    # "$i$a$-forEach-YearKt$RaceEditor$3$5$1$3$1$1$2$1$1$2":I
    goto :goto_3

    .line 5568
    :cond_4
    nop

    .line 4567
    .end local v3    # "$i$f$forEach":I
    nop

    .end local v0    # "$i$a$-runCatching-YearKt$RaceEditor$3$5$1$3$1$1$2$1$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 4564
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4568
    :cond_5
    :goto_4
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
