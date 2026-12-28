.class final Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlanHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanHomeKt$HistoryDay$6$1$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "explorer.PlanHomeKt$HistoryDay$6$1$3$job$1"
    f = "PlanHome.kt"
    i = {}
    l = {
        0x1c6,
        0x1c9
    }
    m = "invokeSuspend"
    n = {}
    s = {}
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

.field final synthetic $finished:Lkotlin/jvm/internal/Ref$BooleanRef;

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

.field final synthetic $started:Lkotlin/jvm/internal/Ref$BooleanRef;

.field label:I


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/animation/core/Animatable;Lexplorer/Mark;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/ui/hapticfeedback/HapticFeedback;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/State;Landroidx/compose/animation/core/Animatable;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lexplorer/Mark;",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Landroidx/compose/ui/hapticfeedback/HapticFeedback;",
            "Lkotlinx/coroutines/CoroutineScope;",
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
            "Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$started:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$level:Landroidx/compose/animation/core/Animatable;

    iput-object p3, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$mark:Lexplorer/Mark;

    iput-object p4, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$finished:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p5, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$haptic:Landroidx/compose/ui/hapticfeedback/HapticFeedback;

    iput-object p6, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p7, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$onLift$delegate:Landroidx/compose/runtime/State;

    iput-object p8, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$burst:Landroidx/compose/animation/core/Animatable;

    iput-object p9, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$onCommit$delegate:Landroidx/compose/runtime/State;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;

    iget-object v1, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$started:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v2, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$level:Landroidx/compose/animation/core/Animatable;

    iget-object v3, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$mark:Lexplorer/Mark;

    iget-object v4, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$finished:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v5, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$haptic:Landroidx/compose/ui/hapticfeedback/HapticFeedback;

    iget-object v6, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v7, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$onLift$delegate:Landroidx/compose/runtime/State;

    iget-object v8, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$burst:Landroidx/compose/animation/core/Animatable;

    iget-object v9, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$onCommit$delegate:Landroidx/compose/runtime/State;

    move-object v10, p2

    invoke-direct/range {v0 .. v10}, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/animation/core/Animatable;Lexplorer/Mark;Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/ui/hapticfeedback/HapticFeedback;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/State;Landroidx/compose/animation/core/Animatable;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 453
    iget v1, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->label:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_2

    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 454
    .restart local p1    # "$result":Ljava/lang/Object;
    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput v4, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->label:I

    const-wide/16 v5, 0xb4

    invoke-static {v5, v6, v1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 453
    return-object v0

    .line 455
    :cond_0
    :goto_0
    iget-object v1, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$started:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-boolean v4, v1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 456
    iget-object v1, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$onLift$delegate:Landroidx/compose/runtime/State;

    invoke-static {v1}, Lexplorer/PlanHomeKt;->access$HistoryDay_vyfIt0E$lambda$102(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function1;

    move-result-object v1

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-interface {v1, v5}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    iget-object v6, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$level:Landroidx/compose/animation/core/Animatable;

    iget-object v1, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$mark:Lexplorer/Mark;

    invoke-virtual {v1}, Lexplorer/Mark;->getFilled()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_1
    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v7

    const/16 v1, 0x492

    invoke-static {}, Landroidx/compose/animation/core/EasingKt;->getLinearEasing()Landroidx/compose/animation/core/Easing;

    move-result-object v5

    const/4 v8, 0x2

    invoke-static {v1, v3, v5, v8, v2}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v1

    check-cast v1, Landroidx/compose/animation/core/AnimationSpec;

    move-object v11, p0

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput v8, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->label:I

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v12, 0xc

    const/4 v13, 0x0

    move-object v8, v1

    invoke-static/range {v6 .. v13}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    .line 453
    return-object v0

    .line 458
    :cond_2
    :goto_2
    iget-object v0, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$finished:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-boolean v4, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 459
    iget-object v0, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$haptic:Landroidx/compose/ui/hapticfeedback/HapticFeedback;

    sget-object v1, Landroidx/compose/ui/hapticfeedback/HapticFeedbackType;->Companion:Landroidx/compose/ui/hapticfeedback/HapticFeedbackType$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/hapticfeedback/HapticFeedbackType$Companion;->getLongPress-5zf0vsI()I

    move-result v1

    invoke-interface {v0, v1}, Landroidx/compose/ui/hapticfeedback/HapticFeedback;->performHapticFeedback-CdsT49E(I)V

    .line 460
    iget-object v0, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$mark:Lexplorer/Mark;

    invoke-virtual {v0}, Lexplorer/Mark;->getFilled()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v4, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1$1;

    iget-object v1, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$burst:Landroidx/compose/animation/core/Animatable;

    invoke-direct {v0, v1, v2}, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1$1;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    move-object v7, v0

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 464
    :cond_3
    iget-object v0, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$onLift$delegate:Landroidx/compose/runtime/State;

    invoke-static {v0}, Lexplorer/PlanHomeKt;->access$HistoryDay_vyfIt0E$lambda$102(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function1;

    move-result-object v0

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 465
    iget-object v0, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$onCommit$delegate:Landroidx/compose/runtime/State;

    invoke-static {v0}, Lexplorer/PlanHomeKt;->access$HistoryDay_vyfIt0E$lambda$104(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function1;

    move-result-object v0

    iget-object v1, p0, Lexplorer/PlanHomeKt$HistoryDay$6$1$3$job$1;->$mark:Lexplorer/Mark;

    invoke-virtual {v1}, Lexplorer/Mark;->toggle()Lexplorer/Mark;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 466
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
