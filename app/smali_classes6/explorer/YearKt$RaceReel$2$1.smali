.class final Lexplorer/YearKt$RaceReel$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceReel(Lexplorer/RaceBook;Ljava/util/List;Lkotlin/jvm/functions/Function0;Landroidx/compose/animation/core/Animatable;ZLjava/util/Map;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceReel$2$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n774#2:5558\n865#2,2:5559\n1869#2,2:5561\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceReel$2$1\n*L\n4060#1:5558\n4060#1:5559,2\n4060#1:5561,2\n*E\n"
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
    c = "explorer.YearKt$RaceReel$2$1"
    f = "Year.kt"
    i = {
        0x0
    }
    l = {
        0xfde
    }
    m = "invokeSuspend"
    n = {
        "i"
    }
    s = {
        "I$0"
    }
.end annotation


# instance fields
.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $cards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/Finish;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $colors:[I

.field final synthetic $focus:I

.field final synthetic $images:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/lang/Integer;",
            "Lexplorer/RaceGlass;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $previews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lexplorer/Finish;",
            "Lexplorer/RaceGlass;",
            ">;"
        }
    .end annotation
.end field

.field I$0:I

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/runtime/snapshots/SnapshotStateMap;ILjava/util/List;Ljava/util/Map;Lexplorer/RaceBook;[ILkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/lang/Integer;",
            "Lexplorer/RaceGlass;",
            ">;I",
            "Ljava/util/List<",
            "Lexplorer/Finish;",
            ">;",
            "Ljava/util/Map<",
            "Lexplorer/Finish;",
            "Lexplorer/RaceGlass;",
            ">;",
            "Lexplorer/RaceBook;",
            "[I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$RaceReel$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceReel$2$1;->$images:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput p2, p0, Lexplorer/YearKt$RaceReel$2$1;->$focus:I

    iput-object p3, p0, Lexplorer/YearKt$RaceReel$2$1;->$cards:Ljava/util/List;

    iput-object p4, p0, Lexplorer/YearKt$RaceReel$2$1;->$previews:Ljava/util/Map;

    iput-object p5, p0, Lexplorer/YearKt$RaceReel$2$1;->$book:Lexplorer/RaceBook;

    iput-object p6, p0, Lexplorer/YearKt$RaceReel$2$1;->$colors:[I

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

    new-instance v8, Lexplorer/YearKt$RaceReel$2$1;

    iget-object v1, p0, Lexplorer/YearKt$RaceReel$2$1;->$images:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget v2, p0, Lexplorer/YearKt$RaceReel$2$1;->$focus:I

    iget-object v3, p0, Lexplorer/YearKt$RaceReel$2$1;->$cards:Ljava/util/List;

    iget-object v4, p0, Lexplorer/YearKt$RaceReel$2$1;->$previews:Ljava/util/Map;

    iget-object v5, p0, Lexplorer/YearKt$RaceReel$2$1;->$book:Lexplorer/RaceBook;

    iget-object v6, p0, Lexplorer/YearKt$RaceReel$2$1;->$colors:[I

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lexplorer/YearKt$RaceReel$2$1;-><init>(Landroidx/compose/runtime/snapshots/SnapshotStateMap;ILjava/util/List;Ljava/util/Map;Lexplorer/RaceBook;[ILkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RaceReel$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RaceReel$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$RaceReel$2$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$RaceReel$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 4059
    iget v2, v0, Lexplorer/YearKt$RaceReel$2$1;->label:I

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
    iget v5, v0, Lexplorer/YearKt$RaceReel$2$1;->I$0:I

    .local v5, "i":I
    iget-object v6, v0, Lexplorer/YearKt$RaceReel$2$1;->L$0:Ljava/lang/Object;

    check-cast v6, Ljava/util/Iterator;

    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v7, v6

    move v6, v5

    move-object v5, v2

    goto/16 :goto_5

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v5    # "i":I
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .line 4060
    .restart local v2    # "$result":Ljava/lang/Object;
    iget-object v5, v0, Lexplorer/YearKt$RaceReel$2$1;->$images:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    invoke-virtual {v5}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->keySet()Ljava/util/Set;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$filter$iv":Ljava/lang/Iterable;
    iget v6, v0, Lexplorer/YearKt$RaceReel$2$1;->$focus:I

    const/4 v7, 0x0

    .line 5558
    .local v7, "$i$f$filter":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v8, "destination$iv$iv":Ljava/util/Collection;
    const/4 v9, 0x0

    .line 5559
    .local v9, "$i$f$filterTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_0
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v11, 0x3

    if-eqz v5, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv$iv":Ljava/lang/Object;
    move-object v12, v5

    check-cast v12, Ljava/lang/Number;

    invoke-virtual {v12}, Ljava/lang/Number;->intValue()I

    move-result v12

    .local v12, "it":I
    const/4 v13, 0x0

    .line 4060
    .local v13, "$i$a$-filter-YearKt$RaceReel$2$1$1":I
    sub-int v14, v12, v6

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v12

    .end local v12    # "it":I
    if-le v12, v11, :cond_1

    move v11, v4

    goto :goto_1

    :cond_1
    move v11, v3

    .line 5559
    .end local v13    # "$i$a$-filter-YearKt$RaceReel$2$1$1":I
    :goto_1
    if-eqz v11, :cond_0

    invoke-interface {v8, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 5560
    .end local v5    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$i$f$filterTo":I
    move-object v5, v8

    check-cast v5, Ljava/util/List;

    .line 5558
    nop

    .end local v7    # "$i$f$filter":I
    check-cast v5, Ljava/lang/Iterable;

    .line 4060
    .local v5, "$this$forEach$iv":Ljava/lang/Iterable;
    iget-object v6, v0, Lexplorer/YearKt$RaceReel$2$1;->$images:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    const/4 v7, 0x0

    .line 5561
    .local v7, "$i$f$forEach":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    .end local v5    # "$this$forEach$iv":Ljava/lang/Iterable;
    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v9, v5

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    .local v9, "it":I
    const/4 v10, 0x0

    .line 4060
    .local v10, "$i$a$-forEach-YearKt$RaceReel$2$1$2":I
    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v6, v12}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5561
    .end local v5    # "element$iv":Ljava/lang/Object;
    .end local v9    # "it":I
    .end local v10    # "$i$a$-forEach-YearKt$RaceReel$2$1$2":I
    goto :goto_2

    .line 5562
    :cond_3
    nop

    .line 4061
    .end local v7    # "$i$f$forEach":I
    const/4 v5, 0x5

    new-array v5, v5, [Ljava/lang/Integer;

    iget v6, v0, Lexplorer/YearKt$RaceReel$2$1;->$focus:I

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v3

    iget v6, v0, Lexplorer/YearKt$RaceReel$2$1;->$focus:I

    add-int/2addr v6, v4

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v4

    iget v6, v0, Lexplorer/YearKt$RaceReel$2$1;->$focus:I

    sub-int/2addr v6, v4

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x2

    aput-object v6, v5, v7

    iget v6, v0, Lexplorer/YearKt$RaceReel$2$1;->$focus:I

    add-int/2addr v6, v7

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v11

    iget v6, v0, Lexplorer/YearKt$RaceReel$2$1;->$focus:I

    sub-int/2addr v6, v7

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x4

    aput-object v6, v5, v7

    invoke-static {v5}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v6, v5

    .end local p0    # "this":Lexplorer/YearKt$RaceReel$2$1;
    .local v0, "this":Lexplorer/YearKt$RaceReel$2$1;
    :cond_4
    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    .local v5, "i":I
    if-ltz v5, :cond_5

    iget-object v7, v0, Lexplorer/YearKt$RaceReel$2$1;->$cards:Ljava/util/List;

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->size()I

    move-result v7

    if-ge v5, v7, :cond_5

    move v7, v4

    goto :goto_4

    :cond_5
    move v7, v3

    :goto_4
    if-eqz v7, :cond_4

    iget-object v7, v0, Lexplorer/YearKt$RaceReel$2$1;->$images:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    invoke-virtual {v7}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    .line 4062
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v7

    move-object v13, v7

    check-cast v13, Lkotlin/coroutines/CoroutineContext;

    new-instance v14, Lexplorer/YearKt$RaceReel$2$1$image$1;

    iget-object v8, v0, Lexplorer/YearKt$RaceReel$2$1;->$book:Lexplorer/RaceBook;

    iget-object v9, v0, Lexplorer/YearKt$RaceReel$2$1;->$cards:Ljava/util/List;

    iget-object v11, v0, Lexplorer/YearKt$RaceReel$2$1;->$colors:[I

    const/4 v12, 0x0

    move-object v7, v14

    move v10, v5

    invoke-direct/range {v7 .. v12}, Lexplorer/YearKt$RaceReel$2$1$image$1;-><init>(Lexplorer/RaceBook;Ljava/util/List;I[ILkotlin/coroutines/Continuation;)V

    check-cast v14, Lkotlin/jvm/functions/Function2;

    move-object v7, v0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v6, v0, Lexplorer/YearKt$RaceReel$2$1;->L$0:Ljava/lang/Object;

    iput v5, v0, Lexplorer/YearKt$RaceReel$2$1;->I$0:I

    iput v4, v0, Lexplorer/YearKt$RaceReel$2$1;->label:I

    invoke-static {v13, v14, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_6

    .line 4059
    return-object v1

    .line 4062
    :cond_6
    move v15, v5

    move-object v5, v2

    move-object v2, v7

    move-object v7, v6

    move v6, v15

    .end local v2    # "$result":Ljava/lang/Object;
    .local v5, "$result":Ljava/lang/Object;
    .local v6, "i":I
    :goto_5
    check-cast v2, Lexplorer/RaceGlass;

    .local v2, "image":Lexplorer/RaceGlass;
    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    .line 4063
    iget-object v9, v0, Lexplorer/YearKt$RaceReel$2$1;->$images:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    check-cast v9, Ljava/util/Map;

    invoke-interface {v9, v8, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4064
    if-nez v6, :cond_7

    iget-object v8, v0, Lexplorer/YearKt$RaceReel$2$1;->$previews:Ljava/util/Map;

    iget-object v9, v0, Lexplorer/YearKt$RaceReel$2$1;->$cards:Ljava/util/List;

    invoke-interface {v9, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v8, v9, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 4061
    .end local v2    # "image":Lexplorer/RaceGlass;
    .end local v6    # "i":I
    :cond_7
    move-object v2, v5

    move-object v6, v7

    goto :goto_3

    .line 4066
    .end local v5    # "$result":Ljava/lang/Object;
    .local v2, "$result":Ljava/lang/Object;
    :cond_8
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
