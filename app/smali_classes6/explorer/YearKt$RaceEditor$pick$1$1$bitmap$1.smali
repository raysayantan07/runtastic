.class final Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RaceEditor$pick$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Landroid/graphics/Bitmap;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,5557:1\n1#2:5558\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Landroid/graphics/Bitmap;",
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
    c = "explorer.YearKt$RaceEditor$pick$1$1$bitmap$1"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $uri:Landroid/net/Uri;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;->$ctx:Landroid/content/Context;

    iput-object p2, p0, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;->$uri:Landroid/net/Uri;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3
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

    new-instance v0, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;->$ctx:Landroid/content/Context;

    iget-object v2, p0, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;->$uri:Landroid/net/Uri;

    invoke-direct {v0, v1, v2, p2}, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;-><init>(Landroid/content/Context;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Landroid/graphics/Bitmap;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 4441
    iget v0, p0, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4442
    .local p1, "$result":Ljava/lang/Object;
    iget-object v0, p0, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;->$ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "race"

    const-string v2, ".image"

    invoke-static {v1, v2, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 4443
    .local v0, "tmp":Ljava/io/File;
    nop

    .line 4444
    :try_start_0
    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;->$ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;->$uri:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    if-eqz v1, :cond_0

    check-cast v1, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    move-object v2, v1

    check-cast v2, Ljava/io/InputStream;

    .line 5558
    .local v2, "input":Ljava/io/InputStream;
    const/4 v3, 0x0

    .local v3, "$i$a$-use-YearKt$RaceEditor$pick$1$1$bitmap$1$1":I
    new-instance v4, Ljava/io/FileOutputStream;

    .line 4444
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v4, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v4, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    move-object v5, v4

    check-cast v5, Ljava/io/FileOutputStream;

    .line 5558
    .local v5, "it":Ljava/io/FileOutputStream;
    const/4 v6, 0x0

    .line 4444
    .local v6, "$i$a$-use-YearKt$RaceEditor$pick$1$1$bitmap$1$1$1":I
    move-object v7, v5

    check-cast v7, Ljava/io/OutputStream;

    const/4 v8, 0x0

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static {v2, v7, v8, v9, v10}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .end local v2    # "input":Ljava/io/InputStream;
    .end local v5    # "it":Ljava/io/FileOutputStream;
    .end local v6    # "$i$a$-use-YearKt$RaceEditor$pick$1$1$bitmap$1$1$1":I
    :try_start_3
    invoke-static {v4, v10}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .end local v3    # "$i$a$-use-YearKt$RaceEditor$pick$1$1$bitmap$1$1":I
    :try_start_4
    invoke-static {v1, v10}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 4445
    const/16 v1, 0x960

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$raceBitmap(Ljava/io/File;I)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 4446
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    return-object v1

    .line 4444
    .restart local v3    # "$i$a$-use-YearKt$RaceEditor$pick$1$1$bitmap$1$1":I
    :catchall_0
    move-exception v2

    .end local v0    # "tmp":Ljava/io/File;
    .end local v3    # "$i$a$-use-YearKt$RaceEditor$pick$1$1$bitmap$1$1":I
    .end local p0    # "this":Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;
    .end local p1    # "$result":Ljava/lang/Object;
    :try_start_5
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .restart local v0    # "tmp":Ljava/io/File;
    .restart local v3    # "$i$a$-use-YearKt$RaceEditor$pick$1$1$bitmap$1$1":I
    .restart local p0    # "this":Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_1
    move-exception v5

    :try_start_6
    invoke-static {v4, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "tmp":Ljava/io/File;
    .end local p0    # "this":Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;
    .end local p1    # "$result":Ljava/lang/Object;
    throw v5
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .end local v3    # "$i$a$-use-YearKt$RaceEditor$pick$1$1$bitmap$1$1":I
    .restart local v0    # "tmp":Ljava/io/File;
    .restart local p0    # "this":Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_2
    move-exception v2

    .end local v0    # "tmp":Ljava/io/File;
    .end local p0    # "this":Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;
    .end local p1    # "$result":Ljava/lang/Object;
    :try_start_7
    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .restart local v0    # "tmp":Ljava/io/File;
    .restart local p0    # "this":Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_3
    move-exception v3

    :try_start_8
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "tmp":Ljava/io/File;
    .end local p0    # "this":Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;
    .end local p1    # "$result":Ljava/lang/Object;
    throw v3

    .restart local v0    # "tmp":Ljava/io/File;
    .restart local p0    # "this":Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    :cond_0
    const-string v1, "Required value was null."

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "tmp":Ljava/io/File;
    .end local p0    # "this":Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;
    .end local p1    # "$result":Ljava/lang/Object;
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 4446
    .restart local v0    # "tmp":Ljava/io/File;
    .restart local p0    # "this":Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_4
    move-exception v1

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    throw v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
