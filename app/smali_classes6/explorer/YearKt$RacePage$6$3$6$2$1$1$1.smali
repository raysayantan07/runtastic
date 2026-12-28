.class final Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->invoke()V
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
    c = "explorer.YearKt$RacePage$6$3$6$2$1$1$1"
    f = "Year.kt"
    i = {}
    l = {
        0x10f5
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $closing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $confirm$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $entry:Lexplorer/Finish;

.field final synthetic $failed$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $removing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method constructor <init>(Lexplorer/RaceBook;Lexplorer/Finish;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/RaceBook;",
            "Lexplorer/Finish;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$book:Lexplorer/RaceBook;

    iput-object p2, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$entry:Lexplorer/Finish;

    iput-object p3, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$closing$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$failed$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$removing$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v8, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;

    iget-object v1, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$book:Lexplorer/RaceBook;

    iget-object v2, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$entry:Lexplorer/Finish;

    iget-object v3, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$closing$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$failed$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$removing$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;-><init>(Lexplorer/RaceBook;Lexplorer/Finish;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 4339
    iget v1, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object v0, p1

    goto :goto_0

    .line 4346
    :catch_0
    move-exception v0

    goto :goto_1

    .line 4339
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4340
    .restart local p1    # "$result":Ljava/lang/Object;
    nop

    .line 4341
    :try_start_1
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v4, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1$cleaned$1;

    iget-object v5, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$book:Lexplorer/RaceBook;

    iget-object v6, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$entry:Lexplorer/Finish;

    const/4 v7, 0x0

    invoke-direct {v4, v5, v6, v7}, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1$cleaned$1;-><init>(Lexplorer/RaceBook;Lexplorer/Finish;Lkotlin/coroutines/Continuation;)V

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->label:I

    invoke-static {v1, v4, v5}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    if-ne v1, v0, :cond_0

    .line 4339
    return-object v0

    .line 4341
    :cond_0
    move-object v0, p1

    move-object p1, v1

    .end local p1    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    :goto_0
    :try_start_2
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    .line 4342
    .local p1, "cleaned":Z
    iget-object v1, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v1}, Lexplorer/RaceBook;->getEntries()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v1

    iget-object v4, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$entry:Lexplorer/Finish;

    invoke-virtual {v1, v4}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->remove(Ljava/lang/Object;)Z

    .line 4343
    if-nez p1, :cond_1

    iget-object v1, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v1}, Lexplorer/RaceBook;->getApp()Landroid/content/Context;

    move-result-object v1

    const-string v4, "Race removed. Some local images could not be deleted."

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v1, v4, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 4344
    .end local p1    # "cleaned":Z
    :cond_1
    iget-object p1, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v2}, Lexplorer/YearKt;->access$RacePage$lambda$745$lambda$735$lambda$716(Landroidx/compose/runtime/MutableState;Z)V

    .line 4345
    iget-object p1, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$closing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v3}, Lexplorer/YearKt;->access$RacePage$lambda$693(Landroidx/compose/runtime/MutableState;Z)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_2

    .line 4346
    :catch_1
    move-exception p1

    move-object p1, v0

    .end local v0    # "$result":Ljava/lang/Object;
    .local p1, "$result":Ljava/lang/Object;
    :goto_1
    iget-object v0, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$failed$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v3}, Lexplorer/YearKt;->access$RacePage$lambda$745$lambda$735$lambda$722(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v0, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;->$removing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v2}, Lexplorer/YearKt;->access$RacePage$lambda$745$lambda$735$lambda$719(Landroidx/compose/runtime/MutableState;Z)V

    move-object v0, p1

    .line 4347
    .end local p1    # "$result":Ljava/lang/Object;
    .restart local v0    # "$result":Ljava/lang/Object;
    :goto_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
