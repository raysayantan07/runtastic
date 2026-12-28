.class final Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$13$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
        "velocity",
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
    c = "explorer.YearKt$YearScreen$13$1$13$2$7$1"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $departing$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $page$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $pageWidth:F

.field final synthetic $periodJob$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $today$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $view:Landroid/view/View;

.field synthetic F$0:F

.field label:I


# direct methods
.method constructor <init>(FLandroidx/compose/runtime/MutableFloatState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroid/view/View;Lkotlin/coroutines/Continuation;)V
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
            "Ljava/time/LocalDate;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroid/view/View;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$pageWidth:F

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$periodJob$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$page$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p7, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$departing$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p8, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$view:Landroid/view/View;

    const/4 v0, 0x3

    invoke-direct {p0, v0, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->invoke(Lkotlinx/coroutines/CoroutineScope;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11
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

    new-instance v10, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;

    iget v1, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$pageWidth:F

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$periodJob$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$page$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v7, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$departing$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v8, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$view:Landroid/view/View;

    move-object v0, v10

    move-object v9, p3

    invoke-direct/range {v0 .. v9}, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;-><init>(FLandroidx/compose/runtime/MutableFloatState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    iput p2, v10, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->F$0:F

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v10, v0}, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 621
    iget v0, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .local p1, "$result":Ljava/lang/Object;
    iget v0, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->F$0:F

    .line 622
    .local v0, "velocity":F
    neg-float v1, v0

    iget v2, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$pageWidth:F

    div-float/2addr v1, v2

    .line 623
    .local v1, "v":F
    iget-object v3, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$periodJob$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$page$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v7, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$departing$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v8, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v9, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$view:Landroid/view/View;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$7$1;->$cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v2}, Lexplorer/YearKt$YearScreen$13$1;->access$invoke$lambda$25(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v2

    const/high16 v10, -0x3fa00000    # -3.5f

    const/high16 v11, 0x40600000    # 3.5f

    invoke-static {v1, v10, v11}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v10

    const v11, 0x3e23d70a    # 0.16f

    mul-float/2addr v10, v11

    add-float/2addr v2, v10

    invoke-static {v2}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v10

    move v11, v1

    invoke-static/range {v3 .. v11}, Lexplorer/YearKt$YearScreen$13$1;->access$invoke$lambda$115$movePeriod(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;IF)V

    .line 624
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
