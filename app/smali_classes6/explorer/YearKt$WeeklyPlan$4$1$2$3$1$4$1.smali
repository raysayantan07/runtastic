.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4$1$2;->invoke(Landroidx/compose/foundation/pager/PagerScope;ILandroidx/compose/runtime/Composer;I)V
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
    c = "explorer.YearKt$WeeklyPlan$4$1$2$3$1$4$1"
    f = "Year.kt"
    i = {
        0x1,
        0x2,
        0x3
    }
    l = {
        0x868,
        0x86a,
        0x86c,
        0x86d
    }
    m = "invokeSuspend"
    n = {
        "$this$LaunchedEffect",
        "$this$LaunchedEffect",
        "$this$LaunchedEffect"
    }
    s = {
        "L$0",
        "L$0",
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $glow:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $glowing:Z

.field final synthetic $isCurrent:Z

.field final synthetic $visible:Z

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(ZLandroidx/compose/animation/core/Animatable;ZZLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;ZZ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$glowing:Z

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$glow:Landroidx/compose/animation/core/Animatable;

    iput-boolean p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$visible:Z

    iput-boolean p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$isCurrent:Z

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

    new-instance v6, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;

    iget-boolean v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$glowing:Z

    iget-object v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$glow:Landroidx/compose/animation/core/Animatable;

    iget-boolean v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$visible:Z

    iget-boolean v4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$isCurrent:Z

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;-><init>(ZLandroidx/compose/animation/core/Animatable;ZZLkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 2150
    iget v2, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->label:I

    const/4 v3, 0x6

    const/4 v4, 0x0

    const/4 v5, 0x0

    packed-switch v2, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    .local v6, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v6    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_1
    move-object/from16 v2, p1

    .restart local v2    # "$result":Ljava/lang/Object;
    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    .restart local v6    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_3

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v6    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_2
    move-object/from16 v2, p1

    .restart local v2    # "$result":Ljava/lang/Object;
    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    .restart local v6    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_1

    .end local v2    # "$result":Ljava/lang/Object;
    .end local v6    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_3
    move-object/from16 v1, p1

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v1    # "$result":Ljava/lang/Object;
    :pswitch_4
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .restart local v2    # "$result":Ljava/lang/Object;
    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    .line 2151
    .restart local v6    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-boolean v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$glowing:Z

    if-nez v7, :cond_1

    .line 2152
    .end local v6    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$glow:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v6}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->floatValue()F

    move-result v6

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_5

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$glow:Landroidx/compose/animation/core/Animatable;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v9

    const/16 v6, 0x21c

    invoke-static {v6, v4, v5, v3, v5}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v3

    move-object v10, v3

    check-cast v10, Landroidx/compose/animation/core/AnimationSpec;

    move-object v13, v0

    check-cast v13, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x1

    iput v3, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->label:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v14, 0xc

    const/4 v15, 0x0

    invoke-static/range {v8 .. v15}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_0

    .line 2150
    return-object v1

    .line 2152
    :cond_0
    move-object v1, v2

    .end local v2    # "$result":Ljava/lang/Object;
    .restart local v1    # "$result":Ljava/lang/Object;
    :goto_0
    move-object v2, v1

    goto/16 :goto_5

    .line 2153
    .end local v1    # "$result":Ljava/lang/Object;
    .restart local v2    # "$result":Ljava/lang/Object;
    .restart local v6    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :cond_1
    iget-boolean v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$visible:Z

    if-eqz v7, :cond_5

    iget-boolean v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$isCurrent:Z

    if-eqz v7, :cond_5

    .line 2154
    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$glow:Landroidx/compose/animation/core/Animatable;

    const v7, 0x3f75c28f    # 0.96f

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v9

    const/16 v7, 0xc3

    invoke-static {v7, v4, v5, v3, v5}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Landroidx/compose/animation/core/AnimationSpec;

    move-object v13, v0

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->L$0:Ljava/lang/Object;

    const/4 v7, 0x2

    iput v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->label:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v14, 0xc

    const/4 v15, 0x0

    invoke-static/range {v8 .. v15}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_2

    .line 2150
    return-object v1

    .line 2155
    :cond_2
    :goto_1
    nop

    .end local p0    # "this":Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;
    .local v0, "this":Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;
    :goto_2
    invoke-static {v6}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v7

    if-eqz v7, :cond_5

    .line 2156
    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$glow:Landroidx/compose/animation/core/Animatable;

    const v7, 0x3ef5c28f    # 0.48f

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v9

    const/16 v7, 0x4ec

    invoke-static {v7, v4, v5, v3, v5}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v7

    move-object v10, v7

    check-cast v10, Landroidx/compose/animation/core/AnimationSpec;

    move-object v13, v0

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->L$0:Ljava/lang/Object;

    const/4 v7, 0x3

    iput v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->label:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v14, 0xc

    const/4 v15, 0x0

    invoke-static/range {v8 .. v15}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_3

    .line 2150
    return-object v1

    .line 2157
    :cond_3
    :goto_3
    iget-object v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->$glow:Landroidx/compose/animation/core/Animatable;

    const v8, 0x3f63d70a    # 0.89f

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v8

    const/16 v9, 0x456

    invoke-static {v9, v4, v5, v3, v5}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v9

    check-cast v9, Landroidx/compose/animation/core/AnimationSpec;

    move-object v12, v0

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->L$0:Ljava/lang/Object;

    const/4 v10, 0x4

    iput v10, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$4$1;->label:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v13, 0xc

    const/4 v14, 0x0

    invoke-static/range {v7 .. v14}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_4

    .line 2150
    return-object v1

    .line 2157
    :cond_4
    :goto_4
    goto :goto_2

    .line 2160
    .end local v6    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :cond_5
    :goto_5
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
