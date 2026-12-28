.class final Lexplorer/PlanHomeKt$PlanCalendar$5$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlanHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanHomeKt;->PlanCalendar-942rkJo(Lexplorer/PreviewState;ZFLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nPlanHome.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlanHome.kt\nexplorer/PlanHomeKt$PlanCalendar$5$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,787:1\n1869#2,2:788\n*S KotlinDebug\n*F\n+ 1 PlanHome.kt\nexplorer/PlanHomeKt$PlanCalendar$5$1\n*L\n269#1:788,2\n*E\n"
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
    c = "explorer.PlanHomeKt$PlanCalendar$5$1"
    f = "PlanHome.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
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

.field final synthetic $month:Ljava/time/YearMonth;

.field final synthetic $open:Z

.field final synthetic $previews:Lexplorer/PreviewState;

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

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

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

.field label:I


# direct methods
.method constructor <init>(ZLexplorer/PreviewState;Ljava/time/YearMonth;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/sync/Mutex;Landroid/content/Context;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/time/ZoneId;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lexplorer/PreviewState;",
            "Ljava/time/YearMonth;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Lexplorer/MonthIndex;",
            ">;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlinx/coroutines/sync/Mutex;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;>;",
            "Ljava/time/ZoneId;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/PlanHomeKt$PlanCalendar$5$1;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$open:Z

    iput-object p2, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$previews:Lexplorer/PreviewState;

    iput-object p3, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$month:Ljava/time/YearMonth;

    iput-object p4, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$active:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p6, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p7, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$errors:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p8, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p9, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$gate:Lkotlinx/coroutines/sync/Mutex;

    iput-object p10, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$app:Landroid/content/Context;

    iput-object p11, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$records:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p12, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$zone:Ljava/time/ZoneId;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p13}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 14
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

    new-instance v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;

    iget-boolean v1, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$open:Z

    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$previews:Lexplorer/PreviewState;

    iget-object v3, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$month:Ljava/time/YearMonth;

    iget-object v4, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$active:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v6, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v7, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$errors:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v8, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v9, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$gate:Lkotlinx/coroutines/sync/Mutex;

    iget-object v10, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$app:Landroid/content/Context;

    iget-object v11, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$records:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v12, p0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$zone:Ljava/time/ZoneId;

    move-object/from16 v13, p2

    invoke-direct/range {v0 .. v13}, Lexplorer/PlanHomeKt$PlanCalendar$5$1;-><init>(ZLexplorer/PreviewState;Ljava/time/YearMonth;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/sync/Mutex;Landroid/content/Context;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/time/ZoneId;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 266
    iget v1, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v1, p1

    .line 267
    .local v1, "$result":Ljava/lang/Object;
    iget-boolean v2, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$open:Z

    if-nez v2, :cond_0

    iget-object v2, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$previews:Lexplorer/PreviewState;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lexplorer/PreviewState;->setTarget(Lexplorer/PreviewTarget;)V

    .line 268
    :cond_0
    iget-object v2, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;

    move-result-object v3

    invoke-static {v2, v3}, Lexplorer/PlanHomeKt;->access$PlanCalendar_942rkJo$lambda$43(Landroidx/compose/runtime/MutableState;Ljava/time/LocalDate;)V

    .line 269
    iget-object v2, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$month:Ljava/time/YearMonth;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v3, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/PlanHomeKt;->access$PlanCalendar_942rkJo$lambda$42(Landroidx/compose/runtime/MutableState;)Ljava/time/LocalDate;

    move-result-object v3

    check-cast v3, Ljava/time/temporal/TemporalAccessor;

    invoke-static {v3}, Ljava/time/YearMonth;->from(Ljava/time/temporal/TemporalAccessor;)Ljava/time/YearMonth;

    move-result-object v3

    const-string v4, "from(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lexplorer/WorkoutCacheKt;->prefetchMonths(Ljava/time/YearMonth;Ljava/time/YearMonth;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$forEach\\1":Ljava/lang/Iterable;
    iget-object v3, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$active:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v4, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v5, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$errors:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v6, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v7, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$gate:Lkotlinx/coroutines/sync/Mutex;

    iget-object v9, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$app:Landroid/content/Context;

    iget-object v10, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$records:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v11, v0, Lexplorer/PlanHomeKt$PlanCalendar$5$1;->$zone:Ljava/time/ZoneId;

    const/16 v16, 0x0

    .line 788
    .local v16, "$i$f$forEach\\1\\269":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    .end local v2    # "$this$forEach\\1":Ljava/lang/Iterable;
    :goto_0
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .local v2, "element\\1":Ljava/lang/Object;
    move-object v12, v2

    check-cast v12, Ljava/time/YearMonth;

    .local v12, "it\\2":Ljava/time/YearMonth;
    const/16 v18, 0x0

    .line 269
    .local v18, "$i$a$-forEach-PlanHomeKt$PlanCalendar$5$1$1\\2\\788\\0":I
    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v14, 0x400

    const/4 v15, 0x0

    const/4 v13, 0x0

    invoke-static/range {v3 .. v15}, Lexplorer/PlanHomeKt;->PlanCalendar_942rkJo$request$default(Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/sync/Mutex;Landroid/content/Context;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/time/ZoneId;Ljava/time/YearMonth;ZILjava/lang/Object;)V

    .line 788
    .end local v2    # "element\\1":Ljava/lang/Object;
    .end local v12    # "it\\2":Ljava/time/YearMonth;
    .end local v18    # "$i$a$-forEach-PlanHomeKt$PlanCalendar$5$1$1\\2\\788\\0":I
    goto :goto_0

    .line 789
    :cond_1
    nop

    .line 270
    .end local v16    # "$i$f$forEach\\1\\269":I
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
