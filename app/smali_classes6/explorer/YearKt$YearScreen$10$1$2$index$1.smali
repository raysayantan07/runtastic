.class final Lexplorer/YearKt$YearScreen$10$1$2$index$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$10$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lexplorer/MonthIndex;",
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
        "Lexplorer/MonthIndex;",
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
    c = "explorer.YearKt$YearScreen$10$1$2$index$1"
    f = "Year.kt"
    i = {}
    l = {
        0x186
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $cache:Lexplorer/WorkoutCache;

.field final synthetic $manual:Z

.field final synthetic $month:Ljava/time/YearMonth;

.field final synthetic $repo:Lexplorer/SamsungHealthRepository;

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
.method constructor <init>(Lexplorer/WorkoutCache;Lexplorer/SamsungHealthRepository;Ljava/time/YearMonth;Ljava/time/ZoneId;ZLandroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/WorkoutCache;",
            "Lexplorer/SamsungHealthRepository;",
            "Ljava/time/YearMonth;",
            "Ljava/time/ZoneId;",
            "Z",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$YearScreen$10$1$2$index$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$cache:Lexplorer/WorkoutCache;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$repo:Lexplorer/SamsungHealthRepository;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$month:Ljava/time/YearMonth;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$zone:Ljava/time/ZoneId;

    iput-boolean p5, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$manual:Z

    iput-object p6, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v8, Lexplorer/YearKt$YearScreen$10$1$2$index$1;

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$cache:Lexplorer/WorkoutCache;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$repo:Lexplorer/SamsungHealthRepository;

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$month:Ljava/time/YearMonth;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$zone:Ljava/time/ZoneId;

    iget-boolean v5, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$manual:Z

    iget-object v6, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lexplorer/YearKt$YearScreen$10$1$2$index$1;-><init>(Lexplorer/WorkoutCache;Lexplorer/SamsungHealthRepository;Ljava/time/YearMonth;Ljava/time/ZoneId;ZLandroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lexplorer/MonthIndex;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 389
    iget v1, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p1

    goto :goto_0

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 390
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$cache:Lexplorer/WorkoutCache;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$repo:Lexplorer/SamsungHealthRepository;

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$month:Ljava/time/YearMonth;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4}, Lexplorer/YearKt;->access$YearScreen$lambda$6(Landroidx/compose/runtime/MutableState;)Ljava/time/LocalDate;

    move-result-object v4

    const-string v5, "access$YearScreen$lambda$6(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v5, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$zone:Ljava/time/ZoneId;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-boolean v6, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->$manual:Z

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    const/4 v8, 0x1

    iput v8, p0, Lexplorer/YearKt$YearScreen$10$1$2$index$1;->label:I

    invoke-static/range {v1 .. v7}, Lexplorer/YearKt;->access$syncMonth(Lexplorer/WorkoutCache;Lexplorer/SamsungHealthRepository;Ljava/time/YearMonth;Ljava/time/LocalDate;Ljava/time/ZoneId;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 389
    return-object v0

    .line 390
    :cond_0
    :goto_0
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
