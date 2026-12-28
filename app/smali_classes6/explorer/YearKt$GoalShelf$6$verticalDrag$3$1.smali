.class final Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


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
    c = "explorer.YearKt$GoalShelf$6$verticalDrag$3$1"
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

.field final synthetic $pull$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $px:F

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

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

.field final synthetic $view:Landroid/view/View;

.field final synthetic $yJob$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;"
        }
    .end annotation
.end field

.field synthetic F$0:F

.field label:I


# direct methods
.method constructor <init>(FLandroid/view/View;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Landroid/view/View;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/lang/Integer;",
            "Lexplorer/CardThrow;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$px:F

    iput-object p2, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$view:Landroid/view/View;

    iput-object p3, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p4, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p5, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$pull$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p6, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$grid$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$yJob$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x3

    invoke-direct {p0, v0, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->invoke(Lkotlinx/coroutines/CoroutineScope;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10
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

    new-instance v9, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;

    iget v1, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$px:F

    iget-object v2, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$view:Landroid/view/View;

    iget-object v3, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v4, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$pull$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v6, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$grid$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$yJob$delegate:Landroidx/compose/runtime/MutableState;

    move-object v0, v9

    move-object v8, p3

    invoke-direct/range {v0 .. v8}, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;-><init>(FLandroid/view/View;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    iput p2, v9, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->F$0:F

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v9, v0}, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1167
    iget v0, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->label:I

    packed-switch v0, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .local p1, "$result":Ljava/lang/Object;
    iget v0, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->F$0:F

    .line 1168
    .local v0, "speed":F
    iget-object v1, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$pull$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$194(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v1

    iget v2, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$px:F

    const v3, 0x3dae147b    # 0.085f

    mul-float/2addr v2, v3

    cmpl-float v1, v1, v2

    if-gtz v1, :cond_0

    const v1, 0x44548000    # 850.0f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1

    .line 1169
    :cond_0
    iget-object v1, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$view:Landroid/view/View;

    invoke-static {v1}, Lexplorer/YearKt;->access$actionTap(Landroid/view/View;)V

    .line 1170
    iget-object v1, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    invoke-virtual {v1}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->clear()V

    .line 1171
    iget-object v1, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$grid$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$189(Landroidx/compose/runtime/MutableState;Z)V

    .line 1173
    :cond_1
    iget-object v1, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$yJob$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1$1;

    iget v4, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$px:F

    iget-object v5, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1;->$pull$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v6, 0x0

    invoke-direct {v3, v0, v4, v5, v6}, Lexplorer/YearKt$GoalShelf$6$verticalDrag$3$1$1;-><init>(FFLandroidx/compose/runtime/MutableFloatState;Lkotlin/coroutines/Continuation;)V

    move-object v5, v3

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v2

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$214(Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/Job;)V

    .line 1176
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
