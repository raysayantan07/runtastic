.class final Lexplorer/YearKt$Recovery$5$3$3$2;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$Recovery$5$3$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/foundation/layout/ColumnScope;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$Recovery$5$3$3$2\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,5557:1\n1563#2:5558\n1634#2,3:5559\n1247#3,6:5562\n1247#3,6:5568\n1247#3,6:5574\n1247#3,6:5580\n1247#3,6:5586\n1247#3,6:5592\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$Recovery$5$3$3$2\n*L\n3383#1:5558\n3383#1:5559,3\n3383#1:5562,6\n3384#1:5568,6\n3385#1:5574,6\n3386#1:5580,6\n3387#1:5586,6\n3388#1:5592,6\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0004\u0008\u0003\u0010\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/foundation/layout/ColumnScope;",
        "invoke",
        "(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V"
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $breaks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $days$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $form$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $from$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $ongoing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $reason$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $update:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $warning$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$Recovery$5$3$3$2;->$breaks:Ljava/util/List;

    iput-object p2, p0, Lexplorer/YearKt$Recovery$5$3$3$2;->$update:Lkotlin/jvm/functions/Function1;

    iput-object p3, p0, Lexplorer/YearKt$Recovery$5$3$3$2;->$reason$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p4, p0, Lexplorer/YearKt$Recovery$5$3$3$2;->$from$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/YearKt$Recovery$5$3$3$2;->$ongoing$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$Recovery$5$3$3$2;->$days$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p7, p0, Lexplorer/YearKt$Recovery$5$3$3$2;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$Recovery$5$3$3$2;->$form$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;

    .line 3382
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/YearKt$Recovery$5$3$3$2;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 19
    .param p1, "$this$MotionSection"    # Landroidx/compose/foundation/layout/ColumnScope;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "$this$MotionSection"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x11

    const/16 v5, 0x10

    if-ne v3, v5, :cond_1

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 3388
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_9

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, -0x1

    const-string v5, "explorer.Recovery.<anonymous>.<anonymous>.<anonymous>.<anonymous> (Year.kt:3382)"

    const v6, -0x76d45744

    invoke-static {v6, v2, v3, v5}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 3383
    :cond_2
    invoke-static {}, Lexplorer/YearKt;->access$getReasons$p()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    const/4 v5, 0x3

    invoke-static {v3, v5}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 5558
    .local v6, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v3, v8}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v8, v3

    .local v8, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 5559
    .local v9, "$i$f$mapTo":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .line 5560
    .local v11, "item$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Ljava/lang/String;

    .local v12, "it":Ljava/lang/String;
    const/4 v13, 0x0

    .line 3383
    .local v13, "$i$a$-map-YearKt$Recovery$5$3$3$2$1":I
    sget-object v14, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v15, "US"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v14}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "toUpperCase(...)"

    invoke-static {v14, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5560
    .end local v12    # "it":Ljava/lang/String;
    .end local v13    # "$i$a$-map-YearKt$Recovery$5$3$3$2$1":I
    invoke-interface {v7, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 5561
    .end local v11    # "item$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v8    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapTo":I
    check-cast v7, Ljava/util/List;

    .line 5558
    nop

    .line 3383
    .end local v3    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    iget-object v3, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$reason$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v3}, Lexplorer/YearKt;->access$Recovery$lambda$528(Landroidx/compose/runtime/MutableIntState;)I

    move-result v3

    const v6, 0x4c5de2

    invoke-interface {v1, v6}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const/4 v8, 0x0

    .local v8, "invalid$iv":Z
    iget-object v9, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$reason$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v10, p2

    .local v10, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/4 v11, 0x0

    .line 5562
    .local v11, "$i$f$cache":I
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v12

    .local v12, "it$iv":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 5563
    .local v13, "$i$a$-let-ComposerKt$cache$1$iv":I
    sget-object v14, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v14}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v14

    if-ne v12, v14, :cond_4

    .line 5564
    const/4 v14, 0x0

    .line 3383
    .local v14, "$i$a$-cache-YearKt$Recovery$5$3$3$2$2":I
    new-instance v15, Lexplorer/YearKt$Recovery$5$3$3$2$2$1;

    invoke-direct {v15, v9}, Lexplorer/YearKt$Recovery$5$3$3$2$2$1;-><init>(Landroidx/compose/runtime/MutableIntState;)V

    check-cast v15, Lkotlin/jvm/functions/Function1;

    .line 5564
    .end local v14    # "$i$a$-cache-YearKt$Recovery$5$3$3$2$2":I
    move-object v9, v15

    .line 5565
    .local v9, "value$iv":Ljava/lang/Object;
    invoke-interface {v10, v9}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5566
    move-object v12, v9

    .end local v9    # "value$iv":Ljava/lang/Object;
    goto :goto_2

    .line 5567
    :cond_4
    nop

    .line 5562
    .end local v12    # "it$iv":Ljava/lang/Object;
    .end local v13    # "$i$a$-let-ComposerKt$cache$1$iv":I
    :goto_2
    nop

    .line 3383
    .end local v8    # "invalid$iv":Z
    .end local v10    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v11    # "$i$f$cache":I
    check-cast v12, Lkotlin/jvm/functions/Function1;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/16 v8, 0x180

    invoke-static {v7, v3, v12, v1, v8}, Lexplorer/YearKt;->access$Choices(Ljava/util/List;ILkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    .line 3384
    const/4 v3, 0x2

    new-array v7, v3, [Ljava/lang/String;

    const-string v9, "RECOVERY"

    const/4 v10, 0x0

    aput-object v9, v7, v10

    const-string v9, "PERSONAL"

    const/4 v11, 0x1

    aput-object v9, v7, v11

    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    iget-object v9, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$reason$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v9}, Lexplorer/YearKt;->access$Recovery$lambda$528(Landroidx/compose/runtime/MutableIntState;)I

    move-result v9

    sub-int/2addr v9, v5

    invoke-interface {v1, v6}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const/4 v5, 0x0

    .local v5, "invalid$iv":Z
    iget-object v12, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$reason$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v13, p2

    .local v13, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/4 v14, 0x0

    .line 5568
    .local v14, "$i$f$cache":I
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v15

    .local v15, "it$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 5569
    .local v16, "$i$a$-let-ComposerKt$cache$1$iv":I
    sget-object v17, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v15, v8, :cond_5

    .line 5570
    const/4 v8, 0x0

    .line 3384
    .local v8, "$i$a$-cache-YearKt$Recovery$5$3$3$2$3":I
    new-instance v11, Lexplorer/YearKt$Recovery$5$3$3$2$3$1;

    invoke-direct {v11, v12}, Lexplorer/YearKt$Recovery$5$3$3$2$3$1;-><init>(Landroidx/compose/runtime/MutableIntState;)V

    check-cast v11, Lkotlin/jvm/functions/Function1;

    .line 5570
    .end local v8    # "$i$a$-cache-YearKt$Recovery$5$3$3$2$3":I
    move-object v8, v11

    .line 5571
    .local v8, "value$iv":Ljava/lang/Object;
    invoke-interface {v13, v8}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5572
    move-object v15, v8

    .end local v8    # "value$iv":Ljava/lang/Object;
    goto :goto_3

    .line 5573
    :cond_5
    nop

    .line 5568
    .end local v15    # "it$iv":Ljava/lang/Object;
    .end local v16    # "$i$a$-let-ComposerKt$cache$1$iv":I
    :goto_3
    nop

    .line 3384
    .end local v5    # "invalid$iv":Z
    .end local v13    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v14    # "$i$f$cache":I
    check-cast v15, Lkotlin/jvm/functions/Function1;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/16 v5, 0x186

    invoke-static {v7, v9, v15, v1, v5}, Lexplorer/YearKt;->access$Choices(Ljava/util/List;ILkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    .line 3385
    iget-object v7, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$from$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v7}, Lexplorer/YearKt;->access$Recovery$lambda$522(Landroidx/compose/runtime/MutableState;)Ljava/time/LocalDate;

    move-result-object v7

    invoke-virtual {v7}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "toString(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, v6}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const/4 v8, 0x0

    .local v8, "invalid$iv":Z
    iget-object v9, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$from$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v11, p2

    .local v11, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .line 5574
    .local v12, "$i$f$cache":I
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v13

    .local v13, "it$iv":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 5575
    .local v14, "$i$a$-let-ComposerKt$cache$1$iv":I
    sget-object v15, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v15}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v15

    if-ne v13, v15, :cond_6

    .line 5576
    const/4 v15, 0x0

    .line 3385
    .local v15, "$i$a$-cache-YearKt$Recovery$5$3$3$2$4":I
    new-instance v6, Lexplorer/YearKt$Recovery$5$3$3$2$4$1;

    invoke-direct {v6, v9}, Lexplorer/YearKt$Recovery$5$3$3$2$4$1;-><init>(Landroidx/compose/runtime/MutableState;)V

    check-cast v6, Lkotlin/jvm/functions/Function1;

    .line 5576
    .end local v15    # "$i$a$-cache-YearKt$Recovery$5$3$3$2$4":I
    nop

    .line 5577
    .local v6, "value$iv":Ljava/lang/Object;
    invoke-interface {v11, v6}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5578
    move-object v13, v6

    .end local v6    # "value$iv":Ljava/lang/Object;
    goto :goto_4

    .line 5579
    :cond_6
    nop

    .line 5574
    .end local v13    # "it$iv":Ljava/lang/Object;
    .end local v14    # "$i$a$-let-ComposerKt$cache$1$iv":I
    :goto_4
    nop

    .line 3385
    .end local v8    # "invalid$iv":Z
    .end local v11    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$cache":I
    check-cast v13, Lkotlin/jvm/functions/Function1;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const-string v6, "Start"

    invoke-static {v6, v7, v13, v1, v5}, Lexplorer/YearKt;->access$Adjust(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    .line 3386
    new-array v3, v3, [Ljava/lang/String;

    const-string v6, "FIXED DATES"

    aput-object v6, v3, v10

    const-string v6, "UNTIL I RETURN"

    const/4 v7, 0x1

    aput-object v6, v3, v7

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iget-object v6, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$ongoing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v6}, Lexplorer/YearKt;->access$Recovery$lambda$531(Landroidx/compose/runtime/MutableState;)Z

    move-result v6

    const v7, 0x4c5de2

    invoke-interface {v1, v7}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const/4 v7, 0x0

    .local v7, "invalid$iv":Z
    iget-object v8, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$ongoing$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v9, p2

    .local v9, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/4 v10, 0x0

    .line 5580
    .local v10, "$i$f$cache":I
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v11

    .local v11, "it$iv":Ljava/lang/Object;
    const/4 v12, 0x0

    .line 5581
    .local v12, "$i$a$-let-ComposerKt$cache$1$iv":I
    sget-object v13, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v13}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v13

    if-ne v11, v13, :cond_7

    .line 5582
    const/4 v13, 0x0

    .line 3386
    .local v13, "$i$a$-cache-YearKt$Recovery$5$3$3$2$5":I
    new-instance v14, Lexplorer/YearKt$Recovery$5$3$3$2$5$1;

    invoke-direct {v14, v8}, Lexplorer/YearKt$Recovery$5$3$3$2$5$1;-><init>(Landroidx/compose/runtime/MutableState;)V

    check-cast v14, Lkotlin/jvm/functions/Function1;

    .line 5582
    .end local v13    # "$i$a$-cache-YearKt$Recovery$5$3$3$2$5":I
    move-object v8, v14

    .line 5583
    .local v8, "value$iv":Ljava/lang/Object;
    invoke-interface {v9, v8}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5584
    move-object v11, v8

    .end local v8    # "value$iv":Ljava/lang/Object;
    goto :goto_5

    .line 5585
    :cond_7
    nop

    .line 5580
    .end local v11    # "it$iv":Ljava/lang/Object;
    .end local v12    # "$i$a$-let-ComposerKt$cache$1$iv":I
    :goto_5
    nop

    .line 3386
    .end local v7    # "invalid$iv":Z
    .end local v9    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v10    # "$i$f$cache":I
    check-cast v11, Lkotlin/jvm/functions/Function1;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {v3, v6, v11, v1, v5}, Lexplorer/YearKt;->access$Choices(Ljava/util/List;ILkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    const v3, -0x131b6ada

    invoke-interface {v1, v3}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 3387
    iget-object v3, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$ongoing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$Recovery$lambda$531(Landroidx/compose/runtime/MutableState;)Z

    move-result v3

    if-nez v3, :cond_9

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Days \u00b7 ends "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v5, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$from$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v5}, Lexplorer/YearKt;->access$Recovery$lambda$522(Landroidx/compose/runtime/MutableState;)Ljava/time/LocalDate;

    move-result-object v5

    iget-object v6, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$days$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v6}, Lexplorer/YearKt;->access$Recovery$lambda$525(Landroidx/compose/runtime/MutableIntState;)I

    move-result v6

    int-to-long v6, v6

    const-wide/16 v8, 0x1

    sub-long/2addr v6, v8

    invoke-virtual {v5, v6, v7}, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$days$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v5}, Lexplorer/YearKt;->access$Recovery$lambda$525(Landroidx/compose/runtime/MutableIntState;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const v6, 0x4c5de2

    invoke-interface {v1, v6}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const/4 v6, 0x0

    .local v6, "invalid$iv":Z
    iget-object v7, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$days$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v8, p2

    .local v8, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/4 v9, 0x0

    .line 5586
    .local v9, "$i$f$cache":I
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v10

    .local v10, "it$iv":Ljava/lang/Object;
    const/4 v11, 0x0

    .line 5587
    .local v11, "$i$a$-let-ComposerKt$cache$1$iv":I
    sget-object v12, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v12}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v12

    if-ne v10, v12, :cond_8

    .line 5588
    const/4 v12, 0x0

    .line 3387
    .local v12, "$i$a$-cache-YearKt$Recovery$5$3$3$2$6":I
    new-instance v13, Lexplorer/YearKt$Recovery$5$3$3$2$6$1;

    invoke-direct {v13, v7}, Lexplorer/YearKt$Recovery$5$3$3$2$6$1;-><init>(Landroidx/compose/runtime/MutableIntState;)V

    check-cast v13, Lkotlin/jvm/functions/Function1;

    .line 5588
    .end local v12    # "$i$a$-cache-YearKt$Recovery$5$3$3$2$6":I
    move-object v7, v13

    .line 5589
    .local v7, "value$iv":Ljava/lang/Object;
    invoke-interface {v8, v7}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5590
    move-object v10, v7

    .end local v7    # "value$iv":Ljava/lang/Object;
    goto :goto_6

    .line 5591
    :cond_8
    nop

    .line 5586
    .end local v10    # "it$iv":Ljava/lang/Object;
    .end local v11    # "$i$a$-let-ComposerKt$cache$1$iv":I
    :goto_6
    nop

    .line 3387
    .end local v6    # "invalid$iv":Z
    .end local v8    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v9    # "$i$f$cache":I
    check-cast v10, Lkotlin/jvm/functions/Function1;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/16 v6, 0x180

    invoke-static {v3, v5, v10, v1, v6}, Lexplorer/YearKt;->access$Adjust(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    :cond_9
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 3388
    const v3, -0x48fade91

    invoke-interface {v1, v3}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    iget-object v3, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$breaks:Ljava/util/List;

    invoke-interface {v1, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v3

    iget-object v5, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$update:Lkotlin/jvm/functions/Function1;

    invoke-interface {v1, v5}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v3, v5

    .local v3, "invalid$iv":Z
    iget-object v6, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$breaks:Ljava/util/List;

    iget-object v7, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$update:Lkotlin/jvm/functions/Function1;

    iget-object v8, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$from$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$ongoing$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$days$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v11, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$reason$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v12, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lexplorer/YearKt$Recovery$5$3$3$2;->$form$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v14, p2

    .local v14, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/4 v15, 0x0

    .line 5592
    .local v15, "$i$f$cache":I
    invoke-interface {v14}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    .local v5, "it$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 5593
    .restart local v16    # "$i$a$-let-ComposerKt$cache$1$iv":I
    if-nez v3, :cond_b

    sget-object v17, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v5, v0, :cond_a

    goto :goto_7

    .line 5597
    :cond_a
    goto :goto_8

    .line 5594
    :cond_b
    :goto_7
    const/4 v0, 0x0

    .line 3388
    .local v0, "$i$a$-cache-YearKt$Recovery$5$3$3$2$7":I
    new-instance v17, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;

    move-object/from16 v18, v5

    .end local v5    # "it$iv":Ljava/lang/Object;
    .local v18, "it$iv":Ljava/lang/Object;
    move-object/from16 v5, v17

    invoke-direct/range {v5 .. v13}, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    check-cast v17, Lkotlin/jvm/functions/Function0;

    .line 5594
    .end local v0    # "$i$a$-cache-YearKt$Recovery$5$3$3$2$7":I
    move-object/from16 v5, v17

    .line 5595
    .local v5, "value$iv":Ljava/lang/Object;
    invoke-interface {v14, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5596
    nop

    .line 5592
    .end local v5    # "value$iv":Ljava/lang/Object;
    .end local v16    # "$i$a$-let-ComposerKt$cache$1$iv":I
    .end local v18    # "it$iv":Ljava/lang/Object;
    :goto_8
    nop

    .line 3388
    .end local v3    # "invalid$iv":Z
    .end local v14    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v15    # "$i$f$cache":I
    check-cast v5, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/4 v0, 0x6

    const-string v3, "SAVE BREAK"

    invoke-static {v3, v5, v1, v0}, Lexplorer/YearKt;->access$GoalAction(Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 3393
    :cond_c
    :goto_9
    return-void
.end method
