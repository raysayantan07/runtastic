.class final Lexplorer/YearKt$RacePage$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RacePage(Lexplorer/RaceBook;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
    c = "explorer.YearKt$RacePage$1$1"
    f = "Year.kt"
    i = {}
    l = {
        0x109f,
        0x10a3,
        0x10a8
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $closing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $fromCard:Z

.field final synthetic $reveal:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/animation/core/Animatable;ZLexplorer/RaceBook;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;Z",
            "Lexplorer/RaceBook;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$RacePage$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RacePage$1$1;->$reveal:Landroidx/compose/animation/core/Animatable;

    iput-boolean p2, p0, Lexplorer/YearKt$RacePage$1$1;->$fromCard:Z

    iput-object p3, p0, Lexplorer/YearKt$RacePage$1$1;->$book:Lexplorer/RaceBook;

    iput-object p4, p0, Lexplorer/YearKt$RacePage$1$1;->$closing$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v6, Lexplorer/YearKt$RacePage$1$1;

    iget-object v1, p0, Lexplorer/YearKt$RacePage$1$1;->$reveal:Landroidx/compose/animation/core/Animatable;

    iget-boolean v2, p0, Lexplorer/YearKt$RacePage$1$1;->$fromCard:Z

    iget-object v3, p0, Lexplorer/YearKt$RacePage$1$1;->$book:Lexplorer/RaceBook;

    iget-object v4, p0, Lexplorer/YearKt$RacePage$1$1;->$closing$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v6

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lexplorer/YearKt$RacePage$1$1;-><init>(Landroidx/compose/animation/core/Animatable;ZLexplorer/RaceBook;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v6, Lkotlin/coroutines/Continuation;

    return-object v6
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RacePage$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RacePage$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$RacePage$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$RacePage$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    move-object/from16 v1, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 4254
    iget v2, v1, Lexplorer/YearKt$RacePage$1$1;->label:I

    const/4 v3, 0x0

    const/4 v4, 0x0

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    move-object/from16 v0, p1

    .local v0, "$result":Ljava/lang/Object;
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    .end local v0    # "$result":Ljava/lang/Object;
    :pswitch_1
    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    :try_start_0
    invoke-static {v2}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v4, v2

    goto/16 :goto_2

    .line 4261
    :catchall_0
    move-exception v0

    goto/16 :goto_3

    .line 4254
    .end local v2    # "$result":Ljava/lang/Object;
    :pswitch_2
    move-object/from16 v0, p1

    .restart local v0    # "$result":Ljava/lang/Object;
    invoke-static {v0}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_1

    .end local v0    # "$result":Ljava/lang/Object;
    :pswitch_3
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .line 4255
    .restart local v2    # "$result":Ljava/lang/Object;
    iget-object v5, v1, Lexplorer/YearKt$RacePage$1$1;->$closing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v5}, Lexplorer/YearKt;->access$RacePage$lambda$692(Landroidx/compose/runtime/MutableState;)Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    iget-object v7, v1, Lexplorer/YearKt$RacePage$1$1;->$reveal:Landroidx/compose/animation/core/Animatable;

    const/4 v5, 0x0

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v8

    iget-boolean v5, v1, Lexplorer/YearKt$RacePage$1$1;->$fromCard:Z

    if-eqz v5, :cond_0

    const/16 v5, 0x28a

    goto :goto_0

    :cond_0
    const/16 v5, 0x136

    :goto_0
    const/4 v9, 0x6

    invoke-static {v5, v3, v4, v9, v4}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v5

    move-object v9, v5

    check-cast v9, Landroidx/compose/animation/core/AnimationSpec;

    move-object v12, v1

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput v6, v1, Lexplorer/YearKt$RacePage$1$1;->label:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v13, 0xc

    const/4 v14, 0x0

    invoke-static/range {v7 .. v14}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_1

    .line 4254
    return-object v0

    .line 4255
    :cond_1
    move-object v0, v2

    .end local v2    # "$result":Ljava/lang/Object;
    .restart local v0    # "$result":Ljava/lang/Object;
    :goto_1
    iget-object v2, v1, Lexplorer/YearKt$RacePage$1$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v2, v3}, Lexplorer/RaceBook;->setOpen(Z)V

    iget-object v2, v1, Lexplorer/YearKt$RacePage$1$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v2, v4}, Lexplorer/RaceBook;->setLaunchFace(Landroid/graphics/Bitmap;)V

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_4

    .line 4256
    .end local v0    # "$result":Ljava/lang/Object;
    .restart local v2    # "$result":Ljava/lang/Object;
    :cond_2
    iget-boolean v5, v1, Lexplorer/YearKt$RacePage$1$1;->$fromCard:Z

    const/high16 v7, 0x3f800000    # 1.0f

    if-eqz v5, :cond_4

    .line 4257
    nop

    .line 4258
    :try_start_1
    iget-object v5, v1, Lexplorer/YearKt$RacePage$1$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v5, v6}, Lexplorer/RaceBook;->setOpening(Z)V

    .line 4259
    iget-object v8, v1, Lexplorer/YearKt$RacePage$1$1;->$reveal:Landroidx/compose/animation/core/Animatable;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v9

    invoke-static {}, Landroidx/compose/animation/core/EasingKt;->getLinearEasing()Landroidx/compose/animation/core/Easing;

    move-result-object v5

    const/4 v6, 0x2

    const/16 v7, 0x460

    invoke-static {v7, v3, v5, v6, v4}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v4

    move-object v10, v4

    check-cast v10, Landroidx/compose/animation/core/AnimationSpec;

    move-object v13, v1

    check-cast v13, Lkotlin/coroutines/Continuation;

    iput v6, v1, Lexplorer/YearKt$RacePage$1$1;->label:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v14, 0xc

    const/4 v15, 0x0

    invoke-static/range {v8 .. v15}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v0, :cond_3

    .line 4254
    return-object v0

    :cond_3
    :goto_2
    check-cast v4, Landroidx/compose/animation/core/AnimationResult;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 4261
    iget-object v0, v1, Lexplorer/YearKt$RacePage$1$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v0, v3}, Lexplorer/RaceBook;->setOpening(Z)V

    .line 4262
    nop

    .line 4261
    move-object v0, v2

    goto :goto_4

    :goto_3
    iget-object v4, v1, Lexplorer/YearKt$RacePage$1$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v4, v3}, Lexplorer/RaceBook;->setOpening(Z)V

    throw v0

    .line 4264
    :cond_4
    iget-object v5, v1, Lexplorer/YearKt$RacePage$1$1;->$reveal:Landroidx/compose/animation/core/Animatable;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v6

    const/high16 v3, 0x43200000    # 160.0f

    const/4 v7, 0x4

    const v8, 0x3f3d70a4    # 0.74f

    invoke-static {v8, v3, v4, v7, v4}, Landroidx/compose/animation/core/AnimationSpecKt;->spring$default(FFLjava/lang/Object;ILjava/lang/Object;)Landroidx/compose/animation/core/SpringSpec;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Landroidx/compose/animation/core/AnimationSpec;

    move-object v10, v1

    check-cast v10, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x3

    iput v3, v1, Lexplorer/YearKt$RacePage$1$1;->label:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v11, 0xc

    const/4 v12, 0x0

    invoke-static/range {v5 .. v12}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v0, :cond_5

    .line 4254
    return-object v0

    .line 4264
    :cond_5
    move-object v0, v2

    .line 4265
    .end local v2    # "$result":Ljava/lang/Object;
    .restart local v0    # "$result":Ljava/lang/Object;
    :goto_4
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
