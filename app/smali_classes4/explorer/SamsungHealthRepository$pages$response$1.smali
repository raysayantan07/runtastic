.class final Lexplorer/SamsungHealthRepository$pages$response$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SamsungHealthRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/SamsungHealthRepository;->pages(Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Lcom/samsung/android/sdk/health/data/response/DataResponse<",
        "Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;",
        ">;+",
        "Ljava/lang/Integer;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0008\u0010\u0000\u001a\u0014\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00030\u0002\u0012\u0004\u0012\u00020\u00040\u0001H\n"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Pair;",
        "Lcom/samsung/android/sdk/health/data/response/DataResponse;",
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
    c = "explorer.SamsungHealthRepository$pages$response$1"
    f = "SamsungHealthRepository.kt"
    i = {}
    l = {
        0xa6
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $builder:Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder<",
            "Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $from:Ljava/time/Instant;

.field final synthetic $name:Ljava/lang/String;

.field final synthetic $to:Ljava/time/Instant;

.field final synthetic $token:Lkotlin/jvm/internal/Ref$ObjectRef;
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
.method constructor <init>(Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;Ljava/time/Instant;Ljava/time/Instant;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lexplorer/SamsungHealthRepository;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder<",
            "Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;",
            ">;",
            "Ljava/time/Instant;",
            "Ljava/time/Instant;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/internal/Ref$ObjectRef<",
            "Ljava/lang/String;",
            ">;",
            "Lexplorer/SamsungHealthRepository;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/SamsungHealthRepository$pages$response$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$builder:Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;

    iput-object p2, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$from:Ljava/time/Instant;

    iput-object p3, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$to:Ljava/time/Instant;

    iput-object p4, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$name:Ljava/lang/String;

    iput-object p5, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$token:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p6, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->this$0:Lexplorer/SamsungHealthRepository;

    const/4 v0, 0x1

    invoke-direct {p0, v0, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v0, Lexplorer/SamsungHealthRepository$pages$response$1;

    iget-object v1, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$builder:Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;

    iget-object v2, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$from:Ljava/time/Instant;

    iget-object v3, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$to:Ljava/time/Instant;

    iget-object v4, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$name:Ljava/lang/String;

    iget-object v5, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$token:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v6, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->this$0:Lexplorer/SamsungHealthRepository;

    move-object v7, p1

    invoke-direct/range {v0 .. v7}, Lexplorer/SamsungHealthRepository$pages$response$1;-><init>(Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;Ljava/time/Instant;Ljava/time/Instant;Ljava/lang/String;Lkotlin/jvm/internal/Ref$ObjectRef;Lexplorer/SamsungHealthRepository;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lexplorer/SamsungHealthRepository$pages$response$1;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lcom/samsung/android/sdk/health/data/response/DataResponse<",
            "Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;",
            ">;",
            "Ljava/lang/Integer;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lexplorer/SamsungHealthRepository$pages$response$1;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/SamsungHealthRepository$pages$response$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/SamsungHealthRepository$pages$response$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 158
    iget v1, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v0, p1

    goto :goto_1

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 160
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$builder:Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;

    .line 161
    sget-object v2, Lcom/samsung/android/sdk/health/data/request/InstantTimeFilter;->Companion:Lcom/samsung/android/sdk/health/data/request/InstantTimeFilter$Companion;

    iget-object v3, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$from:Ljava/time/Instant;

    iget-object v4, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$to:Ljava/time/Instant;

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-virtual {v2, v3, v4, v6, v5}, Lcom/samsung/android/sdk/health/data/request/InstantTimeFilter$Companion;->of(Ljava/time/Instant;Ljava/time/Instant;ZZ)Lcom/samsung/android/sdk/health/data/request/InstantTimeFilter;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;->setInstantTimeFilter(Lcom/samsung/android/sdk/health/data/request/InstantTimeFilter;)Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;

    move-result-object v1

    .line 162
    sget-object v2, Lcom/samsung/android/sdk/health/data/request/Ordering;->DESC:Lcom/samsung/android/sdk/health/data/request/Ordering;

    invoke-virtual {v1, v2}, Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;->setOrdering(Lcom/samsung/android/sdk/health/data/request/Ordering;)Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;

    move-result-object v1

    .line 163
    iget-object v2, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$name:Ljava/lang/String;

    const-string v3, "Exercise"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x3

    goto :goto_0

    :cond_0
    const/16 v2, 0x64

    :goto_0
    invoke-virtual {v1, v2}, Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;->setPageSize(I)Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;

    move-result-object v1

    .line 164
    iget-object v2, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->$token:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v2, v2, Lkotlin/jvm/internal/Ref$ObjectRef;->element:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;->setPageToken(Ljava/lang/String;)Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;

    move-result-object v1

    .line 165
    invoke-virtual {v1}, Lcom/samsung/android/sdk/health/data/request/ReadDataRequest$DualTimeBuilder;->build()Lcom/samsung/android/sdk/health/data/request/ReadDataRequest;

    move-result-object v1

    .line 159
    nop

    .line 166
    .local v1, "request":Lcom/samsung/android/sdk/health/data/request/ReadDataRequest;
    iget-object v2, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->this$0:Lexplorer/SamsungHealthRepository;

    invoke-static {v2}, Lexplorer/SamsungHealthRepository;->access$getStore$p(Lexplorer/SamsungHealthRepository;)Lcom/samsung/android/sdk/health/data/HealthDataStore;

    move-result-object v2

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v6, p0, Lexplorer/SamsungHealthRepository$pages$response$1;->label:I

    invoke-interface {v2, v1, v3}, Lcom/samsung/android/sdk/health/data/HealthDataStore;->readData(Lcom/samsung/android/sdk/health/data/request/ReadDataRequest;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "request":Lcom/samsung/android/sdk/health/data/request/ReadDataRequest;
    if-ne v1, v0, :cond_1

    .line 158
    return-object v0

    .line 166
    :cond_1
    move-object v0, p1

    move-object p1, v1

    .line 158
    .end local p1    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    :goto_1
    check-cast p1, Lcom/samsung/android/sdk/health/data/response/DataResponse;

    .line 167
    .local p1, "result":Lcom/samsung/android/sdk/health/data/response/DataResponse;
    invoke-virtual {p1}, Lcom/samsung/android/sdk/health/data/response/DataResponse;->getDataList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
