.class final Lexplorer/PlanHomeKt$PreviewOverlay$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlanHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanHomeKt;->PreviewOverlay(Lexplorer/PreviewState;Landroidx/compose/runtime/Composer;I)V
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
    c = "explorer.PlanHomeKt$PreviewOverlay$2$1"
    f = "PlanHome.kt"
    i = {
        0x0
    }
    l = {
        0x2c9,
        0x2d6
    }
    m = "invokeSuspend"
    n = {
        "$this$LaunchedEffect"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $displayed$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/PreviewTarget;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pop:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $reads:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $state:Lexplorer/PreviewState;

.field final synthetic $target:Lexplorer/PreviewTarget;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/animation/core/Animatable;Lexplorer/PreviewState;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lexplorer/PreviewTarget;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lexplorer/PreviewState;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;",
            "Lexplorer/PreviewTarget;",
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/PreviewTarget;",
            ">;",
            "Landroid/content/Context;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/PlanHomeKt$PreviewOverlay$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$pop:Landroidx/compose/animation/core/Animatable;

    iput-object p2, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$state:Lexplorer/PreviewState;

    iput-object p3, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$reads:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p4, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$target:Lexplorer/PreviewTarget;

    iput-object p5, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$displayed$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$app:Landroid/content/Context;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;

    iget-object v1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$pop:Landroidx/compose/animation/core/Animatable;

    iget-object v2, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$state:Lexplorer/PreviewState;

    iget-object v3, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$reads:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v4, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$target:Lexplorer/PreviewTarget;

    iget-object v5, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$displayed$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$app:Landroid/content/Context;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;-><init>(Landroidx/compose/animation/core/Animatable;Lexplorer/PreviewState;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lexplorer/PreviewTarget;Landroidx/compose/runtime/MutableState;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 712
    iget v1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_1
    iget-object v1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    .local v1, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    .line 713
    .restart local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-object v4, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$displayed$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4}, Lexplorer/PlanHomeKt;->access$PreviewOverlay$lambda$184(Landroidx/compose/runtime/MutableState;)Lexplorer/PreviewTarget;

    move-result-object v4

    if-eqz v4, :cond_1

    iget-object v5, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$pop:Landroidx/compose/animation/core/Animatable;

    const/4 v4, 0x0

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v6

    const/4 v4, 0x0

    invoke-static {}, Landroidx/compose/animation/core/EasingKt;->getFastOutLinearInEasing()Landroidx/compose/animation/core/Easing;

    move-result-object v7

    const/16 v8, 0x6e

    invoke-static {v8, v4, v7, v2, v3}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Landroidx/compose/animation/core/AnimationSpec;

    move-object v10, p0

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->L$0:Ljava/lang/Object;

    const/4 v4, 0x1

    iput v4, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->label:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v11, 0xc

    const/4 v12, 0x0

    invoke-static/range {v5 .. v12}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_0

    .line 712
    return-object v0

    .line 714
    :cond_0
    :goto_0
    move-object v4, v1

    goto :goto_1

    .line 713
    :cond_1
    move-object v4, v1

    .line 714
    .end local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .local v4, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :goto_1
    iget-object v1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$displayed$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, v3}, Lexplorer/PlanHomeKt;->access$PreviewOverlay$lambda$185(Landroidx/compose/runtime/MutableState;Lexplorer/PreviewTarget;)V

    .line 715
    iget-object v1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$state:Lexplorer/PreviewState;

    invoke-virtual {v1, v3}, Lexplorer/PreviewState;->setVisibleDate(Ljava/time/LocalDate;)V

    .line 716
    iget-object v1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$reads:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    invoke-virtual {v1}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->clear()V

    .line 717
    iget-object v1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$target:Lexplorer/PreviewTarget;

    if-nez v1, :cond_2

    iget-object v0, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$state:Lexplorer/PreviewState;

    sget-object v1, Landroidx/compose/ui/geometry/Rect;->Companion:Landroidx/compose/ui/geometry/Rect$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect$Companion;->getZero()Landroidx/compose/ui/geometry/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Lexplorer/PreviewState;->setBounds(Landroidx/compose/ui/geometry/Rect;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    .line 718
    :cond_2
    new-instance v5, Lexplorer/PlanHomeKt$PreviewOverlay$2$1$1;

    iget-object v6, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$target:Lexplorer/PreviewTarget;

    iget-object v7, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$app:Landroid/content/Context;

    iget-object v8, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$state:Lexplorer/PreviewState;

    iget-object v9, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$reads:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v10}, Lexplorer/PlanHomeKt$PreviewOverlay$2$1$1;-><init>(Lexplorer/PreviewTarget;Landroid/content/Context;Lexplorer/PreviewState;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lkotlin/coroutines/Continuation;)V

    move-object v7, v5

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 724
    .end local v4    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-object v1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$displayed$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$target:Lexplorer/PreviewTarget;

    invoke-static {v1, v4}, Lexplorer/PlanHomeKt;->access$PreviewOverlay$lambda$185(Landroidx/compose/runtime/MutableState;Lexplorer/PreviewTarget;)V

    .line 725
    iget-object v1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$state:Lexplorer/PreviewState;

    iget-object v4, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$target:Lexplorer/PreviewTarget;

    invoke-virtual {v4}, Lexplorer/PreviewTarget;->getDate()Ljava/time/LocalDate;

    move-result-object v4

    invoke-virtual {v1, v4}, Lexplorer/PreviewState;->setVisibleDate(Ljava/time/LocalDate;)V

    .line 726
    iget-object v5, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->$pop:Landroidx/compose/animation/core/Animatable;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v6

    const v1, 0x43b18000    # 355.0f

    const/4 v4, 0x4

    const v7, 0x3f028f5c    # 0.51f

    invoke-static {v7, v1, v3, v4, v3}, Landroidx/compose/animation/core/AnimationSpecKt;->spring$default(FFLjava/lang/Object;ILjava/lang/Object;)Landroidx/compose/animation/core/SpringSpec;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroidx/compose/animation/core/AnimationSpec;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v8

    move-object v10, p0

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v3, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lexplorer/PlanHomeKt$PreviewOverlay$2$1;->label:I

    const/16 v11, 0x8

    const/4 v12, 0x0

    invoke-static/range {v5 .. v12}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_3

    .line 712
    return-object v0

    .line 727
    :cond_3
    :goto_2
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
