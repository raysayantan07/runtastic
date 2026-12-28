.class final Lexplorer/PlanHomeKt$PlanAction$2$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlanHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanHomeKt;->PlanAction(ZZZZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    c = "explorer.PlanHomeKt$PlanAction$2$1$1"
    f = "PlanHome.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1,
        0x2,
        0x2
    }
    l = {
        0x2a1,
        0x2a3,
        0x2a4,
        0x2a7,
        0x2a8
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "gravity",
        "$this$launch",
        "gravity",
        "$this$launch",
        "gravity"
    }
    s = {
        "L$0",
        "F$0",
        "L$0",
        "F$0",
        "L$0",
        "F$0"
    }
.end annotation


# instance fields
.field final synthetic $busy$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $elevation$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $finish:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $squash:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field F$0:F

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$mOA7fRTvoNa-A5IvpXSuypvOhj8(FFLandroidx/compose/runtime/MutableFloatState;FF)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->invokeSuspend$hop$lambda$0(FFLandroidx/compose/runtime/MutableFloatState;FF)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroidx/compose/animation/core/Animatable;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/PlanHomeKt$PlanAction$2$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$squash:Landroidx/compose/animation/core/Animatable;

    iput-object p2, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$finish:Lkotlin/jvm/functions/Function0;

    iput-object p3, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$elevation$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p4, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public static final synthetic access$invokeSuspend$hop(FLandroidx/compose/runtime/MutableFloatState;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    invoke-static {p0, p1, p2, p3}, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->invokeSuspend$hop(FLandroidx/compose/runtime/MutableFloatState;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static final invokeSuspend$hop(FLandroidx/compose/runtime/MutableFloatState;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10
    .param p3, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Landroidx/compose/runtime/MutableFloatState;",
            "F",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;

    iget v1, v0, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    iget v1, v0, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;->label:I

    sub-int/2addr v1, v2

    iput v1, v0, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;

    invoke-direct {v0, p3}, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;-><init>(Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v6, v0

    .local v6, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v0, v6, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;->result:Ljava/lang/Object;

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v9

    .line 666
    iget v1, v6, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;->label:I

    packed-switch v1, :pswitch_data_0

    .end local v0    # "$result":Ljava/lang/Object;
    .end local v6    # "$continuation":Lkotlin/coroutines/Continuation;
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .restart local v0    # "$result":Ljava/lang/Object;
    .restart local v6    # "$continuation":Lkotlin/coroutines/Continuation;
    :pswitch_0
    iget-object p0, v6, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;->L$0:Ljava/lang/Object;

    check-cast p0, Landroidx/compose/runtime/MutableFloatState;

    .local p0, "elevation$delegate":Landroidx/compose/runtime/MutableFloatState;
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    .end local p0    # "elevation$delegate":Landroidx/compose/runtime/MutableFloatState;
    :pswitch_1
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 667
    .local p0, "gravity":F
    .local p1, "elevation$delegate":Landroidx/compose/runtime/MutableFloatState;
    .local p2, "speed":F
    const/4 v1, 0x2

    int-to-float v2, v1

    mul-float/2addr v2, p2

    div-float/2addr v2, p0

    .line 668
    .local v2, "duration":F
    const/16 v3, 0x3e8

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    invoke-static {}, Landroidx/compose/animation/core/EasingKt;->getLinearEasing()Landroidx/compose/animation/core/Easing;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-static {v3, v7, v4, v1, v5}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Landroidx/compose/animation/core/AnimationSpec;

    new-instance v5, Lexplorer/PlanHomeKt$PlanAction$2$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v5, p2, p0, p1}, Lexplorer/PlanHomeKt$PlanAction$2$1$1$$ExternalSyntheticLambda0;-><init>(FFLandroidx/compose/runtime/MutableFloatState;)V

    iput-object p1, v6, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;->L$0:Ljava/lang/Object;

    const/4 v1, 0x1

    iput v1, v6, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;->label:I

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x0

    invoke-static/range {v1 .. v8}, Landroidx/compose/animation/core/SuspendAnimationKt;->animate$default(FFFLandroidx/compose/animation/core/AnimationSpec;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .end local v2    # "duration":F
    .end local p0    # "gravity":F
    .end local p2    # "speed":F
    if-ne p0, v9, :cond_1

    .line 666
    return-object v9

    .line 668
    :cond_1
    move-object p0, p1

    .line 671
    .end local p1    # "elevation$delegate":Landroidx/compose/runtime/MutableFloatState;
    .local p0, "elevation$delegate":Landroidx/compose/runtime/MutableFloatState;
    :goto_1
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lexplorer/PlanHomeKt;->access$PlanAction$lambda$168(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 672
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static final invokeSuspend$hop$lambda$0(FFLandroidx/compose/runtime/MutableFloatState;FF)Lkotlin/Unit;
    .locals 1
    .param p0, "$speed"    # F
    .param p1, "$gravity"    # F
    .param p2, "$elevation$delegate"    # Landroidx/compose/runtime/MutableFloatState;
    .param p3, "t"    # F

    .line 669
    mul-float p4, p0, p3

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v0, p1

    mul-float/2addr v0, p3

    mul-float/2addr v0, p3

    sub-float/2addr p4, v0

    const/4 v0, 0x0

    invoke-static {p4, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result p4

    invoke-static {p2, p4}, Lexplorer/PlanHomeKt;->access$PlanAction$lambda$168(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 670
    sget-object p4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p4
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6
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

    new-instance v0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;

    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$squash:Landroidx/compose/animation/core/Animatable;

    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$finish:Lkotlin/jvm/functions/Function0;

    iget-object v3, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$elevation$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v4, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/PlanHomeKt$PlanAction$2$1$1;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 662
    iget v1, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->label:I

    const/4 v2, 0x4

    const/4 v3, 0x0

    const/4 v4, 0x0

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    :pswitch_2
    iget v1, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->F$0:F

    .local v1, "gravity":F
    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    .local v5, "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    .end local v1    # "gravity":F
    .end local v5    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_3
    iget v1, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->F$0:F

    .restart local v1    # "gravity":F
    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    .restart local v5    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    .end local v1    # "gravity":F
    .end local v5    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_4
    iget v1, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->F$0:F

    .restart local v1    # "gravity":F
    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->L$0:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    .restart local v5    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v1    # "gravity":F
    .end local v5    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_5
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->L$0:Ljava/lang/Object;

    move-object v5, v1

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    .line 665
    .restart local v5    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    const v1, 0x450ac000    # 2220.0f

    .line 673
    .restart local v1    # "gravity":F
    iget-object v6, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$squash:Landroidx/compose/animation/core/Animatable;

    const v7, 0x3e3851ec    # 0.18f

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v7

    const/16 v8, 0x44

    const/4 v9, 0x6

    invoke-static {v8, v3, v4, v9, v4}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v8

    check-cast v8, Landroidx/compose/animation/core/AnimationSpec;

    move-object v11, p0

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput-object v5, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->L$0:Ljava/lang/Object;

    iput v1, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->F$0:F

    const/4 v9, 0x1

    iput v9, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->label:I

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/16 v12, 0xc

    const/4 v13, 0x0

    invoke-static/range {v6 .. v13}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_0

    .line 662
    return-object v0

    .line 674
    :cond_0
    :goto_0
    new-instance v6, Lexplorer/PlanHomeKt$PlanAction$2$1$1$1;

    iget-object v7, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$squash:Landroidx/compose/animation/core/Animatable;

    invoke-direct {v6, v7, v4}, Lexplorer/PlanHomeKt$PlanAction$2$1$1$1;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    move-object v8, v6

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 675
    iget-object v6, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$elevation$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v5, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->L$0:Ljava/lang/Object;

    iput v1, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->F$0:F

    const/4 v8, 0x2

    iput v8, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->label:I

    const/high16 v8, 0x43d10000    # 418.0f

    invoke-static {v1, v6, v8, v7}, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->invokeSuspend$hop(FLandroidx/compose/runtime/MutableFloatState;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_1

    .line 662
    return-object v0

    .line 676
    :cond_1
    :goto_1
    iget-object v6, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$squash:Landroidx/compose/animation/core/Animatable;

    const v7, 0x3e6b851f    # 0.23f

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v7

    move-object v8, p0

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput-object v5, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->L$0:Ljava/lang/Object;

    iput v1, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->F$0:F

    const/4 v9, 0x3

    iput v9, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->label:I

    invoke-virtual {v6, v7, v8}, Landroidx/compose/animation/core/Animatable;->snapTo(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v0, :cond_2

    .line 662
    return-object v0

    .line 677
    :cond_2
    :goto_2
    new-instance v6, Lexplorer/PlanHomeKt$PlanAction$2$1$1$2;

    iget-object v7, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$squash:Landroidx/compose/animation/core/Animatable;

    invoke-direct {v6, v7, v4}, Lexplorer/PlanHomeKt$PlanAction$2$1$1$2;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    move-object v8, v6

    check-cast v8, Lkotlin/jvm/functions/Function2;

    const/4 v9, 0x3

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 678
    .end local v5    # "$this$launch":Lkotlinx/coroutines/CoroutineScope;
    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$finish:Lkotlin/jvm/functions/Function0;

    invoke-interface {v5}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 679
    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$elevation$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v4, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->label:I

    const v7, 0x436a147b    # 234.08f

    invoke-static {v1, v5, v7, v6}, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->invokeSuspend$hop(FLandroidx/compose/runtime/MutableFloatState;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "gravity":F
    if-ne v1, v0, :cond_3

    .line 662
    return-object v0

    .line 680
    :cond_3
    :goto_3
    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$squash:Landroidx/compose/animation/core/Animatable;

    const/4 v1, 0x0

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v6

    const v1, 0x3ed70a3d    # 0.42f

    const/high16 v7, 0x44160000    # 600.0f

    invoke-static {v1, v7, v4, v2, v4}, Landroidx/compose/animation/core/AnimationSpecKt;->spring$default(FFLjava/lang/Object;ILjava/lang/Object;)Landroidx/compose/animation/core/SpringSpec;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Landroidx/compose/animation/core/AnimationSpec;

    const v1, 0x408ccccd    # 4.4f

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v8

    move-object v10, p0

    check-cast v10, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x5

    iput v1, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->label:I

    const/4 v9, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    invoke-static/range {v5 .. v12}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_4

    .line 662
    return-object v0

    .line 681
    :cond_4
    :goto_4
    iget-object v0, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v3}, Lexplorer/PlanHomeKt;->access$PlanAction$lambda$171(Landroidx/compose/runtime/MutableState;Z)V

    .line 682
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
