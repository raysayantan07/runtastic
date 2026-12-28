.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;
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
    c = "explorer.YearKt$WeeklyPlan$4$1$2$3$1$3$1"
    f = "Year.kt"
    i = {
        0x0,
        0x1
    }
    l = {
        0x860,
        0x861
    }
    m = "invokeSuspend"
    n = {
        "$this$LaunchedEffect",
        "$this$LaunchedEffect"
    }
    s = {
        "L$0",
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $done:Z

.field final synthetic $isCurrent:Z

.field final synthetic $turn:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $visible:Z

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(ZZZLandroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZZZ",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$done:Z

    iput-boolean p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$visible:Z

    iput-boolean p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$isCurrent:Z

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$turn:Landroidx/compose/animation/core/Animatable;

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

    new-instance v6, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;

    iget-boolean v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$done:Z

    iget-boolean v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$visible:Z

    iget-boolean v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$isCurrent:Z

    iget-object v4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$turn:Landroidx/compose/animation/core/Animatable;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;-><init>(ZZZLandroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 2142
    iget v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->label:I

    const/4 v2, 0x2

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    .local v1, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v1

    move-object v1, v0

    move-object v0, p1

    move-object p1, p0

    goto/16 :goto_2

    .end local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_1
    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    .restart local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v3, v1

    move-object v1, v0

    move-object v0, p1

    move-object p1, p0

    goto :goto_1

    .end local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    .line 2143
    .restart local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-boolean v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$done:Z

    if-eqz v3, :cond_2

    iget-boolean v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$visible:Z

    if-eqz v3, :cond_2

    iget-boolean v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$isCurrent:Z

    if-eqz v3, :cond_2

    move-object v3, v1

    move-object v1, v0

    move-object v0, p1

    move-object p1, p0

    .end local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .end local p0    # "this":Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;
    .local v0, "$result":Ljava/lang/Object;
    .local v3, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .local p1, "this":Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;
    :goto_0
    invoke-static {v3}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 2144
    iget-object v5, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$turn:Landroidx/compose/animation/core/Animatable;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v6

    iget-object v7, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$turn:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v7}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7

    sub-float/2addr v4, v7

    const/16 v7, 0x1388

    int-to-float v7, v7

    mul-float/2addr v4, v7

    invoke-static {v4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    const/4 v7, 0x1

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-static {}, Landroidx/compose/animation/core/EasingKt;->getLinearEasing()Landroidx/compose/animation/core/Easing;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static {v4, v10, v8, v2, v9}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v4

    check-cast v4, Landroidx/compose/animation/core/AnimationSpec;

    move-object v10, p1

    check-cast v10, Lkotlin/coroutines/Continuation;

    iput-object v3, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->L$0:Ljava/lang/Object;

    iput v7, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->label:I

    const/4 v8, 0x0

    const/16 v11, 0xc

    const/4 v12, 0x0

    move-object v7, v4

    invoke-static/range {v5 .. v12}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_0

    .line 2142
    return-object v1

    .line 2145
    :cond_0
    :goto_1
    iget-object v4, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->$turn:Landroidx/compose/animation/core/Animatable;

    const/4 v5, 0x0

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v5

    move-object v6, p1

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v3, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->L$0:Ljava/lang/Object;

    iput v2, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;->label:I

    invoke-virtual {v4, v5, v6}, Landroidx/compose/animation/core/Animatable;->snapTo(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_1

    .line 2142
    return-object v1

    .line 2145
    :cond_1
    :goto_2
    goto :goto_0

    .line 2147
    .end local v0    # "$result":Ljava/lang/Object;
    .end local v3    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .restart local p0    # "this":Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;
    .local p1, "$result":Ljava/lang/Object;
    :cond_2
    move-object v0, p1

    move-object p1, p0

    .end local p0    # "this":Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;
    .restart local v0    # "$result":Ljava/lang/Object;
    .local p1, "this":Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$3$1;
    :cond_3
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
