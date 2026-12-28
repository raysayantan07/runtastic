.class final Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    c = "explorer.YearKt$GoalShelf$6$horizontal$3$1$3"
    f = "Year.kt"
    i = {
        0x0
    }
    l = {
        0x480,
        0x486
    }
    m = "invokeSuspend"
    n = {
        "edge"
    }
    s = {
        "F$0"
    }
.end annotation


# instance fields
.field final synthetic $card:I

.field final synthetic $projected:F

.field final synthetic $px:F

.field final synthetic $speed:F

.field final synthetic $start:F

.field final synthetic $throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/lang/Integer;",
            "Lexplorer/CardThrow;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $toss:Lexplorer/CardThrow;

.field F$0:F

.field label:I


# direct methods
.method constructor <init>(FFFFLandroidx/compose/runtime/snapshots/SnapshotStateMap;ILexplorer/CardThrow;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFFF",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/lang/Integer;",
            "Lexplorer/CardThrow;",
            ">;I",
            "Lexplorer/CardThrow;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$projected:F

    iput p2, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$start:F

    iput p3, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$px:F

    iput p4, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$speed:F

    iput-object p5, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput p6, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$card:I

    iput-object p7, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$toss:Lexplorer/CardThrow;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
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

    new-instance v9, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;

    iget v1, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$projected:F

    iget v2, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$start:F

    iget v3, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$px:F

    iget v4, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$speed:F

    iget-object v5, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget v6, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$card:I

    iget-object v7, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$toss:Lexplorer/CardThrow;

    move-object v0, v9

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;-><init>(FFFFLandroidx/compose/runtime/snapshots/SnapshotStateMap;ILexplorer/CardThrow;Lkotlin/coroutines/Continuation;)V

    check-cast v9, Lkotlin/coroutines/Continuation;

    return-object v9
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1148
    iget v1, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->label:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_1

    :pswitch_1
    iget v1, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->F$0:F

    .local v1, "edge":F
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v1    # "edge":F
    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1149
    .restart local p1    # "$result":Ljava/lang/Object;
    iget v1, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$projected:F

    invoke-static {v1}, Ljava/lang/Math;->signum(F)F

    move-result v1

    iget v4, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$start:F

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget v5, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$px:F

    const v6, 0x3f6147ae    # 0.88f

    mul-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float/2addr v1, v4

    .line 1150
    .restart local v1    # "edge":F
    iget v4, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$speed:F

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget v5, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$px:F

    div-float/2addr v4, v5

    const/high16 v5, 0x41a00000    # 20.0f

    mul-float/2addr v4, v5

    const/high16 v5, 0x435c0000    # 220.0f

    sub-float v4, v5, v4

    const/high16 v6, 0x42dc0000    # 110.0f

    invoke-static {v4, v6, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    float-to-int v4, v4

    .line 1151
    .local v4, "duration":I
    iget v5, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$speed:F

    int-to-float v6, v4

    const/high16 v7, 0x447a0000    # 1000.0f

    div-float/2addr v6, v7

    mul-float/2addr v5, v6

    iget v6, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$px:F

    neg-float v6, v6

    iget v7, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$px:F

    invoke-static {v5, v6, v7}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v5

    .line 1152
    .local v5, "momentum":F
    invoke-static {}, Landroidx/compose/animation/core/EasingKt;->getLinearEasing()Landroidx/compose/animation/core/Easing;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static {v4, v8, v6, v3, v7}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v6

    move-object v10, v6

    check-cast v10, Landroidx/compose/animation/core/AnimationSpec;

    new-instance v6, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3$1;

    iget-object v7, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$toss:Lexplorer/CardThrow;

    iget v8, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$start:F

    invoke-direct {v6, v7, v8, v1, v5}, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3$1;-><init>(Lexplorer/CardThrow;FFF)V

    move-object v11, v6

    check-cast v11, Lkotlin/jvm/functions/Function2;

    move-object v12, p0

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput v1, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->F$0:F

    iput v2, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->label:I

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    invoke-static/range {v7 .. v12}, Landroidx/compose/animation/core/SuspendAnimationKt;->animate(FFFLandroidx/compose/animation/core/AnimationSpec;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    .end local v4    # "duration":I
    .end local v5    # "momentum":F
    if-ne v4, v0, :cond_0

    .line 1148
    return-object v0

    .line 1156
    :cond_0
    :goto_0
    iget-object v4, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget v5, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$card:I

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    iget-object v5, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$toss:Lexplorer/CardThrow;

    if-ne v4, v5, :cond_2

    .line 1157
    iget-object v4, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$toss:Lexplorer/CardThrow;

    invoke-virtual {v4, v2}, Lexplorer/CardThrow;->setBehind(Z)V

    .line 1158
    const v2, 0x3eb33333    # 0.35f

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v2

    const v4, 0x3f266666    # 0.65f

    const/high16 v5, 0x436b0000    # 235.0f

    invoke-static {v4, v5, v2}, Landroidx/compose/animation/core/AnimationSpecKt;->spring(FFLjava/lang/Object;)Landroidx/compose/animation/core/SpringSpec;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroidx/compose/animation/core/AnimationSpec;

    new-instance v2, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3$2;

    iget-object v4, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$toss:Lexplorer/CardThrow;

    invoke-direct {v2, v4}, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3$2;-><init>(Lexplorer/CardThrow;)V

    move-object v8, v2

    check-cast v8, Lkotlin/jvm/functions/Function2;

    move-object v9, p0

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->label:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v4, v1

    invoke-static/range {v4 .. v9}, Landroidx/compose/animation/core/SuspendAnimationKt;->animate(FFFLandroidx/compose/animation/core/AnimationSpec;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "edge":F
    if-ne v1, v0, :cond_1

    .line 1148
    return-object v0

    .line 1159
    :cond_1
    :goto_1
    iget-object v0, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget v1, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$card:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$toss:Lexplorer/CardThrow;

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget v1, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;->$card:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1161
    :cond_2
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
