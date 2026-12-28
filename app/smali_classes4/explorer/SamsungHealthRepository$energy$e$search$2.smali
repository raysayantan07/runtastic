.class final Lexplorer/SamsungHealthRepository$energy$e$search$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SamsungHealthRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/SamsungHealthRepository;->energy$search(Lexplorer/SamsungHealthRepository;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/time/LocalDate;Ljava/time/LocalDate;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lkotlin/Pair<",
        "+",
        "Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;",
        "+",
        "Ljava/lang/Integer;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0008\u0010\u0000\u001a\u0010\u0012\u0006\u0012\u0004\u0018\u00010\u0002\u0012\u0004\u0012\u00020\u00030\u0001H\n"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Pair;",
        "Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;",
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
    c = "explorer.SamsungHealthRepository$energy$e$search$2"
    f = "SamsungHealthRepository.kt"
    i = {}
    l = {
        0x11c
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $exclusiveEnd:Ljava/time/LocalDate;

.field final synthetic $first:Ljava/time/LocalDate;

.field final synthetic $phase:Lkotlin/jvm/internal/Ref$ObjectRef;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lexplorer/SamsungHealthRepository;


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/time/LocalDate;Ljava/time/LocalDate;Lexplorer/SamsungHealthRepository;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Lexplorer/SamsungHealthRepository;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/SamsungHealthRepository$energy$e$search$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->$phase:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p2, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->$first:Ljava/time/LocalDate;

    iput-object p3, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->$exclusiveEnd:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->this$0:Lexplorer/SamsungHealthRepository;

    const/4 v0, 0x1

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lexplorer/SamsungHealthRepository$energy$e$search$2;

    iget-object v1, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->$phase:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v2, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->$first:Ljava/time/LocalDate;

    iget-object v3, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->$exclusiveEnd:Ljava/time/LocalDate;

    iget-object v4, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->this$0:Lexplorer/SamsungHealthRepository;

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Lexplorer/SamsungHealthRepository$energy$e$search$2;-><init>(Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/time/LocalDate;Ljava/time/LocalDate;Lexplorer/SamsungHealthRepository;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lexplorer/SamsungHealthRepository$energy$e$search$2;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Pair<",
            "Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;",
            "Ljava/lang/Integer;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lexplorer/SamsungHealthRepository$energy$e$search$2;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/SamsungHealthRepository$energy$e$search$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/SamsungHealthRepository$energy$e$search$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 276
    iget v1, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p1

    goto :goto_0

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 277
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->$phase:Lkotlin/jvm/internal/Ref$ObjectRef;

    const-string v2, "build date request"

    iput-object v2, v1, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 278
    sget-object v1, Lcom/samsung/android/sdk/health/data/request/DataTypes;->ENERGY_SCORE:Lcom/samsung/android/sdk/health/data/request/DataType$EnergyScoreType;

    invoke-virtual {v1}, Lcom/samsung/android/sdk/health/data/request/DataType$EnergyScoreType;->getReadDataRequestBuilder()Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$LocalDateBuilder;

    move-result-object v1

    .line 279
    sget-object v2, Lcom/samsung/android/sdk/health/data/request/LocalDateFilter;->Companion:Lcom/samsung/android/sdk/health/data/request/LocalDateFilter$Companion;

    iget-object v3, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->$first:Ljava/time/LocalDate;

    iget-object v4, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->$exclusiveEnd:Ljava/time/LocalDate;

    invoke-virtual {v2, v3, v4}, Lcom/samsung/android/sdk/health/data/request/LocalDateFilter$Companion;->of(Ljava/time/LocalDate;Ljava/time/LocalDate;)Lcom/samsung/android/sdk/health/data/request/LocalDateFilter;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$LocalDateBuilder;->setLocalDateFilter(Lcom/samsung/android/sdk/health/data/request/LocalDateFilter;)Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$LocalDateBuilder;

    move-result-object v1

    .line 280
    sget-object v2, Lcom/samsung/android/sdk/health/data/request/Ordering;->DESC:Lcom/samsung/android/sdk/health/data/request/Ordering;

    invoke-virtual {v1, v2}, Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$LocalDateBuilder;->setOrdering(Lcom/samsung/android/sdk/health/data/request/Ordering;)Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$LocalDateBuilder;

    move-result-object v1

    .line 281
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$LocalDateBuilder;->setPageSize(I)Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$LocalDateBuilder;

    move-result-object v1

    .line 282
    invoke-virtual {v1}, Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$LocalDateBuilder;->build()Lcom/samsung/android/sdk/health/data/request/ReadDataRequest;

    move-result-object v1

    .line 278
    nop

    .line 283
    .local v1, "request":Lcom/samsung/android/sdk/health/data/request/ReadDataRequest;
    iget-object v3, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->$phase:Lkotlin/jvm/internal/Ref$ObjectRef;

    const-string v4, "readData"

    iput-object v4, v3, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    .line 284
    iget-object v3, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->this$0:Lexplorer/SamsungHealthRepository;

    invoke-static {v3}, Lexplorer/SamsungHealthRepository;->access$getStore$p(Lexplorer/SamsungHealthRepository;)Lcom/samsung/android/sdk/health/data/HealthDataStore;

    move-result-object v3

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lexplorer/SamsungHealthRepository$energy$e$search$2;->label:I

    invoke-interface {v3, v1, v4}, Lcom/samsung/android/sdk/health/data/HealthDataStore;->readData(Lcom/samsung/android/sdk/health/data/request/ReadDataRequest;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "request":Lcom/samsung/android/sdk/health/data/request/ReadDataRequest;
    if-ne v1, v0, :cond_0

    .line 276
    return-object v0

    .line 284
    :cond_0
    move-object v0, p1

    move-object p1, v1

    .end local p1    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    :goto_0
    check-cast p1, Lcom/samsung/android/sdk/health/data/response/DataResponse;

    invoke-virtual {p1}, Lcom/samsung/android/sdk/health/data/response/DataResponse;->getDataList()Ljava/util/List;

    move-result-object p1

    .line 285
    .local p1, "list":Ljava/util/List;
    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
