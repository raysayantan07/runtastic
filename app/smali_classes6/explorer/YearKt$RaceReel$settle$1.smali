.class final Lexplorer/YearKt$RaceReel$settle$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceReel$settle(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;ILandroid/view/View;Landroidx/compose/runtime/MutableFloatState;IF)V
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
    c = "explorer.YearKt$RaceReel$settle$1"
    f = "Year.kt"
    i = {}
    l = {
        0xfcc
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $end:I

.field final synthetic $pos$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $speed$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $target:I

.field final synthetic $v:F

.field final synthetic $view:Landroid/view/View;

.field label:I


# direct methods
.method constructor <init>(IFLandroidx/compose/runtime/MutableFloatState;ILandroid/view/View;Landroidx/compose/runtime/MutableFloatState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IF",
            "Landroidx/compose/runtime/MutableFloatState;",
            "I",
            "Landroid/view/View;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$RaceReel$settle$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$RaceReel$settle$1;->$target:I

    iput p2, p0, Lexplorer/YearKt$RaceReel$settle$1;->$v:F

    iput-object p3, p0, Lexplorer/YearKt$RaceReel$settle$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput p4, p0, Lexplorer/YearKt$RaceReel$settle$1;->$end:I

    iput-object p5, p0, Lexplorer/YearKt$RaceReel$settle$1;->$view:Landroid/view/View;

    iput-object p6, p0, Lexplorer/YearKt$RaceReel$settle$1;->$speed$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9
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

    new-instance v8, Lexplorer/YearKt$RaceReel$settle$1;

    iget v1, p0, Lexplorer/YearKt$RaceReel$settle$1;->$target:I

    iget v2, p0, Lexplorer/YearKt$RaceReel$settle$1;->$v:F

    iget-object v3, p0, Lexplorer/YearKt$RaceReel$settle$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget v4, p0, Lexplorer/YearKt$RaceReel$settle$1;->$end:I

    iget-object v5, p0, Lexplorer/YearKt$RaceReel$settle$1;->$view:Landroid/view/View;

    iget-object v6, p0, Lexplorer/YearKt$RaceReel$settle$1;->$speed$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lexplorer/YearKt$RaceReel$settle$1;-><init>(IFLandroidx/compose/runtime/MutableFloatState;ILandroid/view/View;Landroidx/compose/runtime/MutableFloatState;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RaceReel$settle$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$RaceReel$settle$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$RaceReel$settle$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$RaceReel$settle$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 4043
    iget v1, p0, Lexplorer/YearKt$RaceReel$settle$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 4044
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/YearKt$RaceReel$settle$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1}, Lexplorer/YearKt;->access$RaceReel$lambda$660(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v2

    iget v1, p0, Lexplorer/YearKt$RaceReel$settle$1;->$target:I

    int-to-float v3, v1

    iget v4, p0, Lexplorer/YearKt$RaceReel$settle$1;->$v:F

    const v1, 0x3a83126f    # 0.001f

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v1

    const v5, 0x3f47ae14    # 0.78f

    const/high16 v6, 0x42e60000    # 115.0f

    invoke-static {v5, v6, v1}, Landroidx/compose/animation/core/AnimationSpecKt;->spring(FFLjava/lang/Object;)Landroidx/compose/animation/core/SpringSpec;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroidx/compose/animation/core/AnimationSpec;

    new-instance v1, Lexplorer/YearKt$RaceReel$settle$1$1;

    iget v6, p0, Lexplorer/YearKt$RaceReel$settle$1;->$end:I

    iget-object v7, p0, Lexplorer/YearKt$RaceReel$settle$1;->$view:Landroid/view/View;

    iget-object v8, p0, Lexplorer/YearKt$RaceReel$settle$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v9, p0, Lexplorer/YearKt$RaceReel$settle$1;->$speed$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-direct {v1, v6, v7, v8, v9}, Lexplorer/YearKt$RaceReel$settle$1$1;-><init>(ILandroid/view/View;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;)V

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function2;

    move-object v7, p0

    check-cast v7, Lkotlin/coroutines/Continuation;

    const/4 v1, 0x1

    iput v1, p0, Lexplorer/YearKt$RaceReel$settle$1;->label:I

    invoke-static/range {v2 .. v7}, Landroidx/compose/animation/core/SuspendAnimationKt;->animate(FFFLandroidx/compose/animation/core/AnimationSpec;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 4043
    return-object v0

    .line 4045
    :cond_0
    :goto_0
    iget-object v0, p0, Lexplorer/YearKt$RaceReel$settle$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget v1, p0, Lexplorer/YearKt$RaceReel$settle$1;->$target:I

    int-to-float v1, v1

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$RaceReel$lambda$661(Landroidx/compose/runtime/MutableFloatState;F)V

    iget-object v0, p0, Lexplorer/YearKt$RaceReel$settle$1;->$speed$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$RaceReel$lambda$664(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 4046
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
