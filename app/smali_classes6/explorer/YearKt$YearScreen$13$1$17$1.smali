.class final Lexplorer/YearKt$YearScreen$13$1$17$1;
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
    c = "explorer.YearKt$YearScreen$13$1$17$1"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $active:I

.field final synthetic $book:Lexplorer/GoalBook;

.field final synthetic $drag:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $expanded$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $kick$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $races:Lexplorer/RaceBook;

.field final synthetic $threshold:F

.field final synthetic $view:Landroid/view/View;

.field synthetic F$0:F

.field label:I


# direct methods
.method constructor <init>(FLandroidx/compose/runtime/MutableFloatState;ILexplorer/RaceBook;Lexplorer/GoalBook;Landroid/view/View;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Landroidx/compose/runtime/MutableFloatState;",
            "I",
            "Lexplorer/RaceBook;",
            "Lexplorer/GoalBook;",
            "Landroid/view/View;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$YearScreen$13$1$17$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$threshold:F

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$drag:Landroidx/compose/runtime/MutableFloatState;

    iput p3, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$active:I

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$races:Lexplorer/RaceBook;

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$book:Lexplorer/GoalBook;

    iput-object p6, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$view:Landroid/view/View;

    iput-object p7, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$kick$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p8, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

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

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/YearKt$YearScreen$13$1$17$1;->invoke(Lkotlinx/coroutines/CoroutineScope;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    new-instance v10, Lexplorer/YearKt$YearScreen$13$1$17$1;

    iget v1, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$threshold:F

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$drag:Landroidx/compose/runtime/MutableFloatState;

    iget v3, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$active:I

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$races:Lexplorer/RaceBook;

    iget-object v5, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$book:Lexplorer/GoalBook;

    iget-object v6, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$view:Landroid/view/View;

    iget-object v7, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$kick$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v8, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v10

    move-object v9, p3

    invoke-direct/range {v0 .. v9}, Lexplorer/YearKt$YearScreen$13$1$17$1;-><init>(FLandroidx/compose/runtime/MutableFloatState;ILexplorer/RaceBook;Lexplorer/GoalBook;Landroid/view/View;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    iput p2, v10, Lexplorer/YearKt$YearScreen$13$1$17$1;->F$0:F

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v10, v0}, Lexplorer/YearKt$YearScreen$13$1$17$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 665
    iget v0, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .local p1, "$result":Ljava/lang/Object;
    iget v0, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->F$0:F

    .line 666
    .local v0, "speed":F
    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$kick$delegate:Landroidx/compose/runtime/MutableFloatState;

    neg-float v2, v0

    iget v3, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$threshold:F

    div-float/2addr v2, v3

    const/16 v3, 0x12

    int-to-float v3, v3

    div-float/2addr v2, v3

    const/high16 v3, -0x3f800000    # -4.0f

    const/high16 v4, 0x40800000    # 4.0f

    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$YearScreen$lambda$103(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 667
    invoke-static {v0}, Lexplorer/FooterDrag;->release(F)I
    move-result v1
    const/4 v2, 0x2
    if-eq v1, v2, :oldFooter
    if-eqz v1, :cond_6
    if-ltz v1, :cond_1
    goto :cond_2

    :oldFooter
    const/high16 v1, -0x3c060000    # -500.0f

    cmpg-float v1, v0, v1

    if-ltz v1, :cond_2

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$drag:Landroidx/compose/runtime/MutableFloatState;

    invoke-interface {v1}, Landroidx/compose/runtime/MutableFloatState;->getFloatValue()F

    move-result v1

    iget v2, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$threshold:F

    neg-float v2, v2

    cmpg-float v1, v1, v2

    if-gez v1, :cond_0

    goto :goto_0

    .line 668
    :cond_0
    const/high16 v1, 0x43fa0000    # 500.0f

    cmpl-float v1, v0, v1

    if-gtz v1, :cond_1

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$drag:Landroidx/compose/runtime/MutableFloatState;

    invoke-interface {v1}, Landroidx/compose/runtime/MutableFloatState;->getFloatValue()F

    move-result v1

    iget v2, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$threshold:F

    cmpl-float v1, v1, v2

    if-lez v1, :cond_6

    .end local v0    # "speed":F
    :cond_1
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$YearScreen$lambda$100(Landroidx/compose/runtime/MutableState;Z)V

    goto :goto_1

    .line 667
    :cond_2
    :goto_0
    iget v0, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$active:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-ne v0, v1, :cond_3

    invoke-static {}, Lexplorer/Achievements;->yearlySummary()Z
    move-result v0
    if-nez v0, :goto_1

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$races:Lexplorer/RaceBook;

    invoke-virtual {v0, v2}, Lexplorer/RaceBook;->setSummary(Z)V

    goto :goto_1

    :cond_3
    iget v0, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$active:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$book:Lexplorer/GoalBook;

    invoke-virtual {v0}, Lexplorer/GoalBook;->getItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$book:Lexplorer/GoalBook;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Lexplorer/GoalBook;->open(I)V

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lexplorer/YearKt;->access$YearScreen$lambda$99(Landroidx/compose/runtime/MutableState;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$view:Landroid/view/View;

    invoke-static {v0}, Lexplorer/YearKt;->access$actionTap(Landroid/view/View;)V

    :cond_5
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$17$1;->$expanded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v2}, Lexplorer/YearKt;->access$YearScreen$lambda$100(Landroidx/compose/runtime/MutableState;Z)V

    .line 669
    :cond_6
    :goto_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
