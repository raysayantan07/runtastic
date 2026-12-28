.class final Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "explorer.YearKt$ClearPlanButton$2$3$1$1$1"
    f = "Year.kt"
    i = {
        0x0
    }
    l = {
        0xc34
    }
    m = "invokeSuspend"
    n = {
        "job"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $$this$detectTapGestures:Landroidx/compose/foundation/gestures/PressGestureScope;

.field final synthetic $fill$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $onClear$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $view:Landroid/view/View;

.field final synthetic $warning$delegate:Landroidx/compose/runtime/MutableIntState;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/foundation/gestures/PressGestureScope;Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/gestures/PressGestureScope;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroid/view/View;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$$this$detectTapGestures:Landroidx/compose/foundation/gestures/PressGestureScope;

    iput-object p2, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p3, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$view:Landroid/view/View;

    iput-object p4, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$onClear$delegate:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$warning$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8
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

    new-instance v7, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;

    iget-object v1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$$this$detectTapGestures:Landroidx/compose/foundation/gestures/PressGestureScope;

    iget-object v2, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v3, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$view:Landroid/view/View;

    iget-object v4, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$onClear$delegate:Landroidx/compose/runtime/State;

    iget-object v5, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$warning$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;-><init>(Landroidx/compose/foundation/gestures/PressGestureScope;Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlin/coroutines/Continuation;

    return-object v7
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 3113
    iget v1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->label:I

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    iget-object v0, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/Job;

    .local v0, "job":Lkotlinx/coroutines/Job;
    :try_start_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v6, v0

    move-object v0, p1

    goto :goto_0

    .line 3127
    :catchall_0
    move-exception v1

    goto/16 :goto_1

    .line 3113
    .end local v0    # "job":Lkotlinx/coroutines/Job;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    .line 3114
    .local v1, "$this$coroutineScope":Lkotlinx/coroutines/CoroutineScope;
    iget-object v6, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v6, v3}, Lexplorer/YearKt;->access$ClearPlanButton$lambda$468(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 3115
    new-instance v6, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;

    iget-object v7, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$view:Landroid/view/View;

    iget-object v8, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v9, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$onClear$delegate:Landroidx/compose/runtime/State;

    invoke-direct {v6, v7, v8, v9, v5}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;-><init>(Landroid/view/View;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    move-object v9, v6

    check-cast v9, Lkotlin/jvm/functions/Function2;

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, v1

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v6

    .line 3123
    .end local v1    # "$this$coroutineScope":Lkotlinx/coroutines/CoroutineScope;
    .local v6, "job":Lkotlinx/coroutines/Job;
    nop

    .line 3124
    :try_start_1
    iget-object v1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$$this$detectTapGestures:Landroidx/compose/foundation/gestures/PressGestureScope;

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v6, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->L$0:Ljava/lang/Object;

    iput v4, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->label:I

    invoke-interface {v1, v7}, Landroidx/compose/foundation/gestures/PressGestureScope;->tryAwaitRelease(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-ne v1, v0, :cond_0

    .line 3113
    return-object v0

    .line 3124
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

    .line 3125
    .local p1, "released":Z
    if-eqz p1, :cond_1

    iget-object v1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ClearPlanButton$lambda$467(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v1

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    iget-object v1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$warning$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ClearPlanButton$lambda$470(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    .end local p1    # "released":Z
    iget-object p1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$warning$delegate:Landroidx/compose/runtime/MutableIntState;

    add-int/2addr v1, v4

    invoke-static {p1, v1}, Lexplorer/YearKt;->access$ClearPlanButton$lambda$471(Landroidx/compose/runtime/MutableIntState;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 3127
    :cond_1
    invoke-static {v6, v5, v4, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 3128
    .end local v6    # "job":Lkotlinx/coroutines/Job;
    iget-object p1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {p1}, Lexplorer/YearKt;->access$ClearPlanButton$lambda$467(Landroidx/compose/runtime/MutableFloatState;)F

    move-result p1

    cmpg-float p1, p1, v2

    if-gez p1, :cond_2

    iget-object p1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {p1, v3}, Lexplorer/YearKt;->access$ClearPlanButton$lambda$468(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 3129
    :cond_2
    nop

    .line 3130
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 3127
    .restart local v6    # "job":Lkotlinx/coroutines/Job;
    :catchall_1
    move-exception v1

    move-object p1, v0

    move-object v0, v6

    goto :goto_1

    .end local v0    # "$result":Ljava/lang/Object;
    .local p1, "$result":Ljava/lang/Object;
    :catchall_2
    move-exception v1

    move-object v0, v6

    .end local v6    # "job":Lkotlinx/coroutines/Job;
    .local v0, "job":Lkotlinx/coroutines/Job;
    :goto_1
    invoke-static {v0, v5, v4, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 3128
    .end local v0    # "job":Lkotlinx/coroutines/Job;
    iget-object v0, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v0}, Lexplorer/YearKt;->access$ClearPlanButton$lambda$467(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_3

    iget-object v0, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v0, v3}, Lexplorer/YearKt;->access$ClearPlanButton$lambda$468(Landroidx/compose/runtime/MutableFloatState;F)V

    :cond_3
    throw v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
