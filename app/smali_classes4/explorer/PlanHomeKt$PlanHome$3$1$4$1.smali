.class final Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "PlanHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanHomeKt$PlanHome$3$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function3<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Ljava/lang/Float;",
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
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;",
        "speed",
        ""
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
    c = "explorer.PlanHomeKt$PlanHome$3$1$4$1"
    f = "PlanHome.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $expanded$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $fraction$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $motion$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $travel:F

.field synthetic F$0:F

.field label:I


# direct methods
.method constructor <init>(FLandroidx/compose/runtime/MutableFloatState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$travel:F

    iput-object p2, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$fraction$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p3, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$motion$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x3

    invoke-direct {p0, v0, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    move-object v0, p1

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    move-object v2, p3

    check-cast v2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->invoke(Lkotlinx/coroutines/CoroutineScope;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "F",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    new-instance v0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;

    iget v1, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$travel:F

    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$fraction$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v3, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$motion$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    move-object v6, p3

    invoke-direct/range {v0 .. v6}, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;-><init>(FLandroidx/compose/runtime/MutableFloatState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    iput p2, v0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->F$0:F

    sget-object p3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, p3}, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    return-object p3
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 105
    iget v0, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .local p1, "$result":Ljava/lang/Object;
    iget v0, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->F$0:F

    .local v0, "speed":F
    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$motion$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$fraction$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v5

    iget v6, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$travel:F

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr v6, v7

    cmpl-float v5, v5, v6

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-lez v5, :cond_1

    const/4 v5, 0x0

    cmpg-float v5, v0, v5

    if-gez v5, :cond_0

    goto :goto_0

    :cond_0
    move v6, v7

    .end local v0    # "speed":F
    goto :goto_0

    :cond_1
    iget-object v0, p0, Lexplorer/PlanHomeKt$PlanHome$3$1$4$1;->$fraction$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v0}, Lexplorer/PlanHomeKt;->access$PlanHome_Iv8Zu3U$lambda$5(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v0

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v5

    if-lez v0, :cond_2

    goto :goto_0

    :cond_2
    move v6, v7

    :goto_0
    invoke-static {v1, v2, v3, v4, v6}, Lexplorer/PlanHomeKt;->access$PlanHome_Iv8Zu3U$settle(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
