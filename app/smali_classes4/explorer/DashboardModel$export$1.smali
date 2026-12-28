.class final Lexplorer/DashboardModel$export$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "DashboardModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/DashboardModel;->export(Landroid/net/Uri;)V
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
    value = "SMAP\nDashboardModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DashboardModel.kt\nexplorer/DashboardModel$export$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,132:1\n1#2:133\n*E\n"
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
    c = "explorer.DashboardModel$export$1"
    f = "DashboardModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $full:Z

.field final synthetic $snapshot:Lexplorer/Snapshot;

.field final synthetic $uri:Landroid/net/Uri;

.field label:I

.field final synthetic this$0:Lexplorer/DashboardModel;


# direct methods
.method constructor <init>(Lexplorer/DashboardModel;Landroid/net/Uri;Lexplorer/Snapshot;ZLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/DashboardModel;",
            "Landroid/net/Uri;",
            "Lexplorer/Snapshot;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/DashboardModel$export$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/DashboardModel$export$1;->this$0:Lexplorer/DashboardModel;

    iput-object p2, p0, Lexplorer/DashboardModel$export$1;->$uri:Landroid/net/Uri;

    iput-object p3, p0, Lexplorer/DashboardModel$export$1;->$snapshot:Lexplorer/Snapshot;

    iput-boolean p4, p0, Lexplorer/DashboardModel$export$1;->$full:Z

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

    new-instance v0, Lexplorer/DashboardModel$export$1;

    iget-object v1, p0, Lexplorer/DashboardModel$export$1;->this$0:Lexplorer/DashboardModel;

    iget-object v2, p0, Lexplorer/DashboardModel$export$1;->$uri:Landroid/net/Uri;

    iget-object v3, p0, Lexplorer/DashboardModel$export$1;->$snapshot:Lexplorer/Snapshot;

    iget-boolean v4, p0, Lexplorer/DashboardModel$export$1;->$full:Z

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/DashboardModel$export$1;-><init>(Lexplorer/DashboardModel;Landroid/net/Uri;Lexplorer/Snapshot;ZLkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/DashboardModel$export$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/DashboardModel$export$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/DashboardModel$export$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/DashboardModel$export$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 111
    iget v0, p0, Lexplorer/DashboardModel$export$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 112
    .local p1, "$result":Ljava/lang/Object;
    iget-object v0, p0, Lexplorer/DashboardModel$export$1;->this$0:Lexplorer/DashboardModel;

    invoke-static {v0}, Lexplorer/DashboardModel;->access$getNotice$p(Lexplorer/DashboardModel;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    .line 113
    nop

    .line 114
    nop

    .line 115
    :try_start_0
    iget-object v1, p0, Lexplorer/DashboardModel$export$1;->this$0:Lexplorer/DashboardModel;

    invoke-virtual {v1}, Lexplorer/DashboardModel;->getApplication()Landroid/app/Application;

    move-result-object v1

    .line 116
    invoke-virtual {v1}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 117
    iget-object v2, p0, Lexplorer/DashboardModel$export$1;->$uri:Landroid/net/Uri;

    const-string v3, "wt"

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 119
    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/io/OutputStreamWriter;

    invoke-direct {v3, v1, v2}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    check-cast v3, Ljava/io/Writer;

    instance-of v1, v3, Ljava/io/BufferedWriter;

    if-eqz v1, :cond_0

    check-cast v3, Ljava/io/BufferedWriter;

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/BufferedWriter;

    const/16 v2, 0x2000

    invoke-direct {v1, v3, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V

    move-object v3, v1

    :goto_0
    check-cast v3, Ljava/io/Closeable;

    .line 120
    iget-object v1, p0, Lexplorer/DashboardModel$export$1;->$snapshot:Lexplorer/Snapshot;

    iget-boolean v2, p0, Lexplorer/DashboardModel$export$1;->$full:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v4, v3

    check-cast v4, Ljava/io/BufferedWriter;

    .line 133
    .local v4, "it\\2":Ljava/io/BufferedWriter;
    const/4 v5, 0x0

    .line 120
    .local v5, "$i$a$-use-DashboardModel$export$1$1\\2\\120\\0":I
    sget-object v6, Lexplorer/HealthDataExporter;->INSTANCE:Lexplorer/HealthDataExporter;

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    move-object v7, v4

    check-cast v7, Ljava/io/Writer;

    invoke-virtual {v6, v1, v2, v7}, Lexplorer/HealthDataExporter;->write(Lexplorer/Snapshot;ZLjava/io/Writer;)V

    .end local v4    # "it\\2":Ljava/io/BufferedWriter;
    .end local v5    # "$i$a$-use-DashboardModel$export$1$1\\2\\120\\0":I
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x0

    :try_start_2
    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 121
    const-string v1, "JSON saved"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 120
    :catchall_0
    move-exception v1

    .end local p0    # "this":Lexplorer/DashboardModel$export$1;
    .end local p1    # "$result":Ljava/lang/Object;
    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local p0    # "this":Lexplorer/DashboardModel$export$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_1
    move-exception v2

    :try_start_4
    invoke-static {v3, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lexplorer/DashboardModel$export$1;
    .end local p1    # "$result":Ljava/lang/Object;
    throw v2

    .line 117
    .restart local p0    # "this":Lexplorer/DashboardModel$export$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    :cond_2
    const-string v1, "Required value was null."

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lexplorer/DashboardModel$export$1;
    .end local p1    # "$result":Ljava/lang/Object;
    throw v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 122
    .restart local p0    # "this":Lexplorer/DashboardModel$export$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catch_0
    move-exception v1

    .line 123
    .local v1, "e":Ljava/lang/Exception;
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Export failed \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v1, v2

    .line 112
    .end local v1    # "e":Ljava/lang/Exception;
    :goto_2
    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 125
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
