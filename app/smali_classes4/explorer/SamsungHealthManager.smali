.class public final Lexplorer/SamsungHealthManager;
.super Ljava/lang/Object;
.source "SamsungHealthManager.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSamsungHealthManager.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SamsungHealthManager.kt\nexplorer/SamsungHealthManager\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n+ 5 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n*L\n1#1,128:1\n1617#2,9:129\n1869#2:138\n1870#2:140\n1626#2:141\n1252#2,4:155\n1#3:139\n1#3:152\n490#4,7:142\n465#4:153\n415#4:154\n630#5,3:149\n*S KotlinDebug\n*F\n+ 1 SamsungHealthManager.kt\nexplorer/SamsungHealthManager\n*L\n58#1:129,9\n58#1:138\n58#1:140\n58#1:141\n49#1:155,4\n58#1:139\n94#1:142,7\n49#1:153\n49#1:154\n111#1:149,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J,\u0010\u0013\u001a\u00020\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u000e2\u0008\u0008\u0002\u0010\u0018\u001a\u00020\u0019H\u0086@\u00a2\u0006\u0002\u0010\u001aR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001b\u0010\u0006\u001a\u00020\u00078FX\u0086\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\n\u0010\u000b\u001a\u0004\u0008\u0008\u0010\tR\'\u0010\u000c\u001a\u000e\u0012\u0004\u0012\u00020\u000e\u0012\u0004\u0012\u00020\u000f0\r8BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0012\u0010\u000b\u001a\u0004\u0008\u0010\u0010\u0011\u00a8\u0006\u001b"
    }
    d2 = {
        "Lexplorer/SamsungHealthManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "store",
        "Lcom/samsung/android/sdk/health/data/HealthDataStore;",
        "getStore",
        "()Lcom/samsung/android/sdk/health/data/HealthDataStore;",
        "store$delegate",
        "Lkotlin/Lazy;",
        "requested",
        "",
        "",
        "Lcom/samsung/android/sdk/health/data/permission/Permission;",
        "getRequested",
        "()Ljava/util/Map;",
        "requested$delegate",
        "connect",
        "Lexplorer/Connection;",
        "activity",
        "Landroid/app/Activity;",
        "category",
        "calendarOnly",
        "",
        "(Landroid/app/Activity;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final context:Landroid/content/Context;

.field private final requested$delegate:Lkotlin/Lazy;

.field private final store$delegate:Lkotlin/Lazy;


# direct methods
.method public static synthetic $r8$lambda$9avXk3zPpgsNsWNwjyaODjvVsJc()Ljava/util/Map;
    .locals 1

    invoke-static {}, Lexplorer/SamsungHealthManager;->requested_delegate$lambda$3()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic $r8$lambda$FLEoKQ9Ga-61u5FCifgYhh-VUXA(Lexplorer/SamsungHealthManager;)Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .locals 0

    invoke-static {p0}, Lexplorer/SamsungHealthManager;->store_delegate$lambda$0(Lexplorer/SamsungHealthManager;)Lcom/samsung/android/sdk/health/data/HealthDataStore;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lexplorer/SamsungHealthManager;->$stable:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/SamsungHealthManager;->context:Landroid/content/Context;

    .line 30
    new-instance v0, Lexplorer/SamsungHealthManager$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lexplorer/SamsungHealthManager$$ExternalSyntheticLambda0;-><init>(Lexplorer/SamsungHealthManager;)V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lexplorer/SamsungHealthManager;->store$delegate:Lkotlin/Lazy;

    .line 31
    new-instance v0, Lexplorer/SamsungHealthManager$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lexplorer/SamsungHealthManager$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v0}, Lkotlin/LazyKt;->lazy(Lkotlin/jvm/functions/Function0;)Lkotlin/Lazy;

    move-result-object v0

    iput-object v0, p0, Lexplorer/SamsungHealthManager;->requested$delegate:Lkotlin/Lazy;

    .line 29
    return-void
.end method

.method public static final synthetic access$connect$inspect(Ljava/util/Map;Ljava/util/Map;Lexplorer/SamsungHealthManager;ZLcom/samsung/android/sdk/health/data/HealthDataStore;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .param p0, "checks"    # Ljava/util/Map;
    .param p1, "errors"    # Ljava/util/Map;
    .param p2, "this$0"    # Lexplorer/SamsungHealthManager;
    .param p3, "$calendarOnly"    # Z
    .param p4, "health"    # Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .param p5, "$completion"    # Lkotlin/coroutines/Continuation;

    .line 29
    invoke-static/range {p0 .. p5}, Lexplorer/SamsungHealthManager;->connect$inspect(Ljava/util/Map;Ljava/util/Map;Lexplorer/SamsungHealthManager;ZLcom/samsung/android/sdk/health/data/HealthDataStore;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static synthetic connect$default(Lexplorer/SamsungHealthManager;Landroid/app/Activity;Ljava/lang/String;ZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 52
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lexplorer/SamsungHealthManager;->connect(Landroid/app/Activity;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static final connect$inspect(Ljava/util/Map;Ljava/util/Map;Lexplorer/SamsungHealthManager;ZLcom/samsung/android/sdk/health/data/HealthDataStore;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8
    .param p5, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lexplorer/SamsungHealthManager;",
            "Z",
            "Lcom/samsung/android/sdk/health/data/HealthDataStore;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p5, Lexplorer/SamsungHealthManager$connect$inspect$1;

    if-eqz v0, :cond_0

    move-object v0, p5

    check-cast v0, Lexplorer/SamsungHealthManager$connect$inspect$1;

    iget v1, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget v1, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->label:I

    sub-int/2addr v1, v2

    iput v1, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lexplorer/SamsungHealthManager$connect$inspect$1;

    invoke-direct {v0, p5}, Lexplorer/SamsungHealthManager$connect$inspect$1;-><init>(Lkotlin/coroutines/Continuation;)V

    .local v0, "$continuation":Lkotlin/coroutines/Continuation;
    :goto_0
    iget-object v1, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->result:Ljava/lang/Object;

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    .line 76
    iget v3, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->label:I

    packed-switch v3, :pswitch_data_0

    .end local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v1    # "$result":Ljava/lang/Object;
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .restart local v0    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v1    # "$result":Ljava/lang/Object;
    :pswitch_0
    iget-boolean p0, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->Z$0:Z

    .local p0, "$calendarOnly":Z
    iget-object p1, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$7:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p2, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$6:Ljava/lang/Object;

    check-cast p2, Ljava/util/Map;

    iget-object p3, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$5:Ljava/lang/Object;

    check-cast p3, Lcom/samsung/android/sdk/health/data/permission/Permission;

    .local p3, "permission":Lcom/samsung/android/sdk/health/data/permission/Permission;
    iget-object p4, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$4:Ljava/lang/Object;

    check-cast p4, Ljava/lang/String;

    .local p4, "name":Ljava/lang/String;
    iget-object v3, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$3:Ljava/lang/Object;

    check-cast v3, Ljava/util/Iterator;

    iget-object v4, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$2:Ljava/lang/Object;

    check-cast v4, Lcom/samsung/android/sdk/health/data/HealthDataStore;

    .local v4, "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    iget-object v5, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$1:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    .local v5, "errors":Ljava/util/Map;
    iget-object v6, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$0:Ljava/lang/Object;

    check-cast v6, Ljava/util/Map;

    .local v6, "checks":Ljava/util/Map;
    :try_start_0
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v7, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, v1

    goto/16 :goto_2

    .line 83
    .end local p3    # "permission":Lcom/samsung/android/sdk/health/data/permission/Permission;
    :catch_0
    move-exception p1

    move-object p2, v6

    goto/16 :goto_3

    .line 76
    .end local v4    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .end local v5    # "errors":Ljava/util/Map;
    .end local v6    # "checks":Ljava/util/Map;
    .end local p0    # "$calendarOnly":Z
    .end local p4    # "name":Ljava/lang/String;
    :pswitch_1
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 77
    .local p0, "checks":Ljava/util/Map;
    .local p1, "errors":Ljava/util/Map;
    .local p2, "this$0":Lexplorer/SamsungHealthManager;
    .local p3, "$calendarOnly":Z
    .local p4, "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    invoke-interface {p0}, Ljava/util/Map;->clear()V

    .line 78
    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 79
    invoke-direct {p2}, Lexplorer/SamsungHealthManager;->getRequested()Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move-object v5, p1

    move-object v3, p2

    move-object v4, p4

    move-object p2, p0

    move p0, p3

    .end local p1    # "errors":Ljava/util/Map;
    .end local p3    # "$calendarOnly":Z
    .end local p4    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .restart local v4    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .restart local v5    # "errors":Ljava/util/Map;
    .local p0, "$calendarOnly":Z
    .local p2, "checks":Ljava/util/Map;
    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .local p3, "name":Ljava/lang/String;
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/samsung/android/sdk/health/data/permission/Permission;

    .line 80
    .local p1, "permission":Lcom/samsung/android/sdk/health/data/permission/Permission;
    if-eqz p0, :cond_2

    const-string p4, "Exercise"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_2

    const-string p4, "Location"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    .line 81
    :cond_2
    nop

    .line 82
    :try_start_1
    invoke-static {p1}, Lkotlin/collections/SetsKt;->setOf(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p4

    iput-object p2, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$0:Ljava/lang/Object;

    iput-object v5, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$1:Ljava/lang/Object;

    iput-object v4, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$2:Ljava/lang/Object;

    iput-object v3, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$3:Ljava/lang/Object;

    iput-object p3, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$4:Ljava/lang/Object;

    iput-object p1, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$5:Ljava/lang/Object;

    iput-object p2, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$6:Ljava/lang/Object;

    iput-object p3, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->L$7:Ljava/lang/Object;

    iput-boolean p0, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->Z$0:Z

    const/4 v6, 0x1

    iput v6, v0, Lexplorer/SamsungHealthManager$connect$inspect$1;->label:I

    invoke-interface {v4, p4, v0}, Lcom/samsung/android/sdk/health/data/HealthDataStore;->getGrantedPermissions(Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    if-ne p4, v2, :cond_3

    .line 76
    return-object v2

    .line 82
    :cond_3
    move-object v6, p2

    move-object v7, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    move-object v2, v1

    move-object v1, p4

    move-object p4, p3

    move-object p3, p1

    move-object p1, p4

    .end local v1    # "$result":Ljava/lang/Object;
    .end local v4    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .end local p1    # "permission":Lcom/samsung/android/sdk/health/data/permission/Permission;
    .end local p2    # "checks":Ljava/util/Map;
    .local v2, "$result":Ljava/lang/Object;
    .local v5, "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .restart local v6    # "checks":Ljava/util/Map;
    .local v7, "errors":Ljava/util/Map;
    .local p3, "permission":Lcom/samsung/android/sdk/health/data/permission/Permission;
    .local p4, "name":Ljava/lang/String;
    :goto_2
    :try_start_2
    check-cast v1, Ljava/util/Set;

    invoke-interface {v1, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object p2, v6

    move-object v5, v7

    goto :goto_1

    .line 83
    .end local p3    # "permission":Lcom/samsung/android/sdk/health/data/permission/Permission;
    :catch_1
    move-exception p1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object p2, v6

    move-object v5, v7

    goto :goto_3

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v6    # "checks":Ljava/util/Map;
    .end local v7    # "errors":Ljava/util/Map;
    .end local p4    # "name":Ljava/lang/String;
    .restart local v1    # "$result":Ljava/lang/Object;
    .restart local v4    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .local v5, "errors":Ljava/util/Map;
    .restart local p2    # "checks":Ljava/util/Map;
    .local p3, "name":Ljava/lang/String;
    :catch_2
    move-exception p1

    move-object p4, p3

    .line 84
    .end local p3    # "name":Ljava/lang/String;
    .local p1, "e":Ljava/lang/Exception;
    .restart local p4    # "name":Ljava/lang/String;
    :goto_3
    instance-of p3, p1, Lcom/samsung/android/sdk/health/data/error/ResolvablePlatformException;

    if-nez p3, :cond_4

    .line 85
    invoke-static {p1}, Lexplorer/SamsungHealthManagerKt;->failure(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p3

    invoke-interface {v5, p4, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 84
    :cond_4
    throw p1

    .line 88
    .end local p1    # "e":Ljava/lang/Exception;
    .end local p4    # "name":Ljava/lang/String;
    :cond_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private final getRequested()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/samsung/android/sdk/health/data/permission/Permission;",
            ">;"
        }
    .end annotation

    .line 31
    iget-object v0, p0, Lexplorer/SamsungHealthManager;->requested$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    return-object v0
.end method

.method private static final requested_delegate$lambda$3()Ljava/util/Map;
    .locals 15

    .line 32
    sget-object v0, Lcom/samsung/android/sdk/health/data/request/DataTypes;->Companion:Lcom/samsung/android/sdk/health/data/request/DataTypes$Companion;

    .local v0, "$this$requested_delegate_u24lambda_u243_u24lambda_u241\\1":Lcom/samsung/android/sdk/health/data/request/DataTypes$Companion;
    const/4 v1, 0x0

    .line 34
    .local v1, "$i$a$-with-SamsungHealthManager$requested$2$1\\1\\32\\0":I
    const/16 v2, 0xd

    new-array v2, v2, [Lkotlin/Pair;

    const-string v3, "Exercise"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->EXERCISE:Lcom/samsung/android/sdk/health/data/request/DataType$ExerciseType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 35
    const-string v3, "Location"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->EXERCISE_LOCATION:Lcom/samsung/android/sdk/health/data/request/DataType$ExerciseLocationType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x1

    aput-object v3, v2, v4

    .line 34
    nop

    .line 36
    const-string v3, "Heart"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->HEART_RATE:Lcom/samsung/android/sdk/health/data/request/DataType$HeartRateType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x2

    aput-object v3, v2, v4

    .line 34
    nop

    .line 37
    const-string v3, "Sleep"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->SLEEP:Lcom/samsung/android/sdk/health/data/request/DataType$SleepType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x3

    aput-object v3, v2, v4

    .line 34
    nop

    .line 38
    const-string v3, "Steps"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->STEPS:Lcom/samsung/android/sdk/health/data/request/DataType$StepsType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x4

    aput-object v3, v2, v4

    .line 34
    nop

    .line 39
    const-string v3, "Energy"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->ENERGY_SCORE:Lcom/samsung/android/sdk/health/data/request/DataType$EnergyScoreType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x5

    aput-object v3, v2, v4

    .line 34
    nop

    .line 40
    const-string v3, "Oxygen"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->BLOOD_OXYGEN:Lcom/samsung/android/sdk/health/data/request/DataType$BloodOxygenType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x6

    aput-object v3, v2, v4

    .line 34
    nop

    .line 41
    const-string v3, "Body"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->BODY_COMPOSITION:Lcom/samsung/android/sdk/health/data/request/DataType$BodyCompositionType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x7

    aput-object v3, v2, v4

    .line 34
    nop

    .line 42
    const-string v3, "Skin"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->SKIN_TEMPERATURE:Lcom/samsung/android/sdk/health/data/request/DataType$SkinTemperatureType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x8

    aput-object v3, v2, v4

    .line 34
    nop

    .line 43
    const-string v3, "Activity"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->ACTIVITY_SUMMARY:Lcom/samsung/android/sdk/health/data/request/DataType$ActivitySummaryType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0x9

    aput-object v3, v2, v4

    .line 34
    nop

    .line 44
    const-string v3, "Floors"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->FLOORS_CLIMBED:Lcom/samsung/android/sdk/health/data/request/DataType$FloorsClimbedType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xa

    aput-object v3, v2, v4

    .line 34
    nop

    .line 45
    const-string v3, "Step goal"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->STEPS_GOAL:Lcom/samsung/android/sdk/health/data/request/DataType$StepsGoalType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xb

    aput-object v3, v2, v4

    .line 34
    nop

    .line 46
    const-string v3, "Sleep goal"

    sget-object v4, Lcom/samsung/android/sdk/health/data/request/DataTypes;->SLEEP_GOAL:Lcom/samsung/android/sdk/health/data/request/DataType$SleepGoalType;

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/16 v4, 0xc

    aput-object v3, v2, v4

    .line 34
    nop

    .line 33
    invoke-static {v2}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v2

    .line 47
    nop

    .line 32
    .end local v0    # "$this$requested_delegate_u24lambda_u243_u24lambda_u241\\1":Lcom/samsung/android/sdk/health/data/request/DataTypes$Companion;
    .end local v1    # "$i$a$-with-SamsungHealthManager$requested$2$1\\1\\32\\0":I
    nop

    .line 49
    nop

    .local v2, "$this$mapValues\\2":Ljava/util/Map;
    const/4 v0, 0x0

    .line 153
    .local v0, "$i$f$mapValues\\2\\49":I
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v3

    invoke-static {v3}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v1, Ljava/util/Map;

    .local v1, "destination\\3":Ljava/util/Map;
    move-object v3, v2

    .local v3, "$this$mapValuesTo\\3":Ljava/util/Map;
    const/4 v4, 0x0

    .line 154
    .local v4, "$i$f$mapValuesTo\\3\\153":I
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$associateByTo\\4":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 155
    .local v6, "$i$f$associateByTo\\4\\154":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 156
    .local v8, "element\\4":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/util/Map$Entry;

    .local v9, "it\\5":Ljava/util/Map$Entry;
    const/4 v10, 0x0

    .line 154
    .local v10, "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1\\5\\156\\3":I
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    .line 156
    .end local v9    # "it\\5":Ljava/util/Map$Entry;
    .end local v10    # "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1\\5\\156\\3":I
    move-object v10, v8

    check-cast v10, Ljava/util/Map$Entry;

    .local v10, "it\\6":Ljava/util/Map$Entry;
    const/4 v11, 0x0

    .line 49
    .local v11, "$i$a$-mapValues-SamsungHealthManager$requested$2$2\\6\\156\\0":I
    sget-object v12, Lcom/samsung/android/sdk/health/data/permission/Permission;->Companion:Lcom/samsung/android/sdk/health/data/permission/Permission$Companion;

    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/samsung/android/sdk/health/data/request/DataType;

    sget-object v14, Lcom/samsung/android/sdk/health/data/permission/AccessType;->READ:Lcom/samsung/android/sdk/health/data/permission/AccessType;

    invoke-virtual {v12, v13, v14}, Lcom/samsung/android/sdk/health/data/permission/Permission$Companion;->of(Lcom/samsung/android/sdk/health/data/request/DataType;Lcom/samsung/android/sdk/health/data/permission/AccessType;)Lcom/samsung/android/sdk/health/data/permission/Permission;

    move-result-object v10

    .line 156
    .end local v10    # "it\\6":Ljava/util/Map$Entry;
    .end local v11    # "$i$a$-mapValues-SamsungHealthManager$requested$2$2\\6\\156\\0":I
    invoke-interface {v1, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 158
    .end local v8    # "element\\4":Ljava/lang/Object;
    :cond_0
    nop

    .line 154
    .end local v5    # "$this$associateByTo\\4":Ljava/lang/Iterable;
    .end local v6    # "$i$f$associateByTo\\4\\154":I
    nop

    .line 153
    .end local v1    # "destination\\3":Ljava/util/Map;
    .end local v3    # "$this$mapValuesTo\\3":Ljava/util/Map;
    .end local v4    # "$i$f$mapValuesTo\\3\\153":I
    nop

    .line 49
    .end local v0    # "$i$f$mapValues\\2\\49":I
    .end local v2    # "$this$mapValues\\2":Ljava/util/Map;
    return-object v1
.end method

.method private static final store_delegate$lambda$0(Lexplorer/SamsungHealthManager;)Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .locals 2
    .param p0, "this$0"    # Lexplorer/SamsungHealthManager;

    .line 30
    iget-object v0, p0, Lexplorer/SamsungHealthManager;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "getApplicationContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/samsung/android/sdk/health/data/HealthDataService;->getStore(Landroid/content/Context;)Lcom/samsung/android/sdk/health/data/HealthDataStore;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final connect(Landroid/app/Activity;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 33
    .param p4, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/Connection;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p4

    instance-of v0, v1, Lexplorer/SamsungHealthManager$connect$1;

    if-eqz v0, :cond_0

    move-object v0, v1

    check-cast v0, Lexplorer/SamsungHealthManager$connect$1;

    iget v2, v0, Lexplorer/SamsungHealthManager$connect$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v2, v0, Lexplorer/SamsungHealthManager$connect$1;->label:I

    sub-int/2addr v2, v3

    iput v2, v0, Lexplorer/SamsungHealthManager$connect$1;->label:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v0, Lexplorer/SamsungHealthManager$connect$1;

    move-object/from16 v2, p0

    invoke-direct {v0, v2, v1}, Lexplorer/SamsungHealthManager$connect$1;-><init>(Lexplorer/SamsungHealthManager;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v7, v0

    .local v7, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v8, v7, Lexplorer/SamsungHealthManager$connect$1;->result:Ljava/lang/Object;

    .local v8, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v9

    .line 52
    iget v0, v7, Lexplorer/SamsungHealthManager$connect$1;->label:I

    const-string v10, " \u00b7 "

    const/4 v15, 0x0

    packed-switch v0, :pswitch_data_0

    .end local v7    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v8    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v7    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v8    # "$result":Ljava/lang/Object;
    :pswitch_0
    move-object/from16 v2, p0

    .local v2, "this":Lexplorer/SamsungHealthManager;
    iget-object v0, v7, Lexplorer/SamsungHealthManager$connect$1;->L$5:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .local v0, "warning":Ljava/lang/String;
    iget-object v3, v7, Lexplorer/SamsungHealthManager$connect$1;->L$4:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    .local v3, "errors":Ljava/util/Map;
    iget-object v4, v7, Lexplorer/SamsungHealthManager$connect$1;->L$3:Ljava/lang/Object;

    check-cast v4, Ljava/util/Map;

    .local v4, "checks":Ljava/util/Map;
    iget-object v5, v7, Lexplorer/SamsungHealthManager$connect$1;->L$2:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    .local v5, "version":Ljava/lang/String;
    iget-object v6, v7, Lexplorer/SamsungHealthManager$connect$1;->L$1:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    .local v6, "sdk":Ljava/lang/String;
    iget-object v9, v7, Lexplorer/SamsungHealthManager$connect$1;->L$0:Ljava/lang/Object;

    check-cast v9, Landroid/app/Activity;

    .local v9, "activity":Landroid/app/Activity;
    :try_start_0
    invoke-static {v8}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v29, v4

    move-object/from16 v28, v5

    move-object/from16 v27, v6

    const/4 v1, 0x0

    move-object/from16 v30, v3

    goto/16 :goto_e

    .line 121
    .end local v0    # "warning":Ljava/lang/String;
    .end local v3    # "errors":Ljava/util/Map;
    .end local v4    # "checks":Ljava/util/Map;
    :catch_0
    move-exception v0

    move-object v12, v5

    move-object v11, v6

    goto/16 :goto_14

    .line 119
    .end local v2    # "this":Lexplorer/SamsungHealthManager;
    .end local v5    # "version":Ljava/lang/String;
    .end local v9    # "activity":Landroid/app/Activity;
    :catch_1
    move-exception v0

    move-object v15, v6

    goto/16 :goto_16

    .line 52
    .end local v6    # "sdk":Ljava/lang/String;
    :pswitch_1
    move-object/from16 v2, p0

    .restart local v2    # "this":Lexplorer/SamsungHealthManager;
    iget-boolean v3, v7, Lexplorer/SamsungHealthManager$connect$1;->Z$0:Z

    .local v3, "calendarOnly":Z
    const/4 v0, 0x0

    .restart local v0    # "warning":Ljava/lang/String;
    iget-object v4, v7, Lexplorer/SamsungHealthManager$connect$1;->L$6:Ljava/lang/Object;

    check-cast v4, Ljava/util/Map;

    .local v4, "errors":Ljava/util/Map;
    iget-object v5, v7, Lexplorer/SamsungHealthManager$connect$1;->L$5:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    .local v5, "checks":Ljava/util/Map;
    iget-object v6, v7, Lexplorer/SamsungHealthManager$connect$1;->L$4:Ljava/lang/Object;

    check-cast v6, Lcom/samsung/android/sdk/health/data/HealthDataStore;

    .local v6, "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    iget-object v13, v7, Lexplorer/SamsungHealthManager$connect$1;->L$3:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    .local v13, "version":Ljava/lang/String;
    iget-object v12, v7, Lexplorer/SamsungHealthManager$connect$1;->L$2:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    .local v12, "sdk":Ljava/lang/String;
    iget-object v11, v7, Lexplorer/SamsungHealthManager$connect$1;->L$1:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    .local v11, "category":Ljava/lang/String;
    iget-object v14, v7, Lexplorer/SamsungHealthManager$connect$1;->L$0:Ljava/lang/Object;

    check-cast v14, Landroid/app/Activity;

    .local v14, "activity":Landroid/app/Activity;
    :try_start_1
    invoke-static {v8}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_4

    goto/16 :goto_a

    .line 101
    .end local v0    # "warning":Ljava/lang/String;
    :catch_2
    move-exception v0

    move-object/from16 v32, v13

    move-object v13, v11

    move-object/from16 v11, v32

    move-object/from16 v32, v14

    move-object v14, v12

    move-object/from16 v12, v32

    goto/16 :goto_b

    .line 52
    .end local v2    # "this":Lexplorer/SamsungHealthManager;
    .end local v3    # "calendarOnly":Z
    .end local v4    # "errors":Ljava/util/Map;
    .end local v5    # "checks":Ljava/util/Map;
    .end local v6    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .end local v11    # "category":Ljava/lang/String;
    .end local v12    # "sdk":Ljava/lang/String;
    .end local v13    # "version":Ljava/lang/String;
    .end local v14    # "activity":Landroid/app/Activity;
    :pswitch_2
    move-object/from16 v2, p0

    .restart local v2    # "this":Lexplorer/SamsungHealthManager;
    iget-boolean v0, v7, Lexplorer/SamsungHealthManager$connect$1;->Z$0:Z

    .local v0, "calendarOnly":Z
    const/4 v3, 0x0

    .local v3, "warning":Ljava/lang/String;
    iget-object v4, v7, Lexplorer/SamsungHealthManager$connect$1;->L$6:Ljava/lang/Object;

    check-cast v4, Ljava/util/Map;

    .restart local v4    # "errors":Ljava/util/Map;
    iget-object v5, v7, Lexplorer/SamsungHealthManager$connect$1;->L$5:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    .restart local v5    # "checks":Ljava/util/Map;
    iget-object v6, v7, Lexplorer/SamsungHealthManager$connect$1;->L$4:Ljava/lang/Object;

    check-cast v6, Lcom/samsung/android/sdk/health/data/HealthDataStore;

    .restart local v6    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    iget-object v11, v7, Lexplorer/SamsungHealthManager$connect$1;->L$3:Ljava/lang/Object;

    check-cast v11, Ljava/lang/String;

    .local v11, "version":Ljava/lang/String;
    iget-object v12, v7, Lexplorer/SamsungHealthManager$connect$1;->L$2:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    .restart local v12    # "sdk":Ljava/lang/String;
    iget-object v13, v7, Lexplorer/SamsungHealthManager$connect$1;->L$1:Ljava/lang/Object;

    check-cast v13, Ljava/lang/String;

    .local v13, "category":Ljava/lang/String;
    iget-object v14, v7, Lexplorer/SamsungHealthManager$connect$1;->L$0:Ljava/lang/Object;

    check-cast v14, Landroid/app/Activity;

    .restart local v14    # "activity":Landroid/app/Activity;
    :try_start_2
    invoke-static {v8}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    move-object v1, v6

    move-object v6, v12

    goto/16 :goto_6

    .line 121
    .end local v0    # "calendarOnly":Z
    .end local v3    # "warning":Ljava/lang/String;
    .end local v4    # "errors":Ljava/util/Map;
    .end local v5    # "checks":Ljava/util/Map;
    .end local v6    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .end local v13    # "category":Ljava/lang/String;
    :catch_3
    move-exception v0

    move-object v9, v12

    move-object v12, v11

    move-object v11, v9

    move-object v9, v14

    goto/16 :goto_14

    .line 119
    .end local v2    # "this":Lexplorer/SamsungHealthManager;
    .end local v11    # "version":Ljava/lang/String;
    .end local v14    # "activity":Landroid/app/Activity;
    :catch_4
    move-exception v0

    move-object v15, v12

    goto/16 :goto_16

    .line 52
    .end local v12    # "sdk":Ljava/lang/String;
    :pswitch_3
    invoke-static {v8}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v4, p0

    .local v4, "this":Lexplorer/SamsungHealthManager;
    move-object/from16 v13, p2

    .restart local v13    # "category":Ljava/lang/String;
    move-object/from16 v11, p1

    .local v11, "activity":Landroid/app/Activity;
    move/from16 v0, p3

    .line 53
    .restart local v0    # "calendarOnly":Z
    invoke-static {}, Lcom/samsung/android/sdk/health/data/helper/SdkVersion;->getVersionName()Ljava/lang/String;

    move-result-object v22

    .line 54
    .local v22, "sdk":Ljava/lang/String;
    const/4 v5, 0x0

    .line 55
    .local v5, "version":Ljava/lang/String;
    nop

    .line 57
    :try_start_3
    iget-object v2, v4, Lexplorer/SamsungHealthManager;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "com.sec.android.app.shealth"

    invoke-virtual {v2, v3, v15}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_3
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_3} :catch_12
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_11

    .line 56
    move-object/from16 v23, v2

    .line 58
    .end local v5    # "version":Ljava/lang/String;
    .local v23, "version":Ljava/lang/String;
    if-eqz v23, :cond_3

    :try_start_4
    move-object/from16 v24, v23

    check-cast v24, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/String;

    const-string v2, "."

    aput-object v2, v3, v15

    const/16 v28, 0x6

    const/16 v29, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v25, v3

    invoke-static/range {v24 .. v29}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_3

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$mapNotNull\\1":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 129
    .local v3, "$i$f$mapNotNull\\1\\58":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v2, "$this$mapNotNullTo\\2":Ljava/lang/Iterable;
    .local v5, "destination\\2":Ljava/util/Collection;
    const/4 v6, 0x0

    .line 137
    .local v6, "$i$f$mapNotNullTo\\2\\129":I
    nop

    .local v2, "$this$forEach\\3":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 138
    .local v12, "$i$f$forEach\\3\\137":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    .end local v2    # "$this$forEach\\3":Ljava/lang/Iterable;
    :goto_1
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .local v2, "element\\4":Ljava/lang/Object;
    const/16 v20, 0x0

    .line 137
    .local v20, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\4\\138\\2":I
    move-object/from16 v21, v2

    check-cast v21, Ljava/lang/String;

    .local v21, "it\\6":Ljava/lang/String;
    const/16 v24, 0x0

    .line 58
    .local v24, "$i$a$-mapNotNull-SamsungHealthManager$connect$parts$1\\6\\137\\0":I
    invoke-static/range {v21 .. v21}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v25

    .line 137
    .end local v21    # "it\\6":Ljava/lang/String;
    .end local v24    # "$i$a$-mapNotNull-SamsungHealthManager$connect$parts$1\\6\\137\\0":I
    if-eqz v25, :cond_1

    move-object/from16 p0, v25

    .line 139
    .local p0, "it\\4":Ljava/lang/Object;
    const/16 v21, 0x0

    .line 137
    .local v21, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\5\\139\\4":I
    move-object/from16 v15, p0

    .end local p0    # "it\\4":Ljava/lang/Object;
    .local v15, "it\\4":Ljava/lang/Object;
    invoke-interface {v5, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 138
    .end local v2    # "element\\4":Ljava/lang/Object;
    .end local v15    # "it\\4":Ljava/lang/Object;
    .end local v20    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1\\4\\138\\2":I
    .end local v21    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1\\5\\139\\4":I
    :cond_1
    const/4 v15, 0x0

    goto :goto_1

    .line 140
    :cond_2
    nop

    .line 141
    .end local v12    # "$i$f$forEach\\3\\137":I
    nop

    .end local v5    # "destination\\2":Ljava/util/Collection;
    .end local v6    # "$i$f$mapNotNullTo\\2\\129":I
    move-object v2, v5

    check-cast v2, Ljava/util/List;

    .line 129
    nop

    .end local v3    # "$i$f$mapNotNull\\1\\58":I
    goto :goto_2

    .line 121
    .end local v0    # "calendarOnly":Z
    .end local v13    # "category":Ljava/lang/String;
    :catch_5
    move-exception v0

    move-object v2, v4

    move-object v9, v11

    move-object/from16 v11, v22

    move-object/from16 v12, v23

    goto/16 :goto_14

    .line 119
    .end local v4    # "this":Lexplorer/SamsungHealthManager;
    .end local v11    # "activity":Landroid/app/Activity;
    .end local v23    # "version":Ljava/lang/String;
    :catch_6
    move-exception v0

    move-object/from16 v15, v22

    goto/16 :goto_16

    .line 58
    .restart local v0    # "calendarOnly":Z
    .restart local v4    # "this":Lexplorer/SamsungHealthManager;
    .restart local v11    # "activity":Landroid/app/Activity;
    .restart local v13    # "category":Ljava/lang/String;
    .restart local v23    # "version":Ljava/lang/String;
    :cond_3
    const/4 v2, 0x0

    :goto_2
    if-nez v2, :cond_4

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2
    :try_end_4
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4 .. :try_end_4} :catch_6
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5

    .line 59
    .local v2, "parts":Ljava/util/List;
    :cond_4
    nop

    .line 60
    :try_start_5
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    const/4 v5, 0x3

    if-lt v3, v5, :cond_8

    .line 61
    const/4 v3, 0x0

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v3
    :try_end_5
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_5} :catch_12
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_10

    const/4 v5, 0x6

    if-lt v3, v5, :cond_7

    .line 62
    const/4 v3, 0x0

    :try_start_6
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-ne v3, v5, :cond_6

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v3

    const/16 v5, 0x1e

    if-lt v3, v5, :cond_5

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v3

    if-ne v3, v5, :cond_6

    const/4 v3, 0x2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5
    :try_end_6
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    if-ge v5, v3, :cond_6

    :cond_5
    goto :goto_3

    :cond_6
    move-object/from16 v14, v22

    move-object/from16 v12, v23

    goto :goto_4

    .line 64
    .end local v0    # "calendarOnly":Z
    .end local v2    # "parts":Ljava/util/List;
    .end local v13    # "category":Ljava/lang/String;
    :cond_7
    :goto_3
    :try_start_7
    new-instance v20, Lexplorer/Connection;

    .line 65
    const-string v21, "Incompatible"

    .line 66
    nop

    .line 67
    nop

    .line 64
    nop

    .line 68
    const-string v26, "Update Samsung Health to 6.30.2 or newer"

    .line 64
    const/16 v27, 0x18

    const/16 v28, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-direct/range {v20 .. v28}, Lexplorer/Connection;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    :try_end_7
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7 .. :try_end_7} :catch_12
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_10

    move-object/from16 v14, v22

    move-object/from16 v12, v23

    .end local v22    # "sdk":Ljava/lang/String;
    .end local v23    # "version":Ljava/lang/String;
    .local v12, "version":Ljava/lang/String;
    .local v14, "sdk":Ljava/lang/String;
    return-object v20

    .line 60
    .end local v12    # "version":Ljava/lang/String;
    .end local v14    # "sdk":Ljava/lang/String;
    .restart local v0    # "calendarOnly":Z
    .restart local v2    # "parts":Ljava/util/List;
    .restart local v13    # "category":Ljava/lang/String;
    .restart local v22    # "sdk":Ljava/lang/String;
    .restart local v23    # "version":Ljava/lang/String;
    :cond_8
    move-object/from16 v14, v22

    move-object/from16 v12, v23

    .line 70
    .end local v2    # "parts":Ljava/util/List;
    .end local v22    # "sdk":Ljava/lang/String;
    .end local v23    # "version":Ljava/lang/String;
    .restart local v12    # "version":Ljava/lang/String;
    .restart local v14    # "sdk":Ljava/lang/String;
    :goto_4
    :try_start_8
    invoke-virtual {v4}, Lexplorer/SamsungHealthManager;->getStore()Lcom/samsung/android/sdk/health/data/HealthDataStore;

    move-result-object v6

    .line 71
    .local v6, "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v2, Ljava/util/Map;

    .line 72
    .local v2, "checks":Ljava/util/Map;
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v3, Ljava/util/Map;

    .line 73
    .local v3, "errors":Ljava/util/Map;
    const/4 v15, 0x0

    .line 89
    .local v15, "warning":Ljava/lang/String;
    if-eqz v11, :cond_13

    .line 90
    if-eqz v13, :cond_9

    .line 91
    invoke-direct {v4}, Lexplorer/SamsungHealthManager;->getRequested()Ljava/util/Map;

    move-result-object v5

    invoke-static {v5, v13}, Lkotlin/collections/MapsKt;->getValue(Ljava/util/Map;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lkotlin/collections/SetsKt;->setOf(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v5

    move-object v1, v12

    move-object v12, v11

    move-object v11, v1

    move-object v1, v2

    move-object v2, v4

    move-object v4, v3

    move v3, v0

    move-object v0, v15

    goto/16 :goto_8

    .line 93
    :cond_9
    if-eqz v0, :cond_a

    const/4 v5, 0x1

    goto :goto_5

    :cond_a
    const/4 v5, 0x0

    :goto_5
    iput-object v11, v7, Lexplorer/SamsungHealthManager$connect$1;->L$0:Ljava/lang/Object;

    iput-object v13, v7, Lexplorer/SamsungHealthManager$connect$1;->L$1:Ljava/lang/Object;

    iput-object v14, v7, Lexplorer/SamsungHealthManager$connect$1;->L$2:Ljava/lang/Object;

    iput-object v12, v7, Lexplorer/SamsungHealthManager$connect$1;->L$3:Ljava/lang/Object;

    iput-object v6, v7, Lexplorer/SamsungHealthManager$connect$1;->L$4:Ljava/lang/Object;

    iput-object v2, v7, Lexplorer/SamsungHealthManager$connect$1;->L$5:Ljava/lang/Object;

    iput-object v3, v7, Lexplorer/SamsungHealthManager$connect$1;->L$6:Ljava/lang/Object;

    iput-boolean v0, v7, Lexplorer/SamsungHealthManager$connect$1;->Z$0:Z

    const/4 v1, 0x1

    iput v1, v7, Lexplorer/SamsungHealthManager$connect$1;->label:I

    invoke-static/range {v2 .. v7}, Lexplorer/SamsungHealthManager;->connect$inspect(Ljava/util/Map;Ljava/util/Map;Lexplorer/SamsungHealthManager;ZLcom/samsung/android/sdk/health/data/HealthDataStore;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1
    :try_end_8
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_8 .. :try_end_8} :catch_9
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_f

    if-ne v1, v9, :cond_b

    .line 52
    .end local v4    # "this":Lexplorer/SamsungHealthManager;
    return-object v9

    .line 93
    .restart local v4    # "this":Lexplorer/SamsungHealthManager;
    :cond_b
    move-object v5, v2

    move-object v2, v4

    move-object v1, v6

    move-object v6, v14

    move-object v4, v3

    move-object v14, v11

    move-object v11, v12

    move-object v3, v15

    .line 94
    .end local v12    # "version":Ljava/lang/String;
    .end local v15    # "warning":Ljava/lang/String;
    .local v1, "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .local v2, "this":Lexplorer/SamsungHealthManager;
    .local v3, "warning":Ljava/lang/String;
    .local v4, "errors":Ljava/util/Map;
    .local v5, "checks":Ljava/util/Map;
    .local v6, "sdk":Ljava/lang/String;
    .local v11, "version":Ljava/lang/String;
    .local v14, "activity":Landroid/app/Activity;
    :goto_6
    :try_start_9
    invoke-direct {v2}, Lexplorer/SamsungHealthManager;->getRequested()Ljava/util/Map;

    move-result-object v12

    .local v12, "$this$filterKeys\\7":Ljava/util/Map;
    const/4 v15, 0x0

    .line 142
    .local v15, "$i$f$filterKeys\\7\\94":I
    new-instance v20, Ljava/util/LinkedHashMap;

    invoke-direct/range {v20 .. v20}, Ljava/util/LinkedHashMap;-><init>()V

    move-object/from16 p0, v20

    .line 143
    .local p0, "result\\7":Ljava/util/LinkedHashMap;
    invoke-interface {v12}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v20

    invoke-interface/range {v20 .. v20}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v20

    .end local v12    # "$this$filterKeys\\7":Ljava/util/Map;
    :goto_7
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    .line 144
    .local v12, "entry\\7":Ljava/util/Map$Entry;
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v21

    check-cast v21, Ljava/lang/String;

    move-object/from16 p1, v21

    .local p1, "it\\8":Ljava/lang/String;
    const/16 v21, 0x0

    .line 94
    .local v21, "$i$a$-filterKeys-SamsungHealthManager$connect$targets$1\\8\\144\\0":I
    move/from16 p2, v0

    move-object/from16 v0, p1

    move-object/from16 p1, v1

    .end local v1    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .local v0, "it\\8":Ljava/lang/String;
    .local p1, "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .local p2, "calendarOnly":Z
    invoke-interface {v5, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v22, v0

    const/16 v24, 0x0

    .end local v0    # "it\\8":Ljava/lang/String;
    .local v22, "it\\8":Ljava/lang/String;
    invoke-static/range {v24 .. v24}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 144
    .end local v21    # "$i$a$-filterKeys-SamsungHealthManager$connect$targets$1\\8\\144\\0":I
    .end local v22    # "it\\8":Ljava/lang/String;
    if-eqz v0, :cond_c

    .line 145
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v12}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1
    :try_end_9
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9 .. :try_end_9} :catch_1
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_b

    move-object/from16 p3, v2

    move-object/from16 v2, p0

    .end local p0    # "result\\7":Ljava/util/LinkedHashMap;
    .local v2, "result\\7":Ljava/util/LinkedHashMap;
    .local p3, "this":Lexplorer/SamsungHealthManager;
    :try_start_a
    invoke-virtual {v2, v0, v1}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v1, p1

    move/from16 v0, p2

    move-object/from16 p0, v2

    move-object/from16 v2, p3

    goto :goto_7

    .line 144
    .end local p3    # "this":Lexplorer/SamsungHealthManager;
    .local v2, "this":Lexplorer/SamsungHealthManager;
    .restart local p0    # "result\\7":Ljava/util/LinkedHashMap;
    :cond_c
    move-object/from16 p3, v2

    move-object/from16 v2, p0

    .end local p0    # "result\\7":Ljava/util/LinkedHashMap;
    .local v2, "result\\7":Ljava/util/LinkedHashMap;
    .restart local p3    # "this":Lexplorer/SamsungHealthManager;
    move-object/from16 v1, p1

    move/from16 v0, p2

    move-object/from16 v2, p3

    goto :goto_7

    .line 148
    .end local v12    # "entry\\7":Ljava/util/Map$Entry;
    .end local p1    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .end local p2    # "calendarOnly":Z
    .end local p3    # "this":Lexplorer/SamsungHealthManager;
    .local v0, "calendarOnly":Z
    .restart local v1    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .local v2, "this":Lexplorer/SamsungHealthManager;
    .restart local p0    # "result\\7":Ljava/util/LinkedHashMap;
    :cond_d
    move/from16 p2, v0

    move-object/from16 p1, v1

    move-object/from16 p3, v2

    move-object/from16 v2, p0

    .end local v0    # "calendarOnly":Z
    .end local v1    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .end local p0    # "result\\7":Ljava/util/LinkedHashMap;
    .local v2, "result\\7":Ljava/util/LinkedHashMap;
    .restart local p1    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .restart local p2    # "calendarOnly":Z
    .restart local p3    # "this":Lexplorer/SamsungHealthManager;
    move-object v0, v2

    check-cast v0, Ljava/util/Map;

    .line 94
    .end local v2    # "result\\7":Ljava/util/LinkedHashMap;
    .end local v15    # "$i$f$filterKeys\\7\\94":I
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v0
    :try_end_a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_a .. :try_end_a} :catch_1
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_a

    move-object/from16 v2, p3

    move-object v1, v5

    move-object v12, v14

    move-object v5, v0

    move-object v0, v3

    move-object v14, v6

    move-object/from16 v6, p1

    move/from16 v3, p2

    .line 90
    .end local v5    # "checks":Ljava/util/Map;
    .end local p1    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .end local p2    # "calendarOnly":Z
    .end local p3    # "this":Lexplorer/SamsungHealthManager;
    .local v0, "warning":Ljava/lang/String;
    .local v1, "checks":Ljava/util/Map;
    .local v2, "this":Lexplorer/SamsungHealthManager;
    .local v3, "calendarOnly":Z
    .local v6, "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .local v12, "activity":Landroid/app/Activity;
    .local v14, "sdk":Ljava/lang/String;
    :goto_8
    nop

    .line 96
    .local v5, "targets":Ljava/util/Set;
    :try_start_b
    invoke-interface {v5}, Ljava/util/Set;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_f

    .line 97
    .end local v0    # "warning":Ljava/lang/String;
    .end local v5    # "targets":Ljava/util/Set;
    .end local v13    # "category":Ljava/lang/String;
    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x0

    goto :goto_9

    :cond_e
    const-string v0, "Use Individual permissions to request one category."
    :try_end_b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b .. :try_end_b} :catch_9
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_8

    :goto_9
    move-object v15, v0

    move v0, v3

    move-object v3, v4

    move-object v4, v2

    move-object v2, v1

    .restart local v0    # "warning":Ljava/lang/String;
    goto/16 :goto_c

    .line 99
    .restart local v5    # "targets":Ljava/util/Set;
    .restart local v13    # "category":Ljava/lang/String;
    :cond_f
    nop

    .line 100
    :try_start_c
    iput-object v12, v7, Lexplorer/SamsungHealthManager$connect$1;->L$0:Ljava/lang/Object;

    iput-object v13, v7, Lexplorer/SamsungHealthManager$connect$1;->L$1:Ljava/lang/Object;

    iput-object v14, v7, Lexplorer/SamsungHealthManager$connect$1;->L$2:Ljava/lang/Object;

    iput-object v11, v7, Lexplorer/SamsungHealthManager$connect$1;->L$3:Ljava/lang/Object;

    iput-object v6, v7, Lexplorer/SamsungHealthManager$connect$1;->L$4:Ljava/lang/Object;

    iput-object v1, v7, Lexplorer/SamsungHealthManager$connect$1;->L$5:Ljava/lang/Object;

    iput-object v4, v7, Lexplorer/SamsungHealthManager$connect$1;->L$6:Ljava/lang/Object;

    iput-boolean v3, v7, Lexplorer/SamsungHealthManager$connect$1;->Z$0:Z

    const/4 v15, 0x2

    iput v15, v7, Lexplorer/SamsungHealthManager$connect$1;->label:I

    invoke-interface {v6, v5, v12, v7}, Lcom/samsung/android/sdk/health/data/HealthDataStore;->requestPermissions(Ljava/util/Set;Landroid/app/Activity;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v15
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_7
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_c .. :try_end_c} :catch_9

    .end local v5    # "targets":Ljava/util/Set;
    if-ne v15, v9, :cond_10

    .line 52
    .end local v2    # "this":Lexplorer/SamsungHealthManager;
    return-object v9

    .line 100
    .restart local v2    # "this":Lexplorer/SamsungHealthManager;
    :cond_10
    move-object v5, v13

    move-object v13, v11

    move-object v11, v5

    move-object v5, v14

    move-object v14, v12

    move-object v12, v5

    move-object v5, v1

    .end local v1    # "checks":Ljava/util/Map;
    .local v5, "checks":Ljava/util/Map;
    .local v11, "category":Ljava/lang/String;
    .local v12, "sdk":Ljava/lang/String;
    .local v13, "version":Ljava/lang/String;
    .local v14, "activity":Landroid/app/Activity;
    :goto_a
    nop

    .end local v11    # "category":Ljava/lang/String;
    move-object v11, v14

    move-object v14, v12

    move-object v12, v11

    move-object v15, v0

    move v0, v3

    move-object v3, v4

    move-object v11, v13

    move-object v4, v2

    move-object v2, v5

    goto/16 :goto_c

    .line 101
    .end local v0    # "warning":Ljava/lang/String;
    .end local v5    # "checks":Ljava/util/Map;
    .restart local v1    # "checks":Ljava/util/Map;
    .local v11, "version":Ljava/lang/String;
    .local v12, "activity":Landroid/app/Activity;
    .local v13, "category":Ljava/lang/String;
    .local v14, "sdk":Ljava/lang/String;
    :catch_7
    move-exception v0

    move-object v5, v1

    .line 102
    .end local v1    # "checks":Ljava/util/Map;
    .local v0, "e":Ljava/lang/Exception;
    .restart local v5    # "checks":Ljava/util/Map;
    :goto_b
    :try_start_d
    instance-of v1, v0, Lcom/samsung/android/sdk/health/data/error/ResolvablePlatformException;

    if-nez v1, :cond_12

    .line 103
    if-nez v13, :cond_11

    .end local v13    # "category":Ljava/lang/String;
    const-string v13, "remaining reads"

    :cond_11
    invoke-static {v0}, Lexplorer/SamsungHealthManagerKt;->failure(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v1

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p0, v0

    .end local v0    # "e":Ljava/lang/Exception;
    .local p0, "e":Ljava/lang/Exception;
    const-string v0, "Request "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    move-object v15, v0

    move v0, v3

    move-object v3, v4

    move-object v4, v2

    move-object v2, v5

    .end local p0    # "e":Ljava/lang/Exception;
    .local v0, "warning":Ljava/lang/String;
    goto :goto_c

    .line 102
    .local v0, "e":Ljava/lang/Exception;
    .restart local v13    # "category":Ljava/lang/String;
    :cond_12
    move-object/from16 p0, v0

    .end local v0    # "e":Ljava/lang/Exception;
    .end local v2    # "this":Lexplorer/SamsungHealthManager;
    .end local v7    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v8    # "$result":Ljava/lang/Object;
    .end local v11    # "version":Ljava/lang/String;
    .end local v12    # "activity":Landroid/app/Activity;
    .end local v14    # "sdk":Ljava/lang/String;
    .end local p4    # "$completion":Lkotlin/coroutines/Continuation;
    .restart local p0    # "e":Ljava/lang/Exception;
    throw p0
    :try_end_d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_d .. :try_end_d} :catch_9
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_8

    .line 121
    .end local v3    # "calendarOnly":Z
    .end local v4    # "errors":Ljava/util/Map;
    .end local v5    # "checks":Ljava/util/Map;
    .end local v6    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .end local v13    # "category":Ljava/lang/String;
    .end local p0    # "e":Ljava/lang/Exception;
    .restart local v2    # "this":Lexplorer/SamsungHealthManager;
    .restart local v7    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v8    # "$result":Ljava/lang/Object;
    .restart local v11    # "version":Ljava/lang/String;
    .restart local v12    # "activity":Landroid/app/Activity;
    .restart local v14    # "sdk":Ljava/lang/String;
    .restart local p4    # "$completion":Lkotlin/coroutines/Continuation;
    :catch_8
    move-exception v0

    move-object v9, v12

    move-object v12, v11

    move-object v11, v14

    goto/16 :goto_14

    .line 119
    .end local v2    # "this":Lexplorer/SamsungHealthManager;
    .end local v11    # "version":Ljava/lang/String;
    .end local v12    # "activity":Landroid/app/Activity;
    :catch_9
    move-exception v0

    move-object v15, v14

    goto/16 :goto_16

    .line 121
    .local v6, "sdk":Ljava/lang/String;
    .restart local v11    # "version":Ljava/lang/String;
    .local v14, "activity":Landroid/app/Activity;
    .restart local p3    # "this":Lexplorer/SamsungHealthManager;
    :catch_a
    move-exception v0

    move-object/from16 v2, p3

    move-object v12, v11

    move-object v9, v14

    move-object v11, v6

    goto/16 :goto_14

    .end local p3    # "this":Lexplorer/SamsungHealthManager;
    .restart local v2    # "this":Lexplorer/SamsungHealthManager;
    :catch_b
    move-exception v0

    move-object/from16 p3, v2

    move-object v12, v11

    move-object v9, v14

    move-object v11, v6

    .end local v2    # "this":Lexplorer/SamsungHealthManager;
    .restart local p3    # "this":Lexplorer/SamsungHealthManager;
    goto/16 :goto_14

    .line 89
    .end local p3    # "this":Lexplorer/SamsungHealthManager;
    .local v0, "calendarOnly":Z
    .local v2, "checks":Ljava/util/Map;
    .local v3, "errors":Ljava/util/Map;
    .local v4, "this":Lexplorer/SamsungHealthManager;
    .local v6, "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .local v11, "activity":Landroid/app/Activity;
    .local v12, "version":Ljava/lang/String;
    .restart local v13    # "category":Ljava/lang/String;
    .local v14, "sdk":Ljava/lang/String;
    .local v15, "warning":Ljava/lang/String;
    :cond_13
    move-object/from16 v32, v12

    move-object v12, v11

    move-object/from16 v11, v32

    .line 107
    .end local v13    # "category":Ljava/lang/String;
    .local v11, "version":Ljava/lang/String;
    .local v12, "activity":Landroid/app/Activity;
    :goto_c
    if-eqz v0, :cond_14

    const/4 v5, 0x1

    goto :goto_d

    .end local v0    # "calendarOnly":Z
    :cond_14
    const/4 v5, 0x0

    :goto_d
    :try_start_e
    iput-object v12, v7, Lexplorer/SamsungHealthManager$connect$1;->L$0:Ljava/lang/Object;

    iput-object v14, v7, Lexplorer/SamsungHealthManager$connect$1;->L$1:Ljava/lang/Object;

    iput-object v11, v7, Lexplorer/SamsungHealthManager$connect$1;->L$2:Ljava/lang/Object;

    iput-object v2, v7, Lexplorer/SamsungHealthManager$connect$1;->L$3:Ljava/lang/Object;

    iput-object v3, v7, Lexplorer/SamsungHealthManager$connect$1;->L$4:Ljava/lang/Object;

    iput-object v15, v7, Lexplorer/SamsungHealthManager$connect$1;->L$5:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-object v1, v7, Lexplorer/SamsungHealthManager$connect$1;->L$6:Ljava/lang/Object;

    const/4 v13, 0x3

    iput v13, v7, Lexplorer/SamsungHealthManager$connect$1;->label:I

    invoke-static/range {v2 .. v7}, Lexplorer/SamsungHealthManager;->connect$inspect(Ljava/util/Map;Ljava/util/Map;Lexplorer/SamsungHealthManager;ZLcom/samsung/android/sdk/health/data/HealthDataStore;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_e .. :try_end_e} :catch_9
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_e

    .end local v6    # "health":Lcom/samsung/android/sdk/health/data/HealthDataStore;
    if-ne v0, v9, :cond_15

    .line 52
    .end local v4    # "this":Lexplorer/SamsungHealthManager;
    return-object v9

    .line 107
    .restart local v4    # "this":Lexplorer/SamsungHealthManager;
    :cond_15
    move-object/from16 v29, v2

    move-object v2, v4

    move-object/from16 v28, v11

    move-object v9, v12

    move-object/from16 v27, v14

    move-object v0, v15

    move-object/from16 v30, v3

    .line 108
    .end local v3    # "errors":Ljava/util/Map;
    .end local v4    # "this":Lexplorer/SamsungHealthManager;
    .end local v11    # "version":Ljava/lang/String;
    .end local v12    # "activity":Landroid/app/Activity;
    .end local v14    # "sdk":Ljava/lang/String;
    .end local v15    # "warning":Ljava/lang/String;
    .local v0, "warning":Ljava/lang/String;
    .local v2, "this":Lexplorer/SamsungHealthManager;
    .restart local v9    # "activity":Landroid/app/Activity;
    .local v27, "sdk":Ljava/lang/String;
    .local v28, "version":Ljava/lang/String;
    .local v29, "checks":Ljava/util/Map;
    .local v30, "errors":Ljava/util/Map;
    :goto_e
    nop

    .line 109
    :try_start_f
    invoke-interface/range {v29 .. v29}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_16

    const-string v3, "Permission checks failed"

    move-object/from16 v26, v3

    goto :goto_10

    .line 110
    :cond_16
    invoke-interface/range {v30 .. v30}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_17

    const-string v3, "Partial permission checks"

    move-object/from16 v26, v3

    goto :goto_10

    .line 111
    :cond_17
    move-object/from16 v3, v29

    .local v3, "$this$none\\9":Ljava/util/Map;
    const/4 v4, 0x0

    .line 149
    .local v4, "$i$f$none\\9\\111":I
    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_18

    const/4 v3, 0x1

    goto :goto_f

    .line 150
    :cond_18
    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    .end local v3    # "$this$none\\9":Ljava/util/Map;
    :cond_19
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .local v3, "element\\9":Ljava/util/Map$Entry;
    move-object v6, v3

    .local v6, "it\\10":Ljava/util/Map$Entry;
    const/4 v11, 0x0

    .line 111
    .local v11, "$i$a$-none-SamsungHealthManager$connect$status$1\\10\\150\\0":I
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    .line 150
    .end local v6    # "it\\10":Ljava/util/Map$Entry;
    .end local v11    # "$i$a$-none-SamsungHealthManager$connect$status$1\\10\\150\\0":I
    if-eqz v12, :cond_19

    const/4 v3, 0x0

    goto :goto_f

    .line 151
    .end local v3    # "element\\9":Ljava/util/Map$Entry;
    :cond_1a
    const/4 v3, 0x1

    .line 111
    .end local v4    # "$i$f$none\\9\\111":I
    :goto_f
    if-eqz v3, :cond_1b

    const-string v3, "Awaiting consent"

    move-object/from16 v26, v3

    goto :goto_10

    .line 112
    :cond_1b
    const-string v3, "Connected"

    move-object/from16 v26, v3

    .line 108
    :goto_10
    nop

    .line 114
    .local v26, "status":Ljava/lang/String;
    invoke-interface/range {v30 .. v30}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    if-eqz v3, :cond_1c

    .local v3, "it\\11":Ljava/util/Map$Entry;
    const/4 v4, 0x0

    .line 115
    .local v4, "$i$a$-let-SamsungHealthManager$connect$summary$1\\11\\114\\0":I
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-interface/range {v30 .. v30}, Ljava/util/Map;->size()I

    move-result v11

    invoke-direct {v2}, Lexplorer/SamsungHealthManager;->getRequested()Ljava/util/Map;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Map;->size()I

    move-result v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Check "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " of "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " checks failed)"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 114
    .end local v3    # "it\\11":Ljava/util/Map$Entry;
    .end local v4    # "$i$a$-let-SamsungHealthManager$connect$summary$1\\11\\114\\0":I
    goto :goto_11

    :cond_1c
    move-object v5, v1

    .line 117
    .local v5, "summary":Ljava/lang/String;
    :goto_11
    nop

    .line 118
    .end local v26    # "status":Ljava/lang/String;
    .end local v29    # "checks":Ljava/util/Map;
    .end local v30    # "errors":Ljava/util/Map;
    const/4 v15, 0x2

    new-array v3, v15, [Ljava/lang/String;

    const/16 v24, 0x0

    aput-object v0, v3, v24

    const/16 v19, 0x1

    aput-object v5, v3, v19

    .end local v0    # "warning":Ljava/lang/String;
    .end local v5    # "summary":Ljava/lang/String;
    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOfNotNull([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/lang/Iterable;

    const-string v0, "\n"

    move-object v11, v0

    check-cast v11, Ljava/lang/CharSequence;

    const/16 v17, 0x3e

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v18}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-nez v3, :cond_1d

    move/from16 v14, v19

    goto :goto_12

    :cond_1d
    move/from16 v14, v24

    :goto_12
    if-eqz v14, :cond_1e

    .line 152
    const/4 v0, 0x0

    .line 118
    .local v0, "$i$a$-ifEmpty-SamsungHealthManager$connect$2\\12\\118\\0":I
    move-object v13, v1

    .end local v0    # "$i$a$-ifEmpty-SamsungHealthManager$connect$2\\12\\118\\0":I
    goto :goto_13

    :cond_1e
    move-object v13, v0

    :goto_13
    move-object/from16 v31, v13

    check-cast v31, Ljava/lang/String;

    .line 117
    new-instance v25, Lexplorer/Connection;

    .restart local v26    # "status":Ljava/lang/String;
    .restart local v29    # "checks":Ljava/util/Map;
    .restart local v30    # "errors":Ljava/util/Map;
    invoke-direct/range {v25 .. v31}, Lexplorer/Connection;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)V
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_f .. :try_end_f} :catch_d
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_c

    .end local v26    # "status":Ljava/lang/String;
    .end local v29    # "checks":Ljava/util/Map;
    .end local v30    # "errors":Ljava/util/Map;
    return-object v25

    .line 121
    :catch_c
    move-exception v0

    move-object/from16 v11, v27

    move-object/from16 v12, v28

    goto :goto_14

    .line 119
    .end local v2    # "this":Lexplorer/SamsungHealthManager;
    .end local v9    # "activity":Landroid/app/Activity;
    .end local v28    # "version":Ljava/lang/String;
    :catch_d
    move-exception v0

    move-object/from16 v15, v27

    goto/16 :goto_16

    .line 121
    .end local v27    # "sdk":Ljava/lang/String;
    .local v4, "this":Lexplorer/SamsungHealthManager;
    .local v11, "version":Ljava/lang/String;
    .restart local v12    # "activity":Landroid/app/Activity;
    .restart local v14    # "sdk":Ljava/lang/String;
    :catch_e
    move-exception v0

    move-object v2, v4

    move-object v9, v12

    move-object v12, v11

    move-object v11, v14

    goto :goto_14

    .local v11, "activity":Landroid/app/Activity;
    .local v12, "version":Ljava/lang/String;
    :catch_f
    move-exception v0

    move-object v2, v4

    move-object v9, v11

    move-object v11, v14

    goto :goto_14

    .end local v12    # "version":Ljava/lang/String;
    .end local v14    # "sdk":Ljava/lang/String;
    .local v22, "sdk":Ljava/lang/String;
    .restart local v23    # "version":Ljava/lang/String;
    :catch_10
    move-exception v0

    move-object/from16 v14, v22

    move-object/from16 v12, v23

    move-object v2, v4

    move-object v9, v11

    move-object v11, v14

    .end local v22    # "sdk":Ljava/lang/String;
    .end local v23    # "version":Ljava/lang/String;
    .restart local v12    # "version":Ljava/lang/String;
    .restart local v14    # "sdk":Ljava/lang/String;
    goto :goto_14

    .end local v12    # "version":Ljava/lang/String;
    .end local v14    # "sdk":Ljava/lang/String;
    .local v5, "version":Ljava/lang/String;
    .restart local v22    # "sdk":Ljava/lang/String;
    :catch_11
    move-exception v0

    move-object/from16 v14, v22

    move-object v2, v4

    move-object v12, v5

    move-object v9, v11

    move-object v11, v14

    .end local v4    # "this":Lexplorer/SamsungHealthManager;
    .end local v5    # "version":Ljava/lang/String;
    .end local v22    # "sdk":Ljava/lang/String;
    .restart local v2    # "this":Lexplorer/SamsungHealthManager;
    .restart local v9    # "activity":Landroid/app/Activity;
    .local v11, "sdk":Ljava/lang/String;
    .restart local v12    # "version":Ljava/lang/String;
    :goto_14
    move-object v1, v0

    .line 122
    .local v1, "e":Ljava/lang/Exception;
    if-eqz v9, :cond_1f

    instance-of v0, v1, Lcom/samsung/android/sdk/health/data/error/ResolvablePlatformException;

    if-eqz v0, :cond_1f

    move-object v0, v1

    check-cast v0, Lcom/samsung/android/sdk/health/data/error/ResolvablePlatformException;

    invoke-virtual {v0}, Lcom/samsung/android/sdk/health/data/error/ResolvablePlatformException;->getHasResolution()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 123
    nop

    .end local v2    # "this":Lexplorer/SamsungHealthManager;
    :try_start_10
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 152
    const/4 v0, 0x0

    .line 123
    .local v0, "$i$a$-runCatching-SamsungHealthManager$connect$3\\13\\123\\0":I
    move-object v2, v1

    check-cast v2, Lcom/samsung/android/sdk/health/data/error/ResolvablePlatformException;

    invoke-virtual {v2, v9}, Lcom/samsung/android/sdk/health/data/error/ResolvablePlatformException;->resolve(Landroid/app/Activity;)V

    .end local v0    # "$i$a$-runCatching-SamsungHealthManager$connect$3\\13\\123\\0":I
    .end local v9    # "activity":Landroid/app/Activity;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    goto :goto_15

    :catchall_0
    move-exception v0

    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 124
    :cond_1f
    :goto_15
    new-instance v9, Lexplorer/Connection;

    invoke-static {v1}, Lexplorer/SamsungHealthManagerKt;->failure(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x18

    const/16 v17, 0x0

    const-string v10, "Initialization failed"

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v9 .. v17}, Lexplorer/Connection;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v9

    .line 119
    .end local v1    # "e":Ljava/lang/Exception;
    .end local v11    # "sdk":Ljava/lang/String;
    .end local v12    # "version":Ljava/lang/String;
    .restart local v22    # "sdk":Ljava/lang/String;
    :catch_12
    move-exception v0

    move-object/from16 v14, v22

    move-object v15, v14

    .line 120
    .end local v22    # "sdk":Ljava/lang/String;
    .local v15, "sdk":Ljava/lang/String;
    :goto_16
    new-instance v13, Lexplorer/Connection;

    const/16 v20, 0x1c

    const/16 v21, 0x0

    const-string v14, "Not installed"

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const-string v19, "Install Samsung Health"

    invoke-direct/range {v13 .. v21}, Lexplorer/Connection;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v13

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final getStore()Lcom/samsung/android/sdk/health/data/HealthDataStore;
    .locals 1

    .line 30
    iget-object v0, p0, Lexplorer/SamsungHealthManager;->store$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/samsung/android/sdk/health/data/HealthDataStore;

    return-object v0
.end method
