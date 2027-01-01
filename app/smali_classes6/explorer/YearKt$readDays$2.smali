.class final Lexplorer/YearKt$readDays$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->readDays(Lexplorer/WorkoutCache;Lexplorer/MonthIndex;Ljava/time/ZoneId;Ljava/time/LocalDate;Ljava/io/File;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/util/Map<",
        "Ljava/time/LocalDate;",
        "+",
        "Lexplorer/DayRuns;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$readDays$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,5557:1\n774#2:5558\n865#2,2:5559\n1563#2:5562\n1634#2,3:5563\n1869#2,2:5566\n1491#2:5568\n1516#2,3:5569\n1519#2,3:5579\n1252#2,2:5584\n1617#2,9:5586\n1869#2:5595\n1870#2:5597\n1626#2:5598\n1617#2,9:5599\n1869#2:5608\n1870#2:5610\n1626#2:5611\n1563#2:5612\n1634#2,3:5613\n1255#2:5616\n1#3:5561\n1#3:5596\n1#3:5609\n384#4,7:5572\n465#4:5582\n415#4:5583\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$readDays$2\n*L\n71#1:5558\n71#1:5559,2\n80#1:5562\n80#1:5563,3\n91#1:5566,2\n95#1:5568\n95#1:5569,3\n95#1:5579,3\n95#1:5584,2\n96#1:5586,9\n96#1:5595\n96#1:5597\n96#1:5598\n97#1:5599,9\n97#1:5608\n97#1:5610\n97#1:5611\n98#1:5612\n98#1:5613,3\n95#1:5616\n96#1:5596\n97#1:5609\n95#1:5572,7\n95#1:5582\n95#1:5583\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001*\u00020\u0004H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Ljava/time/LocalDate;",
        "Lexplorer/DayRuns;",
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
    c = "explorer.YearKt$readDays$2"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $archive:Ljava/io/File;

.field final synthetic $cache:Lexplorer/WorkoutCache;

.field final synthetic $index:Lexplorer/MonthIndex;

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $zone:Ljava/time/ZoneId;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lexplorer/MonthIndex;Ljava/io/File;Ljava/time/ZoneId;Ljava/time/LocalDate;Lexplorer/WorkoutCache;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/MonthIndex;",
            "Ljava/io/File;",
            "Ljava/time/ZoneId;",
            "Ljava/time/LocalDate;",
            "Lexplorer/WorkoutCache;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$readDays$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$readDays$2;->$index:Lexplorer/MonthIndex;

    iput-object p2, p0, Lexplorer/YearKt$readDays$2;->$archive:Ljava/io/File;

    iput-object p3, p0, Lexplorer/YearKt$readDays$2;->$zone:Ljava/time/ZoneId;

    iput-object p4, p0, Lexplorer/YearKt$readDays$2;->$today:Ljava/time/LocalDate;

    iput-object p5, p0, Lexplorer/YearKt$readDays$2;->$cache:Lexplorer/WorkoutCache;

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

    new-instance v7, Lexplorer/YearKt$readDays$2;

    iget-object v1, p0, Lexplorer/YearKt$readDays$2;->$index:Lexplorer/MonthIndex;

    iget-object v2, p0, Lexplorer/YearKt$readDays$2;->$archive:Ljava/io/File;

    iget-object v3, p0, Lexplorer/YearKt$readDays$2;->$zone:Ljava/time/ZoneId;

    iget-object v4, p0, Lexplorer/YearKt$readDays$2;->$today:Ljava/time/LocalDate;

    iget-object v5, p0, Lexplorer/YearKt$readDays$2;->$cache:Lexplorer/WorkoutCache;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lexplorer/YearKt$readDays$2;-><init>(Lexplorer/MonthIndex;Ljava/io/File;Ljava/time/ZoneId;Ljava/time/LocalDate;Lexplorer/WorkoutCache;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lexplorer/YearKt$readDays$2;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$readDays$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$readDays$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$readDays$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$readDays$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 70
    iget v0, v1, Lexplorer/YearKt$readDays$2;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget-object v0, v1, Lexplorer/YearKt$readDays$2;->L$0:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    .line 71
    .local v3, "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    iget-object v0, v1, Lexplorer/YearKt$readDays$2;->$index:Lexplorer/MonthIndex;

    invoke-virtual {v0}, Lexplorer/MonthIndex;->getSessions()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    iget-object v4, v1, Lexplorer/YearKt$readDays$2;->$zone:Ljava/time/ZoneId;

    iget-object v5, v1, Lexplorer/YearKt$readDays$2;->$today:Ljava/time/LocalDate;

    const/4 v6, 0x0

    .line 5558
    .local v6, "$i$f$filter":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .local v0, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v7, "destination$iv$iv":Ljava/util/Collection;
    const/4 v8, 0x0

    .line 5559
    .local v8, "$i$f$filterTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    .end local v0    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_0
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v10, 0x0

    if-eqz v0, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .local v0, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v0

    check-cast v11, Lexplorer/SessionRef;

    .local v11, "it":Lexplorer/SessionRef;
    const/4 v12, 0x0

    .line 71
    .local v12, "$i$a$-filter-YearKt$readDays$2$refs$1":I
    const/4 v13, 0x3

    new-array v13, v13, [Ljava/lang/String;

    const-string v14, "RUNNING"

    aput-object v14, v13, v10

    const-string v14, "TRACK_RUNNING"

    const/4 v15, 0x1

    aput-object v14, v13, v15

    const/4 v14, 0x2

    const-string v16, "TREADMILL"

    aput-object v16, v13, v14

    invoke-static {v13}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v13

    invoke-virtual {v11}, Lexplorer/SessionRef;->getType()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    .line 72
    invoke-virtual {v11}, Lexplorer/SessionRef;->getStart()Ljava/time/Instant;

    move-result-object v13

    invoke-virtual {v13, v4}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v13

    invoke-virtual {v13}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v13

    move-object v14, v5

    check-cast v14, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {v13, v14}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v13

    if-gtz v13, :cond_1

    move v10, v15

    goto :goto_1

    .end local v11    # "it":Lexplorer/SessionRef;
    :cond_1
    nop

    .line 5559
    .end local v12    # "$i$a$-filter-YearKt$readDays$2$refs$1":I
    :goto_1
    if-eqz v10, :cond_0

    invoke-interface {v7, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 5560
    .end local v0    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$i$f$filterTo":I
    move-object v0, v7

    check-cast v0, Ljava/util/List;

    .line 5558
    nop

    .line 71
    .end local v6    # "$i$f$filter":I
    move-object v4, v0

    .line 73
    .local v4, "refs":Ljava/util/List;
    new-instance v0, Ljava/io/File;

    iget-object v5, v1, Lexplorer/YearKt$readDays$2;->$archive:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v1, Lexplorer/YearKt$readDays$2;->$archive:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ".summary1"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v5, v0

    .line 74
    .local v5, "file":Ljava/io/File;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, v1, Lexplorer/YearKt$readDays$2;->$archive:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v6, 0x2f

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, v1, Lexplorer/YearKt$readDays$2;->$archive:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v7

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v7, v1, Lexplorer/YearKt$readDays$2;->$zone:Ljava/time/ZoneId;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 75
    .local v6, "stamp":Ljava/lang/String;
    const-string v7, "/archive-position-v2"
    invoke-virtual {v6, v7}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    nop

    .line 76
    const/4 v7, 0x0

    :try_start_0
    new-instance v0, Ljava/io/ObjectInputStream;

    new-instance v8, Ljava/io/BufferedInputStream;

    new-instance v9, Ljava/io/FileInputStream;

    invoke-direct {v9, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v9, Ljava/io/InputStream;

    invoke-direct {v8, v9}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v8, Ljava/io/InputStream;

    invoke-direct {v0, v8}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v8, v0

    check-cast v8, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v0, v8

    check-cast v0, Ljava/io/ObjectInputStream;

    .local v0, "input":Ljava/io/ObjectInputStream;
    const/4 v9, 0x0

    .line 77
    .local v9, "$i$a$-use-YearKt$readDays$2$saved$1":I
    invoke-virtual {v0}, Ljava/io/ObjectInputStream;->readUTF()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    move-object v12, v7

    goto :goto_3

    :cond_3
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v11

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12, v11}, Ljava/util/ArrayList;-><init>(I)V

    :goto_2
    if-ge v10, v11, :cond_4

    .line 5561
    const/4 v13, 0x0

    .line 77
    .local v13, "$i$a$-List-YearKt$readDays$2$saved$1$1":I
    invoke-virtual {v0}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lexplorer/Effort;

    .end local v13    # "$i$a$-List-YearKt$readDays$2$saved$1$1":I
    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .end local v0    # "input":Ljava/io/ObjectInputStream;
    :cond_4
    check-cast v12, Ljava/util/List;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 76
    .end local v9    # "$i$a$-use-YearKt$readDays$2$saved$1":I
    :goto_3
    :try_start_2
    invoke-static {v8, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v9, v0

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v3    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    .end local v4    # "refs":Ljava/util/List;
    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "stamp":Ljava/lang/String;
    .end local p0    # "this":Lexplorer/YearKt$readDays$2;
    :try_start_3
    throw v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v2    # "$result":Ljava/lang/Object;
    .restart local v3    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    .restart local v4    # "refs":Ljava/util/List;
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "stamp":Ljava/lang/String;
    .restart local p0    # "this":Lexplorer/YearKt$readDays$2;
    :catchall_1
    move-exception v0

    move-object v10, v0

    :try_start_4
    invoke-static {v8, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v3    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    .end local v4    # "refs":Ljava/util/List;
    .end local v5    # "file":Ljava/io/File;
    .end local v6    # "stamp":Ljava/lang/String;
    .end local p0    # "this":Lexplorer/YearKt$readDays$2;
    throw v10
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 79
    .restart local v2    # "$result":Ljava/lang/Object;
    .restart local v3    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    .restart local v4    # "refs":Ljava/util/List;
    .restart local v5    # "file":Ljava/io/File;
    .restart local v6    # "stamp":Ljava/lang/String;
    .restart local p0    # "this":Lexplorer/YearKt$readDays$2;
    :catch_0
    move-exception v0

    move-object v12, v7

    .line 75
    :goto_4
    move-object v0, v12

    .line 80
    .local v0, "saved":Ljava/util/List;
    const/16 v8, 0xa

    if-nez v0, :cond_7

    move-object v9, v4

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$map$iv":Ljava/lang/Iterable;
    iget-object v10, v1, Lexplorer/YearKt$readDays$2;->$cache:Lexplorer/WorkoutCache;

    const/4 v11, 0x0

    .line 5562
    .local v11, "$i$f$map":I
    new-instance v12, Ljava/util/ArrayList;

    invoke-static {v9, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v13

    invoke-direct {v12, v13}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v12, Ljava/util/Collection;

    .local v9, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v12, "destination$iv$iv":Ljava/util/Collection;
    const/4 v13, 0x0

    .line 5563
    .local v13, "$i$f$mapTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    .end local v9    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :goto_5
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 5564
    .local v9, "item$iv$iv":Ljava/lang/Object;
    move-object v15, v9

    check-cast v15, Lexplorer/SessionRef;

    .end local v9    # "item$iv$iv":Ljava/lang/Object;
    .local v15, "ref":Lexplorer/SessionRef;
    const/4 v9, 0x0

    .line 81
    .local v9, "$i$a$-map-YearKt$readDays$2$summaries$1":I
    invoke-static {v3}, Lkotlinx/coroutines/CoroutineScopeKt;->ensureActive(Lkotlinx/coroutines/CoroutineScope;)V

    .line 82
    invoke-virtual {v10, v15}, Lexplorer/WorkoutCache;->detail(Lexplorer/SessionRef;)Lexplorer/CalendarRead;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lexplorer/CalendarRead;->getRun()Lexplorer/Run;

    move-result-object v16

    if-eqz v16, :cond_5

    .local v16, "r":Lexplorer/Run;
    const/16 v17, 0x0

    .line 83
    .local v17, "$i$a$-let-YearKt$readDays$2$summaries$1$1":I
    new-instance v27, Lexplorer/Effort;

    invoke-virtual {v15}, Lexplorer/SessionRef;->getStart()Ljava/time/Instant;

    move-result-object v19

    invoke-virtual/range {v16 .. v16}, Lexplorer/Run;->getDuration()Ljava/time/Duration;

    move-result-object v18

    move/from16 v28, v9

    .end local v9    # "$i$a$-map-YearKt$readDays$2$summaries$1":I
    .local v28, "$i$a$-map-YearKt$readDays$2$summaries$1":I
    invoke-virtual/range {v18 .. v18}, Ljava/time/Duration;->toMillis()J

    move-result-wide v8

    long-to-double v8, v8

    const-wide v20, 0x408f400000000000L    # 1000.0

    div-double v8, v8, v20

    invoke-static {v8, v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v8

    invoke-static {v8}, Lexplorer/YearKt;->access$valid(Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v20

    invoke-virtual/range {v16 .. v16}, Lexplorer/Run;->getMeters()Ljava/lang/Double;

    move-result-object v8

    invoke-static {v8}, Lexplorer/YearKt;->access$valid(Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v21

    invoke-virtual/range {v16 .. v16}, Lexplorer/Run;->getMeanHr()Ljava/lang/Double;

    move-result-object v8

    invoke-static {v8}, Lexplorer/YearKt;->access$valid(Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v22

    .line 84
    .end local v15    # "ref":Lexplorer/SessionRef;
    invoke-virtual/range {v16 .. v16}, Lexplorer/Run;->getMaxHr()Ljava/lang/Double;

    move-result-object v8

    invoke-static {v8}, Lexplorer/YearKt;->access$valid(Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v23

    invoke-virtual/range {v16 .. v16}, Lexplorer/Run;->getVo2Max()Ljava/lang/Double;

    move-result-object v8

    invoke-static {v8}, Lexplorer/YearKt;->access$valid(Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v24

    invoke-virtual/range {v16 .. v16}, Lexplorer/Run;->getMeanCadence()Ljava/lang/Double;

    move-result-object v8

    invoke-static {v8}, Lexplorer/YearKt;->access$valid(Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v25

    invoke-virtual/range {v16 .. v16}, Lexplorer/Run;->getKcal()D

    move-result-wide v8

    invoke-static {v8, v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v8

    invoke-static {v8}, Lexplorer/YearKt;->access$valid(Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v26

    .line 83
    move-object/from16 v18, v27

    invoke-direct/range {v18 .. v26}, Lexplorer/Effort;-><init>(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;)V

    .line 84
    nop

    .line 82
    .end local v16    # "r":Lexplorer/Run;
    .end local v17    # "$i$a$-let-YearKt$readDays$2$summaries$1$1":I
    move-object/from16 v8, v27

    goto :goto_6

    .end local v28    # "$i$a$-map-YearKt$readDays$2$summaries$1":I
    .restart local v9    # "$i$a$-map-YearKt$readDays$2$summaries$1":I
    .restart local v15    # "ref":Lexplorer/SessionRef;
    :cond_5
    move/from16 v28, v9

    .end local v9    # "$i$a$-map-YearKt$readDays$2$summaries$1":I
    .restart local v28    # "$i$a$-map-YearKt$readDays$2$summaries$1":I
    move-object v8, v7

    .line 85
    .end local v15    # "ref":Lexplorer/SessionRef;
    :goto_6
    nop

    .line 5564
    .end local v28    # "$i$a$-map-YearKt$readDays$2$summaries$1":I
    invoke-interface {v12, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/16 v8, 0xa

    goto/16 :goto_5

    .line 5565
    .end local v3    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :cond_6
    nop

    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v13    # "$i$f$mapTo":I
    move-object v3, v12

    check-cast v3, Ljava/util/List;

    .line 5562
    goto :goto_7

    .line 80
    .end local v11    # "$i$f$map":I
    .restart local v3    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :cond_7
    move-object v3, v0

    .end local v3    # "$this$withContext":Lkotlinx/coroutines/CoroutineScope;
    :goto_7
    nop

    .line 87
    .local v3, "summaries":Ljava/util/List;
    if-nez v0, :cond_9

    .line 88
    .end local v0    # "saved":Ljava/util/List;
    :try_start_5
    new-instance v0, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ".tmp"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 89
    .local v0, "tmp":Ljava/io/File;
    new-instance v8, Ljava/io/ObjectOutputStream;

    new-instance v9, Ljava/io/BufferedOutputStream;

    new-instance v10, Ljava/io/FileOutputStream;

    invoke-direct {v10, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v10, Ljava/io/OutputStream;

    invoke-direct {v9, v10}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    check-cast v9, Ljava/io/OutputStream;

    invoke-direct {v8, v9}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V

    check-cast v8, Ljava/io/Closeable;
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_1

    :try_start_6
    move-object v9, v8

    check-cast v9, Ljava/io/ObjectOutputStream;

    .local v9, "out":Ljava/io/ObjectOutputStream;
    const/4 v10, 0x0

    .line 90
    .local v10, "$i$a$-use-YearKt$readDays$2$1":I
    invoke-virtual {v9, v6}, Ljava/io/ObjectOutputStream;->writeUTF(Ljava/lang/String;)V

    .line 91
    .end local v6    # "stamp":Ljava/lang/String;
    move-object v6, v3

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 5566
    .local v11, "$i$f$forEach":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    .end local v6    # "$this$forEach$iv":Ljava/lang/Iterable;
    :goto_8
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v13, v6

    check-cast v13, Lexplorer/Effort;

    .local v13, "it":Lexplorer/Effort;
    const/4 v14, 0x0

    .line 91
    .local v14, "$i$a$-forEach-YearKt$readDays$2$1$1":I
    invoke-virtual {v9, v13}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 5566
    .end local v6    # "element$iv":Ljava/lang/Object;
    .end local v13    # "it":Lexplorer/Effort;
    .end local v14    # "$i$a$-forEach-YearKt$readDays$2$1$1":I
    goto :goto_8

    .line 5567
    :cond_8
    nop

    .line 92
    .end local v11    # "$i$f$forEach":I
    nop

    .end local v9    # "out":Ljava/io/ObjectOutputStream;
    .end local v10    # "$i$a$-use-YearKt$readDays$2$1":I
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 89
    :try_start_7
    invoke-static {v8, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 93
    invoke-virtual {v0, v5}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    .end local v0    # "tmp":Ljava/io/File;
    .end local v5    # "file":Ljava/io/File;
    goto :goto_9

    .line 89
    :catchall_2
    move-exception v0

    move-object v5, v0

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v3    # "summaries":Ljava/util/List;
    .end local v4    # "refs":Ljava/util/List;
    .end local p0    # "this":Lexplorer/YearKt$readDays$2;
    :try_start_8
    throw v5
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .restart local v2    # "$result":Ljava/lang/Object;
    .restart local v3    # "summaries":Ljava/util/List;
    .restart local v4    # "refs":Ljava/util/List;
    .restart local p0    # "this":Lexplorer/YearKt$readDays$2;
    :catchall_3
    move-exception v0

    move-object v6, v0

    :try_start_9
    invoke-static {v8, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v3    # "summaries":Ljava/util/List;
    .end local v4    # "refs":Ljava/util/List;
    .end local p0    # "this":Lexplorer/YearKt$readDays$2;
    throw v6
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1

    .line 94
    .restart local v2    # "$result":Ljava/lang/Object;
    .restart local v3    # "summaries":Ljava/util/List;
    .restart local v4    # "refs":Ljava/util/List;
    .restart local p0    # "this":Lexplorer/YearKt$readDays$2;
    :catch_1
    move-exception v0

    .line 95
    :cond_9
    :goto_9
    move-object v0, v4

    check-cast v0, Ljava/util/Collection;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->getIndices(Ljava/util/Collection;)Lkotlin/ranges/IntRange;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$groupBy$iv":Ljava/lang/Iterable;
    iget-object v5, v1, Lexplorer/YearKt$readDays$2;->$zone:Ljava/time/ZoneId;

    const/4 v6, 0x0

    .line 5568
    .local v6, "$i$f$groupBy":I
    new-instance v8, Ljava/util/LinkedHashMap;

    invoke-direct {v8}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v8, Ljava/util/Map;

    .local v0, "$this$groupByTo$iv$iv":Ljava/lang/Iterable;
    .local v8, "destination$iv$iv":Ljava/util/Map;
    const/4 v9, 0x0

    .line 5569
    .local v9, "$i$f$groupByTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    .end local v0    # "$this$groupByTo$iv$iv":Ljava/lang/Iterable;
    :goto_a
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 5570
    .local v0, "element$iv$iv":Ljava/lang/Object;
    move-object v11, v0

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .local v11, "it":I
    const/4 v12, 0x0

    .line 95
    .local v12, "$i$a$-groupBy-YearKt$readDays$2$3":I
    invoke-interface {v4, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lexplorer/SessionRef;

    invoke-virtual {v13}, Lexplorer/SessionRef;->getStart()Ljava/time/Instant;

    move-result-object v13

    invoke-virtual {v13, v5}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v13

    invoke-virtual {v13}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v11

    .line 5570
    .end local v11    # "it":I
    .end local v12    # "$i$a$-groupBy-YearKt$readDays$2$3":I
    nop

    .line 5571
    .local v11, "key$iv$iv":Ljava/lang/Object;
    move-object v12, v8

    .local v12, "$this$getOrPut$iv$iv$iv":Ljava/util/Map;
    const/4 v13, 0x0

    .line 5572
    .local v13, "$i$f$getOrPut":I
    invoke-interface {v12, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    .line 5573
    .local v14, "value$iv$iv$iv":Ljava/lang/Object;
    if-nez v14, :cond_a

    .line 5574
    .end local v14    # "value$iv$iv$iv":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 5571
    .local v14, "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$1$iv$iv":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/List;

    .line 5574
    .end local v14    # "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$1$iv$iv":I
    move-object v14, v15

    .line 5575
    .local v14, "answer$iv$iv$iv":Ljava/lang/Object;
    invoke-interface {v12, v11, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5576
    .end local v11    # "key$iv$iv":Ljava/lang/Object;
    .end local v12    # "$this$getOrPut$iv$iv$iv":Ljava/util/Map;
    nop

    .end local v14    # "answer$iv$iv$iv":Ljava/lang/Object;
    goto :goto_b

    .line 5578
    .local v14, "value$iv$iv$iv":Ljava/lang/Object;
    :cond_a
    nop

    .line 5573
    .end local v14    # "value$iv$iv$iv":Ljava/lang/Object;
    :goto_b
    nop

    .line 5571
    .end local v13    # "$i$f$getOrPut":I
    move-object v11, v14

    check-cast v11, Ljava/util/List;

    .line 5579
    .local v11, "list$iv$iv":Ljava/util/List;
    invoke-interface {v11, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .end local v11    # "list$iv$iv":Ljava/util/List;
    goto :goto_a

    .line 5581
    .end local v0    # "element$iv$iv":Ljava/lang/Object;
    :cond_b
    nop

    .line 5568
    .end local v8    # "destination$iv$iv":Ljava/util/Map;
    .end local v9    # "$i$f$groupByTo":I
    nop

    .end local v6    # "$i$f$groupBy":I
    move-object v0, v8

    .line 95
    .local v0, "$this$mapValues$iv":Ljava/util/Map;
    const/4 v5, 0x0

    .line 5582
    .local v5, "$i$f$mapValues":I
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v8

    invoke-static {v8}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v8

    invoke-direct {v6, v8}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v6, Ljava/util/Map;

    .local v0, "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    .local v6, "destination$iv$iv":Ljava/util/Map;
    const/4 v8, 0x0

    .line 5583
    .local v8, "$i$f$mapValuesTo":I
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    move-object v0, v9

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$associateByTo$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 5584
    .local v9, "$i$f$associateByTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    .end local v0    # "$this$associateByTo$iv$iv$iv":Ljava/lang/Iterable;
    :goto_c
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 5585
    .local v0, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v11, v0

    check-cast v11, Ljava/util/Map$Entry;

    .local v11, "it$iv$iv":Ljava/util/Map$Entry;
    const/4 v12, 0x0

    .line 5583
    .local v12, "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1$iv$iv":I
    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    .line 5585
    .end local v11    # "it$iv$iv":Ljava/util/Map$Entry;
    .end local v12    # "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1$iv$iv":I
    move-object v12, v0

    check-cast v12, Ljava/util/Map$Entry;

    .end local v0    # "element$iv$iv$iv":Ljava/lang/Object;
    const/4 v0, 0x0

    .local v0, "$i$a$-mapValues-YearKt$readDays$2$4":I
    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/List;

    .line 96
    .local v12, "ids":Ljava/util/List;
    move-object v13, v12

    check-cast v13, Ljava/lang/Iterable;

    .local v13, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 5586
    .local v14, "$i$f$mapNotNull":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/Collection;

    .local v13, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .local v15, "destination$iv$iv":Ljava/util/Collection;
    const/16 v16, 0x0

    .line 5594
    .local v16, "$i$f$mapNotNullTo":I
    nop

    .local v13, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 5595
    .local v17, "$i$f$forEach":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    .end local v13    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    :goto_d
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_d

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv$iv":Ljava/lang/Object;
    const/16 v19, 0x0

    .line 5594
    .local v19, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v20, v13

    check-cast v20, Ljava/lang/Number;

    invoke-virtual/range {v20 .. v20}, Ljava/lang/Number;->intValue()I

    move-result v7

    .local v7, "it":I
    const/16 v20, 0x0

    .line 96
    .local v20, "$i$a$-mapNotNull-YearKt$readDays$2$4$efforts$1":I
    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Lexplorer/Effort;

    .line 5594
    .end local v7    # "it":I
    .end local v20    # "$i$a$-mapNotNull-YearKt$readDays$2$4$efforts$1":I
    if-eqz v22, :cond_c

    move-object/from16 v7, v22

    .line 5596
    .local v7, "it$iv$iv":Ljava/lang/Object;
    const/16 v20, 0x0

    .line 5594
    .local v20, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v15, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 5595
    .end local v7    # "it$iv$iv":Ljava/lang/Object;
    .end local v13    # "element$iv$iv":Ljava/lang/Object;
    .end local v19    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v20    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_c
    const/4 v7, 0x0

    goto :goto_d

    .line 5597
    :cond_d
    nop

    .line 5598
    .end local v17    # "$i$f$forEach":I
    nop

    .end local v15    # "destination$iv$iv":Ljava/util/Collection;
    .end local v16    # "$i$f$mapNotNullTo":I
    move-object v7, v15

    check-cast v7, Ljava/util/List;

    .line 5586
    nop

    .line 96
    .end local v14    # "$i$f$mapNotNull":I
    nop

    .line 97
    .local v7, "efforts":Ljava/util/List;
    move-object v13, v7

    check-cast v13, Ljava/lang/Iterable;

    .local v13, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 5599
    .restart local v14    # "$i$f$mapNotNull":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/Collection;

    .local v13, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .restart local v15    # "destination$iv$iv":Ljava/util/Collection;
    const/16 v16, 0x0

    .line 5607
    .restart local v16    # "$i$f$mapNotNullTo":I
    nop

    .local v13, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 5608
    .restart local v17    # "$i$f$forEach":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    .end local v13    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    :goto_e
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_f

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv$iv":Ljava/lang/Object;
    const/16 v19, 0x0

    .line 5607
    .restart local v19    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object/from16 v20, v13

    check-cast v20, Lexplorer/Effort;

    .local v20, "it":Lexplorer/Effort;
    const/16 v22, 0x0

    .line 97
    .local v22, "$i$a$-mapNotNull-YearKt$readDays$2$4$distances$1":I
    invoke-virtual/range {v20 .. v20}, Lexplorer/Effort;->getMeters()Ljava/lang/Double;

    move-result-object v20

    .line 5607
    .end local v20    # "it":Lexplorer/Effort;
    .end local v22    # "$i$a$-mapNotNull-YearKt$readDays$2$4$distances$1":I
    if-eqz v20, :cond_e

    move-object/from16 v22, v20

    .line 5609
    .local v22, "it$iv$iv":Ljava/lang/Object;
    const/16 v20, 0x0

    .line 5607
    .local v20, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    move/from16 v23, v0

    move-object/from16 v0, v22

    .end local v22    # "it$iv$iv":Ljava/lang/Object;
    .local v0, "it$iv$iv":Ljava/lang/Object;
    .local v23, "$i$a$-mapValues-YearKt$readDays$2$4":I
    invoke-interface {v15, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .end local v0    # "it$iv$iv":Ljava/lang/Object;
    .end local v20    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    goto :goto_f

    .end local v23    # "$i$a$-mapValues-YearKt$readDays$2$4":I
    .local v0, "$i$a$-mapValues-YearKt$readDays$2$4":I
    :cond_e
    move/from16 v23, v0

    .line 5608
    .end local v0    # "$i$a$-mapValues-YearKt$readDays$2$4":I
    .end local v13    # "element$iv$iv":Ljava/lang/Object;
    .end local v19    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .restart local v23    # "$i$a$-mapValues-YearKt$readDays$2$4":I
    :goto_f
    move/from16 v0, v23

    goto :goto_e

    .line 5610
    .end local v23    # "$i$a$-mapValues-YearKt$readDays$2$4":I
    .restart local v0    # "$i$a$-mapValues-YearKt$readDays$2$4":I
    :cond_f
    move/from16 v23, v0

    .line 5611
    .end local v0    # "$i$a$-mapValues-YearKt$readDays$2$4":I
    .end local v17    # "$i$f$forEach":I
    .restart local v23    # "$i$a$-mapValues-YearKt$readDays$2$4":I
    nop

    .end local v15    # "destination$iv$iv":Ljava/util/Collection;
    .end local v16    # "$i$f$mapNotNullTo":I
    move-object v0, v15

    check-cast v0, Ljava/util/List;

    .line 5599
    nop

    .line 97
    .end local v14    # "$i$f$mapNotNull":I
    nop

    .line 98
    .local v0, "distances":Ljava/util/List;
    move-object v13, v12

    check-cast v13, Ljava/lang/Iterable;

    .local v13, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 5612
    .local v14, "$i$f$map":I
    new-instance v15, Ljava/util/ArrayList;

    move-object/from16 p1, v2

    const/16 v1, 0xa

    .end local v2    # "$result":Ljava/lang/Object;
    .local p1, "$result":Ljava/lang/Object;
    invoke-static {v13, v1}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v15, v2}, Ljava/util/ArrayList;-><init>(I)V

    move-object v2, v15

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    .local v13, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v15, 0x0

    .line 5613
    .local v15, "$i$f$mapTo":I
    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v16

    .end local v13    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :goto_10
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_10

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 5614
    .local v13, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v13

    check-cast v17, Ljava/lang/Number;

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Number;->intValue()I

    move-result v1

    .local v1, "it":I
    const/16 v17, 0x0

    .line 98
    .local v17, "$i$a$-map-YearKt$readDays$2$4$1":I
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v1, v19

    check-cast v1, Lexplorer/SessionRef;

    .line 5614
    .end local v1    # "it":I
    .end local v17    # "$i$a$-map-YearKt$readDays$2$4$1":I
    invoke-interface {v2, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    const/16 v1, 0xa

    goto :goto_10

    .line 5615
    .end local v13    # "item$iv$iv":Ljava/lang/Object;
    :cond_10
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v15    # "$i$f$mapTo":I
    move-object v1, v2

    check-cast v1, Ljava/util/List;

    .line 5612
    nop

    .line 98
    .end local v14    # "$i$f$map":I
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v13

    if-ne v2, v13, :cond_11

    move-object v2, v0

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->sumOfDouble(Ljava/lang/Iterable;)D

    move-result-wide v13

    invoke-static {v13, v14}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v2

    goto :goto_11

    :cond_11
    const/4 v2, 0x0

    .end local v0    # "distances":Ljava/util/List;
    .end local v12    # "ids":Ljava/util/List;
    :goto_11
    new-instance v0, Lexplorer/DayRuns;

    invoke-direct {v0, v1, v2, v7}, Lexplorer/DayRuns;-><init>(Ljava/util/List;Ljava/lang/Double;Ljava/util/List;)V

    .line 5585
    .end local v7    # "efforts":Ljava/util/List;
    .end local v23    # "$i$a$-mapValues-YearKt$readDays$2$4":I
    invoke-interface {v6, v11, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    goto/16 :goto_c

    .line 5616
    .end local p1    # "$result":Ljava/lang/Object;
    .local v2, "$result":Ljava/lang/Object;
    :cond_12
    nop

    .line 5583
    .end local v9    # "$i$f$associateByTo":I
    nop

    .line 5582
    .end local v6    # "destination$iv$iv":Ljava/util/Map;
    .end local v8    # "$i$f$mapValuesTo":I
    nop

    .line 99
    .end local v5    # "$i$f$mapValues":I
    # Supply the plan matcher from the background summary reader.
    move-object/from16 v1,p0
    iget-object v2,v1,Lexplorer/YearKt$readDays$2;->$cache:Lexplorer/WorkoutCache;
    iget-object v3,v1,Lexplorer/YearKt$readDays$2;->$index:Lexplorer/MonthIndex;
    invoke-virtual {v3}, Lexplorer/MonthIndex;->getSessions()Ljava/util/List;
    move-result-object v3
    invoke-static {v2,v3,v6}, Lexplorer/PlanRecords;->publish(Lexplorer/WorkoutCache;Ljava/util/List;Ljava/util/Map;)V
    return-object v6

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
