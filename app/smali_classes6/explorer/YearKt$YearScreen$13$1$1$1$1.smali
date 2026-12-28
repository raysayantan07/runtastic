.class final Lexplorer/YearKt$YearScreen$13$1$1$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$13$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$13$1$1$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n1878#2,3:5558\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$13$1$1$1$1\n*L\n436#1:5558,3\n*E\n"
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
    c = "explorer.YearKt$YearScreen$13$1$1$1$1"
    f = "Year.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $entering:Z

.field final synthetic $fresh:Z

.field final synthetic $tickets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;>;"
        }
    .end annotation
.end field

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Ljava/util/List;ZZLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;>;ZZ",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$YearScreen$13$1$1$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->$tickets:Ljava/util/List;

    iput-boolean p2, p0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->$entering:Z

    iput-boolean p3, p0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->$fresh:Z

    const/4 v0, 0x2

    invoke-direct {p0, v0, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 4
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

    new-instance v0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->$tickets:Ljava/util/List;

    iget-boolean v2, p0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->$entering:Z

    iget-boolean v3, p0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->$fresh:Z

    invoke-direct {v0, v1, v2, v3, p2}, Lexplorer/YearKt$YearScreen$13$1$1$1$1;-><init>(Ljava/util/List;ZZLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 435
    iget v1, v0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v1, p1

    .local v1, "$result":Ljava/lang/Object;
    iget-object v2, v0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->L$0:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    .line 436
    .local v2, "$this$coroutineScope":Lkotlinx/coroutines/CoroutineScope;
    iget-object v3, v0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->$tickets:Ljava/util/List;

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    iget-boolean v9, v0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->$entering:Z

    iget-boolean v10, v0, Lexplorer/YearKt$YearScreen$13$1$1$1$1;->$fresh:Z

    const/4 v11, 0x0

    .line 5558
    .local v11, "$i$f$forEachIndexed":I
    const/4 v4, 0x0

    .line 5559
    .local v4, "index$iv":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move v14, v4

    .end local v3    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v4    # "index$iv":I
    .local v14, "index$iv":I
    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .local v3, "item$iv":Ljava/lang/Object;
    add-int/lit8 v19, v14, 0x1

    .end local v14    # "index$iv":I
    .local v19, "index$iv":I
    if-gez v14, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_0
    move-object/from16 v16, v3

    check-cast v16, Landroidx/compose/animation/core/Animatable;

    .end local v3    # "item$iv":Ljava/lang/Object;
    .local v14, "i":I
    .local v16, "motion":Landroidx/compose/animation/core/Animatable;
    const/16 v20, 0x0

    .line 437
    .local v20, "$i$a$-forEachIndexed-YearKt$YearScreen$13$1$1$1$1$1":I
    new-instance v3, Lexplorer/YearKt$YearScreen$13$1$1$1$1$1$1;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v9, :cond_1

    move v15, v5

    goto :goto_1

    :cond_1
    move v15, v4

    .end local v14    # "i":I
    :goto_1
    if-eqz v10, :cond_2

    move/from16 v17, v5

    goto :goto_2

    :cond_2
    move/from16 v17, v4

    .end local v16    # "motion":Landroidx/compose/animation/core/Animatable;
    :goto_2
    const/16 v18, 0x0

    move-object v13, v3

    invoke-direct/range {v13 .. v18}, Lexplorer/YearKt$YearScreen$13$1$1$1$1$1$1;-><init>(IZLandroidx/compose/animation/core/Animatable;ZLkotlin/coroutines/Continuation;)V

    move-object v6, v3

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, v2

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 448
    nop

    .line 5559
    .end local v20    # "$i$a$-forEachIndexed-YearKt$YearScreen$13$1$1$1$1$1":I
    move/from16 v14, v19

    goto :goto_0

    .line 5560
    .end local v19    # "index$iv":I
    .local v14, "index$iv":I
    :cond_3
    nop

    .line 449
    .end local v11    # "$i$f$forEachIndexed":I
    .end local v14    # "index$iv":I
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
