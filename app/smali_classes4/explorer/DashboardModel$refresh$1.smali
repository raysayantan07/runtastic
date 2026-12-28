.class final Lexplorer/DashboardModel$refresh$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "DashboardModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/DashboardModel;->refresh(Landroid/app/Activity;ZLjava/lang/String;)V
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
    value = "SMAP\nDashboardModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DashboardModel.kt\nexplorer/DashboardModel$refresh$1\n+ 2 StateFlow.kt\nkotlinx/coroutines/flow/StateFlowKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,132:1\n230#2,5:133\n230#2,3:138\n233#2,2:147\n230#2,5:154\n230#2,5:159\n230#2,5:164\n230#2,5:169\n465#3:141\n415#3:142\n1252#4,4:143\n1869#4,2:149\n1761#4,3:151\n*S KotlinDebug\n*F\n+ 1 DashboardModel.kt\nexplorer/DashboardModel$refresh$1\n*L\n64#1:133,5\n74#1:138,3\n74#1:147,2\n69#1:154,5\n74#1:159,5\n72#1:164,5\n74#1:169,5\n77#1:141\n77#1:142\n77#1:143,4\n66#1:149,2\n68#1:151,3\n*E\n"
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
    c = "explorer.DashboardModel$refresh$1"
    f = "DashboardModel.kt"
    i = {}
    l = {
        0x3f,
        0x43
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $activity:Landroid/app/Activity;

.field final synthetic $category:Ljava/lang/String;

.field final synthetic $outdoor:Z

.field label:I

.field final synthetic this$0:Lexplorer/DashboardModel;


# direct methods
.method constructor <init>(Lexplorer/DashboardModel;Landroid/app/Activity;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/DashboardModel;",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/DashboardModel$refresh$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    iput-object p2, p0, Lexplorer/DashboardModel$refresh$1;->$activity:Landroid/app/Activity;

    iput-object p3, p0, Lexplorer/DashboardModel$refresh$1;->$category:Ljava/lang/String;

    iput-boolean p4, p0, Lexplorer/DashboardModel$refresh$1;->$outdoor:Z

    const/4 v0, 0x2

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lexplorer/DashboardModel$refresh$1;

    iget-object v1, p0, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    iget-object v2, p0, Lexplorer/DashboardModel$refresh$1;->$activity:Landroid/app/Activity;

    iget-object v3, p0, Lexplorer/DashboardModel$refresh$1;->$category:Ljava/lang/String;

    iget-boolean v4, p0, Lexplorer/DashboardModel$refresh$1;->$outdoor:Z

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/DashboardModel$refresh$1;-><init>(Lexplorer/DashboardModel;Landroid/app/Activity;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/DashboardModel$refresh$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/DashboardModel$refresh$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/DashboardModel$refresh$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/DashboardModel$refresh$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 30

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 61
    iget v2, v1, Lexplorer/DashboardModel$refresh$1;->label:I

    const/4 v3, 0x1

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

    move v5, v3

    goto/16 :goto_4

    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object/from16 v2, p1

    .restart local v2    # "$result":Ljava/lang/Object;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v4, v2

    goto :goto_0

    .line 74
    :catchall_0
    move-exception v0

    goto/16 :goto_b

    .line 70
    :catch_0
    move-exception v0

    goto/16 :goto_8

    .line 61
    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .line 62
    .restart local v2    # "$result":Ljava/lang/Object;
    nop

    .line 63
    :try_start_1
    iget-object v4, v1, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    invoke-static {v4}, Lexplorer/DashboardModel;->access$getManager$p(Lexplorer/DashboardModel;)Lexplorer/SamsungHealthManager;

    move-result-object v5

    iget-object v6, v1, Lexplorer/DashboardModel$refresh$1;->$activity:Landroid/app/Activity;

    iget-object v7, v1, Lexplorer/DashboardModel$refresh$1;->$category:Ljava/lang/String;

    move-object v9, v1

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput v3, v1, Lexplorer/DashboardModel$refresh$1;->label:I

    const/4 v8, 0x0

    const/4 v10, 0x4

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lexplorer/SamsungHealthManager;->connect$default(Lexplorer/SamsungHealthManager;Landroid/app/Activity;Ljava/lang/String;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne v4, v0, :cond_0

    .line 61
    return-object v0

    .line 63
    :cond_0
    move-object/from16 v29, v4

    move-object v4, v2

    move-object/from16 v2, v29

    .line 61
    .end local v2    # "$result":Ljava/lang/Object;
    .local v4, "$result":Ljava/lang/Object;
    :goto_0
    :try_start_2
    check-cast v2, Lexplorer/Connection;

    move-object v6, v2

    .line 64
    .local v6, "connection":Lexplorer/Connection;
    iget-object v2, v1, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    invoke-static {v2}, Lexplorer/DashboardModel;->access$getMutable$p(Lexplorer/DashboardModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    .local v2, "$this$update\\1":Lkotlinx/coroutines/flow/MutableStateFlow;
    const/4 v5, 0x0

    move/from16 v16, v5

    .line 133
    .local v16, "$i$f$update\\1\\64":I
    :goto_1
    nop

    .line 134
    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    .line 135
    .local v5, "prevValue\\1":Ljava/lang/Object;
    move-object v7, v5

    check-cast v7, Lexplorer/Snapshot;

    .local v7, "it\\2":Lexplorer/Snapshot;
    const/16 v17, 0x0

    .line 64
    .local v17, "$i$a$-update-DashboardModel$refresh$1$1\\2\\135\\0":I
    const/16 v14, 0xfe

    const/4 v15, 0x0

    move-object v8, v5

    move-object v5, v7

    .end local v7    # "it\\2":Lexplorer/Snapshot;
    .local v5, "it\\2":Lexplorer/Snapshot;
    .local v8, "prevValue\\1":Ljava/lang/Object;
    const/4 v7, 0x0

    move-object v9, v8

    .end local v8    # "prevValue\\1":Ljava/lang/Object;
    .local v9, "prevValue\\1":Ljava/lang/Object;
    const/4 v8, 0x0

    move-object v10, v9

    .end local v9    # "prevValue\\1":Ljava/lang/Object;
    .local v10, "prevValue\\1":Ljava/lang/Object;
    const/4 v9, 0x0

    move-object v11, v10

    .end local v10    # "prevValue\\1":Ljava/lang/Object;
    .local v11, "prevValue\\1":Ljava/lang/Object;
    const/4 v10, 0x0

    move-object v12, v11

    .end local v11    # "prevValue\\1":Ljava/lang/Object;
    .local v12, "prevValue\\1":Ljava/lang/Object;
    const/4 v11, 0x0

    move-object v13, v12

    .end local v12    # "prevValue\\1":Ljava/lang/Object;
    .local v13, "prevValue\\1":Ljava/lang/Object;
    const/4 v12, 0x0

    move-object/from16 v18, v13

    .end local v13    # "prevValue\\1":Ljava/lang/Object;
    .local v18, "prevValue\\1":Ljava/lang/Object;
    const/4 v13, 0x0

    move-object/from16 v3, v18

    .end local v18    # "prevValue\\1":Ljava/lang/Object;
    .local v3, "prevValue\\1":Ljava/lang/Object;
    invoke-static/range {v5 .. v15}, Lexplorer/Snapshot;->copy$default(Lexplorer/Snapshot;Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZILjava/lang/Object;)Lexplorer/Snapshot;

    move-result-object v7

    .line 135
    .end local v5    # "it\\2":Lexplorer/Snapshot;
    .end local v17    # "$i$a$-update-DashboardModel$refresh$1$1\\2\\135\\0":I
    nop

    .line 136
    .local v7, "nextValue\\1":Ljava/lang/Object;
    invoke-interface {v2, v3, v7}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e

    .line 137
    nop

    .line 65
    .end local v2    # "$this$update\\1":Lkotlinx/coroutines/flow/MutableStateFlow;
    .end local v3    # "prevValue\\1":Ljava/lang/Object;
    .end local v7    # "nextValue\\1":Ljava/lang/Object;
    .end local v16    # "$i$f$update\\1\\64":I
    invoke-virtual {v6}, Lexplorer/Connection;->getPermissions()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 74
    .end local v6    # "connection":Lexplorer/Connection;
    iget-object v2, v1, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    invoke-static {v2}, Lexplorer/DashboardModel;->access$getMutable$p(Lexplorer/DashboardModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    .local v2, "$this$update\\3":Lkotlinx/coroutines/flow/MutableStateFlow;
    const/4 v3, 0x0

    .line 138
    .local v3, "$i$f$update\\3\\74":I
    :cond_1
    nop

    .line 139
    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    .line 140
    .local v5, "prevValue\\3":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lexplorer/Snapshot;

    .local v6, "s\\4":Lexplorer/Snapshot;
    const/16 v17, 0x0

    .line 77
    .local v17, "$i$a$-update-DashboardModel$refresh$1$7\\4\\140\\0":I
    invoke-virtual {v6}, Lexplorer/Snapshot;->getPanels()Ljava/util/Map;

    move-result-object v7

    .local v7, "$this$mapValues\\5":Ljava/util/Map;
    const/4 v8, 0x0

    .line 141
    .local v8, "$i$f$mapValues\\5\\77":I
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-interface {v7}, Ljava/util/Map;->size()I

    move-result v10

    invoke-static {v10}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v9, Ljava/util/Map;

    .local v7, "$this$mapValuesTo\\6":Ljava/util/Map;
    .local v9, "destination\\6":Ljava/util/Map;
    const/4 v10, 0x0

    .line 142
    .local v10, "$i$f$mapValuesTo\\6\\141":I
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    move-object v7, v11

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$associateByTo\\7":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 143
    .local v11, "$i$f$associateByTo\\7\\142":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    .end local v7    # "$this$associateByTo\\7":Ljava/lang/Iterable;
    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 144
    .local v7, "element\\7":Ljava/lang/Object;
    move-object v13, v7

    check-cast v13, Ljava/util/Map$Entry;

    .local v13, "it\\8":Ljava/util/Map$Entry;
    const/4 v14, 0x0

    .line 142
    .local v14, "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1\\8\\144\\6":I
    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    .line 144
    .end local v13    # "it\\8":Ljava/util/Map$Entry;
    .end local v14    # "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1\\8\\144\\6":I
    move-object v14, v7

    check-cast v14, Ljava/util/Map$Entry;

    const/4 v15, 0x0

    .local v15, "$i$a$-mapValues-DashboardModel$refresh$1$7$1\\9\\144\\4":I
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v18, v14

    check-cast v18, Lexplorer/Panel;

    .line 77
    .local v18, "p\\9":Lexplorer/Panel;
    const/16 v27, 0xbf

    const/16 v28, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-static/range {v18 .. v28}, Lexplorer/Panel;->copy$default(Lexplorer/Panel;Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;ILjava/lang/Object;)Lexplorer/Panel;

    move-result-object v14

    .line 144
    .end local v15    # "$i$a$-mapValues-DashboardModel$refresh$1$7$1\\9\\144\\4":I
    .end local v18    # "p\\9":Lexplorer/Panel;
    invoke-interface {v9, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 146
    .end local v7    # "element\\7":Ljava/lang/Object;
    :cond_2
    nop

    .line 142
    .end local v11    # "$i$f$associateByTo\\7\\142":I
    nop

    .line 141
    .end local v9    # "destination\\6":Ljava/util/Map;
    .end local v10    # "$i$f$mapValuesTo\\6\\141":I
    nop

    .line 77
    .end local v8    # "$i$f$mapValues\\5\\77":I
    nop

    .line 75
    nop

    .line 77
    nop

    .line 75
    nop

    .line 76
    nop

    .line 75
    const/16 v15, 0xdd

    const/16 v16, 0x0

    const/4 v7, 0x0

    move-object v8, v9

    .local v8, "destination\\6":Ljava/util/Map;
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v6 .. v16}, Lexplorer/Snapshot;->copy$default(Lexplorer/Snapshot;Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZILjava/lang/Object;)Lexplorer/Snapshot;

    move-result-object v7

    .line 78
    .end local v8    # "destination\\6":Ljava/util/Map;
    nop

    .line 140
    .end local v6    # "s\\4":Lexplorer/Snapshot;
    .end local v17    # "$i$a$-update-DashboardModel$refresh$1$7\\4\\140\\0":I
    nop

    .line 147
    .local v7, "nextValue\\3":Ljava/lang/Object;
    invoke-interface {v2, v5, v7}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 148
    nop

    .line 65
    .end local v2    # "$this$update\\3":Lkotlinx/coroutines/flow/MutableStateFlow;
    .end local v3    # "$i$f$update\\3\\74":I
    .end local v5    # "prevValue\\3":Ljava/lang/Object;
    .end local v7    # "nextValue\\3":Ljava/lang/Object;
    return-object v0

    .line 66
    :cond_3
    :try_start_3
    invoke-static {}, Lexplorer/SamsungHealthRepositoryKt;->getSections()Ljava/util/List;

    move-result-object v2

    const/4 v5, 0x1

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->dropLast(Ljava/util/List;I)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    iget-object v3, v1, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    .local v2, "$this$forEach\\10":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 149
    .local v6, "$i$f$forEach\\10\\66":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .end local v2    # "$this$forEach\\10":Ljava/lang/Iterable;
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .local v2, "element\\10":Ljava/lang/Object;
    move-object v8, v2

    check-cast v8, Ljava/lang/String;

    .local v8, "it\\11":Ljava/lang/String;
    const/4 v9, 0x0

    .line 66
    .local v9, "$i$a$-forEach-DashboardModel$refresh$1$2\\11\\149\\0":I
    new-instance v10, Lexplorer/Panel;

    const/16 v19, 0xbf

    const/16 v20, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1

    const/16 v18, 0x0

    invoke-direct/range {v10 .. v20}, Lexplorer/Panel;-><init>(Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v3, v8, v10}, Lexplorer/DashboardModel;->access$publish(Lexplorer/DashboardModel;Ljava/lang/String;Lexplorer/Panel;)V

    .line 149
    .end local v2    # "element\\10":Ljava/lang/Object;
    .end local v8    # "it\\11":Ljava/lang/String;
    .end local v9    # "$i$a$-forEach-DashboardModel$refresh$1$2\\11\\149\\0":I
    goto :goto_3

    .line 150
    :cond_4
    nop

    .line 67
    .end local v6    # "$i$f$forEach\\10\\66":I
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lexplorer/DashboardModel$refresh$1$3;

    iget-object v6, v1, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    iget-boolean v7, v1, Lexplorer/DashboardModel$refresh$1;->$outdoor:Z

    const/4 v8, 0x0

    invoke-direct {v3, v6, v7, v8}, Lexplorer/DashboardModel$refresh$1$3;-><init>(Lexplorer/DashboardModel;ZLkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v6, v1

    check-cast v6, Lkotlin/coroutines/Continuation;

    const/4 v7, 0x2

    iput v7, v1, Lexplorer/DashboardModel$refresh$1;->label:I

    invoke-static {v2, v3, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-ne v2, v0, :cond_5

    .line 61
    return-object v0

    .line 67
    :cond_5
    move-object v2, v4

    .line 68
    .end local v4    # "$result":Ljava/lang/Object;
    .local v2, "$result":Ljava/lang/Object;
    :goto_4
    :try_start_4
    iget-object v0, v1, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    invoke-virtual {v0}, Lexplorer/DashboardModel;->getState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lexplorer/Snapshot;

    invoke-virtual {v0}, Lexplorer/Snapshot;->getQueries()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$any\\12":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 151
    .local v3, "$i$f$any\\12\\68":I
    instance-of v4, v0, Ljava/util/Collection;

    const/4 v6, 0x0

    if-eqz v4, :cond_6

    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6

    move v3, v6

    goto :goto_6

    .line 152
    :cond_6
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .end local v0    # "$this$any\\12":Ljava/lang/Iterable;
    :cond_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .local v0, "element\\12":Ljava/lang/Object;
    move-object v7, v0

    check-cast v7, Lexplorer/Query;

    .end local v0    # "element\\12":Ljava/lang/Object;
    .local v7, "it\\13":Lexplorer/Query;
    const/4 v0, 0x0

    .line 68
    .local v0, "$i$a$-any-DashboardModel$refresh$1$4\\13\\152\\0":I
    invoke-virtual {v7}, Lexplorer/Query;->getError()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_8

    move v0, v5

    goto :goto_5

    :cond_8
    move v0, v6

    .line 152
    .end local v0    # "$i$a$-any-DashboardModel$refresh$1$4\\13\\152\\0":I
    .end local v7    # "it\\13":Lexplorer/Query;
    :goto_5
    if-eqz v0, :cond_7

    move v3, v5

    goto :goto_6

    .line 153
    :cond_9
    move v3, v6

    .line 68
    .end local v3    # "$i$f$any\\12\\68":I
    :goto_6
    if-eqz v3, :cond_b

    .line 69
    iget-object v0, v1, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    invoke-static {v0}, Lexplorer/DashboardModel;->access$getMutable$p(Lexplorer/DashboardModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    .local v0, "$this$update\\14":Lkotlinx/coroutines/flow/MutableStateFlow;
    const/4 v3, 0x0

    .line 154
    .local v3, "$i$f$update\\14\\69":I
    :cond_a
    nop

    .line 155
    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    .line 156
    .local v4, "prevValue\\14":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lexplorer/Snapshot;

    move-object v6, v5

    .local v6, "it\\15":Lexplorer/Snapshot;
    const/4 v5, 0x0

    .line 69
    .local v5, "$i$a$-update-DashboardModel$refresh$1$5\\15\\156\\0":I
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v11

    const/16 v15, 0xef

    const/16 v16, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v6 .. v16}, Lexplorer/Snapshot;->copy$default(Lexplorer/Snapshot;Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZILjava/lang/Object;)Lexplorer/Snapshot;

    move-result-object v7

    .line 156
    .end local v5    # "$i$a$-update-DashboardModel$refresh$1$5\\15\\156\\0":I
    .end local v6    # "it\\15":Lexplorer/Snapshot;
    nop

    .line 157
    .local v7, "nextValue\\14":Ljava/lang/Object;
    invoke-interface {v0, v4, v7}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v5, :cond_a

    .line 158
    nop

    .line 74
    .end local v0    # "$this$update\\14":Lkotlinx/coroutines/flow/MutableStateFlow;
    .end local v3    # "$i$f$update\\14\\69":I
    .end local v4    # "prevValue\\14":Ljava/lang/Object;
    .end local v7    # "nextValue\\14":Ljava/lang/Object;
    :cond_b
    iget-object v0, v1, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    invoke-static {v0}, Lexplorer/DashboardModel;->access$getMutable$p(Lexplorer/DashboardModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    .local v0, "$this$update\\16":Lkotlinx/coroutines/flow/MutableStateFlow;
    const/4 v3, 0x0

    .line 159
    .local v3, "$i$f$update\\16\\74":I
    :cond_c
    nop

    .line 160
    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    .line 161
    .local v4, "prevValue\\16":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lexplorer/Snapshot;

    .local v5, "s\\17":Lexplorer/Snapshot;
    const/16 v16, 0x0

    .line 77
    .local v16, "$i$a$-update-DashboardModel$refresh$1$7\\17\\161\\0":I
    invoke-virtual {v5}, Lexplorer/Snapshot;->getPanels()Ljava/util/Map;

    move-result-object v6

    .local v6, "$this$mapValues\\18":Ljava/util/Map;
    const/4 v7, 0x0

    .line 141
    .local v7, "$i$f$mapValues\\18\\77":I
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-interface {v6}, Ljava/util/Map;->size()I

    move-result v9

    invoke-static {v9}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v8, Ljava/util/Map;

    .local v6, "$this$mapValuesTo\\19":Ljava/util/Map;
    .local v8, "destination\\19":Ljava/util/Map;
    const/4 v9, 0x0

    .line 142
    .local v9, "$i$f$mapValuesTo\\19\\141":I
    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v10

    move-object v6, v10

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$associateByTo\\20":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 143
    .local v10, "$i$f$associateByTo\\20\\142":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    .end local v6    # "$this$associateByTo\\20":Ljava/lang/Iterable;
    :goto_7
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 144
    .local v6, "element\\20":Ljava/lang/Object;
    move-object v12, v6

    check-cast v12, Ljava/util/Map$Entry;

    .local v12, "it\\21":Ljava/util/Map$Entry;
    const/4 v13, 0x0

    .line 142
    .local v13, "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1\\21\\144\\19":I
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    .line 144
    .end local v12    # "it\\21":Ljava/util/Map$Entry;
    .end local v13    # "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1\\21\\144\\19":I
    move-object v13, v6

    check-cast v13, Ljava/util/Map$Entry;

    const/4 v14, 0x0

    .local v14, "$i$a$-mapValues-DashboardModel$refresh$1$7$1\\22\\144\\17":I
    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    move-object/from16 v17, v13

    check-cast v17, Lexplorer/Panel;

    .line 77
    .local v17, "p\\22":Lexplorer/Panel;
    const/16 v26, 0xbf

    const/16 v27, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-static/range {v17 .. v27}, Lexplorer/Panel;->copy$default(Lexplorer/Panel;Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;ILjava/lang/Object;)Lexplorer/Panel;

    move-result-object v13

    .line 144
    .end local v14    # "$i$a$-mapValues-DashboardModel$refresh$1$7$1\\22\\144\\17":I
    .end local v17    # "p\\22":Lexplorer/Panel;
    invoke-interface {v8, v12, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    .line 146
    .end local v6    # "element\\20":Ljava/lang/Object;
    :cond_d
    nop

    .line 142
    .end local v10    # "$i$f$associateByTo\\20\\142":I
    nop

    .line 141
    .end local v8    # "destination\\19":Ljava/util/Map;
    .end local v9    # "$i$f$mapValuesTo\\19\\141":I
    nop

    .line 77
    .end local v7    # "$i$f$mapValues\\18\\77":I
    nop

    .line 75
    nop

    .line 77
    nop

    .line 75
    nop

    .line 76
    nop

    .line 75
    const/16 v14, 0xdd

    const/4 v15, 0x0

    const/4 v6, 0x0

    move-object v7, v8

    .local v7, "destination\\19":Ljava/util/Map;
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v5 .. v15}, Lexplorer/Snapshot;->copy$default(Lexplorer/Snapshot;Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZILjava/lang/Object;)Lexplorer/Snapshot;

    move-result-object v6

    .line 78
    .end local v7    # "destination\\19":Ljava/util/Map;
    nop

    .line 161
    .end local v5    # "s\\17":Lexplorer/Snapshot;
    .end local v16    # "$i$a$-update-DashboardModel$refresh$1$7\\17\\161\\0":I
    nop

    .line 162
    .local v6, "nextValue\\16":Ljava/lang/Object;
    invoke-interface {v0, v4, v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    .line 163
    nop

    .end local v0    # "$this$update\\16":Lkotlinx/coroutines/flow/MutableStateFlow;
    .end local v3    # "$i$f$update\\16\\74":I
    .end local v4    # "prevValue\\16":Ljava/lang/Object;
    .end local v6    # "nextValue\\16":Ljava/lang/Object;
    goto/16 :goto_a

    .line 136
    .local v2, "$this$update\\1":Lkotlinx/coroutines/flow/MutableStateFlow;
    .local v3, "prevValue\\1":Ljava/lang/Object;
    .local v4, "$result":Ljava/lang/Object;
    .local v6, "connection":Lexplorer/Connection;
    .local v7, "nextValue\\1":Ljava/lang/Object;
    .local v16, "$i$f$update\\1\\64":I
    :cond_e
    const/4 v5, 0x1

    move v3, v5

    goto/16 :goto_1

    .line 74
    .end local v2    # "$this$update\\1":Lkotlinx/coroutines/flow/MutableStateFlow;
    .end local v3    # "prevValue\\1":Ljava/lang/Object;
    .end local v6    # "connection":Lexplorer/Connection;
    .end local v7    # "nextValue\\1":Ljava/lang/Object;
    .end local v16    # "$i$f$update\\1\\64":I
    :catchall_1
    move-exception v0

    move-object v2, v4

    goto/16 :goto_b

    .line 70
    :catch_1
    move-exception v0

    move-object v2, v4

    .line 71
    .end local v4    # "$result":Ljava/lang/Object;
    .local v0, "e":Ljava/lang/Exception;
    .local v2, "$result":Ljava/lang/Object;
    :goto_8
    :try_start_5
    invoke-static {v0}, Lexplorer/SamsungHealthManagerKt;->failure(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v3

    move-object v10, v3

    .line 72
    .end local v0    # "e":Ljava/lang/Exception;
    .local v10, "error":Ljava/lang/String;
    iget-object v0, v1, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    invoke-static {v0}, Lexplorer/DashboardModel;->access$getMutable$p(Lexplorer/DashboardModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    .local v0, "$this$update\\23":Lkotlinx/coroutines/flow/MutableStateFlow;
    const/4 v3, 0x0

    .line 164
    .local v3, "$i$f$update\\23\\72":I
    :cond_f
    nop

    .line 165
    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object v13, v4

    .line 166
    .local v13, "prevValue\\23":Ljava/lang/Object;
    move-object v4, v13

    check-cast v4, Lexplorer/Snapshot;

    move-object v14, v4

    .local v14, "it\\24":Lexplorer/Snapshot;
    const/16 v25, 0x0

    .line 72
    .local v25, "$i$a$-update-DashboardModel$refresh$1$6\\24\\166\\0":I
    invoke-virtual {v14}, Lexplorer/Snapshot;->getConnection()Lexplorer/Connection;

    move-result-object v4

    const/16 v11, 0x1f

    const/4 v12, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v12}, Lexplorer/Connection;->copy$default(Lexplorer/Connection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;ILjava/lang/Object;)Lexplorer/Connection;

    move-result-object v15

    const/16 v23, 0xfe

    const/16 v24, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v14 .. v24}, Lexplorer/Snapshot;->copy$default(Lexplorer/Snapshot;Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZILjava/lang/Object;)Lexplorer/Snapshot;

    move-result-object v4

    .line 166
    .end local v14    # "it\\24":Lexplorer/Snapshot;
    .end local v25    # "$i$a$-update-DashboardModel$refresh$1$6\\24\\166\\0":I
    nop

    .line 167
    .local v4, "nextValue\\23":Ljava/lang/Object;
    invoke-interface {v0, v13, v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v5, :cond_f

    .line 168
    nop

    .line 74
    .end local v0    # "$this$update\\23":Lkotlinx/coroutines/flow/MutableStateFlow;
    .end local v3    # "$i$f$update\\23\\72":I
    .end local v4    # "nextValue\\23":Ljava/lang/Object;
    .end local v10    # "error":Ljava/lang/String;
    .end local v13    # "prevValue\\23":Ljava/lang/Object;
    iget-object v0, v1, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    invoke-static {v0}, Lexplorer/DashboardModel;->access$getMutable$p(Lexplorer/DashboardModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v5

    .local v5, "$this$update\\25":Lkotlinx/coroutines/flow/MutableStateFlow;
    const/4 v6, 0x0

    .line 169
    .local v6, "$i$f$update\\25\\74":I
    :cond_10
    nop

    .line 170
    invoke-interface {v5}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    .line 171
    .local v0, "prevValue\\25":Ljava/lang/Object;
    move-object v7, v0

    check-cast v7, Lexplorer/Snapshot;

    .local v7, "s\\26":Lexplorer/Snapshot;
    const/4 v3, 0x0

    .line 77
    .local v3, "$i$a$-update-DashboardModel$refresh$1$7\\26\\171\\0":I
    invoke-virtual {v7}, Lexplorer/Snapshot;->getPanels()Ljava/util/Map;

    move-result-object v4

    .local v4, "$this$mapValues\\27":Ljava/util/Map;
    const/4 v8, 0x0

    .line 141
    .local v8, "$i$f$mapValues\\27\\77":I
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-interface {v4}, Ljava/util/Map;->size()I

    move-result v10

    invoke-static {v10}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v9, Ljava/util/Map;

    .local v4, "$this$mapValuesTo\\28":Ljava/util/Map;
    .local v9, "destination\\28":Ljava/util/Map;
    const/4 v10, 0x0

    .line 142
    .local v10, "$i$f$mapValuesTo\\28\\141":I
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    move-object v4, v11

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$associateByTo\\29":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 143
    .local v11, "$i$f$associateByTo\\29\\142":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    .end local v4    # "$this$associateByTo\\29":Ljava/lang/Iterable;
    :goto_9
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 144
    .local v4, "element\\29":Ljava/lang/Object;
    move-object v13, v4

    check-cast v13, Ljava/util/Map$Entry;

    .local v13, "it\\30":Ljava/util/Map$Entry;
    const/4 v14, 0x0

    .line 142
    .local v14, "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1\\30\\144\\28":I
    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    .line 144
    .end local v13    # "it\\30":Ljava/util/Map$Entry;
    .end local v14    # "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1\\30\\144\\28":I
    move-object v14, v4

    check-cast v14, Ljava/util/Map$Entry;

    const/4 v15, 0x0

    .local v15, "$i$a$-mapValues-DashboardModel$refresh$1$7$1\\31\\144\\26":I
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v16, v14

    check-cast v16, Lexplorer/Panel;

    .line 77
    .local v16, "p\\31":Lexplorer/Panel;
    const/16 v25, 0xbf

    const/16 v26, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    invoke-static/range {v16 .. v26}, Lexplorer/Panel;->copy$default(Lexplorer/Panel;Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;ILjava/lang/Object;)Lexplorer/Panel;

    move-result-object v14

    .line 144
    .end local v15    # "$i$a$-mapValues-DashboardModel$refresh$1$7$1\\31\\144\\26":I
    .end local v16    # "p\\31":Lexplorer/Panel;
    invoke-interface {v9, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 146
    .end local v4    # "element\\29":Ljava/lang/Object;
    :cond_11
    nop

    .line 142
    .end local v11    # "$i$f$associateByTo\\29\\142":I
    nop

    .line 141
    .end local v9    # "destination\\28":Ljava/util/Map;
    .end local v10    # "$i$f$mapValuesTo\\28\\141":I
    nop

    .line 77
    .end local v8    # "$i$f$mapValues\\27\\77":I
    nop

    .line 75
    nop

    .line 77
    nop

    .line 75
    nop

    .line 76
    nop

    .line 75
    const/16 v16, 0xdd

    const/16 v17, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    .restart local v9    # "destination\\28":Ljava/util/Map;
    invoke-static/range {v7 .. v17}, Lexplorer/Snapshot;->copy$default(Lexplorer/Snapshot;Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZILjava/lang/Object;)Lexplorer/Snapshot;

    move-result-object v4

    .line 78
    .end local v9    # "destination\\28":Ljava/util/Map;
    nop

    .line 171
    .end local v3    # "$i$a$-update-DashboardModel$refresh$1$7\\26\\171\\0":I
    .end local v7    # "s\\26":Lexplorer/Snapshot;
    nop

    .line 172
    .local v4, "nextValue\\25":Ljava/lang/Object;
    invoke-interface {v5, v0, v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 173
    nop

    .line 80
    .end local v0    # "prevValue\\25":Ljava/lang/Object;
    .end local v4    # "nextValue\\25":Ljava/lang/Object;
    .end local v5    # "$this$update\\25":Lkotlinx/coroutines/flow/MutableStateFlow;
    .end local v6    # "$i$f$update\\25\\74":I
    :goto_a
    nop

    .line 81
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 74
    :goto_b
    iget-object v3, v1, Lexplorer/DashboardModel$refresh$1;->this$0:Lexplorer/DashboardModel;

    invoke-static {v3}, Lexplorer/DashboardModel;->access$getMutable$p(Lexplorer/DashboardModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v3

    .local v3, "$this$update\\32":Lkotlinx/coroutines/flow/MutableStateFlow;
    const/4 v4, 0x0

    .line 169
    .local v4, "$i$f$update\\32\\74":I
    :goto_c
    nop

    .line 170
    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    .line 171
    .local v5, "prevValue\\32":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lexplorer/Snapshot;

    .local v6, "s\\33":Lexplorer/Snapshot;
    const/16 v17, 0x0

    .line 77
    .local v17, "$i$a$-update-DashboardModel$refresh$1$7\\33\\171\\0":I
    invoke-virtual {v6}, Lexplorer/Snapshot;->getPanels()Ljava/util/Map;

    move-result-object v7

    .local v7, "$this$mapValues\\34":Ljava/util/Map;
    const/4 v8, 0x0

    .line 141
    .local v8, "$i$f$mapValues\\34\\77":I
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-interface {v7}, Ljava/util/Map;->size()I

    move-result v10

    invoke-static {v10}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v9, Ljava/util/Map;

    .local v7, "$this$mapValuesTo\\35":Ljava/util/Map;
    .local v9, "destination\\35":Ljava/util/Map;
    const/4 v10, 0x0

    .line 142
    .local v10, "$i$f$mapValuesTo\\35\\141":I
    invoke-interface {v7}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v11

    move-object v7, v11

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$associateByTo\\36":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 143
    .local v11, "$i$f$associateByTo\\36\\142":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    .end local v7    # "$this$associateByTo\\36":Ljava/lang/Iterable;
    :goto_d
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_12

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 144
    .local v7, "element\\36":Ljava/lang/Object;
    move-object v13, v7

    check-cast v13, Ljava/util/Map$Entry;

    .local v13, "it\\37":Ljava/util/Map$Entry;
    const/4 v14, 0x0

    .line 142
    .local v14, "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1\\37\\144\\35":I
    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    .line 144
    .end local v13    # "it\\37":Ljava/util/Map$Entry;
    .end local v14    # "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1\\37\\144\\35":I
    move-object v14, v7

    check-cast v14, Ljava/util/Map$Entry;

    const/4 v15, 0x0

    .local v15, "$i$a$-mapValues-DashboardModel$refresh$1$7$1\\38\\144\\33":I
    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v14

    move-object/from16 v18, v14

    check-cast v18, Lexplorer/Panel;

    .line 77
    .local v18, "p\\38":Lexplorer/Panel;
    const/16 v27, 0xbf

    const/16 v28, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-static/range {v18 .. v28}, Lexplorer/Panel;->copy$default(Lexplorer/Panel;Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;ILjava/lang/Object;)Lexplorer/Panel;

    move-result-object v14

    .line 144
    .end local v15    # "$i$a$-mapValues-DashboardModel$refresh$1$7$1\\38\\144\\33":I
    .end local v18    # "p\\38":Lexplorer/Panel;
    invoke-interface {v9, v13, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    .line 146
    .end local v7    # "element\\36":Ljava/lang/Object;
    :cond_12
    nop

    .line 142
    .end local v11    # "$i$f$associateByTo\\36\\142":I
    nop

    .line 141
    .end local v9    # "destination\\35":Ljava/util/Map;
    .end local v10    # "$i$f$mapValuesTo\\35\\141":I
    nop

    .line 77
    .end local v8    # "$i$f$mapValues\\34\\77":I
    nop

    .line 75
    nop

    .line 77
    nop

    .line 75
    nop

    .line 76
    nop

    .line 75
    const/16 v15, 0xdd

    const/16 v16, 0x0

    const/4 v7, 0x0

    move-object v8, v9

    .local v8, "destination\\35":Ljava/util/Map;
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-static/range {v6 .. v16}, Lexplorer/Snapshot;->copy$default(Lexplorer/Snapshot;Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZILjava/lang/Object;)Lexplorer/Snapshot;

    move-result-object v7

    .line 78
    .end local v8    # "destination\\35":Ljava/util/Map;
    nop

    .line 171
    .end local v6    # "s\\33":Lexplorer/Snapshot;
    .end local v17    # "$i$a$-update-DashboardModel$refresh$1$7\\33\\171\\0":I
    nop

    .line 172
    .local v7, "nextValue\\32":Ljava/lang/Object;
    invoke-interface {v3, v5, v7}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_13

    goto/16 :goto_c

    .line 173
    :cond_13
    nop

    .end local v3    # "$this$update\\32":Lkotlinx/coroutines/flow/MutableStateFlow;
    .end local v4    # "$i$f$update\\32\\74":I
    .end local v5    # "prevValue\\32":Ljava/lang/Object;
    .end local v7    # "nextValue\\32":Ljava/lang/Object;
    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
