.class final Lexplorer/YearKt$RaceShelf$1$1;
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceShelf$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,5557:1\n1617#2,9:5558\n1869#2:5567\n295#2,2:5568\n1870#2:5571\n1626#2:5572\n774#2:5573\n865#2,2:5574\n1869#2,2:5576\n827#2:5578\n855#2,2:5579\n1#3:5570\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceShelf$1$1\n*L\n3939#1:5558,9\n3939#1:5567\n3940#1:5568,2\n3939#1:5571\n3939#1:5572\n3942#1:5573\n3942#1:5574,2\n3942#1:5576,2\n3943#1:5578\n3943#1:5579,2\n3939#1:5570\n*E\n"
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
    c = "explorer.YearKt$RaceShelf$1$1"
    f = "Year.kt"
    i = {}
    l = {
        0xf68
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/Finish;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $last:I

.field final synthetic $previews:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Lexplorer/Finish;",
            "Lexplorer/RaceGlass;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lexplorer/RaceBook;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/util/List;ILkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/RaceBook;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Lexplorer/Finish;",
            "Lexplorer/RaceGlass;",
            ">;",
            "Ljava/util/List<",
            "Lexplorer/Finish;",
            ">;I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$RaceShelf$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceShelf$1$1;->$book:Lexplorer/RaceBook;

    iput-object p2, p0, Lexplorer/YearKt$RaceShelf$1$1;->$previews:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p3, p0, Lexplorer/YearKt$RaceShelf$1$1;->$entries:Ljava/util/List;

    iput p4, p0, Lexplorer/YearKt$RaceShelf$1$1;->$last:I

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

    new-instance v6, Lexplorer/YearKt$RaceShelf$1$1;

    iget-object v1, p0, Lexplorer/YearKt$RaceShelf$1$1;->$book:Lexplorer/RaceBook;

    iget-object v2, p0, Lexplorer/YearKt$RaceShelf$1$1;->$previews:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v3, p0, Lexplorer/YearKt$RaceShelf$1$1;->$entries:Ljava/util/List;

    iget v4, p0, Lexplorer/YearKt$RaceShelf$1$1;->$last:I

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/YearKt$RaceShelf$1$1;-><init>(Lexplorer/RaceBook;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/util/List;ILkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RaceShelf$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RaceShelf$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$RaceShelf$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$RaceShelf$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 3938
    iget v2, v0, Lexplorer/YearKt$RaceShelf$1$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v2, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget-object v5, v0, Lexplorer/YearKt$RaceShelf$1$1;->L$2:Ljava/lang/Object;

    check-cast v5, Lexplorer/Finish;

    iget-object v6, v0, Lexplorer/YearKt$RaceShelf$1$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/util/Map;

    iget-object v7, v0, Lexplorer/YearKt$RaceShelf$1$1;->L$0:Ljava/lang/Object;

    check-cast v7, Ljava/util/Iterator;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v8, v7

    move-object v7, v6

    move-object v6, v5

    move-object v5, v2

    goto/16 :goto_8

    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .line 3939
    .restart local v2    # "$result":Ljava/lang/Object;
    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Integer;

    iget-object v6, v0, Lexplorer/YearKt$RaceShelf$1$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v6}, Lexplorer/RaceBook;->getYear()I

    move-result v6

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x0

    aput-object v6, v5, v7

    iget-object v6, v0, Lexplorer/YearKt$RaceShelf$1$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v6}, Lexplorer/RaceBook;->getYear()I

    move-result v6

    sub-int/2addr v6, v4

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v4

    iget-object v6, v0, Lexplorer/YearKt$RaceShelf$1$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v6}, Lexplorer/RaceBook;->getYear()I

    move-result v6

    add-int/2addr v6, v4

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v8, 0x2

    aput-object v6, v5, v8

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    iget-object v6, v0, Lexplorer/YearKt$RaceShelf$1$1;->$entries:Ljava/util/List;

    iget v8, v0, Lexplorer/YearKt$RaceShelf$1$1;->$last:I

    const/4 v9, 0x0

    .line 5558
    .local v9, "$i$f$mapNotNull":I
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    check-cast v10, Ljava/util/Collection;

    .local v5, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .local v10, "destination$iv$iv":Ljava/util/Collection;
    const/4 v11, 0x0

    .line 5566
    .local v11, "$i$f$mapNotNullTo":I
    nop

    .local v5, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 5567
    .local v12, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .end local v5    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv$iv":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 5566
    .local v14, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v15, v5

    check-cast v15, Ljava/lang/Number;

    invoke-virtual {v15}, Ljava/lang/Number;->intValue()I

    move-result v5

    .local v5, "y":I
    const/4 v15, 0x0

    .line 3940
    .local v15, "$i$a$-mapNotNull-YearKt$RaceShelf$1$1$nearby$1":I
    move-object/from16 v16, v6

    check-cast v16, Ljava/lang/Iterable;

    .local v16, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 5568
    .local v17, "$i$f$firstOrNull":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    .end local v16    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :goto_1
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_1

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    .local v16, "element$iv":Ljava/lang/Object;
    move-object/from16 v7, v16

    check-cast v7, Lexplorer/Finish;

    .local v7, "it":Lexplorer/Finish;
    const/16 v19, 0x0

    .line 3940
    .local v19, "$i$a$-firstOrNull-YearKt$RaceShelf$1$1$nearby$1$1":I
    invoke-static {v8, v7, v5}, Lexplorer/YearKt;->access$RaceShelf_uFdPcIQ$matches(ILexplorer/Finish;I)Z

    move-result v7

    .line 5568
    .end local v7    # "it":Lexplorer/Finish;
    .end local v19    # "$i$a$-firstOrNull-YearKt$RaceShelf$1$1$nearby$1$1":I
    if-eqz v7, :cond_0

    goto :goto_2

    :cond_0
    const/4 v7, 0x0

    goto :goto_1

    .line 5569
    .end local v5    # "y":I
    .end local v16    # "element$iv":Ljava/lang/Object;
    :cond_1
    move-object/from16 v16, v3

    .end local v17    # "$i$f$firstOrNull":I
    :goto_2
    check-cast v16, Lexplorer/Finish;

    .line 3940
    nop

    .line 5566
    .end local v15    # "$i$a$-mapNotNull-YearKt$RaceShelf$1$1$nearby$1":I
    if-eqz v16, :cond_2

    move-object/from16 v5, v16

    .line 5570
    .local v5, "it$iv$iv":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 5566
    .local v7, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v10, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 5567
    .end local v5    # "it$iv$iv":Ljava/lang/Object;
    .end local v7    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    .end local v14    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    :cond_2
    const/4 v7, 0x0

    goto :goto_0

    .line 5571
    :cond_3
    nop

    .line 5572
    .end local v12    # "$i$f$forEach":I
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$i$f$mapNotNullTo":I
    move-object v5, v10

    check-cast v5, Ljava/util/List;

    .line 5558
    nop

    .line 3939
    .end local v9    # "$i$f$mapNotNull":I
    nop

    .line 3942
    .local v5, "nearby":Ljava/util/List;
    iget-object v6, v0, Lexplorer/YearKt$RaceShelf$1$1;->$previews:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    invoke-virtual {v6}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->keySet()Ljava/util/Set;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 5573
    .local v7, "$i$f$filter":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v6, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v8, "destination$iv$iv":Ljava/util/Collection;
    const/4 v9, 0x0

    .line 5574
    .local v9, "$i$f$filterTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    .end local v6    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_4
    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v6

    check-cast v11, Lexplorer/Finish;

    .local v11, "it":Lexplorer/Finish;
    const/4 v12, 0x0

    .line 3942
    .local v12, "$i$a$-filter-YearKt$RaceShelf$1$1$1":I
    invoke-interface {v5, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_5

    move v11, v4

    goto :goto_4

    :cond_5
    const/4 v11, 0x0

    .line 5574
    .end local v11    # "it":Lexplorer/Finish;
    .end local v12    # "$i$a$-filter-YearKt$RaceShelf$1$1$1":I
    :goto_4
    if-eqz v11, :cond_4

    invoke-interface {v8, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 5575
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_6
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$i$f$filterTo":I
    move-object v6, v8

    check-cast v6, Ljava/util/List;

    .line 5573
    nop

    .end local v7    # "$i$f$filter":I
    check-cast v6, Ljava/lang/Iterable;

    .line 3942
    .local v6, "$this$forEach$iv":Ljava/lang/Iterable;
    iget-object v7, v0, Lexplorer/YearKt$RaceShelf$1$1;->$previews:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    const/4 v8, 0x0

    .line 5576
    .local v8, "$i$f$forEach":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    .end local v6    # "$this$forEach$iv":Ljava/lang/Iterable;
    :goto_5
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v10, v6

    check-cast v10, Lexplorer/Finish;

    .local v10, "it":Lexplorer/Finish;
    const/4 v11, 0x0

    .line 3942
    .local v11, "$i$a$-forEach-YearKt$RaceShelf$1$1$2":I
    invoke-virtual {v7, v10}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5576
    .end local v6    # "element$iv":Ljava/lang/Object;
    .end local v10    # "it":Lexplorer/Finish;
    .end local v11    # "$i$a$-forEach-YearKt$RaceShelf$1$1$2":I
    goto :goto_5

    .line 5577
    :cond_7
    nop

    .line 3943
    .end local v8    # "$i$f$forEach":I
    move-object v6, v5

    check-cast v6, Ljava/lang/Iterable;

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$filterNot$iv":Ljava/lang/Iterable;
    iget-object v7, v0, Lexplorer/YearKt$RaceShelf$1$1;->$book:Lexplorer/RaceBook;

    iget v8, v0, Lexplorer/YearKt$RaceShelf$1$1;->$last:I

    .end local v5    # "nearby":Ljava/util/List;
    const/4 v5, 0x0

    .line 5578
    .local v5, "$i$f$filterNot":I
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/Collection;

    .local v6, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .local v9, "destination$iv$iv":Ljava/util/Collection;
    const/4 v10, 0x0

    .line 5579
    .local v10, "$i$f$filterNotTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    .end local v6    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    :cond_8
    :goto_6
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v6

    check-cast v12, Lexplorer/Finish;

    .local v12, "it":Lexplorer/Finish;
    const/4 v13, 0x0

    .line 3943
    .local v13, "$i$a$-filterNot-YearKt$RaceShelf$1$1$3":I
    invoke-virtual {v7}, Lexplorer/RaceBook;->getYear()I

    move-result v14

    invoke-static {v8, v12, v14}, Lexplorer/YearKt;->access$RaceShelf_uFdPcIQ$matches(ILexplorer/Finish;I)Z

    move-result v12

    .line 5579
    .end local v12    # "it":Lexplorer/Finish;
    .end local v13    # "$i$a$-filterNot-YearKt$RaceShelf$1$1$3":I
    if-nez v12, :cond_8

    invoke-interface {v9, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 5580
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_9
    nop

    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$i$f$filterNotTo":I
    move-object v6, v9

    check-cast v6, Ljava/util/List;

    .line 5578
    nop

    .line 3943
    .end local v5    # "$i$f$filterNot":I
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v7, v5

    .end local p0    # "this":Lexplorer/YearKt$RaceShelf$1$1;
    .local v0, "this":Lexplorer/YearKt$RaceShelf$1$1;
    :cond_a
    :goto_7
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lexplorer/Finish;

    .line 3944
    .local v5, "f":Lexplorer/Finish;
    iget-object v6, v0, Lexplorer/YearKt$RaceShelf$1$1;->$previews:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    invoke-virtual {v6}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_a

    iget-object v6, v0, Lexplorer/YearKt$RaceShelf$1$1;->$previews:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    check-cast v6, Ljava/util/Map;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v8

    check-cast v8, Lkotlin/coroutines/CoroutineContext;

    new-instance v9, Lexplorer/YearKt$RaceShelf$1$1$4;

    iget-object v10, v0, Lexplorer/YearKt$RaceShelf$1$1;->$book:Lexplorer/RaceBook;

    invoke-direct {v9, v10, v5, v3}, Lexplorer/YearKt$RaceShelf$1$1$4;-><init>(Lexplorer/RaceBook;Lexplorer/Finish;Lkotlin/coroutines/Continuation;)V

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object v10, v0

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v7, v0, Lexplorer/YearKt$RaceShelf$1$1;->L$0:Ljava/lang/Object;

    iput-object v6, v0, Lexplorer/YearKt$RaceShelf$1$1;->L$1:Ljava/lang/Object;

    iput-object v5, v0, Lexplorer/YearKt$RaceShelf$1$1;->L$2:Ljava/lang/Object;

    iput v4, v0, Lexplorer/YearKt$RaceShelf$1$1;->label:I

    invoke-static {v8, v9, v10}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    .end local v5    # "f":Lexplorer/Finish;
    if-ne v8, v1, :cond_b

    .line 3938
    return-object v1

    .line 3944
    :cond_b
    move-object/from16 v20, v5

    move-object v5, v2

    move-object v2, v8

    move-object v8, v7

    move-object v7, v6

    move-object/from16 v6, v20

    .end local v2    # "$result":Ljava/lang/Object;
    .local v5, "$result":Ljava/lang/Object;
    :goto_8
    invoke-interface {v7, v6, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v5

    move-object v7, v8

    goto :goto_7

    .line 3946
    .end local v5    # "$result":Ljava/lang/Object;
    .restart local v2    # "$result":Ljava/lang/Object;
    :cond_c
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
