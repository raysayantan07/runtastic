.class final Lexplorer/SamsungHealthRepository$refresh$2$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SamsungHealthRepository.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/SamsungHealthRepository$refresh$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nSamsungHealthRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SamsungHealthRepository.kt\nexplorer/SamsungHealthRepository$refresh$2$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,663:1\n774#2:664\n865#2,2:665\n*S KotlinDebug\n*F\n+ 1 SamsungHealthRepository.kt\nexplorer/SamsungHealthRepository$refresh$2$2\n*L\n595#1:664\n595#1:665,2\n*E\n"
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
    c = "explorer.SamsungHealthRepository$refresh$2$2"
    f = "SamsungHealthRepository.kt"
    i = {}
    l = {
        0x253
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $emit:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/String;",
            "Lexplorer/Panel;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $night:Lkotlinx/coroutines/Deferred;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/Deferred<",
            "Lexplorer/Panel;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $recoveryData:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lexplorer/Reading;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $recoveryRows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/Metric;",
            ">;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method constructor <init>(Lkotlinx/coroutines/Deferred;Lkotlin/jvm/functions/Function2;Ljava/util/List;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/Deferred<",
            "Lexplorer/Panel;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/String;",
            "-",
            "Lexplorer/Panel;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/util/List<",
            "Lexplorer/Metric;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/util/List<",
            "Lexplorer/Reading;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/SamsungHealthRepository$refresh$2$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->$night:Lkotlinx/coroutines/Deferred;

    iput-object p2, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->$emit:Lkotlin/jvm/functions/Function2;

    iput-object p3, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->$recoveryRows:Ljava/util/List;

    iput-object p4, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->$recoveryData:Ljava/util/Map;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lexplorer/SamsungHealthRepository$refresh$2$2;

    iget-object v1, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->$night:Lkotlinx/coroutines/Deferred;

    iget-object v2, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->$emit:Lkotlin/jvm/functions/Function2;

    iget-object v3, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->$recoveryRows:Ljava/util/List;

    iget-object v4, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->$recoveryData:Ljava/util/Map;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/SamsungHealthRepository$refresh$2$2;-><init>(Lkotlinx/coroutines/Deferred;Lkotlin/jvm/functions/Function2;Ljava/util/List;Ljava/util/Map;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/SamsungHealthRepository$refresh$2$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/SamsungHealthRepository$refresh$2$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/SamsungHealthRepository$refresh$2$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/SamsungHealthRepository$refresh$2$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 594
    iget v1, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->label:I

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

    .line 595
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->$night:Lkotlinx/coroutines/Deferred;

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x1

    iput v3, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->label:I

    invoke-interface {v1, v2}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 594
    return-object v0

    .line 595
    :cond_0
    move-object v0, p1

    move-object p1, v1

    .end local p1    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    :goto_0
    check-cast p1, Lexplorer/Panel;

    invoke-virtual {p1}, Lexplorer/Panel;->getRows()Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .local p1, "$this$filter\\1":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 664
    .local v1, "$i$f$filter\\1\\595":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination\\2":Ljava/util/Collection;
    .local p1, "$this$filterTo\\2":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 665
    .local v3, "$i$f$filterTo\\2\\664":I
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .end local p1    # "$this$filterTo\\2":Ljava/lang/Iterable;
    :cond_1
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    .local p1, "element\\2":Ljava/lang/Object;
    move-object v5, p1

    check-cast v5, Lexplorer/Metric;

    .local v5, "it\\3":Lexplorer/Metric;
    const/4 v6, 0x0

    .line 595
    .local v6, "$i$a$-filter-SamsungHealthRepository$refresh$2$2$overnight$1\\3\\665\\0":I
    invoke-virtual {v5}, Lexplorer/Metric;->getLabel()Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    const-string v8, "Correlated \u00b7 SpO\u2082"

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static {v7, v8, v11, v9, v10}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v5

    .line 665
    .end local v5    # "it\\3":Lexplorer/Metric;
    .end local v6    # "$i$a$-filter-SamsungHealthRepository$refresh$2$2$overnight$1\\3\\665\\0":I
    if-eqz v5, :cond_1

    invoke-interface {v2, p1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 666
    .end local p1    # "element\\2":Ljava/lang/Object;
    :cond_2
    nop

    .end local v2    # "destination\\2":Ljava/util/Collection;
    .end local v3    # "$i$f$filterTo\\2\\664":I
    move-object p1, v2

    check-cast p1, Ljava/util/List;

    .line 664
    nop

    .line 595
    .end local v1    # "$i$f$filter\\1\\595":I
    nop

    .line 596
    .local p1, "overnight":Ljava/util/List;
    iget-object v1, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->$emit:Lkotlin/jvm/functions/Function2;

    new-instance v2, Lexplorer/Panel;

    iget-object v3, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->$recoveryRows:Ljava/util/List;

    check-cast v3, Ljava/util/Collection;

    move-object v4, p1

    check-cast v4, Ljava/lang/Iterable;

    invoke-static {v3, v4}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    iget-object v8, p0, Lexplorer/SamsungHealthRepository$refresh$2$2;->$recoveryData:Ljava/util/Map;

    const/16 v11, 0xde

    const/4 v12, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v2 .. v12}, Lexplorer/Panel;-><init>(Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    const-string v3, "Recovery"

    invoke-interface {v1, v3, v2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 597
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
