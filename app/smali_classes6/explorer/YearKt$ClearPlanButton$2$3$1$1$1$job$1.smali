.class final Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "explorer.YearKt$ClearPlanButton$2$3$1$1$1$job$1"
    f = "Year.kt"
    i = {}
    l = {
        0xc2c,
        0xc2d
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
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

.field label:I


# direct methods
.method constructor <init>(Landroid/view/View;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->$view:Landroid/view/View;

    iput-object p2, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p3, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->$onClear$delegate:Landroidx/compose/runtime/State;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;

    iget-object v1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->$view:Landroid/view/View;

    iget-object v2, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v3, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->$onClear$delegate:Landroidx/compose/runtime/State;

    invoke-direct {v0, v1, v2, v3, p2}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;-><init>(Landroid/view/View;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/State;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 3115
    iget v1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 3116
    .restart local p1    # "$result":Ljava/lang/Object;
    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x1

    iput v2, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->label:I

    const-wide/16 v2, 0xb4

    invoke-static {v2, v3, v1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 3115
    return-object v0

    .line 3117
    :cond_0
    :goto_0
    invoke-static {}, Landroidx/compose/animation/core/EasingKt;->getLinearEasing()Landroidx/compose/animation/core/Easing;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x58c

    const/4 v4, 0x0

    const/4 v5, 0x2

    invoke-static {v3, v4, v1, v5, v2}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroidx/compose/animation/core/AnimationSpec;

    new-instance v1, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1$1;

    iget-object v2, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-direct {v1, v2}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1$1;-><init>(Landroidx/compose/runtime/MutableFloatState;)V

    move-object v10, v1

    check-cast v10, Lkotlin/jvm/functions/Function2;

    move-object v11, p0

    check-cast v11, Lkotlin/coroutines/Continuation;

    iput v5, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->label:I

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, 0x0

    invoke-static/range {v6 .. v11}, Landroidx/compose/animation/core/SuspendAnimationKt;->animate(FFFLandroidx/compose/animation/core/AnimationSpec;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_1

    .line 3115
    return-object v0

    .line 3118
    :cond_1
    :goto_1
    iget-object v0, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3119
    iget-object v0, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->$view:Landroid/view/View;

    invoke-static {v0}, Lexplorer/YearKt;->access$actionTap(Landroid/view/View;)V

    .line 3120
    iget-object v0, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1$job$1;->$onClear$delegate:Landroidx/compose/runtime/State;

    invoke-static {v0}, Lexplorer/YearKt;->access$ClearPlanButton$lambda$465(Landroidx/compose/runtime/State;)Lkotlin/jvm/functions/Function0;

    move-result-object v0

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 3122
    :cond_2
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
