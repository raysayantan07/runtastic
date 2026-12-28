.class final Lexplorer/PlanHomeKt$HistoryDay$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlanHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanHomeKt;->HistoryDay-vyfIt0E(Ljava/time/LocalDate;FZZZLexplorer/Mark;Ljava/util/List;Lexplorer/PreviewState;ZZLjava/lang/Integer;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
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
    c = "explorer.PlanHomeKt$HistoryDay$2$1"
    f = "PlanHome.kt"
    i = {
        0x0
    }
    l = {
        0x18e,
        0x18f
    }
    m = "invokeSuspend"
    n = {
        "d"
    }
    s = {
        "F$0"
    }
.end annotation


# instance fields
.field final synthetic $index:I

.field final synthetic $lifted:Ljava/lang/Integer;

.field final synthetic $raised:Z

.field final synthetic $wobble:Landroidx/compose/animation/core/Animatable;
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

.field label:I


# direct methods
.method constructor <init>(Ljava/lang/Integer;ZILandroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Integer;",
            "ZI",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/PlanHomeKt$HistoryDay$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$lifted:Ljava/lang/Integer;

    iput-boolean p2, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$raised:Z

    iput p3, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$index:I

    iput-object p4, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$wobble:Landroidx/compose/animation/core/Animatable;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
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

    new-instance v0, Lexplorer/PlanHomeKt$HistoryDay$2$1;

    iget-object v1, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$lifted:Ljava/lang/Integer;

    iget-boolean v2, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$raised:Z

    iget v3, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$index:I

    iget-object v4, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$wobble:Landroidx/compose/animation/core/Animatable;

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/PlanHomeKt$HistoryDay$2$1;-><init>(Ljava/lang/Integer;ZILandroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$HistoryDay$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$HistoryDay$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/PlanHomeKt$HistoryDay$2$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/PlanHomeKt$HistoryDay$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 395
    iget v1, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->label:I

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
    iget v1, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->F$0:F

    .local v1, "d":F
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v1    # "d":F
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 396
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$lifted:Ljava/lang/Integer;

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$raised:Z

    if-nez v1, :cond_3

    .line 397
    iget-object v1, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$lifted:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    rem-int/lit8 v1, v1, 0x7

    iget v2, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$index:I

    rem-int/lit8 v2, v2, 0x7

    sub-int/2addr v1, v2

    int-to-float v1, v1

    float-to-double v1, v1

    iget-object v3, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$lifted:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    div-int/lit8 v3, v3, 0x7

    iget v4, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$index:I

    div-int/lit8 v4, v4, 0x7

    sub-int/2addr v3, v4

    int-to-float v3, v3

    float-to-double v3, v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    double-to-float v1, v1

    .line 398
    .restart local v1    # "d":F
    const/16 v2, 0x1d

    int-to-float v2, v2

    mul-float/2addr v2, v1

    float-to-long v2, v2

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput v1, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->F$0:F

    const/4 v5, 0x1

    iput v5, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->label:I

    invoke-static {v2, v3, v4}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v0, :cond_0

    .line 395
    return-object v0

    .line 399
    :cond_0
    :goto_0
    iget-object v2, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$wobble:Landroidx/compose/animation/core/Animatable;

    const/4 v3, 0x0

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v3

    const/high16 v4, 0x43570000    # 215.0f

    const/4 v5, 0x4

    const v6, 0x3e6147ae    # 0.22f

    const/4 v7, 0x0

    invoke-static {v6, v4, v7, v5, v7}, Landroidx/compose/animation/core/AnimationSpecKt;->spring$default(FFLjava/lang/Object;ILjava/lang/Object;)Landroidx/compose/animation/core/SpringSpec;

    move-result-object v4

    check-cast v4, Landroidx/compose/animation/core/AnimationSpec;

    iget v5, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->$index:I

    const/4 v6, 0x2

    rem-int/2addr v5, v6

    if-nez v5, :cond_1

    const/high16 v5, 0x41d00000    # 26.0f

    goto :goto_1

    :cond_1
    const/high16 v5, -0x3e300000    # -26.0f

    :goto_1
    div-float/2addr v5, v1

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v5

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    iput v6, p0, Lexplorer/PlanHomeKt$HistoryDay$2$1;->label:I

    const/4 v6, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x0

    invoke-static/range {v2 .. v9}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "d":F
    if-ne v1, v0, :cond_2

    .line 395
    return-object v0

    .line 401
    :cond_2
    :goto_2
    nop

    :cond_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
