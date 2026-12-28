.class final Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;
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
    c = "explorer.YearKt$GoalShelf$6$horizontal$3$1"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $book:Lexplorer/GoalBook;

.field final synthetic $count:I

.field final synthetic $dx$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $landing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $liftDepth$delegate:Landroidx/compose/runtime/MutableFloatState;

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

.field final synthetic $twist$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $view:Landroid/view/View;

.field final synthetic $xJob$delegate:Landroidx/compose/runtime/MutableState;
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
.method constructor <init>(IFLkotlinx/coroutines/CoroutineScope;Lexplorer/GoalBook;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroid/view/View;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IF",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lexplorer/GoalBook;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/lang/Integer;",
            "Lexplorer/CardThrow;",
            ">;",
            "Landroid/view/View;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$count:I

    iput p2, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$px:F

    iput-object p3, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$book:Lexplorer/GoalBook;

    iput-object p5, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p6, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$view:Landroid/view/View;

    iput-object p7, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$dx$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p8, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$xJob$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$landing$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p10, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$liftDepth$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p11, p0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$twist$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x3

    invoke-direct {p0, v0, p12}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->invoke(Lkotlinx/coroutines/CoroutineScope;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 15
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

    move-object v0, p0

    new-instance v14, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;

    iget v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$count:I

    iget v3, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$px:F

    iget-object v4, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$book:Lexplorer/GoalBook;

    iget-object v6, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v7, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$view:Landroid/view/View;

    iget-object v8, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$dx$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v9, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$xJob$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$landing$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$liftDepth$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v12, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$twist$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object v1, v14

    move-object/from16 v13, p3

    invoke-direct/range {v1 .. v13}, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;-><init>(IFLkotlinx/coroutines/CoroutineScope;Lexplorer/GoalBook;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroid/view/View;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Lkotlin/coroutines/Continuation;)V

    move/from16 v1, p2

    iput v1, v14, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->F$0:F

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v14, v2}, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1124
    iget v1, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v1, p1

    .local v1, "$result":Ljava/lang/Object;
    iget v11, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->F$0:F

    .line 1125
    .local v11, "speed":F
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$dx$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v2}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$191(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v2

    const/high16 v3, 0x3e000000    # 0.125f

    mul-float/2addr v3, v11

    add-float v12, v2, v3

    .line 1126
    .local v12, "projected":F
    iget v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$count:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v2, v4, :cond_2

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v5, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$px:F

    const v6, 0x3e8a3d71    # 0.27f

    mul-float/2addr v5, v6

    cmpg-float v2, v2, v5

    if-gtz v2, :cond_0

    goto/16 :goto_0

    .line 1129
    :cond_0
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$dx$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v2}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$191(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v13

    .line 1130
    .local v13, "start":F
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$book:Lexplorer/GoalBook;

    invoke-virtual {v2}, Lexplorer/GoalBook;->getFront()I

    move-result v2

    iget v5, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$count:I

    sub-int/2addr v5, v4

    const/4 v6, 0x0

    invoke-static {v2, v6, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v14

    .line 1131
    .local v14, "card":I
    add-int/lit8 v2, v14, 0x1

    iget v5, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$count:I

    rem-int v15, v2, v5

    .line 1132
    .local v15, "next":I
    new-instance v2, Lexplorer/CardThrow;

    invoke-direct {v2, v13}, Lexplorer/CardThrow;-><init>(F)V

    move-object v10, v2

    .local v10, "toss":Lexplorer/CardThrow;
    invoke-static {v14}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    .line 1133
    iget-object v5, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5, v2, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1134
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    invoke-static {v15}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1135
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$landing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$204(Landroidx/compose/runtime/MutableState;)Lkotlinx/coroutines/Job;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-static {v2, v3, v4, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 1136
    :cond_1
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$liftDepth$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v3

    iget v4, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$px:F

    div-float/2addr v3, v4

    const/high16 v4, 0x3fc00000    # 1.5f

    mul-float/2addr v3, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v3

    sub-float/2addr v4, v3

    invoke-static {v2, v4}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$199(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 1137
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$twist$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$202(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 1138
    invoke-static {v11}, Ljava/lang/Math;->abs(F)F

    move-result v2

    iget v4, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$px:F

    div-float/2addr v2, v4

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v16

    .line 1139
    .local v16, "impulse":F
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$landing$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v17, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$2;

    iget-object v7, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$liftDepth$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v8, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$twist$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/16 v18, 0x0

    move-object/from16 v4, v17

    move v5, v12

    move/from16 v6, v16

    move-object/from16 v19, v9

    move-object/from16 v9, v18

    invoke-direct/range {v4 .. v9}, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$2;-><init>(FFLandroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v7, v17

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v4, v19

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v4

    invoke-static {v2, v4}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$205(Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/Job;)V

    .line 1145
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$book:Lexplorer/GoalBook;

    invoke-virtual {v2, v15}, Lexplorer/GoalBook;->setFront(I)V

    .line 1146
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$dx$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v2, v3}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$192(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 1147
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$view:Landroid/view/View;

    invoke-static {v2}, Lexplorer/YearKt;->access$selectionTick(Landroid/view/View;)V

    .line 1148
    iget-object v9, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v17, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;

    iget v5, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$px:F

    iget-object v7, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$throws:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    move-object/from16 v2, v17

    move v3, v12

    move v4, v13

    move v6, v11

    move v8, v14

    move-object/from16 v19, v9

    move-object v9, v10

    move-object/from16 v20, v10

    .end local v10    # "toss":Lexplorer/CardThrow;
    .local v20, "toss":Lexplorer/CardThrow;
    move-object/from16 v10, v18

    invoke-direct/range {v2 .. v10}, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$3;-><init>(FFFFLandroidx/compose/runtime/snapshots/SnapshotStateMap;ILexplorer/CardThrow;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v6, v17

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v3, v19

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_1

    .line 1127
    .end local v12    # "projected":F
    .end local v13    # "start":F
    .end local v14    # "card":I
    .end local v15    # "next":I
    .end local v16    # "impulse":F
    .end local v20    # "toss":Lexplorer/CardThrow;
    :cond_2
    :goto_0
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$xJob$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v5, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$1;

    iget-object v6, v0, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1;->$dx$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-direct {v5, v11, v6, v3}, Lexplorer/YearKt$GoalShelf$6$horizontal$3$1$1;-><init>(FLandroidx/compose/runtime/MutableFloatState;Lkotlin/coroutines/Continuation;)V

    move-object v7, v5

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v3

    invoke-static {v2, v3}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$211(Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/Job;)V

    .line 1163
    .end local v11    # "speed":F
    :goto_1
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
