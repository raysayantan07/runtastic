.class final Lexplorer/PlanHomeKt$FooterControls$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlanHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanHomeKt;->FooterControls(Landroidx/compose/foundation/layout/BoxScope;ZZZZLjava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lexplorer/PlanHomeKt$FooterControls$2$1$WhenMappings;
    }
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
    c = "explorer.PlanHomeKt$FooterControls$2$1"
    f = "PlanHome.kt"
    i = {
        0x3,
        0x6,
        0x7
    }
    l = {
        0x239,
        0x23a,
        0x23b,
        0x240,
        0x242,
        0x243,
        0x246,
        0x249,
        0x24c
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
.field final synthetic $actionDrop:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $editDrop:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $hintDrop:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $mode:Lexplorer/FooterMode;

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

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method public static synthetic $r8$lambda$oLv_Lyym_ENPcn0xH19XqiNvMxY(F)F
    .locals 0

    invoke-static {p0}, Lexplorer/PlanHomeKt$FooterControls$2$1;->invokeSuspend$fall$lambda$0(F)F

    move-result p0

    return p0
.end method

.method constructor <init>(Lexplorer/FooterMode;Landroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/FooterMode;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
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
            "Lexplorer/PlanHomeKt$FooterControls$2$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$mode:Lexplorer/FooterMode;

    iput-object p2, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$editDrop:Landroidx/compose/animation/core/Animatable;

    iput-object p3, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$slide:Landroidx/compose/animation/core/Animatable;

    iput-object p4, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$hintDrop:Landroidx/compose/animation/core/Animatable;

    iput-object p5, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$actionDrop:Landroidx/compose/animation/core/Animatable;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public static final synthetic access$invokeSuspend$fall(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    invoke-static {p0, p1}, Lexplorer/PlanHomeKt$FooterControls$2$1;->invokeSuspend$fall(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$invokeSuspend$rise(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    invoke-static {p0, p1}, Lexplorer/PlanHomeKt$FooterControls$2$1;->invokeSuspend$rise(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method private static final invokeSuspend$fall(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10
    .param p0, "item"    # Landroidx/compose/animation/core/Animatable;
    .param p1, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 561
    invoke-virtual {p0}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v3

    new-instance v0, Lexplorer/PlanHomeKt$FooterControls$2$1$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lexplorer/PlanHomeKt$FooterControls$2$1$$ExternalSyntheticLambda0;-><init>()V

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/16 v4, 0xe1

    const/4 v5, 0x0

    invoke-static {v4, v5, v0, v1, v2}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroidx/compose/animation/core/AnimationSpec;

    const/16 v8, 0xc

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    move-object v7, p1

    .end local p0    # "item":Landroidx/compose/animation/core/Animatable;
    .end local p1    # "$completion":Lkotlin/coroutines/Continuation;
    .local v2, "item":Landroidx/compose/animation/core/Animatable;
    .local v7, "$completion":Lkotlin/coroutines/Continuation;
    invoke-static/range {v2 .. v9}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1

    return-object p0

    .end local v2    # "item":Landroidx/compose/animation/core/Animatable;
    .end local v7    # "$completion":Lkotlin/coroutines/Continuation;
    .restart local p0    # "item":Landroidx/compose/animation/core/Animatable;
    .restart local p1    # "$completion":Lkotlin/coroutines/Continuation;
    :cond_0
    move-object v2, p0

    move-object v7, p1

    .line 562
    .end local p0    # "item":Landroidx/compose/animation/core/Animatable;
    .end local p1    # "$completion":Lkotlin/coroutines/Continuation;
    .restart local v2    # "item":Landroidx/compose/animation/core/Animatable;
    .restart local v7    # "$completion":Lkotlin/coroutines/Continuation;
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final invokeSuspend$fall$lambda$0(F)F
    .locals 1
    .param p0, "it"    # F

    .line 561
    mul-float v0, p0, p0

    return v0
.end method

.method private static final invokeSuspend$rise(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .param p0, "item"    # Landroidx/compose/animation/core/Animatable;
    .param p1, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 564
    const/4 v0, 0x0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v2

    const/4 v0, 0x0

    const/4 v1, 0x4

    const v3, 0x3f0ccccd    # 0.55f

    const v4, 0x439d8000    # 315.0f

    invoke-static {v3, v4, v0, v1, v0}, Landroidx/compose/animation/core/AnimationSpecKt;->spring$default(FFLjava/lang/Object;ILjava/lang/Object;)Landroidx/compose/animation/core/SpringSpec;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroidx/compose/animation/core/AnimationSpec;

    const/16 v7, 0xc

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v6, p1

    .end local p0    # "item":Landroidx/compose/animation/core/Animatable;
    .end local p1    # "$completion":Lkotlin/coroutines/Continuation;
    .local v1, "item":Landroidx/compose/animation/core/Animatable;
    .local v6, "$completion":Lkotlin/coroutines/Continuation;
    invoke-static/range {v1 .. v8}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    .line 565
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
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

    new-instance v0, Lexplorer/PlanHomeKt$FooterControls$2$1;

    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$mode:Lexplorer/FooterMode;

    iget-object v2, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$editDrop:Landroidx/compose/animation/core/Animatable;

    iget-object v3, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$slide:Landroidx/compose/animation/core/Animatable;

    iget-object v4, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$hintDrop:Landroidx/compose/animation/core/Animatable;

    iget-object v5, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$actionDrop:Landroidx/compose/animation/core/Animatable;

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lexplorer/PlanHomeKt$FooterControls$2$1;-><init>(Lexplorer/FooterMode;Landroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lexplorer/PlanHomeKt$FooterControls$2$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$FooterControls$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/PlanHomeKt$FooterControls$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/PlanHomeKt$FooterControls$2$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/PlanHomeKt$FooterControls$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 559
    iget v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->label:I

    const/4 v2, 0x0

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
    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    .local v1, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_1

    .end local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_2
    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    .restart local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v1

    goto :goto_0

    .end local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_3
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_4
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_5
    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->L$0:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CoroutineScope;

    .restart local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v4, v1

    goto/16 :goto_3

    .end local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_6
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_8

    :pswitch_7
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_7

    :pswitch_8
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_6

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_9
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->L$0:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    .line 566
    .local v4, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$mode:Lexplorer/FooterMode;

    sget-object v5, Lexplorer/PlanHomeKt$FooterControls$2$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v1}, Lexplorer/FooterMode;->ordinal()I

    move-result v1

    aget v1, v5, v1

    packed-switch v1, :pswitch_data_1

    .end local v4    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    new-instance v0, Lkotlin/NoWhenBranchMatchedException;

    invoke-direct {v0}, Lkotlin/NoWhenBranchMatchedException;-><init>()V

    throw v0

    .line 582
    .restart local v4    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_a
    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$hintDrop:Landroidx/compose/animation/core/Animatable;

    move-object v5, p0

    check-cast v5, Lkotlin/coroutines/Continuation;

    iput-object v4, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->L$0:Ljava/lang/Object;

    const/4 v6, 0x7

    iput v6, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->label:I

    invoke-static {v1, v5}, Lexplorer/PlanHomeKt$FooterControls$2$1;->invokeSuspend$fall(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 559
    return-object v0

    .line 583
    :cond_0
    :goto_0
    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$slide:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v1}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    .line 584
    new-instance v1, Lexplorer/PlanHomeKt$FooterControls$2$1$5;

    iget-object v2, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$slide:Landroidx/compose/animation/core/Animatable;

    invoke-direct {v1, v2, v3}, Lexplorer/PlanHomeKt$FooterControls$2$1$5;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 585
    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput-object v4, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->L$0:Ljava/lang/Object;

    const/16 v2, 0x8

    iput v2, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->label:I

    const-wide/16 v5, 0x82

    invoke-static {v5, v6, v1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_1

    .line 559
    return-object v0

    .line 585
    :cond_1
    move-object v1, v4

    .line 587
    .end local v4    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .restart local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :goto_1
    move-object v4, v1

    .end local v1    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .restart local v4    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :cond_2
    new-instance v1, Lexplorer/PlanHomeKt$FooterControls$2$1$6;

    iget-object v2, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$editDrop:Landroidx/compose/animation/core/Animatable;

    invoke-direct {v1, v2, v3}, Lexplorer/PlanHomeKt$FooterControls$2$1$6;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 588
    .end local v4    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$actionDrop:Landroidx/compose/animation/core/Animatable;

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    iput-object v3, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->L$0:Ljava/lang/Object;

    const/16 v3, 0x9

    iput v3, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->label:I

    invoke-static {v1, v2}, Lexplorer/PlanHomeKt$FooterControls$2$1;->invokeSuspend$rise(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_3

    .line 559
    return-object v0

    .line 588
    :cond_3
    :goto_2
    goto/16 :goto_9

    .line 574
    .restart local v4    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_b
    new-instance v1, Lexplorer/PlanHomeKt$FooterControls$2$1$2;

    iget-object v2, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$editDrop:Landroidx/compose/animation/core/Animatable;

    invoke-direct {v1, v2, v3}, Lexplorer/PlanHomeKt$FooterControls$2$1$2;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 575
    new-instance v1, Lexplorer/PlanHomeKt$FooterControls$2$1$3;

    iget-object v2, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$actionDrop:Landroidx/compose/animation/core/Animatable;

    invoke-direct {v1, v2, v3}, Lexplorer/PlanHomeKt$FooterControls$2$1$3;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function2;

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 576
    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput-object v4, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->L$0:Ljava/lang/Object;

    const/4 v2, 0x4

    iput v2, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->label:I

    const-wide/16 v5, 0x50

    invoke-static {v5, v6, v1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_4

    .line 559
    return-object v0

    .line 577
    :cond_4
    :goto_3
    new-instance v1, Lexplorer/PlanHomeKt$FooterControls$2$1$4;

    iget-object v2, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$slide:Landroidx/compose/animation/core/Animatable;

    invoke-direct {v1, v2, v3}, Lexplorer/PlanHomeKt$FooterControls$2$1$4;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 578
    .end local v4    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput-object v3, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->L$0:Ljava/lang/Object;

    const/4 v2, 0x5

    iput v2, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->label:I

    const-wide/16 v2, 0xbe

    invoke-static {v2, v3, v1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_5

    .line 559
    return-object v0

    .line 579
    :cond_5
    :goto_4
    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$hintDrop:Landroidx/compose/animation/core/Animatable;

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x6

    iput v3, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->label:I

    invoke-static {v1, v2}, Lexplorer/PlanHomeKt$FooterControls$2$1;->invokeSuspend$rise(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_6

    .line 559
    return-object v0

    .line 579
    :cond_6
    :goto_5
    goto :goto_9

    .line 568
    .restart local v4    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    :pswitch_c
    new-instance v1, Lexplorer/PlanHomeKt$FooterControls$2$1$1;

    iget-object v5, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$actionDrop:Landroidx/compose/animation/core/Animatable;

    invoke-direct {v1, v5, v3}, Lexplorer/PlanHomeKt$FooterControls$2$1$1;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 569
    .end local v4    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$editDrop:Landroidx/compose/animation/core/Animatable;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    const/4 v4, 0x1

    iput v4, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->label:I

    invoke-static {v1, v3}, Lexplorer/PlanHomeKt$FooterControls$2$1;->invokeSuspend$fall(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_7

    .line 559
    return-object v0

    .line 570
    :cond_7
    :goto_6
    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$slide:Landroidx/compose/animation/core/Animatable;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v2

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    const/4 v4, 0x2

    iput v4, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->label:I

    invoke-virtual {v1, v2, v3}, Landroidx/compose/animation/core/Animatable;->snapTo(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_8

    .line 559
    return-object v0

    .line 571
    :cond_8
    :goto_7
    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$mode:Lexplorer/FooterMode;

    sget-object v2, Lexplorer/FooterMode;->Swap:Lexplorer/FooterMode;

    if-ne v1, v2, :cond_9

    iget-object v1, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->$hintDrop:Landroidx/compose/animation/core/Animatable;

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x3

    iput v3, p0, Lexplorer/PlanHomeKt$FooterControls$2$1;->label:I

    invoke-static {v1, v2}, Lexplorer/PlanHomeKt$FooterControls$2$1;->invokeSuspend$rise(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_9

    .line 559
    return-object v0

    .line 571
    :cond_9
    :goto_8
    nop

    .line 591
    :goto_9
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_c
        :pswitch_c
        :pswitch_b
        :pswitch_a
    .end packed-switch
.end method
