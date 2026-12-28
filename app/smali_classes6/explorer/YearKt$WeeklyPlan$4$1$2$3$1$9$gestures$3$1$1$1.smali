.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "explorer.YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1"
    f = "Year.kt"
    i = {
        0x0
    }
    l = {
        0x8df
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

.field final synthetic $burst$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $charge$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $completion:Landroid/content/SharedPreferences;

.field final synthetic $date:Ljava/time/LocalDate;

.field final synthetic $held:Lkotlin/jvm/internal/Ref$BooleanRef;

.field final synthetic $i:I

.field final synthetic $manualDone$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $marked:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $stamp:Ljava/lang/String;

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $view:Landroid/view/View;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/foundation/gestures/PressGestureScope;ILjava/time/LocalDate;Ljava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Landroidx/compose/foundation/gestures/PressGestureScope;",
            "I",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Landroid/view/View;",
            "Landroid/content/SharedPreferences;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$held:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$$this$detectTapGestures:Landroidx/compose/foundation/gestures/PressGestureScope;

    iput p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$i:I

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$date:Ljava/time/LocalDate;

    iput-object p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$today:Ljava/time/LocalDate;

    iput-object p6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$view:Landroid/view/View;

    iput-object p7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$completion:Landroid/content/SharedPreferences;

    iput-object p8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$stamp:Ljava/lang/String;

    iput-object p9, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$marked:Lkotlin/jvm/functions/Function0;

    iput-object p10, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p11, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p12, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p13, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$burst$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p14}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 16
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

    move-object/from16 v0, p0

    new-instance v15, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;

    iget-object v2, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$held:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v3, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$$this$detectTapGestures:Landroidx/compose/foundation/gestures/PressGestureScope;

    iget v4, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$i:I

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$date:Ljava/time/LocalDate;

    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$today:Ljava/time/LocalDate;

    iget-object v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$view:Landroid/view/View;

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$completion:Landroid/content/SharedPreferences;

    iget-object v9, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$stamp:Ljava/lang/String;

    iget-object v10, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$marked:Lkotlin/jvm/functions/Function0;

    iget-object v11, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v12, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v13, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v14, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$burst$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object v1, v15

    move-object v0, v15

    move-object/from16 v15, p2

    invoke-direct/range {v1 .. v15}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/foundation/gestures/PressGestureScope;ILjava/time/LocalDate;Ljava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v1, p1

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->L$0:Ljava/lang/Object;

    move-object v15, v0

    check-cast v15, Lkotlin/coroutines/Continuation;

    return-object v15
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 24

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 2247
    iget v2, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget-object v0, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->L$0:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Lkotlinx/coroutines/Job;

    .local v7, "job":Lkotlinx/coroutines/Job;
    :try_start_0
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v2

    goto :goto_0

    .line 2271
    :catchall_0
    move-exception v0

    goto/16 :goto_1

    .line 2247
    .end local v2    # "$result":Ljava/lang/Object;
    .end local v7    # "job":Lkotlinx/coroutines/Job;
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .restart local v2    # "$result":Ljava/lang/Object;
    iget-object v7, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    .line 2248
    .local v7, "$this$coroutineScope":Lkotlinx/coroutines/CoroutineScope;
    iget-object v8, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$held:Lkotlin/jvm/internal/Ref$BooleanRef;

    const/4 v9, 0x0

    iput-boolean v9, v8, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 2249
    new-instance v8, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;

    iget-object v11, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$held:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v12, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$date:Ljava/time/LocalDate;

    iget-object v13, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$today:Ljava/time/LocalDate;

    iget-object v14, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$view:Landroid/view/View;

    iget v15, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$i:I

    iget-object v9, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$completion:Landroid/content/SharedPreferences;

    iget-object v10, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$stamp:Ljava/lang/String;

    iget-object v4, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$marked:Lkotlin/jvm/functions/Function0;

    iget-object v3, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v6, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v5, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    .end local v2    # "$result":Ljava/lang/Object;
    .local p1, "$result":Ljava/lang/Object;
    iget-object v2, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$burst$delegate:Landroidx/compose/runtime/MutableIntState;

    const/16 v23, 0x0

    move-object/from16 v17, v10

    move-object v10, v8

    move-object/from16 v16, v9

    move-object/from16 v18, v4

    move-object/from16 v19, v3

    move-object/from16 v20, v6

    move-object/from16 v21, v5

    move-object/from16 v22, v2

    invoke-direct/range {v10 .. v23}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/time/LocalDate;Ljava/time/LocalDate;Landroid/view/View;ILandroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V

    move-object v11, v8

    check-cast v11, Lkotlin/jvm/functions/Function2;

    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v8, v7

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v2

    .line 2271
    .end local v7    # "$this$coroutineScope":Lkotlinx/coroutines/CoroutineScope;
    .local v2, "job":Lkotlinx/coroutines/Job;
    :try_start_1
    iget-object v3, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$$this$detectTapGestures:Landroidx/compose/foundation/gestures/PressGestureScope;

    move-object v4, v1

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object v2, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->L$0:Ljava/lang/Object;

    const/4 v5, 0x1

    iput v5, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->label:I

    invoke-interface {v3, v4}, Landroidx/compose/foundation/gestures/PressGestureScope;->tryAwaitRelease(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-ne v3, v0, :cond_0

    .line 2247
    return-object v0

    .line 2271
    :cond_0
    move-object v7, v2

    move-object v2, v3

    move-object/from16 v3, p1

    .end local v2    # "job":Lkotlinx/coroutines/Job;
    .end local p1    # "$result":Ljava/lang/Object;
    .local v3, "$result":Ljava/lang/Object;
    .local v7, "job":Lkotlinx/coroutines/Job;
    :goto_0
    :try_start_2
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const/4 v2, 0x1

    const/4 v4, 0x0

    invoke-static {v7, v4, v2, v4}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    iget-object v0, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$2(Landroidx/compose/runtime/MutableIntState;)I

    move-result v0

    iget v2, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$i:I

    if-ne v0, v2, :cond_1

    iget-object v0, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v2, -0x1

    invoke-static {v0, v2}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$3(Landroidx/compose/runtime/MutableIntState;I)V

    .end local v7    # "job":Lkotlinx/coroutines/Job;
    :cond_1
    iget-object v0, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$29(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 2272
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 2271
    .restart local v7    # "job":Lkotlinx/coroutines/Job;
    :catchall_1
    move-exception v0

    move-object v2, v3

    goto :goto_1

    .end local v3    # "$result":Ljava/lang/Object;
    .end local v7    # "job":Lkotlinx/coroutines/Job;
    .restart local v2    # "job":Lkotlinx/coroutines/Job;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_2
    move-exception v0

    move-object v7, v2

    move-object/from16 v2, p1

    .end local p1    # "$result":Ljava/lang/Object;
    .local v2, "$result":Ljava/lang/Object;
    .restart local v7    # "job":Lkotlinx/coroutines/Job;
    :goto_1
    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v7, v4, v3, v4}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    iget-object v3, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v3}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$2(Landroidx/compose/runtime/MutableIntState;)I

    move-result v3

    iget v4, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$i:I

    if-ne v3, v4, :cond_2

    iget-object v3, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v4, -0x1

    invoke-static {v3, v4}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$3(Landroidx/compose/runtime/MutableIntState;I)V

    .end local v7    # "job":Lkotlinx/coroutines/Job;
    :cond_2
    iget-object v3, v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v4, 0x0

    invoke-static {v3, v4}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$29(Landroidx/compose/runtime/MutableFloatState;F)V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
