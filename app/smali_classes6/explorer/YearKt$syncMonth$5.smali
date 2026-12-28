.class final Lexplorer/YearKt$syncMonth$5;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->syncMonth(Lexplorer/WorkoutCache;Lexplorer/SamsungHealthRepository;Ljava/time/YearMonth;Ljava/time/LocalDate;Ljava/time/ZoneId;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlin/jvm/functions/Function2<",
        "-",
        "Lexplorer/SessionRef;",
        "-",
        "Lexplorer/CalendarRead;",
        "+",
        "Lkotlin/Unit;",
        ">;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$syncMonth$5\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,5557:1\n774#2:5558\n865#2,2:5559\n1869#2,2:5561\n216#3,2:5563\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$syncMonth$5\n*L\n113#1:5558\n113#1:5559,2\n113#1:5561,2\n114#1:5563,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u00012\u0018\u0010\u0002\u001a\u0014\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00010\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "emit",
        "Lkotlin/Function2;",
        "Lexplorer/SessionRef;",
        "Lexplorer/CalendarRead;"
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
    c = "explorer.YearKt$syncMonth$5"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $cache:Lexplorer/WorkoutCache;

.field final synthetic $fresh:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $prior:Lexplorer/MonthIndex;

.field final synthetic $since:Ljava/time/Instant;

.field synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lexplorer/MonthIndex;Ljava/util/LinkedHashMap;Ljava/time/Instant;Lexplorer/WorkoutCache;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/MonthIndex;",
            "Ljava/util/LinkedHashMap<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;",
            "Ljava/time/Instant;",
            "Lexplorer/WorkoutCache;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$syncMonth$5;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$syncMonth$5;->$prior:Lexplorer/MonthIndex;

    iput-object p2, p0, Lexplorer/YearKt$syncMonth$5;->$fresh:Ljava/util/LinkedHashMap;

    iput-object p3, p0, Lexplorer/YearKt$syncMonth$5;->$since:Ljava/time/Instant;

    iput-object p4, p0, Lexplorer/YearKt$syncMonth$5;->$cache:Lexplorer/WorkoutCache;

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

    new-instance v6, Lexplorer/YearKt$syncMonth$5;

    iget-object v1, p0, Lexplorer/YearKt$syncMonth$5;->$prior:Lexplorer/MonthIndex;

    iget-object v2, p0, Lexplorer/YearKt$syncMonth$5;->$fresh:Ljava/util/LinkedHashMap;

    iget-object v3, p0, Lexplorer/YearKt$syncMonth$5;->$since:Ljava/time/Instant;

    iget-object v4, p0, Lexplorer/YearKt$syncMonth$5;->$cache:Lexplorer/WorkoutCache;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/YearKt$syncMonth$5;-><init>(Lexplorer/MonthIndex;Ljava/util/LinkedHashMap;Ljava/time/Instant;Lexplorer/WorkoutCache;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lexplorer/YearKt$syncMonth$5;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/jvm/functions/Function2;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$syncMonth$5;->invoke(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lexplorer/SessionRef;",
            "-",
            "Lexplorer/CalendarRead;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$syncMonth$5;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$syncMonth$5;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$syncMonth$5;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 112
    iget v0, p0, Lexplorer/YearKt$syncMonth$5;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .local p1, "$result":Ljava/lang/Object;
    iget-object v0, p0, Lexplorer/YearKt$syncMonth$5;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/functions/Function2;

    .line 113
    .local v0, "emit":Lkotlin/jvm/functions/Function2;
    iget-object v1, p0, Lexplorer/YearKt$syncMonth$5;->$prior:Lexplorer/MonthIndex;

    invoke-virtual {v1}, Lexplorer/MonthIndex;->getSessions()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$filter$iv":Ljava/lang/Iterable;
    iget-object v2, p0, Lexplorer/YearKt$syncMonth$5;->$since:Ljava/time/Instant;

    const/4 v3, 0x0

    .line 5558
    .local v3, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v1, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .local v4, "destination$iv$iv":Ljava/util/Collection;
    const/4 v5, 0x0

    .line 5559
    .local v5, "$i$f$filterTo":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    .end local v1    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .local v1, "element$iv$iv":Ljava/lang/Object;
    move-object v7, v1

    check-cast v7, Lexplorer/SessionRef;

    .local v7, "it":Lexplorer/SessionRef;
    const/4 v8, 0x0

    .line 113
    .local v8, "$i$a$-filter-YearKt$syncMonth$5$1":I
    invoke-virtual {v7}, Lexplorer/SessionRef;->getStart()Ljava/time/Instant;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/time/Instant;->compareTo(Ljava/time/Instant;)I

    move-result v9

    if-gez v9, :cond_1

    const/4 v9, 0x1

    goto :goto_1

    .end local v7    # "it":Lexplorer/SessionRef;
    :cond_1
    const/4 v9, 0x0

    .line 5559
    .end local v8    # "$i$a$-filter-YearKt$syncMonth$5$1":I
    :goto_1
    if-eqz v9, :cond_0

    invoke-interface {v4, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 5560
    .end local v1    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$i$f$filterTo":I
    move-object v1, v4

    check-cast v1, Ljava/util/List;

    .line 5558
    nop

    .end local v3    # "$i$f$filter":I
    check-cast v1, Ljava/lang/Iterable;

    .line 113
    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    iget-object v2, p0, Lexplorer/YearKt$syncMonth$5;->$cache:Lexplorer/WorkoutCache;

    const/4 v3, 0x0

    .line 5561
    .local v3, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .local v1, "element$iv":Ljava/lang/Object;
    move-object v5, v1

    check-cast v5, Lexplorer/SessionRef;

    .local v5, "it":Lexplorer/SessionRef;
    const/4 v6, 0x0

    .line 113
    .local v6, "$i$a$-forEach-YearKt$syncMonth$5$2":I
    invoke-virtual {v2, v5}, Lexplorer/WorkoutCache;->detail(Lexplorer/SessionRef;)Lexplorer/CalendarRead;

    move-result-object v7

    invoke-interface {v0, v5, v7}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5561
    .end local v1    # "element$iv":Ljava/lang/Object;
    .end local v5    # "it":Lexplorer/SessionRef;
    .end local v6    # "$i$a$-forEach-YearKt$syncMonth$5$2":I
    goto :goto_2

    .line 5562
    :cond_3
    nop

    .line 114
    .end local v3    # "$i$f$forEach":I
    iget-object v1, p0, Lexplorer/YearKt$syncMonth$5;->$fresh:Ljava/util/LinkedHashMap;

    check-cast v1, Ljava/util/Map;

    .local v1, "$this$forEach$iv":Ljava/util/Map;
    const/4 v2, 0x0

    .line 5563
    .local v2, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .end local v1    # "$this$forEach$iv":Ljava/util/Map;
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .local v3, "element$iv":Ljava/util/Map$Entry;
    const/4 v4, 0x0

    .local v4, "$i$a$-forEach-YearKt$syncMonth$5$3":I
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lexplorer/SessionRef;

    .local v5, "ref":Lexplorer/SessionRef;
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lexplorer/CalendarRead;

    .line 114
    .local v6, "read":Lexplorer/CalendarRead;
    invoke-interface {v0, v5, v6}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 5563
    .end local v3    # "element$iv":Ljava/util/Map$Entry;
    .end local v4    # "$i$a$-forEach-YearKt$syncMonth$5$3":I
    .end local v5    # "ref":Lexplorer/SessionRef;
    .end local v6    # "read":Lexplorer/CalendarRead;
    goto :goto_3

    .line 5564
    :cond_4
    nop

    .line 115
    .end local v2    # "$i$f$forEach":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
