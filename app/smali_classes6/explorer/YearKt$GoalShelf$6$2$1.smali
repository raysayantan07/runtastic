.class final Lexplorer/YearKt$GoalShelf$6$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$GoalShelf$6;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
    c = "explorer.YearKt$GoalShelf$6$2$1"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $grid$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $lastRow:I

.field final synthetic $pitchPx:F

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $scroll:Landroidx/compose/foundation/ScrollState;

.field final synthetic $scrolling:Z

.field label:I


# direct methods
.method constructor <init>(ZLandroidx/compose/foundation/ScrollState;FILkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Landroidx/compose/foundation/ScrollState;",
            "FI",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$GoalShelf$6$2$1;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$scrolling:Z

    iput-object p2, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    iput p3, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$pitchPx:F

    iput p4, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$lastRow:I

    iput-object p5, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p6, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$grid$delegate:Landroidx/compose/runtime/MutableState;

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

    new-instance v8, Lexplorer/YearKt$GoalShelf$6$2$1;

    iget-boolean v1, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$scrolling:Z

    iget-object v2, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    iget v3, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$pitchPx:F

    iget v4, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$lastRow:I

    iget-object v5, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v6, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$grid$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lexplorer/YearKt$GoalShelf$6$2$1;-><init>(ZLandroidx/compose/foundation/ScrollState;FILkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v8, Lkotlin/coroutines/Continuation;

    return-object v8
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$GoalShelf$6$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$GoalShelf$6$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$GoalShelf$6$2$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$GoalShelf$6$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1192
    iget v0, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1193
    .local p1, "$result":Ljava/lang/Object;
    iget-object v0, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$grid$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$188(Landroidx/compose/runtime/MutableState;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$scrolling:Z

    if-nez v0, :cond_0

    .line 1194
    iget-object v0, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v0}, Landroidx/compose/foundation/ScrollState;->getValue()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$pitchPx:F

    div-float/2addr v0, v1

    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    const/4 v1, 0x0

    iget v2, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$lastRow:I

    invoke-static {v0, v1, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 1195
    .local v0, "row":I
    int-to-float v1, v0

    iget v2, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$pitchPx:F

    mul-float/2addr v1, v2

    invoke-static {v1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v1

    iget-object v2, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v2}, Landroidx/compose/foundation/ScrollState;->getMaxValue()I

    move-result v2

    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v0

    .line 1196
    .local v0, "target":I
    iget-object v1, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v1}, Landroidx/compose/foundation/ScrollState;->getValue()I

    move-result v1

    if-eq v0, v1, :cond_0

    iget-object v2, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lexplorer/YearKt$GoalShelf$6$2$1$1;

    iget-object v3, p0, Lexplorer/YearKt$GoalShelf$6$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    const/4 v4, 0x0

    invoke-direct {v1, v3, v0, v4}, Lexplorer/YearKt$GoalShelf$6$2$1$1;-><init>(Landroidx/compose/foundation/ScrollState;ILkotlin/coroutines/Continuation;)V

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 1200
    .end local v0    # "target":I
    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
