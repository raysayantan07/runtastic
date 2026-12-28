.class final Lexplorer/YearKt$ProgramEditor$5$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->ProgramEditor(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
    c = "explorer.YearKt$ProgramEditor$5$1"
    f = "Year.kt"
    i = {}
    l = {
        0xad7
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $adjusting$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $breaks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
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

.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $day$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $draft$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $errorText$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $monday:Ljava/time/LocalDate;

.field final synthetic $old:Lexplorer/Program;

.field final synthetic $reviewing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $week$delegate:Landroidx/compose/runtime/MutableIntState;

.field label:I


# direct methods
.method constructor <init>(Lexplorer/Program;Ljava/util/List;Landroid/content/Context;Ljava/time/LocalDate;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Program;",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Landroid/content/Context;",
            "Ljava/time/LocalDate;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$ProgramEditor$5$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$old:Lexplorer/Program;

    iput-object p2, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$breaks:Ljava/util/List;

    iput-object p3, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$ctx:Landroid/content/Context;

    iput-object p4, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$monday:Ljava/time/LocalDate;

    iput-object p5, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$adjusting$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$reviewing$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$week$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p9, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$day$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p10, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p11, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p12}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 15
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

    move-object v0, p0

    new-instance v14, Lexplorer/YearKt$ProgramEditor$5$1;

    iget-object v2, v0, Lexplorer/YearKt$ProgramEditor$5$1;->$old:Lexplorer/Program;

    iget-object v3, v0, Lexplorer/YearKt$ProgramEditor$5$1;->$breaks:Ljava/util/List;

    iget-object v4, v0, Lexplorer/YearKt$ProgramEditor$5$1;->$ctx:Landroid/content/Context;

    iget-object v5, v0, Lexplorer/YearKt$ProgramEditor$5$1;->$monday:Ljava/time/LocalDate;

    iget-object v6, v0, Lexplorer/YearKt$ProgramEditor$5$1;->$adjusting$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v0, Lexplorer/YearKt$ProgramEditor$5$1;->$reviewing$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, v0, Lexplorer/YearKt$ProgramEditor$5$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, v0, Lexplorer/YearKt$ProgramEditor$5$1;->$week$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v10, v0, Lexplorer/YearKt$ProgramEditor$5$1;->$day$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v11, v0, Lexplorer/YearKt$ProgramEditor$5$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v12, v0, Lexplorer/YearKt$ProgramEditor$5$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    move-object v1, v14

    move-object/from16 v13, p2

    invoke-direct/range {v1 .. v13}, Lexplorer/YearKt$ProgramEditor$5$1;-><init>(Lexplorer/Program;Ljava/util/List;Landroid/content/Context;Ljava/time/LocalDate;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v14, Lkotlin/coroutines/Continuation;

    return-object v14
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$ProgramEditor$5$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$ProgramEditor$5$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$ProgramEditor$5$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$ProgramEditor$5$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 2771
    iget v1, p0, Lexplorer/YearKt$ProgramEditor$5$1;->label:I

    const/4 v2, 0x1

    const/4 v3, 0x0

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
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p1

    goto :goto_0

    .line 2793
    :catchall_0
    move-exception v0

    goto/16 :goto_4

    .line 2792
    :catch_0
    move-exception v0

    goto/16 :goto_3

    .line 2771
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2772
    .restart local p1    # "$result":Ljava/lang/Object;
    invoke-static {}, Lexplorer/YearKt;->access$getPickedFile()Landroid/net/Uri;

    move-result-object v1

    .line 2773
    .local v1, "uri":Landroid/net/Uri;
    if-eqz v1, :cond_5

    .line 2774
    nop

    .line 2775
    :try_start_1
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;

    iget-object v6, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$ctx:Landroid/content/Context;

    iget-object v7, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$monday:Ljava/time/LocalDate;

    invoke-direct {v5, v6, v1, v7, v3}, Lexplorer/YearKt$ProgramEditor$5$1$imported$1;-><init>(Landroid/content/Context;Landroid/net/Uri;Ljava/time/LocalDate;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lexplorer/YearKt$ProgramEditor$5$1;->label:I

    invoke-static {v4, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v1    # "uri":Landroid/net/Uri;
    if-ne v4, v0, :cond_0

    .line 2771
    return-object v0

    .line 2775
    :cond_0
    move-object v0, p1

    move-object p1, v4

    .line 2771
    .end local p1    # "$result":Ljava/lang/Object;
    .local v0, "$result":Ljava/lang/Object;
    :goto_0
    :try_start_2
    check-cast p1, Lexplorer/Program;

    .line 2788
    .local p1, "imported":Lexplorer/Program;
    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$reviewing$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$adjusting$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4}, Lexplorer/YearKt;->access$ProgramEditor$lambda$357(Landroidx/compose/runtime/MutableState;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    iget-object v4, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$old:Lexplorer/Program;

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v5

    :goto_1
    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$361(Landroidx/compose/runtime/MutableState;Z)V

    .line 2789
    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$reviewing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$360(Landroidx/compose/runtime/MutableState;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$old:Lexplorer/Program;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$old:Lexplorer/Program;

    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;

    move-result-object v4

    .end local p1    # "imported":Lexplorer/Program;
    const-string v6, "now(...)"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$breaks:Ljava/util/List;

    invoke-static {v2, p1, v4, v6}, Lexplorer/YearKt;->access$revise(Lexplorer/Program;Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/List;)Lexplorer/Program;

    move-result-object p1

    :cond_2
    invoke-static {v1, p1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$364(Landroidx/compose/runtime/MutableState;Lexplorer/Program;)V

    .line 2790
    iget-object p1, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$week$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {p1, v5}, Lexplorer/YearKt;->access$ProgramEditor$lambda$367(Landroidx/compose/runtime/MutableIntState;I)V

    iget-object p1, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$day$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v1, -0x1

    invoke-static {p1, v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$370(Landroidx/compose/runtime/MutableIntState;I)V

    iget-object p1, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p1, v5}, Lexplorer/YearKt;->access$ProgramEditor$lambda$376(Landroidx/compose/runtime/MutableState;Z)V

    .line 2791
    iget-object p1, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$reviewing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$360(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$old:Lexplorer/Program;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$old:Lexplorer/Program;

    iget-object v2, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v2

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$comparison(Lexplorer/Program;Lexplorer/Program;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_3
    const-string v1, "Imported. Review the plan before saving."

    :goto_2
    invoke-static {p1, v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$373(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 2793
    invoke-static {v3}, Lexplorer/YearKt;->access$setPickedFile(Landroid/net/Uri;)V

    move-object p1, v0

    goto :goto_5

    :catchall_1
    move-exception p1

    move-object v8, v0

    move-object v0, p1

    move-object p1, v8

    goto :goto_4

    .line 2792
    :catch_1
    move-exception p1

    move-object v8, v0

    move-object v0, p1

    move-object p1, v8

    .local v0, "e":Ljava/lang/Exception;
    .local p1, "$result":Ljava/lang/Object;
    :goto_3
    :try_start_3
    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$5$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Import failed. "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    .end local v0    # "e":Ljava/lang/Exception;
    if-nez v4, :cond_4

    const-string v4, "Check your JSON."

    :cond_4
    const/16 v0, 0x78

    invoke-static {v4, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lexplorer/YearKt;->access$ProgramEditor$lambda$373(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 2793
    invoke-static {v3}, Lexplorer/YearKt;->access$setPickedFile(Landroid/net/Uri;)V

    goto :goto_5

    :goto_4
    invoke-static {v3}, Lexplorer/YearKt;->access$setPickedFile(Landroid/net/Uri;)V

    throw v0

    .line 2795
    :cond_5
    :goto_5
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
