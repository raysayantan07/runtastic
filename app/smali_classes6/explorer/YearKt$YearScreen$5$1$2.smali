.class final Lexplorer/YearKt$YearScreen$5$1$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$5$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Ljava/lang/String;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$5$1$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,5557:1\n1563#2:5558\n1634#2,2:5559\n1636#2:5562\n1#3:5561\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$5$1$2\n*L\n220#1:5558\n220#1:5559,2\n220#1:5562\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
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
    c = "explorer.YearKt$YearScreen$5$1$2"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $monday:Ljava/time/LocalDate;

.field final synthetic $savedWeek:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $shown:Ljava/time/LocalDate;

.field final synthetic $weekRefs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/time/LocalDate;Ljava/time/LocalDate;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$YearScreen$5$1$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$5$1$2;->$app:Landroid/content/Context;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$5$1$2;->$savedWeek:Ljava/util/List;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$5$1$2;->$weekRefs:Ljava/util/List;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$5$1$2;->$shown:Ljava/time/LocalDate;

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$5$1$2;->$monday:Ljava/time/LocalDate;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v7, Lexplorer/YearKt$YearScreen$5$1$2;

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$5$1$2;->$app:Landroid/content/Context;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$5$1$2;->$savedWeek:Ljava/util/List;

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$5$1$2;->$weekRefs:Ljava/util/List;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$5$1$2;->$shown:Ljava/time/LocalDate;

    iget-object v5, p0, Lexplorer/YearKt$YearScreen$5$1$2;->$monday:Ljava/time/LocalDate;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lexplorer/YearKt$YearScreen$5$1$2;-><init>(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Ljava/time/LocalDate;Ljava/time/LocalDate;Lkotlin/coroutines/Continuation;)V

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$5$1$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$5$1$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$YearScreen$5$1$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$YearScreen$5$1$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 34

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 215
    iget v0, v1, Lexplorer/YearKt$YearScreen$5$1$2;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .line 216
    .local v2, "$result":Ljava/lang/Object;
    iget-object v0, v1, Lexplorer/YearKt$YearScreen$5$1$2;->$app:Landroid/content/Context;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0}, Lexplorer/RecordedRunKt;->androidWorkoutCache(Landroid/content/Context;)Lexplorer/WorkoutCache;

    move-result-object v3

    .line 217
    .local v3, "cache":Lexplorer/WorkoutCache;
    iget-object v0, v1, Lexplorer/YearKt$YearScreen$5$1$2;->$savedWeek:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    iget-object v4, v1, Lexplorer/YearKt$YearScreen$5$1$2;->$weekRefs:Ljava/util/List;

    iget-object v5, v1, Lexplorer/YearKt$YearScreen$5$1$2;->$shown:Ljava/time/LocalDate;

    iget-object v6, v1, Lexplorer/YearKt$YearScreen$5$1$2;->$monday:Ljava/time/LocalDate;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v0, 0x0

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v10, v0, 0x1

    if-gez v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_0
    check-cast v9, Lexplorer/WeekSession;

    .local v0, "i":I
    .local v9, "day":Lexplorer/WeekSession;
    const/4 v11, 0x0

    .line 218
    .local v11, "$i$a$-flatMapIndexedIterable-YearKt$YearScreen$5$1$2$results$1":I
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    move-object v0, v12

    check-cast v0, Ljava/util/List;

    .line 219
    .local v0, "refs":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_8

    move-object v12, v6

    check-cast v12, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {v5, v12}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v12

    if-ltz v12, :cond_1

    invoke-virtual {v9}, Lexplorer/WeekSession;->getType()I

    move-result v12

    if-eqz v12, :cond_1

    move-object/from16 v19, v2

    move-object v14, v3

    move-object/from16 v32, v4

    move-object/from16 v33, v5

    goto/16 :goto_8

    .line 220
    :cond_1
    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 5558
    .local v12, "$i$f$map":I
    new-instance v13, Ljava/util/ArrayList;

    const/16 v14, 0xa

    invoke-static {v0, v14}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v15

    invoke-direct {v13, v15}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v13, Ljava/util/Collection;

    .local v0, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v13, "destination$iv$iv":Ljava/util/Collection;
    const/4 v15, 0x0

    .line 5559
    .local v15, "$i$f$mapTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    .end local v0    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :goto_1
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 5560
    .local v0, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v0

    check-cast v14, Lexplorer/SessionRef;

    .end local v0    # "item$iv$iv":Ljava/lang/Object;
    .local v14, "ref":Lexplorer/SessionRef;
    const/16 v17, 0x0

    .line 221
    .local v17, "$i$a$-map-YearKt$YearScreen$5$1$2$results$1$1":I
    const/16 v18, 0x0

    :try_start_0
    invoke-virtual {v3, v14}, Lexplorer/WorkoutCache;->detail(Lexplorer/SessionRef;)Lexplorer/CalendarRead;

    move-result-object v0
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :try_start_1
    invoke-virtual {v0}, Lexplorer/CalendarRead;->getRun()Lexplorer/Run;

    move-result-object v0
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_2

    .end local v3    # "cache":Lexplorer/WorkoutCache;
    .end local v9    # "day":Lexplorer/WeekSession;
    .end local v13    # "destination$iv$iv":Ljava/util/Collection;
    .end local v14    # "ref":Lexplorer/SessionRef;
    :catch_0
    move-exception v0

    move-object/from16 v19, v2

    goto/16 :goto_7

    .restart local v3    # "cache":Lexplorer/WorkoutCache;
    .restart local v9    # "day":Lexplorer/WeekSession;
    .restart local v13    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v14    # "ref":Lexplorer/SessionRef;
    :catch_1
    move-exception v0

    move-object/from16 v0, v18

    .line 222
    .local v0, "run":Lexplorer/Run;
    :goto_2
    invoke-virtual {v14}, Lexplorer/SessionRef;->getType()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v19, v2

    .end local v2    # "$result":Ljava/lang/Object;
    .local v19, "$result":Ljava/lang/Object;
    const-string v2, "OTHER"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    .line 223
    .end local v14    # "ref":Lexplorer/SessionRef;
    .local v1, "strength":Z
    if-eqz v1, :cond_2

    const/16 v2, 0x9

    move/from16 v21, v2

    goto :goto_3

    :cond_2
    const/16 v21, 0xa

    .line 224
    :goto_3
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lexplorer/Run;->getDuration()Ljava/time/Duration;

    move-result-object v2

    if-eqz v2, :cond_3

    move-object v14, v3

    .end local v3    # "cache":Lexplorer/WorkoutCache;
    .local v14, "cache":Lexplorer/WorkoutCache;
    invoke-virtual {v2}, Ljava/time/Duration;->toMillis()J

    move-result-wide v2

    .line 5561
    .local v2, "it":J
    const/16 v20, 0x0

    .line 224
    .local v20, "$i$a$-let-YearKt$YearScreen$5$1$2$results$1$1$1":I
    move-object/from16 v32, v4

    move-object/from16 v33, v5

    long-to-double v4, v2

    const-wide v22, 0x40ed4c0000000000L    # 60000.0

    div-double v4, v4, v22

    invoke-static {v4, v5}, Lkotlin/math/MathKt;->roundToInt(D)I

    move-result v2

    move/from16 v22, v2

    .end local v2    # "it":J
    .end local v20    # "$i$a$-let-YearKt$YearScreen$5$1$2$results$1$1$1":I
    goto :goto_4

    .end local v14    # "cache":Lexplorer/WorkoutCache;
    .restart local v3    # "cache":Lexplorer/WorkoutCache;
    :cond_3
    move-object v14, v3

    move-object/from16 v32, v4

    move-object/from16 v33, v5

    .end local v3    # "cache":Lexplorer/WorkoutCache;
    .restart local v14    # "cache":Lexplorer/WorkoutCache;
    invoke-virtual {v9}, Lexplorer/WeekSession;->getMinutes()I

    move-result v2

    move/from16 v22, v2

    .line 223
    :goto_4
    nop

    .line 225
    if-eqz v1, :cond_4

    const-wide/16 v2, 0x0

    move-wide/from16 v24, v2

    goto :goto_6

    .end local v1    # "strength":Z
    :cond_4
    if-eqz v0, :cond_5

    invoke-static {v0}, Lexplorer/TicketBridge;->detailMeters(Lexplorer/Run;)Ljava/lang/Double;

    move-result-object v18

    nop

    .end local v0    # "run":Lexplorer/Run;
    :cond_5
    invoke-static/range {v18 .. v18}, Lexplorer/YearKt;->access$valid(Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v0

    const/16 v2, 0x3e8

    int-to-double v2, v2

    div-double/2addr v0, v2

    goto :goto_5

    :cond_6
    invoke-virtual {v9}, Lexplorer/WeekSession;->getDistance()D

    move-result-wide v0

    :goto_5
    move-wide/from16 v24, v0

    .line 223
    :goto_6
    new-instance v0, Lexplorer/WeekSession;

    const/16 v27, 0x0

    const/16 v23, 0x0

    const/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0xf4

    const/16 v31, 0x0

    move-object/from16 v20, v0

    invoke-direct/range {v20 .. v31}, Lexplorer/WeekSession;-><init>(IILjava/lang/String;DLjava/util/List;ZLjava/util/List;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 225
    nop

    .line 5560
    .end local v17    # "$i$a$-map-YearKt$YearScreen$5$1$2$results$1$1":I
    invoke-interface {v13, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p0

    move-object v3, v14

    move-object/from16 v2, v19

    move-object/from16 v4, v32

    move-object/from16 v5, v33

    const/16 v14, 0xa

    goto/16 :goto_1

    .line 221
    .end local v9    # "day":Lexplorer/WeekSession;
    .end local v13    # "destination$iv$iv":Ljava/util/Collection;
    .end local v14    # "cache":Lexplorer/WorkoutCache;
    .end local v19    # "$result":Ljava/lang/Object;
    .local v2, "$result":Ljava/lang/Object;
    .restart local v17    # "$i$a$-map-YearKt$YearScreen$5$1$2$results$1$1":I
    :catch_2
    move-exception v0

    move-object/from16 v19, v2

    .end local v2    # "$result":Ljava/lang/Object;
    .local v0, "e":Ljava/util/concurrent/CancellationException;
    .restart local v19    # "$result":Ljava/lang/Object;
    :goto_7
    throw v0

    .line 5559
    .end local v0    # "e":Ljava/util/concurrent/CancellationException;
    .end local v17    # "$i$a$-map-YearKt$YearScreen$5$1$2$results$1$1":I
    .end local v19    # "$result":Ljava/lang/Object;
    .restart local v2    # "$result":Ljava/lang/Object;
    .restart local v3    # "cache":Lexplorer/WorkoutCache;
    .restart local v9    # "day":Lexplorer/WeekSession;
    .restart local v13    # "destination$iv$iv":Ljava/util/Collection;
    :cond_7
    move-object/from16 v19, v2

    move-object v14, v3

    move-object/from16 v32, v4

    move-object/from16 v33, v5

    .line 5562
    .end local v2    # "$result":Ljava/lang/Object;
    .end local v3    # "cache":Lexplorer/WorkoutCache;
    .end local v9    # "day":Lexplorer/WeekSession;
    .restart local v14    # "cache":Lexplorer/WorkoutCache;
    .restart local v19    # "$result":Ljava/lang/Object;
    nop

    .end local v13    # "destination$iv$iv":Ljava/util/Collection;
    .end local v15    # "$i$f$mapTo":I
    move-object v0, v13

    check-cast v0, Ljava/util/List;

    .line 5558
    goto :goto_9

    .line 219
    .end local v12    # "$i$f$map":I
    .end local v14    # "cache":Lexplorer/WorkoutCache;
    .end local v19    # "$result":Ljava/lang/Object;
    .local v0, "refs":Ljava/util/List;
    .restart local v2    # "$result":Ljava/lang/Object;
    .restart local v3    # "cache":Lexplorer/WorkoutCache;
    .restart local v9    # "day":Lexplorer/WeekSession;
    :cond_8
    move-object/from16 v19, v2

    move-object v14, v3

    move-object/from16 v32, v4

    move-object/from16 v33, v5

    .end local v0    # "refs":Ljava/util/List;
    .end local v2    # "$result":Ljava/lang/Object;
    .end local v3    # "cache":Lexplorer/WorkoutCache;
    .restart local v14    # "cache":Lexplorer/WorkoutCache;
    .restart local v19    # "$result":Ljava/lang/Object;
    :goto_8
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 5558
    .end local v9    # "day":Lexplorer/WeekSession;
    :goto_9
    check-cast v0, Ljava/lang/Iterable;

    .line 226
    nop

    .line 217
    .end local v11    # "$i$a$-flatMapIndexedIterable-YearKt$YearScreen$5$1$2$results$1":I
    invoke-static {v7, v0}, Lkotlin/collections/CollectionsKt;->addAll(Ljava/util/Collection;Ljava/lang/Iterable;)Z

    move-object/from16 v1, p0

    move v0, v10

    move-object v3, v14

    move-object/from16 v2, v19

    move-object/from16 v4, v32

    move-object/from16 v5, v33

    goto/16 :goto_0

    .end local v14    # "cache":Lexplorer/WorkoutCache;
    .end local v19    # "$result":Ljava/lang/Object;
    .restart local v2    # "$result":Ljava/lang/Object;
    .restart local v3    # "cache":Lexplorer/WorkoutCache;
    :cond_9
    move-object v0, v7

    check-cast v0, Ljava/util/List;

    .line 228
    .local v0, "results":Ljava/util/List;
    invoke-static {v0}, Lexplorer/YearKt;->access$weekSummary(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
