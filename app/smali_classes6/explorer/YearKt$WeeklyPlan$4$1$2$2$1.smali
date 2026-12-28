.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4$1$2;->invoke(Landroidx/compose/foundation/pager/PagerScope;ILandroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$1$2$2$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n1#2:5558\n123#3:5559\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$1$2$2$1\n*L\n2075#1:5559\n*E\n"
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
    c = "explorer.YearKt$WeeklyPlan$4$1$2$2$1"
    f = "Year.kt"
    i = {}
    l = {
        0x819,
        0x81b
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $density:Landroidx/compose/ui/unit/Density;

.field final synthetic $fractions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $lineHeight:F

.field final synthetic $minimum:F

.field final synthetic $open$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $overflow:Z

.field final synthetic $scroll:Landroidx/compose/foundation/ScrollState;

.field label:I


# direct methods
.method constructor <init>(ZLandroidx/compose/foundation/ScrollState;Landroidx/compose/ui/unit/Density;Landroidx/compose/runtime/MutableIntState;FLjava/util/List;FLkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Landroidx/compose/foundation/ScrollState;",
            "Landroidx/compose/ui/unit/Density;",
            "Landroidx/compose/runtime/MutableIntState;",
            "F",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;F",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;",
            ">;)V"
        }
    .end annotation

    iput-boolean p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$overflow:Z

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$density:Landroidx/compose/ui/unit/Density;

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$open$delegate:Landroidx/compose/runtime/MutableIntState;

    iput p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$minimum:F

    iput-object p6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$fractions:Ljava/util/List;

    iput p7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$lineHeight:F

    const/4 v0, 0x2

    invoke-direct {p0, v0, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10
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

    new-instance v9, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;

    iget-boolean v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$overflow:Z

    iget-object v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    iget-object v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$density:Landroidx/compose/ui/unit/Density;

    iget-object v4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$open$delegate:Landroidx/compose/runtime/MutableIntState;

    iget v5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$minimum:F

    iget-object v6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$fractions:Ljava/util/List;

    iget v7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$lineHeight:F

    move-object v0, v9

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;-><init>(ZLandroidx/compose/foundation/ScrollState;Landroidx/compose/ui/unit/Density;Landroidx/compose/runtime/MutableIntState;FLjava/util/List;FLkotlin/coroutines/Continuation;)V

    check-cast v9, Lkotlin/coroutines/Continuation;

    return-object v9
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 2071
    iget v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->label:I

    const/4 v2, 0x1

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
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2072
    .restart local p1    # "$result":Ljava/lang/Object;
    iget-boolean v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$overflow:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$open$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$7(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    if-ltz v1, :cond_3

    .line 2073
    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->label:I

    const-wide/16 v3, 0xb4

    invoke-static {v3, v4, v1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 2071
    return-object v0

    .line 2074
    :cond_0
    :goto_0
    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$open$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$7(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    const/4 v3, 0x0

    invoke-static {v3, v1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    iget v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$minimum:F

    iget-object v4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$fractions:Ljava/util/List;

    iget v5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$lineHeight:F

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v6, 0x0

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_1

    move-object v8, v1

    check-cast v8, Lkotlin/collections/IntIterator;

    invoke-virtual {v8}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v8

    .line 5558
    .local v8, "it":I
    const/4 v9, 0x0

    .line 2074
    .local v9, "$i$a$-sumOfDouble-YearKt$WeeklyPlan$4$1$2$2$1$before$1":I
    int-to-float v10, v2

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->floatValue()F

    move-result v11

    sub-float/2addr v10, v11

    mul-float/2addr v10, v3

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->floatValue()F

    move-result v11

    mul-float/2addr v11, v5

    add-float/2addr v10, v11

    float-to-double v8, v10

    .end local v8    # "it":I
    .end local v9    # "$i$a$-sumOfDouble-YearKt$WeeklyPlan$4$1$2$2$1$before$1":I
    add-double/2addr v6, v8

    goto :goto_1

    :cond_1
    move-wide v1, v6

    .line 2075
    .local v1, "before":D
    iget-object v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    iget-object v4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->$density:Landroidx/compose/ui/unit/Density;

    .line 5558
    .local v4, "$this$invokeSuspend_u24lambda_u241":Landroidx/compose/ui/unit/Density;
    const/4 v5, 0x0

    .line 2075
    .local v5, "$i$a$-with-YearKt$WeeklyPlan$4$1$2$2$1$1":I
    double-to-float v1, v1

    .local v1, "$this$dp$iv":F
    const/4 v2, 0x0

    .line 5559
    .local v2, "$i$f$getDp":I
    invoke-static {v1}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 2075
    .end local v1    # "$this$dp$iv":F
    .end local v2    # "$i$f$getDp":I
    invoke-interface {v4, v1}, Landroidx/compose/ui/unit/Density;->roundToPx-0680j_4(F)I

    move-result v1

    .end local v4    # "$this$invokeSuspend_u24lambda_u241":Landroidx/compose/ui/unit/Density;
    .end local v5    # "$i$a$-with-YearKt$WeeklyPlan$4$1$2$2$1$1":I
    const/high16 v2, 0x435c0000    # 220.0f

    const/4 v4, 0x4

    const v5, 0x3f6b851f    # 0.92f

    const/4 v6, 0x0

    invoke-static {v5, v2, v6, v4, v6}, Landroidx/compose/animation/core/AnimationSpecKt;->spring$default(FFLjava/lang/Object;ILjava/lang/Object;)Landroidx/compose/animation/core/SpringSpec;

    move-result-object v2

    check-cast v2, Landroidx/compose/animation/core/AnimationSpec;

    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    const/4 v5, 0x2

    iput v5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$2$1;->label:I

    invoke-virtual {v3, v1, v2, v4}, Landroidx/compose/foundation/ScrollState;->animateScrollTo(ILandroidx/compose/animation/core/AnimationSpec;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    .line 2071
    return-object v0

    .line 2077
    :cond_2
    :goto_2
    nop

    :cond_3
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
