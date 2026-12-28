.class final Lexplorer/YearKt$TrainingSubtitle$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->TrainingSubtitle(ZLjava/lang/String;Ljava/lang/String;FZLandroidx/compose/runtime/Composer;I)V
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
    c = "explorer.YearKt$TrainingSubtitle$1$1"
    f = "Year.kt"
    i = {
        0x0,
        0x0,
        0x1,
        0x1
    }
    l = {
        0x1427,
        0x1429,
        0x142c
    }
    m = "invokeSuspend"
    n = {
        "$this$LaunchedEffect",
        "direction",
        "$this$LaunchedEffect",
        "direction"
    }
    s = {
        "L$0",
        "F$0",
        "L$0",
        "F$0"
    }
.end annotation


# instance fields
.field final synthetic $runs:Z

.field final synthetic $scale:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showingRuns$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $tilt:Landroidx/compose/animation/core/Animatable;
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
.method constructor <init>(ZLandroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$TrainingSubtitle$1$1;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$runs:Z

    iput-object p2, p0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$scale:Landroidx/compose/animation/core/Animatable;

    iput-object p3, p0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$tilt:Landroidx/compose/animation/core/Animatable;

    iput-object p4, p0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$showingRuns$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7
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

    new-instance v6, Lexplorer/YearKt$TrainingSubtitle$1$1;

    iget-boolean v1, p0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$runs:Z

    iget-object v2, p0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$scale:Landroidx/compose/animation/core/Animatable;

    iget-object v3, p0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$tilt:Landroidx/compose/animation/core/Animatable;

    iget-object v4, p0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$showingRuns$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/YearKt$TrainingSubtitle$1$1;-><init>(ZLandroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lexplorer/YearKt$TrainingSubtitle$1$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$TrainingSubtitle$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$TrainingSubtitle$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$TrainingSubtitle$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$TrainingSubtitle$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 5155
    iget v2, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    packed-switch v2, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    move-object/from16 v1, p1

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    .end local v1    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget v3, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->F$0:F

    .local v3, "direction":F
    iget-object v6, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    .local v6, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v3    # "direction":F
    .end local v6    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_2
    move-object/from16 v2, p1

    .restart local v2    # "$result":Ljava/lang/Object;
    iget v6, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->F$0:F

    .local v6, "direction":F
    iget-object v7, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    .local v7, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v6    # "direction":F
    .end local v7    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .restart local v2    # "$result":Ljava/lang/Object;
    iget-object v6, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    .line 5156
    .local v6, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-object v7, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$showingRuns$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v7}, Lexplorer/YearKt;->access$TrainingSubtitle$lambda$923(Landroidx/compose/runtime/MutableState;)Z

    move-result v7

    iget-boolean v8, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$runs:Z

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-ne v7, v8, :cond_2

    iget-object v7, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$scale:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v7}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    cmpg-float v7, v7, v5

    if-nez v7, :cond_0

    move v7, v10

    goto :goto_0

    :cond_0
    move v7, v11

    :goto_0
    if-eqz v7, :cond_2

    iget-object v7, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$tilt:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v7}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    cmpg-float v7, v7, v9

    if-nez v7, :cond_1

    move v7, v10

    goto :goto_1

    :cond_1
    move v7, v11

    :goto_1
    if-eqz v7, :cond_2

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 5157
    :cond_2
    iget-boolean v7, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$runs:Z

    if-eqz v7, :cond_3

    move v7, v5

    goto :goto_2

    :cond_3
    const/high16 v7, -0x40800000    # -1.0f

    .line 5158
    .local v7, "direction":F
    :goto_2
    iget-object v8, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$showingRuns$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v8}, Lexplorer/YearKt;->access$TrainingSubtitle$lambda$923(Landroidx/compose/runtime/MutableState;)Z

    move-result v8

    iget-boolean v12, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$runs:Z

    if-eq v8, v12, :cond_6

    .line 5159
    iget-object v13, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$scale:Landroidx/compose/animation/core/Animatable;

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v14

    const/16 v8, 0x9b

    invoke-static {}, Landroidx/compose/animation/core/EasingKt;->getFastOutLinearInEasing()Landroidx/compose/animation/core/Easing;

    move-result-object v9

    invoke-static {v8, v11, v9, v3, v4}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v8

    move-object v15, v8

    check-cast v15, Landroidx/compose/animation/core/AnimationSpec;

    move-object/from16 v18, v0

    check-cast v18, Lkotlin/coroutines/Continuation;

    iput-object v6, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->L$0:Ljava/lang/Object;

    iput v7, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->F$0:F

    iput v10, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->label:I

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0xc

    const/16 v20, 0x0

    invoke-static/range {v13 .. v20}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_4

    .line 5155
    return-object v1

    .line 5159
    :cond_4
    move/from16 v21, v7

    move-object v7, v6

    move/from16 v6, v21

    .line 5160
    .local v6, "direction":F
    .local v7, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :goto_3
    iget-object v8, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$showingRuns$delegate:Landroidx/compose/runtime/MutableState;

    iget-boolean v9, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$runs:Z

    invoke-static {v8, v9}, Lexplorer/YearKt;->access$TrainingSubtitle$lambda$924(Landroidx/compose/runtime/MutableState;Z)V

    .line 5161
    iget-object v8, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$tilt:Landroidx/compose/animation/core/Animatable;

    const/high16 v9, -0x3f400000    # -6.0f

    mul-float/2addr v9, v6

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v9

    move-object v10, v0

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v7, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->L$0:Ljava/lang/Object;

    iput v6, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->F$0:F

    iput v3, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->label:I

    invoke-virtual {v8, v9, v10}, Landroidx/compose/animation/core/Animatable;->snapTo(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_5

    .line 5155
    return-object v1

    .line 5161
    :cond_5
    move v3, v6

    move-object v6, v7

    .line 5163
    .end local v7    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .restart local v3    # "direction":F
    .local v6, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :goto_4
    move v12, v3

    move-object v3, v6

    goto :goto_5

    .line 5158
    .end local v3    # "direction":F
    .local v7, "direction":F
    :cond_6
    move-object v3, v6

    move v12, v7

    .line 5163
    .end local v6    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .end local v7    # "direction":F
    .local v3, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .local v12, "direction":F
    :goto_5
    new-instance v6, Lexplorer/YearKt$TrainingSubtitle$1$1$1;

    iget-object v7, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$tilt:Landroidx/compose/animation/core/Animatable;

    invoke-direct {v6, v7, v12, v4}, Lexplorer/YearKt$TrainingSubtitle$1$1$1;-><init>(Landroidx/compose/animation/core/Animatable;FLkotlin/coroutines/Continuation;)V

    move-object v9, v6

    check-cast v9, Lkotlin/jvm/functions/Function2;

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, v3

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 5164
    .end local v3    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .end local v12    # "direction":F
    iget-object v13, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->$scale:Landroidx/compose/animation/core/Animatable;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v14

    const v3, 0x3a83126f    # 0.001f

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v3

    const v5, 0x3f07ae14    # 0.53f

    const/high16 v6, 0x43a00000    # 320.0f

    invoke-static {v5, v6, v3}, Landroidx/compose/animation/core/AnimationSpecKt;->spring(FFLjava/lang/Object;)Landroidx/compose/animation/core/SpringSpec;

    move-result-object v3

    move-object v15, v3

    check-cast v15, Landroidx/compose/animation/core/AnimationSpec;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v16

    move-object/from16 v18, v0

    check-cast v18, Lkotlin/coroutines/Continuation;

    iput-object v4, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->L$0:Ljava/lang/Object;

    const/4 v3, 0x3

    iput v3, v0, Lexplorer/YearKt$TrainingSubtitle$1$1;->label:I

    const/16 v17, 0x0

    const/16 v19, 0x8

    const/16 v20, 0x0

    invoke-static/range {v13 .. v20}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_7

    .line 5155
    return-object v1

    .line 5164
    :cond_7
    move-object v1, v2

    .line 5165
    .end local v2    # "$result":Ljava/lang/Object;
    .restart local v1    # "$result":Ljava/lang/Object;
    :goto_6
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
