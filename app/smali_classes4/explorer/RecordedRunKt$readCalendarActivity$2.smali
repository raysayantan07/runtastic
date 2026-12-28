.class final Lexplorer/RecordedRunKt$readCalendarActivity$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "RecordedRun.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/RecordedRunKt;->readCalendarActivity(Landroid/content/Context;Ljava/time/LocalDate;Lexplorer/SessionRef;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lexplorer/CalendarRead;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lexplorer/CalendarRead;",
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
    c = "explorer.RecordedRunKt$readCalendarActivity$2"
    f = "RecordedRun.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $date:Ljava/time/LocalDate;

.field final synthetic $ref:Lexplorer/SessionRef;

.field label:I


# direct methods
.method constructor <init>(Lexplorer/SessionRef;Ljava/time/LocalDate;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/SessionRef;",
            "Ljava/time/LocalDate;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/RecordedRunKt$readCalendarActivity$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/RecordedRunKt$readCalendarActivity$2;->$ref:Lexplorer/SessionRef;

    iput-object p2, p0, Lexplorer/RecordedRunKt$readCalendarActivity$2;->$date:Ljava/time/LocalDate;

    iput-object p3, p0, Lexplorer/RecordedRunKt$readCalendarActivity$2;->$app:Landroid/content/Context;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lexplorer/RecordedRunKt$readCalendarActivity$2;

    iget-object v1, p0, Lexplorer/RecordedRunKt$readCalendarActivity$2;->$ref:Lexplorer/SessionRef;

    iget-object v2, p0, Lexplorer/RecordedRunKt$readCalendarActivity$2;->$date:Ljava/time/LocalDate;

    iget-object v3, p0, Lexplorer/RecordedRunKt$readCalendarActivity$2;->$app:Landroid/content/Context;

    invoke-direct {v0, v1, v2, v3, p2}, Lexplorer/RecordedRunKt$readCalendarActivity$2;-><init>(Lexplorer/SessionRef;Ljava/time/LocalDate;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/RecordedRunKt$readCalendarActivity$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lexplorer/CalendarRead;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lexplorer/RecordedRunKt$readCalendarActivity$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/RecordedRunKt$readCalendarActivity$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/RecordedRunKt$readCalendarActivity$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 57
    iget v0, p0, Lexplorer/RecordedRunKt$readCalendarActivity$2;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 58
    .local p1, "$result":Ljava/lang/Object;
    nop

    .line 59
    :try_start_0
    iget-object v0, p0, Lexplorer/RecordedRunKt$readCalendarActivity$2;->$ref:Lexplorer/SessionRef;

    invoke-virtual {v0}, Lexplorer/SessionRef;->getStart()Ljava/time/Instant;

    move-result-object v0

    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v0

    iget-object v1, p0, Lexplorer/RecordedRunKt$readCalendarActivity$2;->$date:Ljava/time/LocalDate;

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 60
    iget-object v0, p0, Lexplorer/RecordedRunKt$readCalendarActivity$2;->$app:Landroid/content/Context;

    invoke-static {v0}, Lexplorer/RecordedRunKt;->androidWorkoutCache(Landroid/content/Context;)Lexplorer/WorkoutCache;

    move-result-object v0

    iget-object v1, p0, Lexplorer/RecordedRunKt$readCalendarActivity$2;->$ref:Lexplorer/SessionRef;

    invoke-virtual {v0, v1}, Lexplorer/WorkoutCache;->detail(Lexplorer/SessionRef;)Lexplorer/CalendarRead;

    move-result-object v0

    goto :goto_0

    .line 59
    :cond_0
    const-string v0, "Failed requirement."

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lexplorer/RecordedRunKt$readCalendarActivity$2;
    .end local p1    # "$result":Ljava/lang/Object;
    throw v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 61
    .restart local p0    # "this":Lexplorer/RecordedRunKt$readCalendarActivity$2;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catch_0
    move-exception v0

    .line 62
    .local v0, "e":Ljava/lang/Exception;
    instance-of v1, v0, Ljava/util/concurrent/CancellationException;

    if-nez v1, :cond_1

    .line 63
    new-instance v2, Lexplorer/CalendarRead;

    const/4 v6, 0x5

    const/4 v7, 0x0

    const/4 v3, 0x0

    const-string v4, "Saved workout unavailable. Refresh this month."

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lexplorer/CalendarRead;-><init>(Lexplorer/Run;Ljava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v0, v2

    .line 64
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_0
    return-object v0

    .line 62
    .restart local v0    # "e":Ljava/lang/Exception;
    :cond_1
    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
