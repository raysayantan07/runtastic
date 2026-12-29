.class final Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->invoke()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,5557:1\n295#2,2:5558\n1#3:5560\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1\n*L\n4487#1:5558,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"
    }
    d2 = {
        "<anonymous>",
        ""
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
    c = "explorer.YearKt$RaceEditor$3$4$1$1$2$1$1"
    f = "Year.kt"
    i = {}
    l = {
        0x1188
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $at:Ljava/time/ZonedDateTime;

.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $choosing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $day$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $e:Lexplorer/Effort;

.field final synthetic $extra$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlin/Pair<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[D>;>;"
        }
    .end annotation
.end field

.field final synthetic $km$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $link$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/Instant;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $loaded:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $startText$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $time$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/util/Map;Ljava/time/ZonedDateTime;Lexplorer/Effort;Lexplorer/RaceBook;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "+",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;",
            "Ljava/time/ZonedDateTime;",
            "Lexplorer/Effort;",
            "Lexplorer/RaceBook;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlin/Pair<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[D>;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/Instant;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$loaded:Ljava/util/Map;

    iput-object p2, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$at:Ljava/time/ZonedDateTime;

    iput-object p3, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$e:Lexplorer/Effort;

    iput-object p4, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$book:Lexplorer/RaceBook;

    iput-object p5, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$link$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$startText$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$day$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$km$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p10, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$time$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p11, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$choosing$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0, p12}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v13, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$loaded:Ljava/util/Map;

    iget-object v2, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$at:Ljava/time/ZonedDateTime;

    iget-object v3, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$e:Lexplorer/Effort;

    iget-object v4, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$book:Lexplorer/RaceBook;

    iget-object v5, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$link$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$startText$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$day$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$km$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$time$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$choosing$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v13

    move-object v12, p1

    invoke-direct/range {v0 .. v12}, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;-><init>(Ljava/util/Map;Ljava/time/ZonedDateTime;Lexplorer/Effort;Lexplorer/RaceBook;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v13, Lkotlin/coroutines/Continuation;

    return-object v13
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 4486
    iget v1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->label:I

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    iget-object v0, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Landroidx/compose/runtime/MutableState;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v0

    move-object v0, p1

    goto/16 :goto_1

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4487
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$loaded:Ljava/util/Map;

    iget-object v3, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$at:Ljava/time/ZonedDateTime;

    check-cast v3, Ljava/time/temporal/TemporalAccessor;

    invoke-static {v3}, Ljava/time/YearMonth;->from(Ljava/time/temporal/TemporalAccessor;)Ljava/time/YearMonth;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-eqz v1, :cond_7

    iget-object v3, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$at:Ljava/time/ZonedDateTime;

    invoke-virtual {v3}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lexplorer/DayRuns;

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lexplorer/DayRuns;->getRefs()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_7

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    iget-object v3, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$e:Lexplorer/Effort;

    const/4 v4, 0x0

    .line 5558
    .local v4, "$i$f$firstOrNull":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .end local v1    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :cond_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .local v1, "element$iv":Ljava/lang/Object;
    move-object v6, v1

    check-cast v6, Lexplorer/SessionRef;

    .local v6, "it":Lexplorer/SessionRef;
    const/4 v7, 0x0

    .line 4487
    .local v7, "$i$a$-firstOrNull-YearKt$RaceEditor$3$4$1$1$2$1$1$ref$1":I
    invoke-virtual {v6}, Lexplorer/SessionRef;->getStart()Ljava/time/Instant;

    move-result-object v8

    invoke-virtual {v3}, Lexplorer/Effort;->getStart()Ljava/time/Instant;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    .line 5558
    .end local v6    # "it":Lexplorer/SessionRef;
    .end local v7    # "$i$a$-firstOrNull-YearKt$RaceEditor$3$4$1$1$2$1$1$ref$1":I
    if-eqz v6, :cond_0

    goto :goto_0

    .line 5559
    .end local v1    # "element$iv":Ljava/lang/Object;
    :cond_1
    move-object v1, v2

    .line 4487
    .end local v4    # "$i$f$firstOrNull":I
    :goto_0
    check-cast v1, Lexplorer/SessionRef;

    if-eqz v1, :cond_7

    .line 4488
    .local v1, "ref":Lexplorer/SessionRef;
    iget-object v3, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1$1;

    iget-object v6, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$book:Lexplorer/RaceBook;

    invoke-direct {v5, v6, v1, v2}, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1$1;-><init>(Lexplorer/RaceBook;Lexplorer/SessionRef;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v3, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->L$0:Ljava/lang/Object;

    const/4 v7, 0x1

    iput v7, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->label:I

    invoke-static {v4, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "ref":Lexplorer/SessionRef;
    if-ne v1, v0, :cond_2

    .line 4486
    return-object v0

    .line 4488
    :cond_2
    move-object v0, p1

    move-object p1, v1

    .end local p1    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    :goto_1
    check-cast p1, Lkotlin/Pair;

    invoke-static {v3, p1}, Lexplorer/YearKt;->access$RaceEditor$lambda$787(Landroidx/compose/runtime/MutableState;Lkotlin/Pair;)V

    .line 4489
    iget-object p1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$link$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$e:Lexplorer/Effort;

    invoke-virtual {v1}, Lexplorer/Effort;->getStart()Ljava/time/Instant;

    move-result-object v1

    invoke-static {p1, v1}, Lexplorer/YearKt;->access$RaceEditor$lambda$784(Landroidx/compose/runtime/MutableState;Ljava/time/Instant;)V

    iget-object p1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$startText$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$at:Ljava/time/ZonedDateTime;

    invoke-virtual {v1}, Ljava/time/ZonedDateTime;->toLocalTime()Ljava/time/LocalTime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/LocalTime;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "toString(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x5

    invoke-static {v1, v4}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lexplorer/YearKt;->access$RaceEditor$lambda$756(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    iget-object p1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$day$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$at:Ljava/time/ZonedDateTime;

    invoke-virtual {v1}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v1}, Lexplorer/YearKt;->access$RaceEditor$lambda$773(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    iget-object p1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$km$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$e:Lexplorer/Effort;

    invoke-static {v1}, Lexplorer/DistanceEdit;->effortMeters(Lexplorer/Effort;)Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_3

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    .line 5560
    .local v3, "it":D
    const/4 v1, 0x0

    .line 4489
    .local v1, "$i$a$-let-YearKt$RaceEditor$3$4$1$1$2$1$1$2":I
    const/16 v5, 0x3e8

    int-to-double v5, v5

    div-double v5, v3, v5

    invoke-static {v5, v6}, Lexplorer/YearKt;->access$kmText(D)Ljava/lang/String;

    move-result-object v1

    .end local v1    # "$i$a$-let-YearKt$RaceEditor$3$4$1$1$2$1$1$2":I
    .end local v3    # "it":D
    goto :goto_2

    :cond_3
    move-object v1, v2

    :goto_2
    const-string v3, ""

    if-nez v1, :cond_4

    move-object v1, v3

    :cond_4
    invoke-static {p1, v1}, Lexplorer/YearKt;->access$RaceEditor$lambda$777(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 4490
    iget-object p1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$time$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$e:Lexplorer/Effort;

    invoke-virtual {v1}, Lexplorer/Effort;->getSeconds()Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_5

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    .line 5560
    .local v1, "it":D
    const/4 v4, 0x0

    .line 4490
    .local v4, "$i$a$-let-YearKt$RaceEditor$3$4$1$1$2$1$1$3":I
    invoke-static {v1, v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxDouble(D)Ljava/lang/Double;

    move-result-object v5

    invoke-static {v5}, Lexplorer/YearKt;->access$clock(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object v2

    .end local v1    # "it":D
    .end local v4    # "$i$a$-let-YearKt$RaceEditor$3$4$1$1$2$1$1$3":I
    :cond_5
    if-nez v2, :cond_6

    goto :goto_3

    :cond_6
    move-object v3, v2

    :goto_3
    invoke-static {p1, v3}, Lexplorer/YearKt;->access$RaceEditor$lambda$781(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    iget-object p1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;->$choosing$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {p1, v1}, Lexplorer/YearKt;->access$RaceEditor$lambda$790(Landroidx/compose/runtime/MutableState;Z)V

    .line 4491
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 4487
    .end local v0    # "$result":Ljava/lang/Object;
    .restart local p1    # "$result":Ljava/lang/Object;
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Run"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
