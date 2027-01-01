.class final Lexplorer/YearKt$ProgramEditor$5$1$imported$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$ProgramEditor$5$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
        "Lexplorer/Program;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$ProgramEditor$5$1$imported$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,5557:1\n1#2:5558\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lexplorer/Program;",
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
    c = "explorer.YearKt$ProgramEditor$5$1$imported$1"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $monday:Ljava/time/LocalDate;

.field final synthetic $uri:Landroid/net/Uri;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/net/Uri;Ljava/time/LocalDate;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Ljava/time/LocalDate;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$ProgramEditor$5$1$imported$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->$ctx:Landroid/content/Context;

    iput-object p2, p0, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->$uri:Landroid/net/Uri;

    iput-object p3, p0, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->$monday:Ljava/time/LocalDate;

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

    new-instance v0, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->$ctx:Landroid/content/Context;

    iget-object v2, p0, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->$uri:Landroid/net/Uri;

    iget-object v3, p0, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->$monday:Ljava/time/LocalDate;

    invoke-direct {v0, v1, v2, v3, p2}, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;-><init>(Landroid/content/Context;Landroid/net/Uri;Ljava/time/LocalDate;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lexplorer/Program;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 2775
    iget v0, p0, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2776
    .local p1, "$result":Ljava/lang/Object;
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 2777
    .local v0, "bytes":Ljava/io/ByteArrayOutputStream;
    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->$ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->$uri:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v1, Ljava/io/Closeable;

    :try_start_0
    move-object v2, v1

    check-cast v2, Ljava/io/InputStream;

    .local v2, "input":Ljava/io/InputStream;
    const/4 v3, 0x0

    .line 2778
    .local v3, "$i$a$-use-YearKt$ProgramEditor$5$1$imported$1$1":I
    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 2779
    .local v4, "buf":[B
    :goto_0
    nop

    .line 2780
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    .line 2781
    .local v5, "n":I
    if-ltz v5, :cond_2

    .line 2782
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v6

    add-int/2addr v6, v5

    const/high16 v7, 0x100000

    const/4 v8, 0x0

    if-gt v6, v7, :cond_0

    const/4 v6, 0x1

    goto :goto_1

    :cond_0
    move v6, v8

    :goto_1
    if-eqz v6, :cond_1

    .line 2783
    invoke-virtual {v0, v4, v8, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .end local v5    # "n":I
    goto :goto_0

    .line 5558
    .end local v0    # "bytes":Ljava/io/ByteArrayOutputStream;
    .restart local v5    # "n":I
    :cond_1
    const/4 v0, 0x0

    .line 2782
    .local v0, "$i$a$-require-YearKt$ProgramEditor$5$1$imported$1$1$1":I
    const-string v6, "File exceeds 1 MB."

    .end local v0    # "$i$a$-require-YearKt$ProgramEditor$5$1$imported$1$1$1":I
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lexplorer/YearKt$ProgramEditor$5$1$imported$1;
    .end local p1    # "$result":Ljava/lang/Object;
    throw v0

    .line 2785
    .end local v5    # "n":I
    .local v0, "bytes":Ljava/io/ByteArrayOutputStream;
    .restart local p0    # "this":Lexplorer/YearKt$ProgramEditor$5$1$imported$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    :cond_2
    nop

    .end local v2    # "input":Ljava/io/InputStream;
    .end local v3    # "$i$a$-use-YearKt$ProgramEditor$5$1$imported$1$1":I
    .end local v4    # "buf":[B
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2777
    const/4 v2, 0x0

    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 2786
    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "toString(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;->$monday:Ljava/time/LocalDate;

    invoke-static {v1}, Lexplorer/Identity;->strip(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static {v1, v2}, Lexplorer/YearKt;->access$parseProgram(Ljava/lang/String;Ljava/time/LocalDate;)Lexplorer/Program;

    move-result-object v1

    return-object v1

    .line 2777
    .end local v0    # "bytes":Ljava/io/ByteArrayOutputStream;
    :catchall_0
    move-exception v0

    .end local p0    # "this":Lexplorer/YearKt$ProgramEditor$5$1$imported$1;
    .end local p1    # "$result":Ljava/lang/Object;
    :try_start_1
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local p0    # "this":Lexplorer/YearKt$ProgramEditor$5$1$imported$1;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_1
    move-exception v2

    invoke-static {v1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
