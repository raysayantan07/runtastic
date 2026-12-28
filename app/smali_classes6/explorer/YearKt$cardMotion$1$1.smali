.class final Lexplorer/YearKt$cardMotion$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->cardMotion(IZZFLandroidx/compose/runtime/Composer;I)Landroidx/compose/ui/Modifier;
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
    c = "explorer.YearKt$cardMotion$1$1"
    f = "Year.kt"
    i = {
        0x2
    }
    l = {
        0x3b7,
        0x3b8,
        0x3ba,
        0x3bc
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
.field final synthetic $drop:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $exiting:Z

.field final synthetic $slide:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $slot:I

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(IZLandroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZ",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$cardMotion$1$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$cardMotion$1$1;->$slot:I

    iput-boolean p2, p0, Lexplorer/YearKt$cardMotion$1$1;->$exiting:Z

    iput-object p3, p0, Lexplorer/YearKt$cardMotion$1$1;->$drop:Landroidx/compose/animation/core/Animatable;

    iput-object p4, p0, Lexplorer/YearKt$cardMotion$1$1;->$slide:Landroidx/compose/animation/core/Animatable;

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

    new-instance v6, Lexplorer/YearKt$cardMotion$1$1;

    iget v1, p0, Lexplorer/YearKt$cardMotion$1$1;->$slot:I

    iget-boolean v2, p0, Lexplorer/YearKt$cardMotion$1$1;->$exiting:Z

    iget-object v3, p0, Lexplorer/YearKt$cardMotion$1$1;->$drop:Landroidx/compose/animation/core/Animatable;

    iget-object v4, p0, Lexplorer/YearKt$cardMotion$1$1;->$slide:Landroidx/compose/animation/core/Animatable;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/YearKt$cardMotion$1$1;-><init>(IZLandroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lexplorer/YearKt$cardMotion$1$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$cardMotion$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$cardMotion$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$cardMotion$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$cardMotion$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 948
    iget v2, v0, Lexplorer/YearKt$cardMotion$1$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x2

    packed-switch v2, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    move-object/from16 v1, p1

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    .end local v1    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget-object v7, v0, Lexplorer/YearKt$cardMotion$1$1;->L$0:Ljava/lang/Object;

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    .local v7, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v7    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_2
    move-object/from16 v1, p1

    .restart local v1    # "$result":Ljava/lang/Object;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    .end local v1    # "$result":Ljava/lang/Object;
    :pswitch_3
    move-object/from16 v2, p1

    .restart local v2    # "$result":Ljava/lang/Object;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .restart local v2    # "$result":Ljava/lang/Object;
    iget-object v8, v0, Lexplorer/YearKt$cardMotion$1$1;->L$0:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/CoroutineScope;

    .line 949
    .local v8, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget v9, v0, Lexplorer/YearKt$cardMotion$1$1;->$slot:I

    div-int/2addr v9, v7

    int-to-long v9, v9

    const-wide/16 v11, 0x18

    mul-long/2addr v9, v11

    iget v11, v0, Lexplorer/YearKt$cardMotion$1$1;->$slot:I

    rem-int/2addr v11, v7

    int-to-long v11, v11

    const-wide/16 v13, 0xe

    mul-long/2addr v11, v13

    add-long/2addr v9, v11

    .line 950
    .local v9, "lag":J
    iget-boolean v11, v0, Lexplorer/YearKt$cardMotion$1$1;->$exiting:Z

    if-eqz v11, :cond_2

    .line 951
    .end local v8    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput v5, v0, Lexplorer/YearKt$cardMotion$1$1;->label:I

    invoke-static {v9, v10, v6}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    .end local v9    # "lag":J
    if-ne v5, v1, :cond_0

    .line 948
    return-object v1

    .line 952
    :cond_0
    :goto_0
    iget-object v8, v0, Lexplorer/YearKt$cardMotion$1$1;->$drop:Landroidx/compose/animation/core/Animatable;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v9

    const/16 v5, 0x163

    invoke-static {}, Landroidx/compose/animation/core/EasingKt;->getLinearEasing()Landroidx/compose/animation/core/Easing;

    move-result-object v6

    invoke-static {v5, v4, v6, v7, v3}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Landroidx/compose/animation/core/AnimationSpec;

    move-object v13, v0

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput v7, v0, Lexplorer/YearKt$cardMotion$1$1;->label:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v14, 0xc

    const/4 v15, 0x0

    invoke-static/range {v8 .. v15}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_1

    .line 948
    return-object v1

    .line 952
    :cond_1
    move-object v1, v2

    .end local v2    # "$result":Ljava/lang/Object;
    .restart local v1    # "$result":Ljava/lang/Object;
    :goto_1
    goto/16 :goto_7

    .line 954
    .end local v1    # "$result":Ljava/lang/Object;
    .restart local v2    # "$result":Ljava/lang/Object;
    .restart local v8    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .restart local v9    # "lag":J
    :cond_2
    iget-object v7, v0, Lexplorer/YearKt$cardMotion$1$1;->$slide:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v7}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    cmpg-float v7, v7, v6

    if-nez v7, :cond_3

    move v7, v5

    goto :goto_2

    :cond_3
    move v7, v4

    :goto_2
    if-nez v7, :cond_5

    const-wide/16 v11, 0x91

    add-long/2addr v11, v9

    move-object v7, v0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput-object v8, v0, Lexplorer/YearKt$cardMotion$1$1;->L$0:Ljava/lang/Object;

    const/4 v13, 0x3

    iput v13, v0, Lexplorer/YearKt$cardMotion$1$1;->label:I

    invoke-static {v11, v12, v7}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    .end local v9    # "lag":J
    if-ne v7, v1, :cond_4

    .line 948
    return-object v1

    .line 954
    :cond_4
    move-object v7, v8

    .line 955
    .end local v8    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .restart local v7    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :goto_3
    move-object v13, v7

    goto :goto_4

    .line 954
    .end local v7    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .restart local v8    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .restart local v9    # "lag":J
    :cond_5
    move-object v13, v8

    .line 955
    .end local v8    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .end local v9    # "lag":J
    .local v13, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :goto_4
    new-instance v7, Lexplorer/YearKt$cardMotion$1$1$1;

    iget-object v8, v0, Lexplorer/YearKt$cardMotion$1$1;->$drop:Landroidx/compose/animation/core/Animatable;

    invoke-direct {v7, v8, v3}, Lexplorer/YearKt$cardMotion$1$1$1;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    move-object v10, v7

    check-cast v10, Lkotlin/jvm/functions/Function2;

    const/4 v11, 0x3

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v7, v13

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 956
    .end local v13    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-object v7, v0, Lexplorer/YearKt$cardMotion$1$1;->$slide:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v7}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    cmpg-float v7, v7, v6

    if-nez v7, :cond_6

    move v4, v5

    :cond_6
    if-nez v4, :cond_8

    iget-object v7, v0, Lexplorer/YearKt$cardMotion$1$1;->$slide:Landroidx/compose/animation/core/Animatable;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v8

    const v4, 0x3a83126f    # 0.001f

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v4

    const v5, 0x3f2e147b    # 0.68f

    const/high16 v6, 0x434d0000    # 205.0f

    invoke-static {v5, v6, v4}, Landroidx/compose/animation/core/AnimationSpecKt;->spring(FFLjava/lang/Object;)Landroidx/compose/animation/core/SpringSpec;

    move-result-object v4

    move-object v9, v4

    check-cast v9, Landroidx/compose/animation/core/AnimationSpec;

    move-object v12, v0

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput-object v3, v0, Lexplorer/YearKt$cardMotion$1$1;->L$0:Ljava/lang/Object;

    const/4 v3, 0x4

    iput v3, v0, Lexplorer/YearKt$cardMotion$1$1;->label:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v13, 0xc

    const/4 v14, 0x0

    invoke-static/range {v7 .. v14}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_7

    .line 948
    return-object v1

    .line 956
    :cond_7
    move-object v1, v2

    .line 958
    .end local v2    # "$result":Ljava/lang/Object;
    .restart local v1    # "$result":Ljava/lang/Object;
    :goto_5
    goto :goto_6

    .line 956
    .end local v1    # "$result":Ljava/lang/Object;
    .restart local v2    # "$result":Ljava/lang/Object;
    :cond_8
    move-object v1, v2

    .line 958
    .end local v2    # "$result":Ljava/lang/Object;
    .restart local v1    # "$result":Ljava/lang/Object;
    :goto_6
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    :goto_7
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
