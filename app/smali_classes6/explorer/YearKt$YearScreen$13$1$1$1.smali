.class final Lexplorer/YearKt$YearScreen$13$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$13$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
    c = "explorer.YearKt$YearScreen$13$1$1$1"
    f = "Year.kt"
    i = {
        0x0
    }
    l = {
        0x1b3
    }
    m = "invokeSuspend"
    n = {
        "entering"
    }
    s = {
        "I$0"
    }
.end annotation


# instance fields
.field final synthetic $editWeek$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $expanded$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $mirrorWeek$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $primary$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $tickets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $weekMounted$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field I$0:I

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Ljava/util/List;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$YearScreen$13$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$mirrorWeek$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$weekMounted$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$tickets:Ljava/util/List;

    iput-object p6, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$editWeek$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v8, Lexplorer/YearKt$YearScreen$13$1$1$1;

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$mirrorWeek$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$weekMounted$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$tickets:Ljava/util/List;

    iget-object v6, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$editWeek$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lexplorer/YearKt$YearScreen$13$1$1$1;-><init>(Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Ljava/util/List;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$13$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$13$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$YearScreen$13$1$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$YearScreen$13$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 429
    iget v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->label:I

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    iget v0, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->I$0:I

    .local v0, "entering":Z
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    .end local v0    # "entering":Z
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 430
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt;->access$YearScreen$lambda$87(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    const/4 v3, 0x1

    if-eq v1, v3, :cond_1

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$mirrorWeek$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v4}, Lexplorer/YearKt;->access$YearScreen$lambda$87(Landroidx/compose/runtime/MutableIntState;)I

    move-result v4

    if-nez v4, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v2

    :goto_0
    invoke-static {v1, v4}, Lexplorer/YearKt$YearScreen$13$1;->access$invoke$lambda$11(Landroidx/compose/runtime/MutableState;Z)V

    .line 431
    :cond_1
    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt;->access$YearScreen$lambda$87(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    if-ne v1, v3, :cond_2

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$YearScreen$lambda$99(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$weekMounted$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt$YearScreen$13$1;->access$invoke$lambda$5(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 432
    :cond_3
    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt;->access$YearScreen$lambda$87(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    if-ne v1, v3, :cond_4

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$YearScreen$lambda$99(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-nez v1, :cond_4

    move v1, v3

    goto :goto_1

    :cond_4
    move v1, v2

    .line 433
    .local v1, "entering":Z
    :goto_1
    iget-object v4, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$weekMounted$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4}, Lexplorer/YearKt$YearScreen$13$1;->access$invoke$lambda$5(Landroidx/compose/runtime/MutableState;)Z

    move-result v4

    xor-int/2addr v4, v3

    .line 434
    .local v4, "fresh":Z
    iget-object v5, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$weekMounted$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v5, v3}, Lexplorer/YearKt$YearScreen$13$1;->access$invoke$lambda$6(Landroidx/compose/runtime/MutableState;Z)V

    .line 435
    new-instance v5, Lexplorer/YearKt$YearScreen$13$1$1$1$1;

    iget-object v6, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$tickets:Ljava/util/List;

    if-eqz v1, :cond_5

    move v7, v3

    goto :goto_2

    :cond_5
    move v7, v2

    :goto_2
    if-eqz v4, :cond_6

    move v4, v3

    goto :goto_3

    :cond_6
    move v4, v2

    .end local v4    # "fresh":Z
    :goto_3
    const/4 v8, 0x0

    invoke-direct {v5, v6, v7, v4, v8}, Lexplorer/YearKt$YearScreen$13$1$1$1$1;-><init>(Ljava/util/List;ZZLkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->I$0:I

    iput v3, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->label:I

    invoke-static {v5, v4}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_7

    .line 429
    return-object v0

    .line 435
    :cond_7
    move v0, v1

    .line 450
    .end local v1    # "entering":Z
    .restart local v0    # "entering":Z
    :goto_4
    if-nez v0, :cond_8

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$weekMounted$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, v2}, Lexplorer/YearKt$YearScreen$13$1;->access$invoke$lambda$6(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1;->$editWeek$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$YearScreen$lambda$33(Landroidx/compose/runtime/MutableState;Z)V

    .line 452
    .end local v0    # "entering":Z
    :cond_8
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
