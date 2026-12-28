.class final Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;
.super Ljava/lang/Object;
.source "PlanHome.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanHomeKt$PlanCalendar$7;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/foundation/layout/ColumnScope;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlanHome.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlanHome.kt\nexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,787:1\n1563#2:788\n1634#2,3:789\n1247#3,6:792\n*S KotlinDebug\n*F\n+ 1 PlanHome.kt\nexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3\n*L\n290#1:788\n290#1:789,3\n292#1:792,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $menu$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $origin:Ljava/time/YearMonth;

.field final synthetic $pager:Landroidx/compose/foundation/pager/PagerState;

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public static synthetic $r8$lambda$TMWi5mf75JgVxwGUEhC3ErWHzfc(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/foundation/pager/PagerState;Ljava/time/YearMonth;Ljava/time/YearMonth;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->invoke$lambda$2$lambda$1(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/foundation/pager/PagerState;Ljava/time/YearMonth;Ljava/time/YearMonth;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/pager/PagerState;Ljava/time/YearMonth;Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/foundation/pager/PagerState;",
            "Ljava/time/YearMonth;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->$pager:Landroidx/compose/foundation/pager/PagerState;

    iput-object p3, p0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->$origin:Ljava/time/YearMonth;

    iput-object p4, p0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->$menu$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$2$lambda$1(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/foundation/pager/PagerState;Ljava/time/YearMonth;Ljava/time/YearMonth;)Lkotlin/Unit;
    .locals 8
    .param p0, "$scope"    # Lkotlinx/coroutines/CoroutineScope;
    .param p1, "$menu$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p2, "$pager"    # Landroidx/compose/foundation/pager/PagerState;
    .param p3, "$origin"    # Ljava/time/YearMonth;
    .param p4, "$m"    # Ljava/time/YearMonth;

    .line 292
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lexplorer/PlanHomeKt;->access$PlanCalendar_942rkJo$lambda$38(Landroidx/compose/runtime/MutableState;Z)V

    new-instance v0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3$3$1$1;

    const/4 v1, 0x0

    invoke-direct {v0, p2, p3, p4, v1}, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3$3$1$1;-><init>(Landroidx/compose/foundation/pager/PagerState;Ljava/time/YearMonth;Ljava/time/YearMonth;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p0

    .end local p0    # "$scope":Lkotlinx/coroutines/CoroutineScope;
    .local v2, "$scope":Lkotlinx/coroutines/CoroutineScope;
    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;

    .line 289
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 18
    .param p1, "$this$DropdownMenu"    # Landroidx/compose/foundation/layout/ColumnScope;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v10, p2

    move/from16 v13, p3

    const-string v1, "$this$DropdownMenu"

    move-object/from16 v14, p1

    invoke-static {v14, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "C*290@13912L74,291@14024L127,289@13861L291:PlanHome.kt#vwezlt"

    invoke-static {v10, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v13, 0x11

    const/16 v2, 0x10

    if-ne v1, v2, :cond_1

    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 290
    :cond_0
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_5

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "explorer.PlanCalendar.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (PlanHome.kt:289)"

    const v3, -0x51386452

    invoke-static {v3, v13, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 290
    :cond_2
    new-instance v1, Lkotlin/ranges/LongRange;

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0xb

    invoke-direct {v1, v2, v3, v4, v5}, Lkotlin/ranges/LongRange;-><init>(JJ)V

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map\\1":Ljava/lang/Iterable;
    iget-object v2, v0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->$origin:Ljava/time/YearMonth;

    const/4 v3, 0x0

    .line 788
    .local v3, "$i$f$map\\1\\290":I
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v1, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination\\2":Ljava/util/Collection;
    move-object v5, v1

    .local v5, "$this$mapTo\\2":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 789
    .local v6, "$i$f$mapTo\\2\\788":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    move-object v8, v7

    check-cast v8, Lkotlin/collections/LongIterator;

    invoke-virtual {v8}, Lkotlin/collections/LongIterator;->nextLong()J

    move-result-wide v8

    .line 790
    .local v8, "item\\2":J
    move-wide v11, v8

    .local v11, "it\\3":J
    const/4 v15, 0x0

    .line 290
    .local v15, "$i$a$-map-PlanHomeKt$PlanCalendar$7$1$1$1$3$1\\3\\790\\0":I
    invoke-virtual {v2, v11, v12}, Ljava/time/YearMonth;->minusMonths(J)Ljava/time/YearMonth;

    move-result-object v11

    .line 790
    .end local v11    # "it\\3":J
    .end local v15    # "$i$a$-map-PlanHomeKt$PlanCalendar$7$1$1$1$3$1\\3\\790\\0":I
    invoke-interface {v4, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 791
    .end local v8    # "item\\2":J
    :cond_3
    nop

    .end local v4    # "destination\\2":Ljava/util/Collection;
    .end local v5    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapTo\\2\\788":I
    move-object v2, v4

    check-cast v2, Ljava/util/List;

    .line 788
    nop

    .line 290
    .end local v1    # "$this$map\\1":Ljava/lang/Iterable;
    .end local v3    # "$i$f$map\\1\\290":I
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Ljava/time/YearMonth;

    .line 291
    .local v7, "m":Ljava/time/YearMonth;
    new-instance v1, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3$2;

    invoke-direct {v1, v7}, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3$2;-><init>(Ljava/time/YearMonth;)V

    const/16 v2, 0x36

    const v3, 0x16f15abc

    const/4 v4, 0x1

    invoke-static {v3, v4, v1, v10, v2}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function2;

    const v2, -0x48fade91

    invoke-interface {v10, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v2, "CC(remember):PlanHome.kt#9igjgp"

    invoke-static {v10, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v2, v0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-interface {v10, v2}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    iget-object v3, v0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->$pager:Landroidx/compose/foundation/pager/PagerState;

    invoke-interface {v10, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    iget-object v3, v0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->$origin:Ljava/time/YearMonth;

    invoke-interface {v10, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    invoke-interface {v10, v7}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v2, v3

    .line 292
    iget-object v3, v0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, v0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->$menu$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->$pager:Landroidx/compose/foundation/pager/PagerState;

    iget-object v6, v0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3;->$origin:Ljava/time/YearMonth;

    move v8, v2

    .local v8, "invalid\\4":Z
    move-object/from16 v9, p2

    .local v9, "$this$cache\\4":Landroidx/compose/runtime/Composer;
    const/4 v11, 0x0

    .line 792
    .local v11, "$i$f$cache\\4\\292":I
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v12

    .local v12, "it\\4":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 793
    .local v16, "$i$a$-let-ComposerKt$cache$1\\5\\792\\4":I
    if-nez v8, :cond_5

    sget-object v2, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v2}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v2

    if-ne v12, v2, :cond_4

    goto :goto_3

    .line 797
    :cond_4
    move-object/from16 v17, v7

    goto :goto_4

    .line 794
    :cond_5
    :goto_3
    const/16 v17, 0x0

    .line 292
    .local v17, "$i$a$-cache-PlanHomeKt$PlanCalendar$7$1$1$1$3$3\\6\\794\\0":I
    new-instance v2, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3$$ExternalSyntheticLambda0;

    invoke-direct/range {v2 .. v7}, Lexplorer/PlanHomeKt$PlanCalendar$7$1$1$1$3$$ExternalSyntheticLambda0;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/foundation/pager/PagerState;Ljava/time/YearMonth;Ljava/time/YearMonth;)V

    .line 794
    move-object/from16 v17, v7

    .line 795
    .end local v7    # "m":Ljava/time/YearMonth;
    .local v2, "value\\5":Ljava/lang/Object;
    .local v17, "m":Ljava/time/YearMonth;
    invoke-interface {v9, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 796
    move-object v12, v2

    .line 792
    .end local v2    # "value\\5":Ljava/lang/Object;
    .end local v12    # "it\\4":Ljava/lang/Object;
    .end local v16    # "$i$a$-let-ComposerKt$cache$1\\5\\792\\4":I
    :goto_4
    nop

    .line 292
    .end local v8    # "invalid\\4":Z
    .end local v9    # "$this$cache\\4":Landroidx/compose/runtime/Composer;
    .end local v11    # "$i$f$cache\\4\\292":I
    move-object v2, v12

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 290
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v11, 0x6

    const/16 v12, 0x1fc

    invoke-static/range {v1 .. v12}, Landroidx/compose/material3/AndroidMenu_androidKt;->DropdownMenuItem(Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/MenuItemColors;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;II)V

    move-object/from16 v10, p2

    .end local v17    # "m":Ljava/time/YearMonth;
    goto/16 :goto_2

    :cond_6
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 293
    :cond_7
    :goto_5
    return-void
.end method
