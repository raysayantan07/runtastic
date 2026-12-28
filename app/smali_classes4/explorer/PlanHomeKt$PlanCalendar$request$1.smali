.class final Lexplorer/PlanHomeKt$PlanCalendar$request$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlanHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanHomeKt;->PlanCalendar_942rkJo$request(Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/sync/Mutex;Landroid/content/Context;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/time/ZoneId;Ljava/time/YearMonth;Z)V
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
    c = "explorer.PlanHomeKt$PlanCalendar$request$1"
    f = "PlanHome.kt"
    i = {
        0x1,
        0x2,
        0x3,
        0x3
    }
    l = {
        0xf0,
        0xf1,
        0xf6,
        0xf9,
        0x100
    }
    m = "invokeSuspend"
    n = {
        "cache",
        "cache",
        "cache",
        "manager"
    }
    s = {
        "L$0",
        "L$0",
        "L$0",
        "L$1"
    }
.end annotation


# instance fields
.field final synthetic $active:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $app:Landroid/content/Context;

.field final synthetic $errors:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $force:Z

.field final synthetic $gate:Lkotlinx/coroutines/sync/Mutex;

.field final synthetic $loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Lexplorer/MonthIndex;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $m:Ljava/time/YearMonth;

.field final synthetic $records:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;>;"
        }
    .end annotation
.end field

.field final synthetic $today$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $zone:Ljava/time/ZoneId;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$RdMGE--BvSBg9Pharr-XTZEsjYo(Lexplorer/Query;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->invokeSuspend$lambda$0(Lexplorer/Query;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/time/YearMonth;ZLkotlinx/coroutines/sync/Mutex;Landroid/content/Context;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/time/ZoneId;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Lexplorer/MonthIndex;",
            ">;",
            "Ljava/time/YearMonth;",
            "Z",
            "Lkotlinx/coroutines/sync/Mutex;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;>;",
            "Ljava/time/ZoneId;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/PlanHomeKt$PlanCalendar$request$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p2, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    iput-boolean p3, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$force:Z

    iput-object p4, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$gate:Lkotlinx/coroutines/sync/Mutex;

    iput-object p5, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$app:Landroid/content/Context;

    iput-object p6, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$errors:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p7, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$active:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p8, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$records:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p9, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$zone:Ljava/time/ZoneId;

    iput-object p10, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p11}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method private static final invokeSuspend$display(Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/time/YearMonth;Ljava/time/ZoneId;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lexplorer/MonthIndex;)V
    .locals 4
    .param p0, "records"    # Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .param p1, "$m"    # Ljava/time/YearMonth;
    .param p2, "zone"    # Ljava/time/ZoneId;
    .param p3, "loaded"    # Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .param p4, "index"    # Lexplorer/MonthIndex;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;>;",
            "Ljava/time/YearMonth;",
            "Ljava/time/ZoneId;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Lexplorer/MonthIndex;",
            ">;",
            "Lexplorer/MonthIndex;",
            ")V"
        }
    .end annotation

    .line 236
    move-object v0, p0

    check-cast v0, Ljava/util/Map;

    new-instance v1, Lexplorer/CalendarWindow;

    invoke-static {p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v2

    const-string v3, "now(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, p1, p2, v2}, Lexplorer/CalendarWindow;-><init>(Ljava/time/YearMonth;Ljava/time/ZoneId;Ljava/time/Instant;)V

    invoke-virtual {p4}, Lexplorer/MonthIndex;->getSessions()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-virtual {v1, v2}, Lexplorer/CalendarWindow;->days(Ljava/util/Collection;)Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 237
    move-object v0, p3

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    return-void
.end method

.method private static final invokeSuspend$lambda$0(Lexplorer/Query;)Lkotlin/Unit;
    .locals 1
    .param p0, "it"    # Lexplorer/Query;

    .line 254
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 12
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

    new-instance v0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;

    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    iget-boolean v3, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$force:Z

    iget-object v4, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$gate:Lkotlinx/coroutines/sync/Mutex;

    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$app:Landroid/content/Context;

    iget-object v6, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$errors:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v7, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$active:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v8, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$records:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v9, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$zone:Ljava/time/ZoneId;

    iget-object v10, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    move-object v11, p2

    invoke-direct/range {v0 .. v11}, Lexplorer/PlanHomeKt$PlanCalendar$request$1;-><init>(Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/time/YearMonth;ZLkotlinx/coroutines/sync/Mutex;Landroid/content/Context;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/time/ZoneId;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    const-string v0, "Exercise"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 234
    iget v2, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->label:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    packed-switch v2, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v2, p1

    goto/16 :goto_5

    .line 260
    :catchall_0
    move-exception v0

    goto/16 :goto_6

    .line 234
    :pswitch_1
    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->L$1:Ljava/lang/Object;

    check-cast v2, Lexplorer/SamsungHealthManager;

    .local v2, "manager":Lexplorer/SamsungHealthManager;
    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lexplorer/WorkoutCache;

    .local v5, "cache":Lexplorer/WorkoutCache;
    :try_start_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v7, v5

    move-object v5, v2

    move-object v2, p1

    goto/16 :goto_4

    .end local v2    # "manager":Lexplorer/SamsungHealthManager;
    .end local v5    # "cache":Lexplorer/WorkoutCache;
    :pswitch_2
    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lexplorer/WorkoutCache;

    .local v2, "cache":Lexplorer/WorkoutCache;
    :try_start_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v5, v2

    goto/16 :goto_3

    .end local v2    # "cache":Lexplorer/WorkoutCache;
    :pswitch_3
    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lexplorer/WorkoutCache;

    .restart local v2    # "cache":Lexplorer/WorkoutCache;
    :try_start_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v5, v2

    move-object v2, p1

    goto :goto_1

    .end local v2    # "cache":Lexplorer/WorkoutCache;
    :pswitch_4
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v2, p1

    goto :goto_0

    .line 263
    :catchall_1
    move-exception v0

    goto/16 :goto_9

    .line 261
    :catch_0
    move-exception v0

    goto/16 :goto_7

    .line 234
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_5
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 239
    .restart local p1    # "$result":Ljava/lang/Object;
    nop

    .line 240
    :try_start_4
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    check-cast v2, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lexplorer/PlanHomeKt$PlanCalendar$request$1$cache$1;

    iget-object v6, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$app:Landroid/content/Context;

    invoke-direct {v5, v6, v4}, Lexplorer/PlanHomeKt$PlanCalendar$request$1$cache$1;-><init>(Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->label:I

    invoke-static {v2, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-ne v2, v1, :cond_0

    .line 234
    return-object v1

    .line 240
    :cond_0
    move-object v12, v2

    move-object v2, p1

    move-object p1, v12

    .line 234
    .end local p1    # "$result":Ljava/lang/Object;
    .local v2, "$result":Ljava/lang/Object;
    :goto_0
    :try_start_5
    check-cast p1, Lexplorer/WorkoutCache;

    .line 241
    .local p1, "cache":Lexplorer/WorkoutCache;
    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v6, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    invoke-virtual {v5, v6}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lexplorer/MonthIndex;

    if-nez v5, :cond_2

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    new-instance v6, Lexplorer/PlanHomeKt$PlanCalendar$request$1$local$1;

    iget-object v7, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    invoke-direct {v6, p1, v7, v4}, Lexplorer/PlanHomeKt$PlanCalendar$request$1$local$1;-><init>(Lexplorer/WorkoutCache;Ljava/time/YearMonth;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->L$0:Ljava/lang/Object;

    const/4 v8, 0x2

    iput v8, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->label:I

    invoke-static {v5, v6, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_1

    .line 234
    return-object v1

    .line 241
    :cond_1
    move-object v12, v5

    move-object v5, p1

    move-object p1, v12

    .line 234
    .end local p1    # "cache":Lexplorer/WorkoutCache;
    .restart local v5    # "cache":Lexplorer/WorkoutCache;
    :goto_1
    check-cast p1, Lexplorer/MonthIndex;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    move-object v12, v2

    move-object v2, p1

    move-object p1, v12

    goto :goto_2

    .line 241
    .end local v5    # "cache":Lexplorer/WorkoutCache;
    .restart local p1    # "cache":Lexplorer/WorkoutCache;
    :cond_2
    move-object v12, v5

    move-object v5, p1

    move-object p1, v2

    move-object v2, v12

    .line 234
    .end local v2    # "$result":Ljava/lang/Object;
    .restart local v5    # "cache":Lexplorer/WorkoutCache;
    .local p1, "$result":Ljava/lang/Object;
    :goto_2
    nop

    .line 242
    .local v2, "local":Lexplorer/MonthIndex;
    if-eqz v2, :cond_3

    .line 243
    :try_start_6
    iget-object v6, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$records:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v7, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    iget-object v8, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$zone:Ljava/time/ZoneId;

    iget-object v9, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    invoke-static {v6, v7, v8, v9, v2}, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->invokeSuspend$display(Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/time/YearMonth;Ljava/time/ZoneId;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lexplorer/MonthIndex;)V

    .line 244
    iget-boolean v6, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$force:Z

    if-nez v6, :cond_3

    iget-object v6, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    iget-object v7, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v7}, Lexplorer/PlanHomeKt;->access$PlanCalendar_942rkJo$lambda$42(Landroidx/compose/runtime/MutableState;)Ljava/time/LocalDate;

    move-result-object v7

    const-string v8, "access$PlanCalendar_942rkJo$lambda$42(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v6, v7}, Lexplorer/MonthIndex;->fresh(Ljava/time/YearMonth;Ljava/time/LocalDate;)Z

    move-result v6

    if-eqz v6, :cond_3

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 263
    .end local v2    # "local":Lexplorer/MonthIndex;
    .end local v5    # "cache":Lexplorer/WorkoutCache;
    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$active:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    invoke-virtual {v1, v2}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 244
    return-object v0

    .line 246
    .restart local v5    # "cache":Lexplorer/WorkoutCache;
    :cond_3
    :try_start_7
    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$gate:Lkotlinx/coroutines/sync/Mutex;

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v5, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->L$0:Ljava/lang/Object;

    const/4 v7, 0x3

    iput v7, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->label:I

    invoke-static {v2, v4, v6, v3, v4}, Lkotlinx/coroutines/sync/Mutex$DefaultImpls;->lock$default(Lkotlinx/coroutines/sync/Mutex;Ljava/lang/Object;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v2
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    if-ne v2, v1, :cond_4

    .line 234
    return-object v1

    .line 247
    :cond_4
    :goto_3
    nop

    .line 248
    :try_start_8
    new-instance v2, Lexplorer/SamsungHealthManager;

    iget-object v6, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$app:Landroid/content/Context;

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v2, v6}, Lexplorer/SamsungHealthManager;-><init>(Landroid/content/Context;)V

    .line 249
    .local v2, "manager":Lexplorer/SamsungHealthManager;
    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v5, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->L$0:Ljava/lang/Object;

    iput-object v2, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->L$1:Ljava/lang/Object;

    const/4 v7, 0x4

    iput v7, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->label:I

    invoke-virtual {v2, v4, v4, v3, v6}, Lexplorer/SamsungHealthManager;->connect(Landroid/app/Activity;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    if-ne v6, v1, :cond_5

    .line 234
    return-object v1

    .line 249
    :cond_5
    move-object v7, v5

    move-object v5, v2

    move-object v2, p1

    move-object p1, v6

    .line 234
    .end local p1    # "$result":Ljava/lang/Object;
    .local v2, "$result":Ljava/lang/Object;
    .local v5, "manager":Lexplorer/SamsungHealthManager;
    .local v7, "cache":Lexplorer/WorkoutCache;
    :goto_4
    :try_start_9
    check-cast p1, Lexplorer/Connection;

    .line 250
    .local p1, "connection":Lexplorer/Connection;
    invoke-virtual {p1}, Lexplorer/Connection;->getPermissions()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-static {v6, v8}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    .line 251
    .end local v5    # "manager":Lexplorer/SamsungHealthManager;
    .end local v7    # "cache":Lexplorer/WorkoutCache;
    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$errors:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    check-cast v1, Ljava/util/Map;

    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    invoke-virtual {p1}, Lexplorer/Connection;->getCheckErrors()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_6

    invoke-virtual {p1}, Lexplorer/Connection;->getError()Ljava/lang/String;

    move-result-object v0

    .end local p1    # "connection":Lexplorer/Connection;
    if-nez v0, :cond_6

    const-string v0, "Grant Exercise via settings"

    :cond_6
    invoke-interface {v1, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 260
    :try_start_a
    iget-object v0, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$gate:Lkotlinx/coroutines/sync/Mutex;

    invoke-static {v0, v4, v3, v4}, Lkotlinx/coroutines/sync/Mutex$DefaultImpls;->unlock$default(Lkotlinx/coroutines/sync/Mutex;Ljava/lang/Object;ILjava/lang/Object;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 263
    iget-object v0, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$active:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    invoke-virtual {v0, v1}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 252
    return-object p1

    .line 254
    .restart local v5    # "manager":Lexplorer/SamsungHealthManager;
    .restart local v7    # "cache":Lexplorer/WorkoutCache;
    .restart local p1    # "connection":Lexplorer/Connection;
    :cond_7
    :try_start_b
    new-instance v10, Lexplorer/SamsungHealthRepository;

    invoke-virtual {v5}, Lexplorer/SamsungHealthManager;->getStore()Lcom/samsung/android/sdk/health/data/HealthDataStore;

    move-result-object v0

    invoke-virtual {p1}, Lexplorer/Connection;->getPermissions()Ljava/util/Map;

    move-result-object v6

    new-instance v8, Lexplorer/PlanHomeKt$PlanCalendar$request$1$$ExternalSyntheticLambda0;

    invoke-direct {v8}, Lexplorer/PlanHomeKt$PlanCalendar$request$1$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {v10, v0, v6, v8}, Lexplorer/SamsungHealthRepository;-><init>(Lcom/samsung/android/sdk/health/data/HealthDataStore;Ljava/util/Map;Lkotlin/jvm/functions/Function1;)V

    .line 255
    .end local v5    # "manager":Lexplorer/SamsungHealthManager;
    .end local p1    # "connection":Lexplorer/Connection;
    .local v10, "repository":Lexplorer/SamsungHealthRepository;
    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;

    move-result-object v9

    .line 256
    .local v9, "checked":Ljava/time/LocalDate;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v6, Lexplorer/PlanHomeKt$PlanCalendar$request$1$index$1;

    iget-object v8, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    const/4 v11, 0x0

    invoke-direct/range {v6 .. v11}, Lexplorer/PlanHomeKt$PlanCalendar$request$1$index$1;-><init>(Lexplorer/WorkoutCache;Ljava/time/YearMonth;Ljava/time/LocalDate;Lexplorer/SamsungHealthRepository;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    move-object v0, p0

    check-cast v0, Lkotlin/coroutines/Continuation;

    iput-object v4, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->L$0:Ljava/lang/Object;

    iput-object v4, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->L$1:Ljava/lang/Object;

    const/4 v5, 0x5

    iput v5, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->label:I

    invoke-static {p1, v6, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v7    # "cache":Lexplorer/WorkoutCache;
    .end local v9    # "checked":Ljava/time/LocalDate;
    .end local v10    # "repository":Lexplorer/SamsungHealthRepository;
    if-ne p1, v1, :cond_8

    .line 234
    return-object v1

    :cond_8
    :goto_5
    check-cast p1, Lexplorer/MonthIndex;

    .line 259
    .local p1, "index":Lexplorer/MonthIndex;
    iget-object v0, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$records:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$zone:Ljava/time/ZoneId;

    iget-object v6, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    invoke-static {v0, v1, v5, v6, p1}, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->invokeSuspend$display(Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/time/YearMonth;Ljava/time/ZoneId;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lexplorer/MonthIndex;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 260
    .end local p1    # "index":Lexplorer/MonthIndex;
    :try_start_c
    iget-object p1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$gate:Lkotlinx/coroutines/sync/Mutex;

    invoke-static {p1, v4, v3, v4}, Lkotlinx/coroutines/sync/Mutex$DefaultImpls;->unlock$default(Lkotlinx/coroutines/sync/Mutex;Ljava/lang/Object;ILjava/lang/Object;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 263
    iget-object p1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$active:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v0, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    invoke-virtual {p1, v0}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    .line 260
    :catchall_2
    move-exception v0

    move-object p1, v2

    .end local v2    # "$result":Ljava/lang/Object;
    .local p1, "$result":Ljava/lang/Object;
    :goto_6
    :try_start_d
    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$gate:Lkotlinx/coroutines/sync/Mutex;

    invoke-static {v1, v4, v3, v4}, Lkotlinx/coroutines/sync/Mutex$DefaultImpls;->unlock$default(Lkotlinx/coroutines/sync/Mutex;Ljava/lang/Object;ILjava/lang/Object;)V

    .end local p0    # "this":Lexplorer/PlanHomeKt$PlanCalendar$request$1;
    .end local p1    # "$result":Ljava/lang/Object;
    throw v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    .line 263
    .restart local v2    # "$result":Ljava/lang/Object;
    .restart local p0    # "this":Lexplorer/PlanHomeKt$PlanCalendar$request$1;
    :catchall_3
    move-exception v0

    move-object p1, v2

    goto :goto_9

    .line 261
    :catch_1
    move-exception v0

    move-object p1, v2

    .line 262
    .end local v2    # "$result":Ljava/lang/Object;
    .local v0, "e":Ljava/lang/Exception;
    .restart local p1    # "$result":Ljava/lang/Object;
    :goto_7
    :try_start_e
    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$errors:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    check-cast v1, Ljava/util/Map;

    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    invoke-static {v0}, Lexplorer/SamsungHealthManagerKt;->failure(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 263
    nop

    .end local v0    # "e":Ljava/lang/Exception;
    iget-object v0, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$active:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    invoke-virtual {v0, v1}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, p1

    .line 264
    .end local p1    # "$result":Ljava/lang/Object;
    .restart local v2    # "$result":Ljava/lang/Object;
    :goto_8
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 263
    .end local v2    # "$result":Ljava/lang/Object;
    .restart local p1    # "$result":Ljava/lang/Object;
    :goto_9
    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$active:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanCalendar$request$1;->$m:Ljava/time/YearMonth;

    invoke-virtual {v1, v2}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
