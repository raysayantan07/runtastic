.class final Lexplorer/PlanHomeKt$HistoryDay$6$1$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlanHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanHomeKt$HistoryDay$6$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/foundation/gestures/PressGestureScope;",
        "Landroidx/compose/ui/geometry/Offset;",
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/foundation/gestures/PressGestureScope;",
        "it",
        "Landroidx/compose/ui/geometry/Offset;"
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
    c = "explorer.PlanHomeKt$HistoryDay$6$1$3"
    f = "PlanHome.kt"
    i = {
        0x1,
        0x1,
        0x1
    }
    l = {
        0x1c1,
        0x1d4
    }
    m = "invokeSuspend"
    n = {
        "started",
        "finished",
        "job"
    }
    s = {
        "L$0",
        "L$1",
        "L$2"
    }
.end annotation


# instance fields
.field final synthetic $burst:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $click$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $editing:Z

.field final synthetic $haptic:Landroidx/compose/ui/hapticfeedback/HapticFeedback;

.field final synthetic $level:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $mark:Lexplorer/Mark;

.field final synthetic $onCommit$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/Mark;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $onLift$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(ZLexplorer/Mark;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/State;Landroidx/compose/animation/core/Animatable;Landroidx/compose/ui/hapticfeedback/HapticFeedback;Landroidx/compose/runtime/State;Landroidx/compose/animation/core/Animatable;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lexplorer/Mark;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Landroidx/compose/ui/hapticfeedback/HapticFeedback;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;>;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/Mark;",
            "Lkotlin/Unit;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/PlanHomeKt$HistoryDay$6$1$3;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$editing:Z

    iput-object p2, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$mark:Lexplorer/Mark;

    iput-object p3, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$click$delegate:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$level:Landroidx/compose/animation/core/Animatable;

    iput-object p6, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$haptic:Landroidx/compose/ui/hapticfeedback/HapticFeedback;

    iput-object p7, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$onLift$delegate:Landroidx/compose/runtime/State;

    iput-object p8, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$burst:Landroidx/compose/animation/core/Animatable;

    iput-object p9, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$onCommit$delegate:Landroidx/compose/runtime/State;

    const/4 v0, 0x3

    invoke-direct {p0, v0, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/gestures/PressGestureScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v1

    move-object v3, p3

    check-cast v3, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, v0, v1, v2, v3}, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->invoke-d-4ec7I(Landroidx/compose/foundation/gestures/PressGestureScope;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke-d-4ec7I(Landroidx/compose/foundation/gestures/PressGestureScope;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/gestures/PressGestureScope;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    new-instance v0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;

    iget-boolean v1, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$editing:Z

    iget-object v2, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$mark:Lexplorer/Mark;

    iget-object v3, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$click$delegate:Landroidx/compose/runtime/State;

    iget-object v5, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$level:Landroidx/compose/animation/core/Animatable;

    iget-object v6, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$haptic:Landroidx/compose/ui/hapticfeedback/HapticFeedback;

    iget-object v7, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$onLift$delegate:Landroidx/compose/runtime/State;

    iget-object v8, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$burst:Landroidx/compose/animation/core/Animatable;

    iget-object v9, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$onCommit$delegate:Landroidx/compose/runtime/State;

    move-object v10, p4

    invoke-direct/range {v0 .. v10}, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;-><init>(ZLexplorer/Mark;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/State;Landroidx/compose/animation/core/Animatable;Landroidx/compose/ui/hapticfeedback/HapticFeedback;Landroidx/compose/runtime/State;Landroidx/compose/animation/core/Animatable;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->L$0:Ljava/lang/Object;

    sget-object p4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, p4}, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p4

    return-object p4
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 447
    iget v2, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->label:I

    const/4 v5, 0x0

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget-object v0, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->L$2:Ljava/lang/Object;

    move-object v6, v0

    check-cast v6, Lkotlinx/coroutines/Job;

    .local v6, "job":Lkotlinx/coroutines/Job;
    iget-object v0, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->L$1:Ljava/lang/Object;

    move-object v7, v0

    check-cast v7, Lkotlin/jvm/internal/Ref$BooleanRef;

    .local v7, "finished":Lkotlin/jvm/internal/Ref$BooleanRef;
    iget-object v0, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->L$0:Ljava/lang/Object;

    move-object v8, v0

    check-cast v8, Lkotlin/jvm/internal/Ref$BooleanRef;

    .local v8, "started":Lkotlin/jvm/internal/Ref$BooleanRef;
    :try_start_0
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v2

    const/16 v19, 0x0

    goto/16 :goto_0

    .line 470
    :catchall_0
    move-exception v0

    const/16 v19, 0x0

    goto/16 :goto_1

    .line 447
    .end local v2    # "$result":Ljava/lang/Object;
    .end local v6    # "job":Lkotlinx/coroutines/Job;
    .end local v7    # "finished":Lkotlin/jvm/internal/Ref$BooleanRef;
    .end local v8    # "started":Lkotlin/jvm/internal/Ref$BooleanRef;
    :pswitch_1
    move-object/from16 v0, p1

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v2, v0

    goto/16 :goto_3

    .end local v0    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .restart local v2    # "$result":Ljava/lang/Object;
    iget-object v6, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->L$0:Ljava/lang/Object;

    check-cast v6, Landroidx/compose/foundation/gestures/PressGestureScope;

    .line 448
    .local v6, "$this$detectTapGestures":Landroidx/compose/foundation/gestures/PressGestureScope;
    iget-boolean v7, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$editing:Z

    if-nez v7, :cond_7

    iget-object v7, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$mark:Lexplorer/Mark;

    if-nez v7, :cond_0

    goto/16 :goto_2

    .line 451
    :cond_0
    new-instance v7, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v7}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    move-object v9, v7

    .line 452
    .local v9, "started":Lkotlin/jvm/internal/Ref$BooleanRef;
    new-instance v12, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v12}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 453
    .local v12, "finished":Lkotlin/jvm/internal/Ref$BooleanRef;
    iget-object v7, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v8, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;

    iget-object v10, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$level:Landroidx/compose/animation/core/Animatable;

    iget-object v11, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$mark:Lexplorer/Mark;

    iget-object v13, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$haptic:Landroidx/compose/ui/hapticfeedback/HapticFeedback;

    iget-object v14, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v15, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$onLift$delegate:Landroidx/compose/runtime/State;

    const/16 v19, 0x0

    iget-object v3, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$burst:Landroidx/compose/animation/core/Animatable;

    iget-object v4, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$onCommit$delegate:Landroidx/compose/runtime/State;

    const/16 v18, 0x0

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    invoke-direct/range {v8 .. v18}, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/animation/core/Animatable;Lexplorer/Mark;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/ui/hapticfeedback/HapticFeedback;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/State;Landroidx/compose/animation/core/Animatable;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v16, v8

    check-cast v16, Lkotlin/jvm/functions/Function2;

    const/16 v17, 0x3

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object v13, v7

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v3

    .line 467
    .local v3, "job":Lkotlinx/coroutines/Job;
    nop

    .line 468
    :try_start_1
    move-object v4, v1

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object v9, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->L$0:Ljava/lang/Object;

    iput-object v12, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->L$1:Ljava/lang/Object;

    iput-object v3, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->L$2:Ljava/lang/Object;

    const/4 v7, 0x2

    iput v7, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->label:I

    invoke-interface {v6, v4}, Landroidx/compose/foundation/gestures/PressGestureScope;->tryAwaitRelease(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .end local v6    # "$this$detectTapGestures":Landroidx/compose/foundation/gestures/PressGestureScope;
    if-ne v4, v0, :cond_1

    .line 447
    return-object v0

    .line 468
    :cond_1
    move-object v6, v3

    move-object v8, v9

    move-object v7, v12

    move-object v3, v2

    move-object v2, v4

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v9    # "started":Lkotlin/jvm/internal/Ref$BooleanRef;
    .end local v12    # "finished":Lkotlin/jvm/internal/Ref$BooleanRef;
    .local v3, "$result":Ljava/lang/Object;
    .local v6, "job":Lkotlinx/coroutines/Job;
    .restart local v7    # "finished":Lkotlin/jvm/internal/Ref$BooleanRef;
    .restart local v8    # "started":Lkotlin/jvm/internal/Ref$BooleanRef;
    :goto_0
    :try_start_2
    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-boolean v0, v8, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v0, :cond_2

    iget-object v0, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$click$delegate:Landroidx/compose/runtime/State;

    invoke-static {v0}, Lexplorer/PlanHomeKt;->access$HistoryDay_vyfIt0E$lambda$99(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function0;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 470
    :cond_2
    const/4 v2, 0x1

    invoke-static {v6, v5, v2, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 471
    .end local v6    # "job":Lkotlinx/coroutines/Job;
    iget-boolean v0, v8, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v0, :cond_3

    iget-object v0, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$onLift$delegate:Landroidx/compose/runtime/State;

    invoke-static {v0}, Lexplorer/PlanHomeKt;->access$HistoryDay_vyfIt0E$lambda$102(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function1;

    move-result-object v0

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 472
    :cond_3
    iget-boolean v0, v8, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v0, :cond_4

    iget-boolean v0, v7, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v0, :cond_4

    iget-object v9, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$1;

    iget-object v2, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$level:Landroidx/compose/animation/core/Animatable;

    iget-object v4, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$mark:Lexplorer/Mark;

    invoke-direct {v0, v2, v4, v5}, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$1;-><init>(Landroidx/compose/animation/core/Animatable;Lexplorer/Mark;Lkotlin/coroutines/Continuation;)V

    move-object v12, v0

    check-cast v12, Lkotlin/jvm/functions/Function2;

    const/4 v13, 0x3

    const/4 v14, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 473
    .end local v7    # "finished":Lkotlin/jvm/internal/Ref$BooleanRef;
    .end local v8    # "started":Lkotlin/jvm/internal/Ref$BooleanRef;
    :cond_4
    goto :goto_4

    .line 470
    .restart local v6    # "job":Lkotlinx/coroutines/Job;
    .restart local v7    # "finished":Lkotlin/jvm/internal/Ref$BooleanRef;
    .restart local v8    # "started":Lkotlin/jvm/internal/Ref$BooleanRef;
    :catchall_1
    move-exception v0

    move-object v2, v3

    goto :goto_1

    .end local v6    # "job":Lkotlinx/coroutines/Job;
    .end local v7    # "finished":Lkotlin/jvm/internal/Ref$BooleanRef;
    .end local v8    # "started":Lkotlin/jvm/internal/Ref$BooleanRef;
    .restart local v2    # "$result":Ljava/lang/Object;
    .local v3, "job":Lkotlinx/coroutines/Job;
    .restart local v9    # "started":Lkotlin/jvm/internal/Ref$BooleanRef;
    .restart local v12    # "finished":Lkotlin/jvm/internal/Ref$BooleanRef;
    :catchall_2
    move-exception v0

    move-object v6, v3

    move-object v8, v9

    move-object v7, v12

    .end local v3    # "job":Lkotlinx/coroutines/Job;
    .end local v9    # "started":Lkotlin/jvm/internal/Ref$BooleanRef;
    .end local v12    # "finished":Lkotlin/jvm/internal/Ref$BooleanRef;
    .restart local v6    # "job":Lkotlinx/coroutines/Job;
    .restart local v7    # "finished":Lkotlin/jvm/internal/Ref$BooleanRef;
    .restart local v8    # "started":Lkotlin/jvm/internal/Ref$BooleanRef;
    :goto_1
    const/4 v3, 0x1

    invoke-static {v6, v5, v3, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 471
    .end local v6    # "job":Lkotlinx/coroutines/Job;
    iget-boolean v3, v8, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v3, :cond_5

    iget-object v3, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$onLift$delegate:Landroidx/compose/runtime/State;

    invoke-static {v3}, Lexplorer/PlanHomeKt;->access$HistoryDay_vyfIt0E$lambda$102(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function1;

    move-result-object v3

    invoke-static/range {v19 .. v19}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v3, v4}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 472
    :cond_5
    iget-boolean v3, v8, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-eqz v3, :cond_6

    iget-boolean v3, v7, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v3, :cond_6

    iget-object v9, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$1;

    iget-object v4, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$level:Landroidx/compose/animation/core/Animatable;

    iget-object v6, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$mark:Lexplorer/Mark;

    invoke-direct {v3, v4, v6, v5}, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$1;-><init>(Landroidx/compose/animation/core/Animatable;Lexplorer/Mark;Lkotlin/coroutines/Continuation;)V

    move-object v12, v3

    check-cast v12, Lkotlin/jvm/functions/Function2;

    const/4 v13, 0x3

    const/4 v14, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .end local v7    # "finished":Lkotlin/jvm/internal/Ref$BooleanRef;
    .end local v8    # "started":Lkotlin/jvm/internal/Ref$BooleanRef;
    :cond_6
    throw v0

    .line 449
    .local v6, "$this$detectTapGestures":Landroidx/compose/foundation/gestures/PressGestureScope;
    :cond_7
    :goto_2
    move-object v3, v1

    check-cast v3, Lkotlin/coroutines/Continuation;

    const/4 v4, 0x1

    iput v4, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->label:I

    invoke-interface {v6, v3}, Landroidx/compose/foundation/gestures/PressGestureScope;->tryAwaitRelease(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    .end local v6    # "$this$detectTapGestures":Landroidx/compose/foundation/gestures/PressGestureScope;
    if-ne v3, v0, :cond_8

    .line 447
    return-object v0

    .line 449
    :cond_8
    move-object v0, v3

    :goto_3
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, v1, Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->$click$delegate:Landroidx/compose/runtime/State;

    invoke-static {v0}, Lexplorer/PlanHomeKt;->access$HistoryDay_vyfIt0E$lambda$99(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function0;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 475
    :cond_9
    move-object v3, v2

    .end local v2    # "$result":Ljava/lang/Object;
    .local v3, "$result":Ljava/lang/Object;
    :goto_4
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
