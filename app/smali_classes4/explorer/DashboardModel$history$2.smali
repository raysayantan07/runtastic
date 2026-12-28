.class final Lexplorer/DashboardModel$history$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "DashboardModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/DashboardModel;->history()V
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
    value = "SMAP\nDashboardModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DashboardModel.kt\nexplorer/DashboardModel$history$2\n+ 2 StateFlow.kt\nkotlinx/coroutines/flow/StateFlowKt\n*L\n1#1,132:1\n230#2,5:133\n*S KotlinDebug\n*F\n+ 1 DashboardModel.kt\nexplorer/DashboardModel$history$2\n*L\n99#1:133,5\n*E\n"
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
    c = "explorer.DashboardModel$history$2"
    f = "DashboardModel.kt"
    i = {}
    l = {
        0x5a
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field label:I

.field final synthetic this$0:Lexplorer/DashboardModel;


# direct methods
.method constructor <init>(Lexplorer/DashboardModel;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/DashboardModel;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/DashboardModel$history$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/DashboardModel$history$2;->this$0:Lexplorer/DashboardModel;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2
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

    new-instance v0, Lexplorer/DashboardModel$history$2;

    iget-object v1, p0, Lexplorer/DashboardModel$history$2;->this$0:Lexplorer/DashboardModel;

    invoke-direct {v0, v1, p2}, Lexplorer/DashboardModel$history$2;-><init>(Lexplorer/DashboardModel;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/DashboardModel$history$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/DashboardModel$history$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/DashboardModel$history$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/DashboardModel$history$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 88
    iget v2, v1, Lexplorer/DashboardModel$history$2;->label:I

    const-string v3, "History"

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    :try_start_0
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v2

    goto :goto_0

    .line 99
    :catchall_0
    move-exception v0

    goto/16 :goto_5

    .line 96
    :catch_0
    move-exception v0

    goto :goto_1

    .line 91
    :catch_1
    move-exception v0

    goto/16 :goto_3

    .line 88
    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .line 89
    .restart local v2    # "$result":Ljava/lang/Object;
    nop

    .line 90
    :try_start_1
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lexplorer/DashboardModel$history$2$1;

    iget-object v6, v1, Lexplorer/DashboardModel$history$2;->this$0:Lexplorer/DashboardModel;

    const/4 v7, 0x0

    invoke-direct {v5, v6, v7}, Lexplorer/DashboardModel$history$2$1;-><init>(Lexplorer/DashboardModel;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    const/4 v7, 0x1

    iput v7, v1, Lexplorer/DashboardModel$history$2;->label:I

    invoke-static {v4, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v3, v0, :cond_0

    .line 88
    return-object v0

    .line 90
    :cond_0
    move-object v0, v2

    .line 99
    .end local v2    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    :goto_0
    iget-object v2, v1, Lexplorer/DashboardModel$history$2;->this$0:Lexplorer/DashboardModel;

    invoke-static {v2}, Lexplorer/DashboardModel;->access$getMutable$p(Lexplorer/DashboardModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    .local v3, "$this$update\\1":Lkotlinx/coroutines/flow/MutableStateFlow;
    const/4 v4, 0x0

    .line 133
    .local v4, "$i$f$update\\1\\99":I
    :cond_1
    nop

    .line 134
    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    .line 135
    .local v2, "prevValue\\1":Ljava/lang/Object;
    move-object v5, v2

    check-cast v5, Lexplorer/Snapshot;

    .local v5, "it\\2":Lexplorer/Snapshot;
    const/16 v16, 0x0

    .line 99
    .local v16, "$i$a$-update-DashboardModel$history$2$2\\2\\135\\0":I
    const/16 v14, 0xbf

    const/4 v15, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v5 .. v15}, Lexplorer/Snapshot;->copy$default(Lexplorer/Snapshot;Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZILjava/lang/Object;)Lexplorer/Snapshot;

    move-result-object v5

    .line 135
    .end local v5    # "it\\2":Lexplorer/Snapshot;
    .end local v16    # "$i$a$-update-DashboardModel$history$2$2\\2\\135\\0":I
    nop

    .line 136
    .local v5, "nextValue\\1":Ljava/lang/Object;
    invoke-interface {v3, v2, v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 137
    nop

    .line 100
    .end local v2    # "prevValue\\1":Ljava/lang/Object;
    .end local v3    # "$this$update\\1":Lkotlinx/coroutines/flow/MutableStateFlow;
    .end local v4    # "$i$f$update\\1\\99":I
    .end local v5    # "nextValue\\1":Ljava/lang/Object;
    goto/16 :goto_4

    .line 97
    .local v0, "e":Ljava/lang/Exception;
    .local v2, "$result":Ljava/lang/Object;
    :goto_1
    :try_start_2
    iget-object v4, v1, Lexplorer/DashboardModel$history$2;->this$0:Lexplorer/DashboardModel;

    new-instance v5, Lexplorer/Panel;

    invoke-static {v3, v0}, Lexplorer/SamsungHealthRepositoryKt;->errorRow(Ljava/lang/String;Ljava/lang/Exception;)Lexplorer/Metric;

    move-result-object v6

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    const/16 v14, 0xfe

    const/4 v15, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-direct/range {v5 .. v15}, Lexplorer/Panel;-><init>(Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v4, v3, v5}, Lexplorer/DashboardModel;->access$publish(Lexplorer/DashboardModel;Ljava/lang/String;Lexplorer/Panel;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 99
    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, v1, Lexplorer/DashboardModel$history$2;->this$0:Lexplorer/DashboardModel;

    invoke-static {v0}, Lexplorer/DashboardModel;->access$getMutable$p(Lexplorer/DashboardModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    .local v0, "$this$update\\5":Lkotlinx/coroutines/flow/MutableStateFlow;
    const/4 v3, 0x0

    .line 133
    .local v3, "$i$f$update\\5\\99":I
    :cond_2
    nop

    .line 134
    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    .line 135
    .local v4, "prevValue\\5":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lexplorer/Snapshot;

    .local v5, "it\\6":Lexplorer/Snapshot;
    const/16 v16, 0x0

    .line 99
    .local v16, "$i$a$-update-DashboardModel$history$2$2\\6\\135\\0":I
    const/16 v14, 0xbf

    const/4 v15, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v5 .. v15}, Lexplorer/Snapshot;->copy$default(Lexplorer/Snapshot;Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZILjava/lang/Object;)Lexplorer/Snapshot;

    move-result-object v5

    .line 135
    .end local v5    # "it\\6":Lexplorer/Snapshot;
    .end local v16    # "$i$a$-update-DashboardModel$history$2$2\\6\\135\\0":I
    nop

    .line 136
    .local v5, "nextValue\\5":Ljava/lang/Object;
    invoke-interface {v0, v4, v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    .line 137
    nop

    .line 100
    .end local v0    # "$this$update\\5":Lkotlinx/coroutines/flow/MutableStateFlow;
    .end local v3    # "$i$f$update\\5\\99":I
    .end local v4    # "prevValue\\5":Ljava/lang/Object;
    .end local v5    # "nextValue\\5":Ljava/lang/Object;
    :goto_2
    move-object v0, v2

    goto :goto_4

    .line 92
    :goto_3
    :try_start_3
    iget-object v0, v1, Lexplorer/DashboardModel$history$2;->this$0:Lexplorer/DashboardModel;

    .line 93
    nop

    .line 94
    new-instance v4, Lexplorer/Panel;

    new-instance v5, Lexplorer/Metric;

    const-string v6, "Cancelled"

    sget-object v7, Lexplorer/Status;->UNKNOWN:Lexplorer/Status;

    invoke-direct {v5, v3, v6, v7}, Lexplorer/Metric;-><init>(Ljava/lang/String;Ljava/lang/String;Lexplorer/Status;)V

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    const/16 v13, 0xfe

    const/4 v14, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v4 .. v14}, Lexplorer/Panel;-><init>(Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 92
    invoke-static {v0, v3, v4}, Lexplorer/DashboardModel;->access$publish(Lexplorer/DashboardModel;Ljava/lang/String;Lexplorer/Panel;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 99
    iget-object v0, v1, Lexplorer/DashboardModel$history$2;->this$0:Lexplorer/DashboardModel;

    invoke-static {v0}, Lexplorer/DashboardModel;->access$getMutable$p(Lexplorer/DashboardModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    .local v0, "$this$update\\3":Lkotlinx/coroutines/flow/MutableStateFlow;
    const/4 v3, 0x0

    .line 133
    .local v3, "$i$f$update\\3\\99":I
    :cond_3
    nop

    .line 134
    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    .line 135
    .local v4, "prevValue\\3":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lexplorer/Snapshot;

    .local v5, "it\\4":Lexplorer/Snapshot;
    const/16 v16, 0x0

    .line 99
    .local v16, "$i$a$-update-DashboardModel$history$2$2\\4\\135\\0":I
    const/16 v14, 0xbf

    const/4 v15, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v5 .. v15}, Lexplorer/Snapshot;->copy$default(Lexplorer/Snapshot;Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZILjava/lang/Object;)Lexplorer/Snapshot;

    move-result-object v5

    .line 135
    .end local v5    # "it\\4":Lexplorer/Snapshot;
    .end local v16    # "$i$a$-update-DashboardModel$history$2$2\\4\\135\\0":I
    nop

    .line 136
    .local v5, "nextValue\\3":Ljava/lang/Object;
    invoke-interface {v0, v4, v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 137
    nop

    .end local v0    # "$this$update\\3":Lkotlinx/coroutines/flow/MutableStateFlow;
    .end local v3    # "$i$f$update\\3\\99":I
    .end local v4    # "prevValue\\3":Ljava/lang/Object;
    .end local v5    # "nextValue\\3":Ljava/lang/Object;
    goto :goto_2

    .line 101
    .end local v2    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    :goto_4
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    .line 99
    .end local v0    # "$result":Ljava/lang/Object;
    .restart local v2    # "$result":Ljava/lang/Object;
    :goto_5
    iget-object v3, v1, Lexplorer/DashboardModel$history$2;->this$0:Lexplorer/DashboardModel;

    invoke-static {v3}, Lexplorer/DashboardModel;->access$getMutable$p(Lexplorer/DashboardModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    .local v3, "$this$update\\7":Lkotlinx/coroutines/flow/MutableStateFlow;
    const/4 v4, 0x0

    .line 133
    .local v4, "$i$f$update\\7\\99":I
    :goto_6
    nop

    .line 134
    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    .line 135
    .local v5, "prevValue\\7":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lexplorer/Snapshot;

    .local v6, "it\\8":Lexplorer/Snapshot;
    const/16 v17, 0x0

    .line 99
    .local v17, "$i$a$-update-DashboardModel$history$2$2\\8\\135\\0":I
    const/16 v15, 0xbf

    const/16 v16, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v6 .. v16}, Lexplorer/Snapshot;->copy$default(Lexplorer/Snapshot;Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZILjava/lang/Object;)Lexplorer/Snapshot;

    move-result-object v6

    .line 135
    .end local v6    # "it\\8":Lexplorer/Snapshot;
    .end local v17    # "$i$a$-update-DashboardModel$history$2$2\\8\\135\\0":I
    nop

    .line 136
    .local v6, "nextValue\\7":Ljava/lang/Object;
    invoke-interface {v3, v5, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    goto :goto_6

    .line 137
    :cond_4
    nop

    .end local v3    # "$this$update\\7":Lkotlinx/coroutines/flow/MutableStateFlow;
    .end local v4    # "$i$f$update\\7\\99":I
    .end local v5    # "prevValue\\7":Ljava/lang/Object;
    .end local v6    # "nextValue\\7":Ljava/lang/Object;
    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
