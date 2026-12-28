.class final Lexplorer/YearKt$RaceEditor$pick$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RaceEditor$pick$1;->invoke(Landroid/net/Uri;)V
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
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"
    }
    d2 = {
        "<anonymous>",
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
    c = "explorer.YearKt$RaceEditor$pick$1$1"
    f = "Year.kt"
    i = {
        0x1
    }
    l = {
        0x1159,
        0x1161,
        0x1165
    }
    m = "invokeSuspend"
    n = {
        "bitmap"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $crop$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $files:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $isBib:Z

.field final synthetic $outline$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $uri:Landroid/net/Uri;

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(ZLexplorer/RaceBook;Ljava/util/List;Landroidx/compose/runtime/snapshots/SnapshotStateList;Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lexplorer/RaceBook;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            "Landroid/net/Uri;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$RaceEditor$pick$1$1;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$isBib:Z

    iput-object p2, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$book:Lexplorer/RaceBook;

    iput-object p3, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$files:Ljava/util/List;

    iput-object p4, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    iput-object p5, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$ctx:Landroid/content/Context;

    iput-object p6, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$uri:Landroid/net/Uri;

    iput-object p7, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$outline$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$crop$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v10, Lexplorer/YearKt$RaceEditor$pick$1$1;

    iget-boolean v1, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$isBib:Z

    iget-object v2, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$book:Lexplorer/RaceBook;

    iget-object v3, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$files:Ljava/util/List;

    iget-object v4, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    iget-object v5, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$ctx:Landroid/content/Context;

    iget-object v6, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$uri:Landroid/net/Uri;

    iget-object v7, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$outline$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$crop$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v10

    move-object v9, p1

    invoke-direct/range {v0 .. v9}, Lexplorer/YearKt$RaceEditor$pick$1$1;-><init>(ZLexplorer/RaceBook;Ljava/util/List;Landroidx/compose/runtime/snapshots/SnapshotStateList;Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v10, Lkotlin/coroutines/Continuation;

    return-object v10
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lexplorer/YearKt$RaceEditor$pick$1$1;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lexplorer/YearKt$RaceEditor$pick$1$1;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$RaceEditor$pick$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$RaceEditor$pick$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 4440
    iget v1, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->label:I

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    iget-object v0, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p1

    goto/16 :goto_2

    :pswitch_1
    iget-object v0, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->L$1:Ljava/lang/Object;

    check-cast v0, Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->L$0:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Bitmap;

    .local v1, "bitmap":Landroid/graphics/Bitmap;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, v1

    move-object v1, p1

    goto :goto_1

    .end local v1    # "bitmap":Landroid/graphics/Bitmap;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, p1

    goto :goto_0

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4441
    .restart local p1    # "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    new-instance v3, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;

    iget-object v4, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$ctx:Landroid/content/Context;

    iget-object v5, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$uri:Landroid/net/Uri;

    invoke-direct {v3, v4, v5, v2}, Lexplorer/YearKt$RaceEditor$pick$1$1$bitmap$1;-><init>(Landroid/content/Context;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    check-cast v3, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    const/4 v5, 0x1

    iput v5, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->label:I

    invoke-static {v1, v3, v4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 4440
    return-object v0

    .line 4441
    :cond_0
    move-object v8, v1

    move-object v1, p1

    move-object p1, v8

    .line 4440
    .end local p1    # "$result":Ljava/lang/Object;
    .local v1, "$result":Ljava/lang/Object;
    :goto_0
    check-cast p1, Landroid/graphics/Bitmap;

    .line 4448
    .local p1, "bitmap":Landroid/graphics/Bitmap;
    iget-boolean v3, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$isBib:Z

    if-eqz v3, :cond_2

    .line 4449
    iget-object v3, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$outline$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lexplorer/YearKt$RaceEditor$pick$1$1$1;

    invoke-direct {v5, p1, v2}, Lexplorer/YearKt$RaceEditor$pick$1$1$1;-><init>(Landroid/graphics/Bitmap;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    iput-object p1, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->L$0:Ljava/lang/Object;

    iput-object v3, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->L$1:Ljava/lang/Object;

    const/4 v6, 0x2

    iput v6, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->label:I

    invoke-static {v4, v5, v2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_1

    .line 4440
    return-object v0

    .line 4449
    :cond_1
    move-object v0, v3

    move-object v8, v2

    move-object v2, p1

    move-object p1, v8

    .end local p1    # "bitmap":Landroid/graphics/Bitmap;
    .local v2, "bitmap":Landroid/graphics/Bitmap;
    :goto_1
    check-cast p1, Ljava/util/List;

    invoke-static {v0, p1}, Lexplorer/YearKt;->access$RaceEditor$lambda$802(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    .line 4450
    iget-object p1, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$crop$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v2}, Lexplorer/YearKt;->access$RaceEditor$lambda$805(Landroidx/compose/runtime/MutableState;Landroid/graphics/Bitmap;)V

    goto :goto_3

    .line 4452
    .end local v2    # "bitmap":Landroid/graphics/Bitmap;
    .restart local p1    # "bitmap":Landroid/graphics/Bitmap;
    :cond_2
    iget-object v3, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v3}, Lexplorer/RaceBook;->file()Ljava/io/File;

    move-result-object v3

    .local v3, "file":Ljava/io/File;
    iget-object v4, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$files:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 4453
    iget-object v4, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->$photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v5

    check-cast v5, Lkotlin/coroutines/CoroutineContext;

    new-instance v6, Lexplorer/YearKt$RaceEditor$pick$1$1$2;

    invoke-direct {v6, v3, p1, v2}, Lexplorer/YearKt$RaceEditor$pick$1$1$2;-><init>(Ljava/io/File;Landroid/graphics/Bitmap;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/jvm/functions/Function2;

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    iput-object v4, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->L$0:Ljava/lang/Object;

    const/4 v7, 0x3

    iput v7, p0, Lexplorer/YearKt$RaceEditor$pick$1$1;->label:I

    invoke-static {v5, v6, v2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    .end local v3    # "file":Ljava/io/File;
    .end local p1    # "bitmap":Landroid/graphics/Bitmap;
    if-ne p1, v0, :cond_3

    .line 4440
    return-object v0

    .line 4453
    :cond_3
    move-object v0, v4

    :goto_2
    invoke-virtual {v0, p1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->add(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    .line 4455
    :goto_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
