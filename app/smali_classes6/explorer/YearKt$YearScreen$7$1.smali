.class final Lexplorer/YearKt$YearScreen$7$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->YearScreen(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$7$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n295#2,2:5558\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$7$1\n*L\n311#1:5558,2\n*E\n"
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
    c = "explorer.YearKt$YearScreen$7$1"
    f = "Year.kt"
    i = {}
    l = {
        0x13b
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $fold:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $gridMonday:Ljava/time/LocalDate;

.field final synthetic $historyMode:Z

.field final synthetic $previews:Lexplorer/PreviewState;

.field final synthetic $rowCount:I

.field final synthetic $shown:Ljava/time/LocalDate;

.field final synthetic $view:Landroid/view/View;

.field final synthetic $weeks:Landroidx/compose/foundation/lazy/LazyListState;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lexplorer/PreviewState;Ljava/time/LocalDate;Ljava/time/LocalDate;ZLandroidx/compose/animation/core/Animatable;ILandroidx/compose/foundation/lazy/LazyListState;Landroid/view/View;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/PreviewState;",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Z",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;I",
            "Landroidx/compose/foundation/lazy/LazyListState;",
            "Landroid/view/View;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$YearScreen$7$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$7$1;->$previews:Lexplorer/PreviewState;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$7$1;->$shown:Ljava/time/LocalDate;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$7$1;->$gridMonday:Ljava/time/LocalDate;

    iput-boolean p4, p0, Lexplorer/YearKt$YearScreen$7$1;->$historyMode:Z

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$7$1;->$fold:Landroidx/compose/animation/core/Animatable;

    iput p6, p0, Lexplorer/YearKt$YearScreen$7$1;->$rowCount:I

    iput-object p7, p0, Lexplorer/YearKt$YearScreen$7$1;->$weeks:Landroidx/compose/foundation/lazy/LazyListState;

    iput-object p8, p0, Lexplorer/YearKt$YearScreen$7$1;->$view:Landroid/view/View;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11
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

    new-instance v10, Lexplorer/YearKt$YearScreen$7$1;

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$7$1;->$previews:Lexplorer/PreviewState;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$7$1;->$shown:Ljava/time/LocalDate;

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$7$1;->$gridMonday:Ljava/time/LocalDate;

    iget-boolean v4, p0, Lexplorer/YearKt$YearScreen$7$1;->$historyMode:Z

    iget-object v5, p0, Lexplorer/YearKt$YearScreen$7$1;->$fold:Landroidx/compose/animation/core/Animatable;

    iget v6, p0, Lexplorer/YearKt$YearScreen$7$1;->$rowCount:I

    iget-object v7, p0, Lexplorer/YearKt$YearScreen$7$1;->$weeks:Landroidx/compose/foundation/lazy/LazyListState;

    iget-object v8, p0, Lexplorer/YearKt$YearScreen$7$1;->$view:Landroid/view/View;

    move-object v0, v10

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lexplorer/YearKt$YearScreen$7$1;-><init>(Lexplorer/PreviewState;Ljava/time/LocalDate;Ljava/time/LocalDate;ZLandroidx/compose/animation/core/Animatable;ILandroidx/compose/foundation/lazy/LazyListState;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v10, Lexplorer/YearKt$YearScreen$7$1;->L$0:Ljava/lang/Object;

    check-cast v10, Lkotlin/coroutines/Continuation;

    return-object v10
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$7$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$7$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$YearScreen$7$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$YearScreen$7$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 305
    iget v2, v0, Lexplorer/YearKt$YearScreen$7$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    move-object/from16 v1, p1

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_2

    .end local v1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget-object v3, v0, Lexplorer/YearKt$YearScreen$7$1;->L$0:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    .line 306
    .local v3, "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    iget-object v4, v0, Lexplorer/YearKt$YearScreen$7$1;->$previews:Lexplorer/PreviewState;

    const/4 v10, 0x0

    invoke-virtual {v4, v10}, Lexplorer/PreviewState;->setTarget(Lexplorer/PreviewTarget;)V

    .line 307
    sget-object v4, Ljava/time/temporal/ChronoUnit;->WEEKS:Ljava/time/temporal/ChronoUnit;

    iget-object v5, v0, Lexplorer/YearKt$YearScreen$7$1;->$shown:Ljava/time/LocalDate;

    check-cast v5, Ljava/time/temporal/Temporal;

    iget-object v6, v0, Lexplorer/YearKt$YearScreen$7$1;->$gridMonday:Ljava/time/LocalDate;

    check-cast v6, Ljava/time/temporal/Temporal;

    invoke-virtual {v4, v5, v6}, Ljava/time/temporal/ChronoUnit;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)J

    move-result-wide v4

    long-to-int v4, v4

    .line 308
    .local v4, "target":I
    iget-boolean v5, v0, Lexplorer/YearKt$YearScreen$7$1;->$historyMode:Z

    const/4 v11, 0x0

    if-nez v5, :cond_0

    iget-object v5, v0, Lexplorer/YearKt$YearScreen$7$1;->$fold:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v5}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    cmpl-float v5, v5, v11

    if-lez v5, :cond_8

    .line 309
    :cond_0
    iget v5, v0, Lexplorer/YearKt$YearScreen$7$1;->$rowCount:I

    const/4 v12, 0x1

    sub-int/2addr v5, v12

    const/4 v13, 0x0

    invoke-static {v4, v13, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v14

    .line 310
    .end local v4    # "target":I
    .local v14, "index":I
    iget-object v4, v0, Lexplorer/YearKt$YearScreen$7$1;->$weeks:Landroidx/compose/foundation/lazy/LazyListState;

    invoke-virtual {v4}, Landroidx/compose/foundation/lazy/LazyListState;->getLayoutInfo()Landroidx/compose/foundation/lazy/LazyListLayoutInfo;

    move-result-object v4

    .line 311
    .local v4, "layout":Landroidx/compose/foundation/lazy/LazyListLayoutInfo;
    invoke-interface {v4}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getVisibleItemsInfo()Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 5558
    .local v6, "$i$f$firstOrNull":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    .end local v5    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    :cond_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v8, v5

    check-cast v8, Landroidx/compose/foundation/lazy/LazyListItemInfo;

    .local v8, "it":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    const/4 v9, 0x0

    .line 311
    .local v9, "$i$a$-firstOrNull-YearKt$YearScreen$7$1$item$1":I
    invoke-interface {v8}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getIndex()I

    move-result v15

    if-ne v15, v14, :cond_2

    move v8, v12

    goto :goto_0

    :cond_2
    move v8, v13

    .line 5558
    .end local v8    # "it":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    .end local v9    # "$i$a$-firstOrNull-YearKt$YearScreen$7$1$item$1":I
    :goto_0
    if-eqz v8, :cond_1

    goto :goto_1

    .line 5559
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_3
    move-object v5, v10

    .line 311
    .end local v6    # "$i$f$firstOrNull":I
    :goto_1
    check-cast v5, Landroidx/compose/foundation/lazy/LazyListItemInfo;

    .line 312
    .local v5, "item":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    if-eqz v5, :cond_4

    invoke-interface {v5}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getOffset()I

    move-result v6

    if-ltz v6, :cond_4

    invoke-interface {v5}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getOffset()I

    move-result v6

    invoke-interface {v5}, Landroidx/compose/foundation/lazy/LazyListItemInfo;->getSize()I

    move-result v7

    add-int/2addr v6, v7

    invoke-interface {v4}, Landroidx/compose/foundation/lazy/LazyListLayoutInfo;->getViewportEndOffset()I

    move-result v7

    if-le v6, v7, :cond_5

    .line 313
    .end local v4    # "layout":Landroidx/compose/foundation/lazy/LazyListLayoutInfo;
    .end local v5    # "item":Landroidx/compose/foundation/lazy/LazyListItemInfo;
    :cond_4
    new-instance v4, Lexplorer/YearKt$YearScreen$7$1$1;

    iget-object v5, v0, Lexplorer/YearKt$YearScreen$7$1;->$weeks:Landroidx/compose/foundation/lazy/LazyListState;

    invoke-direct {v4, v5, v14, v10}, Lexplorer/YearKt$YearScreen$7$1$1;-><init>(Landroidx/compose/foundation/lazy/LazyListState;ILkotlin/coroutines/Continuation;)V

    move-object v7, v4

    check-cast v7, Lkotlin/jvm/functions/Function2;

    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v4, v3

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 314
    .end local v3    # "$this$LaunchedEffect":Lkotlinx/coroutines/CoroutineScope;
    .end local v14    # "index":I
    :cond_5
    iget-object v3, v0, Lexplorer/YearKt$YearScreen$7$1;->$view:Landroid/view/View;

    invoke-static {v3}, Lexplorer/YearKt;->access$selectionTick(Landroid/view/View;)V

    .line 315
    iget-object v14, v0, Lexplorer/YearKt$YearScreen$7$1;->$fold:Landroidx/compose/animation/core/Animatable;

    iget-boolean v3, v0, Lexplorer/YearKt$YearScreen$7$1;->$historyMode:Z

    if-eqz v3, :cond_6

    const/high16 v11, 0x3f800000    # 1.0f

    :cond_6
    invoke-static {v11}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v15

    invoke-static {}, Landroidx/compose/animation/core/EasingKt;->getLinearEasing()Landroidx/compose/animation/core/Easing;

    move-result-object v3

    const/4 v4, 0x2

    const/16 v5, 0x24e

    invoke-static {v5, v13, v3, v4, v10}, Landroidx/compose/animation/core/AnimationSpecKt;->tween$default(IILandroidx/compose/animation/core/Easing;ILjava/lang/Object;)Landroidx/compose/animation/core/TweenSpec;

    move-result-object v3

    move-object/from16 v16, v3

    check-cast v16, Landroidx/compose/animation/core/AnimationSpec;

    move-object/from16 v19, v0

    check-cast v19, Lkotlin/coroutines/Continuation;

    iput v12, v0, Lexplorer/YearKt$YearScreen$7$1;->label:I

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0xc

    const/16 v21, 0x0

    invoke-static/range {v14 .. v21}, Landroidx/compose/animation/core/Animatable;->animateTo$default(Landroidx/compose/animation/core/Animatable;Ljava/lang/Object;Landroidx/compose/animation/core/AnimationSpec;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_7

    .line 305
    return-object v1

    .line 315
    :cond_7
    move-object v1, v2

    .line 317
    .end local v2    # "$result":Ljava/lang/Object;
    .restart local v1    # "$result":Ljava/lang/Object;
    :goto_2
    move-object v2, v1

    .end local v1    # "$result":Ljava/lang/Object;
    .restart local v2    # "$result":Ljava/lang/Object;
    :cond_8
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
