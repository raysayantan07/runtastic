.class final Lexplorer/YearKt$Recovery$5$3$3;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->Recovery(Ljava/time/LocalDate;Ljava/time/LocalDate;ZLjava/util/List;Lexplorer/Consistency;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$Recovery$5$3$3\n+ 2 Row.kt\nandroidx/compose/foundation/layout/RowKt\n+ 3 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 4 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 5 Composer.kt\nandroidx/compose/runtime/Updater\n+ 6 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 7 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 8 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n99#2,6:5558\n106#2:5601\n99#2:5604\n96#2,9:5605\n106#2:5658\n79#3,6:5564\n86#3,3:5579\n89#3,2:5588\n93#3:5600\n79#3,6:5614\n86#3,3:5629\n89#3,2:5638\n93#3:5657\n347#4,9:5570\n356#4:5590\n357#4,2:5598\n347#4,9:5620\n356#4:5640\n357#4,2:5655\n4206#5,6:5582\n4206#5,6:5632\n1247#6,6:5591\n1247#6,6:5641\n1247#6,6:5648\n113#7:5597\n113#7:5603\n113#7:5647\n113#7:5654\n1068#8:5602\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$Recovery$5$3$3\n*L\n3376#1:5558,6\n3376#1:5601\n3395#1:5604\n3395#1:5605,9\n3395#1:5658\n3376#1:5564,6\n3376#1:5579,3\n3376#1:5588,2\n3376#1:5600\n3395#1:5614,6\n3395#1:5629,3\n3395#1:5638,2\n3395#1:5657\n3376#1:5570,9\n3376#1:5590\n3376#1:5598,2\n3395#1:5620,9\n3395#1:5640\n3395#1:5655,2\n3376#1:5582,6\n3395#1:5632,6\n3378#1:5591,6\n3397#1:5641,6\n3400#1:5648,6\n3378#1:5597\n3395#1:5603\n3399#1:5647\n3400#1:5654\n3394#1:5602\n*E\n"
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

.field final synthetic $dateFormat:Ljava/time/format/DateTimeFormatter;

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

.field final synthetic $selected:Lexplorer/BreakDays;

.field final synthetic $tint:J

.field final synthetic $today:Ljava/time/LocalDate;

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
.method constructor <init>(Ljava/util/List;Lexplorer/BreakDays;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Ljava/time/format/DateTimeFormatter;Ljava/time/LocalDate;J)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lexplorer/BreakDays;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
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
            "Ljava/time/format/DateTimeFormatter;",
            "Ljava/time/LocalDate;",
            "J)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$Recovery$5$3$3;->$breaks:Ljava/util/List;

    iput-object p2, p0, Lexplorer/YearKt$Recovery$5$3$3;->$selected:Lexplorer/BreakDays;

    iput-object p3, p0, Lexplorer/YearKt$Recovery$5$3$3;->$form$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lexplorer/YearKt$Recovery$5$3$3;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/YearKt$Recovery$5$3$3;->$update:Lkotlin/jvm/functions/Function1;

    iput-object p6, p0, Lexplorer/YearKt$Recovery$5$3$3;->$reason$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p7, p0, Lexplorer/YearKt$Recovery$5$3$3;->$from$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$Recovery$5$3$3;->$ongoing$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lexplorer/YearKt$Recovery$5$3$3;->$days$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p10, p0, Lexplorer/YearKt$Recovery$5$3$3;->$dateFormat:Ljava/time/format/DateTimeFormatter;

    iput-object p11, p0, Lexplorer/YearKt$Recovery$5$3$3;->$today:Ljava/time/LocalDate;

    iput-wide p12, p0, Lexplorer/YearKt$Recovery$5$3$3;->$tint:J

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

    .line 3375
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/YearKt$Recovery$5$3$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 63
    .param p1, "$this$MotionSection"    # Landroidx/compose/foundation/layout/ColumnScope;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v10, p2

    move/from16 v11, p3

    const-string v1, "$this$MotionSection"

    move-object/from16 v12, p1

    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    and-int/lit8 v1, v11, 0x11

    const/16 v2, 0x10

    if-ne v1, v2, :cond_1

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 5658
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_12

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "explorer.Recovery.<anonymous>.<anonymous>.<anonymous> (Year.kt:3375)"

    const v3, -0x6abab5ff

    invoke-static {v3, v11, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 3376
    :cond_2
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/4 v15, 0x0

    invoke-static {v1, v13, v14, v15}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .local v1, "modifier$iv":Landroidx/compose/ui/Modifier;
    sget-object v2, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v2}, Landroidx/compose/foundation/layout/Arrangement;->getSpaceBetween()Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;

    move-result-object v2

    check-cast v2, Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    .local v2, "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    sget-object v3, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v3

    .local v3, "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    iget-object v4, v0, Lexplorer/YearKt$Recovery$5$3$3;->$form$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v0, Lexplorer/YearKt$Recovery$5$3$3;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    const/16 v6, 0x1b6

    .local v6, "$changed$iv":I
    const/4 v7, 0x0

    .line 5558
    .local v7, "$i$f$Row":I
    const v9, 0x2952b718

    const-string v8, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo"

    invoke-static {v10, v9, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 5559
    shr-int/lit8 v16, v6, 0x3

    and-int/lit8 v16, v16, 0xe

    shr-int/lit8 v17, v6, 0x3

    and-int/lit8 v17, v17, 0x70

    or-int v9, v16, v17

    invoke-static {v2, v3, v10, v9}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v9

    .line 5563
    .local v9, "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v16, v6, 0x3

    and-int/lit8 v16, v16, 0x70

    .line 5560
    move-object/from16 v17, v1

    .local v16, "$changed$iv$iv":I
    .local v17, "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    const/16 v19, 0x0

    .line 5564
    .local v19, "$i$f$Layout":I
    const v13, -0x4ee9b9da

    const-string v15, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh"

    invoke-static {v10, v13, v15}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 5565
    const/4 v13, 0x0

    invoke-static {v10, v13}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v20

    .line 5566
    .local v20, "compositeKeyHash$iv$iv":I
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v13

    .line 5567
    .local v13, "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    move-object/from16 v14, v17

    .end local v1    # "modifier$iv":Landroidx/compose/ui/Modifier;
    .local v14, "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    .local v17, "modifier$iv":Landroidx/compose/ui/Modifier;
    invoke-static {v10, v14}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 5569
    .local v1, "materialized$iv$iv":Landroidx/compose/ui/Modifier;
    sget-object v23, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v23 .. v23}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v23

    move-object/from16 v24, v2

    .end local v2    # "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .local v24, "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    shl-int/lit8 v2, v16, 0x6

    and-int/lit16 v2, v2, 0x380

    or-int/lit8 v2, v2, 0x6

    .line 5568
    nop

    .local v2, "$changed$iv$iv$iv":I
    move-object/from16 v25, v23

    .local v25, "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    const/16 v23, 0x0

    .line 5570
    .local v23, "$i$f$ReusableComposeNode":I
    move-object/from16 v26, v8

    const v8, -0x2942ffcf

    const-string v11, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp"

    invoke-static {v10, v8, v11}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 5571
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v8

    instance-of v8, v8, Landroidx/compose/runtime/Applier;

    if-nez v8, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 5572
    :cond_3
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 5573
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v8

    if-eqz v8, :cond_4

    .line 5574
    move-object/from16 v8, v25

    .end local v25    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .local v8, "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    invoke-interface {v10, v8}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_1

    .line 5576
    .end local v8    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .restart local v25    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    :cond_4
    move-object/from16 v8, v25

    .end local v25    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .restart local v8    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 5578
    :goto_1
    move-object/from16 v25, v3

    .end local v3    # "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    .local v25, "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v3

    .local v3, "$this$Layout_u24lambda_u240$iv$iv":Landroidx/compose/runtime/Composer;
    const/16 v28, 0x0

    .line 5579
    .local v28, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1$iv$iv":I
    sget-object v29, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move/from16 v30, v7

    .end local v7    # "$i$f$Row":I
    .local v30, "$i$f$Row":I
    invoke-virtual/range {v29 .. v29}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    invoke-static {v3, v9, v7}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5580
    sget-object v7, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    invoke-static {v3, v13, v7}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5581
    sget-object v7, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    .local v7, "block$iv$iv$iv":Lkotlin/jvm/functions/Function2;
    const/16 v29, 0x0

    .line 5582
    .local v29, "$i$f$set-impl":I
    move-object/from16 v31, v3

    .local v31, "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    const/16 v32, 0x0

    .line 5583
    .local v32, "$i$a$-with-Updater$set$1$iv$iv$iv":I
    invoke-interface/range {v31 .. v31}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v33

    if-nez v33, :cond_6

    move-object/from16 v33, v8

    .end local v8    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .local v33, "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    invoke-interface/range {v31 .. v31}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v34, v9

    .end local v9    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v34, "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_5

    goto :goto_2

    :cond_5
    move-object/from16 v9, v31

    goto :goto_3

    .end local v33    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .end local v34    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v8    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .restart local v9    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    :cond_6
    move-object/from16 v33, v8

    move-object/from16 v34, v9

    .line 5584
    .end local v8    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .end local v9    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v33    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .restart local v34    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    :goto_2
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    move-object/from16 v9, v31

    .end local v31    # "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    .local v9, "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    invoke-interface {v9, v8}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5585
    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v3, v8, v7}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5587
    :goto_3
    nop

    .line 5582
    .end local v9    # "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    .end local v32    # "$i$a$-with-Updater$set$1$iv$iv$iv":I
    nop

    .line 5587
    nop

    .line 5588
    .end local v7    # "block$iv$iv$iv":Lkotlin/jvm/functions/Function2;
    .end local v29    # "$i$f$set-impl":I
    sget-object v7, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    invoke-static {v3, v1, v7}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5589
    nop

    .line 5578
    .end local v3    # "$this$Layout_u24lambda_u240$iv$iv":Landroidx/compose/runtime/Composer;
    .end local v28    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1$iv$iv":I
    nop

    .line 5590
    shr-int/lit8 v3, v2, 0x6

    and-int/lit8 v3, v3, 0xe

    .local v3, "$changed$iv":I
    move-object/from16 v7, p2

    .local v7, "$composer$iv":Landroidx/compose/runtime/Composer;
    const/4 v8, 0x0

    .line 5561
    .local v8, "$i$a$-Layout-RowKt$Row$1$iv":I
    const v9, -0x184d8b46

    move/from16 v28, v8

    .end local v8    # "$i$a$-Layout-RowKt$Row$1$iv":I
    .local v28, "$i$a$-Layout-RowKt$Row$1$iv":I
    const-string v8, "C101@5232L9:Row.kt#2w3rfo"

    invoke-static {v7, v9, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v29, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v31, v6, 0x6

    and-int/lit8 v31, v31, 0x70

    or-int/lit8 v31, v31, 0x6

    .local v31, "$changed":I
    check-cast v29, Landroidx/compose/foundation/layout/RowScope;

    .local v29, "$this$invoke_u24lambda_u241":Landroidx/compose/foundation/layout/RowScope;
    move-object/from16 v32, v7

    .local v32, "$composer":Landroidx/compose/runtime/Composer;
    const/16 v44, 0x0

    .line 3377
    .local v44, "$i$a$-Row-YearKt$Recovery$5$3$3$1":I
    const-wide v45, 0xff80dcffL

    invoke-static/range {v45 .. v46}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v37

    const/16 v42, 0x61b6

    const/16 v43, 0x8

    const-string v35, "RECOVERY"

    const/high16 v36, 0x41a80000    # 21.0f

    const/16 v39, 0x0

    const/16 v40, 0x1

    move-object/from16 v41, v32

    invoke-static/range {v35 .. v43}, Lexplorer/YearKt;->access$Label-T042LqI(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    .line 3378
    invoke-static {v4}, Lexplorer/YearKt;->access$Recovery$lambda$537(Landroidx/compose/runtime/MutableState;)Z

    move-result v35

    if-eqz v35, :cond_7

    const-string v35, "Cancel"

    goto :goto_4

    :cond_7
    const-string v35, "+ Add break"

    :goto_4
    sget-object v36, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual/range {v36 .. v36}, Landroidx/compose/ui/graphics/Color$Companion;->getBlack-0d7_KjU()J

    move-result-wide v37

    sget-object v36, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object/from16 v9, v36

    check-cast v9, Landroidx/compose/ui/Modifier;

    move-object/from16 v48, v1

    move/from16 v49, v2

    .end local v1    # "materialized$iv$iv":Landroidx/compose/ui/Modifier;
    .end local v2    # "$changed$iv$iv$iv":I
    .local v48, "materialized$iv$iv":Landroidx/compose/ui/Modifier;
    .local v49, "$changed$iv$iv$iv":I
    invoke-static/range {v45 .. v46}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    invoke-static {}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->getCircleShape()Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v36

    move/from16 v45, v3

    .end local v3    # "$changed$iv":I
    .local v45, "$changed$iv":I
    move-object/from16 v3, v36

    check-cast v3, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v9, v1, v2, v3}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v50

    const v1, -0x615d173a

    move-object/from16 v2, v32

    .end local v32    # "$composer":Landroidx/compose/runtime/Composer;
    .local v2, "$composer":Landroidx/compose/runtime/Composer;
    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const/4 v1, 0x0

    .local v1, "invalid$iv":Z
    move-object v3, v2

    .local v3, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/4 v9, 0x0

    .line 5591
    .local v9, "$i$f$cache":I
    move/from16 v32, v1

    .end local v1    # "invalid$iv":Z
    .local v32, "invalid$iv":Z
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    .local v1, "it$iv":Ljava/lang/Object;
    const/16 v36, 0x0

    .line 5592
    .local v36, "$i$a$-let-ComposerKt$cache$1$iv":I
    sget-object v39, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v46, v6

    .end local v6    # "$changed$iv":I
    .local v46, "$changed$iv":I
    invoke-virtual/range {v39 .. v39}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v6

    if-ne v1, v6, :cond_8

    .line 5593
    const/4 v6, 0x0

    .line 3378
    .local v6, "$i$a$-cache-YearKt$Recovery$5$3$3$1$1":I
    move-object/from16 v39, v1

    .end local v1    # "it$iv":Ljava/lang/Object;
    .local v39, "it$iv":Ljava/lang/Object;
    new-instance v1, Lexplorer/YearKt$Recovery$5$3$3$1$1$1;

    invoke-direct {v1, v4, v5}, Lexplorer/YearKt$Recovery$5$3$3$1$1$1;-><init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    check-cast v1, Lkotlin/jvm/functions/Function0;

    .line 5593
    .end local v6    # "$i$a$-cache-YearKt$Recovery$5$3$3$1$1":I
    nop

    .line 5594
    .local v1, "value$iv":Ljava/lang/Object;
    invoke-interface {v3, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5595
    nop

    .end local v1    # "value$iv":Ljava/lang/Object;
    goto :goto_5

    .line 5596
    .end local v39    # "it$iv":Ljava/lang/Object;
    .local v1, "it$iv":Ljava/lang/Object;
    :cond_8
    move-object/from16 v39, v1

    .line 5591
    .end local v1    # "it$iv":Ljava/lang/Object;
    .end local v36    # "$i$a$-let-ComposerKt$cache$1$iv":I
    :goto_5
    nop

    .line 3378
    .end local v3    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v9    # "$i$f$cache":I
    .end local v32    # "invalid$iv":Z
    move-object/from16 v54, v1

    check-cast v54, Lkotlin/jvm/functions/Function0;

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/16 v55, 0x7

    const/16 v56, 0x0

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x0

    invoke-static/range {v50 .. v56}, Landroidx/compose/foundation/ClickableKt;->clickable-XHw0xAI$default(Landroidx/compose/ui/Modifier;ZLjava/lang/String;Landroidx/compose/ui/semantics/Role;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    const/16 v3, 0xe

    .local v3, "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5597
    .local v4, "$i$f$getDp":I
    int-to-float v5, v3

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 3378
    .end local v3    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    const/16 v4, 0xa

    .local v4, "$this$dp$iv":I
    const/4 v5, 0x0

    .line 5597
    .local v5, "$i$f$getDp":I
    int-to-float v6, v4

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    .line 3378
    .end local v4    # "$this$dp$iv":I
    .end local v5    # "$i$f$getDp":I
    invoke-static {v1, v3, v4}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;

    move-result-object v39

    const/16 v42, 0x1b0

    const/16 v43, 0x10

    const/high16 v36, 0x41600000    # 14.0f

    const/16 v40, 0x0

    move-object/from16 v41, v2

    invoke-static/range {v35 .. v43}, Lexplorer/YearKt;->access$Label-T042LqI(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    .line 3379
    nop

    .line 5561
    .end local v2    # "$composer":Landroidx/compose/runtime/Composer;
    .end local v29    # "$this$invoke_u24lambda_u241":Landroidx/compose/foundation/layout/RowScope;
    .end local v31    # "$changed":I
    .end local v44    # "$i$a$-Row-YearKt$Recovery$5$3$3$1":I
    invoke-static {v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5590
    .end local v7    # "$composer$iv":Landroidx/compose/runtime/Composer;
    .end local v28    # "$i$a$-Layout-RowKt$Row$1$iv":I
    .end local v45    # "$changed$iv":I
    nop

    .line 5598
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 5570
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5599
    nop

    .line 5564
    .end local v23    # "$i$f$ReusableComposeNode":I
    .end local v33    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .end local v49    # "$changed$iv$iv$iv":I
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5600
    nop

    .line 5558
    .end local v13    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v14    # "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    .end local v16    # "$changed$iv$iv":I
    .end local v19    # "$i$f$Layout":I
    .end local v20    # "compositeKeyHash$iv$iv":I
    .end local v48    # "materialized$iv$iv":Landroidx/compose/ui/Modifier;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5601
    nop

    .end local v17    # "modifier$iv":Landroidx/compose/ui/Modifier;
    .end local v24    # "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v25    # "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    .end local v30    # "$i$f$Row":I
    .end local v34    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v46    # "$changed$iv":I
    const v1, 0x591b06f3

    invoke-interface {v10, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 3380
    iget-object v1, v0, Lexplorer/YearKt$Recovery$5$3$3;->$form$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$Recovery$lambda$537(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, v0, Lexplorer/YearKt$Recovery$5$3$3;->$breaks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_9

    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getLightGray-0d7_KjU()J

    move-result-wide v3

    const/16 v9, 0x1b6

    const/16 v13, 0x18

    const-string v1, "Protect your streak while you recover or take time off."

    const/high16 v2, 0x41600000    # 14.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v7, p2

    move-object v14, v8

    move-object/from16 v58, v26

    move v8, v9

    const v12, 0x2952b718

    move v9, v13

    invoke-static/range {v1 .. v9}, Lexplorer/YearKt;->access$Label-T042LqI(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    goto :goto_6

    :cond_9
    move-object v14, v8

    move-object/from16 v58, v26

    const v12, 0x2952b718

    :goto_6
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const v1, 0x591b1717

    invoke-interface {v10, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 3381
    iget-object v1, v0, Lexplorer/YearKt$Recovery$5$3$3;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$Recovery$lambda$534(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_a

    const/4 v1, 0x1

    goto :goto_7

    :cond_a
    const/4 v1, 0x0

    :goto_7
    if-eqz v1, :cond_b

    iget-object v1, v0, Lexplorer/YearKt$Recovery$5$3$3;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$Recovery$lambda$534(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lexplorer/YearKt;->access$getPalette$p()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/compose/ui/graphics/Color;

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v3

    const/16 v8, 0x30

    const/16 v9, 0x18

    const/high16 v2, 0x41600000    # 14.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object/from16 v7, p2

    invoke-static/range {v1 .. v9}, Lexplorer/YearKt;->access$Label-T042LqI(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    :cond_b
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const v1, 0x591b2336

    invoke-interface {v10, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 3382
    iget-object v1, v0, Lexplorer/YearKt$Recovery$5$3$3;->$form$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$Recovery$lambda$537(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-eqz v1, :cond_c

    new-instance v1, Lexplorer/YearKt$Recovery$5$3$3$2;

    iget-object v2, v0, Lexplorer/YearKt$Recovery$5$3$3;->$breaks:Ljava/util/List;

    iget-object v3, v0, Lexplorer/YearKt$Recovery$5$3$3;->$update:Lkotlin/jvm/functions/Function1;

    iget-object v4, v0, Lexplorer/YearKt$Recovery$5$3$3;->$reason$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v5, v0, Lexplorer/YearKt$Recovery$5$3$3;->$from$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, v0, Lexplorer/YearKt$Recovery$5$3$3;->$ongoing$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v0, Lexplorer/YearKt$Recovery$5$3$3;->$days$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v8, v0, Lexplorer/YearKt$Recovery$5$3$3;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, v0, Lexplorer/YearKt$Recovery$5$3$3;->$form$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v23, v1

    move-object/from16 v24, v2

    move-object/from16 v25, v3

    move-object/from16 v26, v4

    move-object/from16 v27, v5

    move-object/from16 v28, v6

    move-object/from16 v29, v7

    move-object/from16 v30, v8

    move-object/from16 v31, v9

    invoke-direct/range {v23 .. v31}, Lexplorer/YearKt$Recovery$5$3$3$2;-><init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    const/16 v2, 0x36

    const v3, -0x76d45744

    const/4 v4, 0x1

    invoke-static {v3, v4, v1, v10, v2}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lkotlin/jvm/functions/Function3;

    const/16 v5, 0x186

    const/4 v6, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v4, p2

    invoke-static/range {v1 .. v6}, Lexplorer/YearKt;->access$MotionSection(ILandroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    :cond_c
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 3394
    iget-object v1, v0, Lexplorer/YearKt$Recovery$5$3$3;->$breaks:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 5602
    .local v2, "$i$f$sortedByDescending":I
    new-instance v3, Lexplorer/YearKt$Recovery$5$3$3$invoke$$inlined$sortedByDescending$1;

    invoke-direct {v3}, Lexplorer/YearKt$Recovery$5$3$3$invoke$$inlined$sortedByDescending$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .end local v1    # "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$sortedByDescending":I
    check-cast v1, Ljava/lang/Iterable;

    .line 3394
    iget-object v2, v0, Lexplorer/YearKt$Recovery$5$3$3;->$selected:Lexplorer/BreakDays;

    .restart local v1    # "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 5602
    .local v3, "$i$f$sortedByDescending":I
    new-instance v4, Lexplorer/YearKt$Recovery$5$3$3$invoke$$inlined$sortedByDescending$2;

    invoke-direct {v4, v2}, Lexplorer/YearKt$Recovery$5$3$3$invoke$$inlined$sortedByDescending$2;-><init>(Lexplorer/BreakDays;)V

    check-cast v4, Ljava/util/Comparator;

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .line 3394
    .end local v1    # "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$sortedByDescending":I
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lexplorer/BreakDays;

    .line 3395
    .local v2, "b":Lexplorer/BreakDays;
    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v3, Landroidx/compose/ui/Modifier;

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/4 v13, 0x0

    invoke-static {v3, v13, v8, v9}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    iget-object v4, v0, Lexplorer/YearKt$Recovery$5$3$3;->$selected:Lexplorer/BreakDays;

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    const-wide v4, 0xff163347L

    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v4

    goto :goto_9

    :cond_d
    invoke-static {}, Lexplorer/YearKt;->access$getSurface$p()J

    move-result-wide v4

    :goto_9
    const/16 v6, 0x10

    .local v6, "$this$dp$iv":I
    const/4 v7, 0x0

    .line 5603
    .local v7, "$i$f$getDp":I
    int-to-float v8, v6

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 3395
    .end local v6    # "$this$dp$iv":I
    .end local v7    # "$i$f$getDp":I
    invoke-static {v6}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v6

    check-cast v6, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v3, v4, v5, v6}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    const/16 v4, 0x8

    .restart local v4    # "$this$dp$iv":I
    const/4 v5, 0x0

    .line 5603
    .restart local v5    # "$i$f$getDp":I
    int-to-float v6, v4

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    .line 3395
    .end local v4    # "$this$dp$iv":I
    .end local v5    # "$i$f$getDp":I
    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/PaddingKt;->padding-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v16

    .local v16, "modifier$iv":Landroidx/compose/ui/Modifier;
    sget-object v3, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v8

    .local v8, "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    iget-object v3, v0, Lexplorer/YearKt$Recovery$5$3$3;->$dateFormat:Ljava/time/format/DateTimeFormatter;

    iget-object v7, v0, Lexplorer/YearKt$Recovery$5$3$3;->$today:Ljava/time/LocalDate;

    iget-wide v5, v0, Lexplorer/YearKt$Recovery$5$3$3;->$tint:J

    iget-object v4, v0, Lexplorer/YearKt$Recovery$5$3$3;->$update:Lkotlin/jvm/functions/Function1;

    iget-object v9, v0, Lexplorer/YearKt$Recovery$5$3$3;->$breaks:Ljava/util/List;

    iget-object v13, v0, Lexplorer/YearKt$Recovery$5$3$3;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    const/16 v17, 0x180

    .local v17, "$changed$iv":I
    const/16 v18, 0x0

    .line 5604
    .local v18, "$i$f$Row":I
    move-object/from16 v0, v58

    invoke-static {v10, v12, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 5605
    sget-object v19, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/foundation/layout/Arrangement;->getStart()Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    move-result-object v12

    .line 5609
    .local v12, "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    shr-int/lit8 v19, v17, 0x3

    and-int/lit8 v19, v19, 0xe

    shr-int/lit8 v23, v17, 0x3

    and-int/lit8 v23, v23, 0x70

    or-int v0, v19, v23

    invoke-static {v12, v8, v10, v0}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v0

    .line 5613
    .local v0, "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v19, v17, 0x3

    and-int/lit8 v19, v19, 0x70

    .line 5610
    move-object/from16 v32, v16

    .local v19, "$changed$iv$iv":I
    .local v32, "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    const/16 v33, 0x0

    .line 5614
    .local v33, "$i$f$Layout":I
    move-object/from16 v34, v1

    const v1, -0x4ee9b9da

    invoke-static {v10, v1, v15}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 5615
    const/4 v1, 0x0

    invoke-static {v10, v1}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v21

    .line 5616
    .local v21, "compositeKeyHash$iv$iv":I
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v1

    .line 5617
    .local v1, "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    move-object/from16 v36, v12

    move-object/from16 v12, v32

    move-object/from16 v32, v15

    .end local v32    # "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    .local v12, "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    .local v36, "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    invoke-static {v10, v12}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v15

    .line 5619
    .local v15, "materialized$iv$iv":Landroidx/compose/ui/Modifier;
    sget-object v23, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v23 .. v23}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v23

    move-wide/from16 v24, v5

    shl-int/lit8 v5, v19, 0x6

    and-int/lit16 v5, v5, 0x380

    or-int/lit8 v5, v5, 0x6

    .line 5618
    move-object/from16 v6, v23

    .local v6, "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    move/from16 v37, v5

    .local v37, "$changed$iv$iv$iv":I
    const/16 v38, 0x0

    .line 5620
    .local v38, "$i$f$ReusableComposeNode":I
    const v5, -0x2942ffcf

    invoke-static {v10, v5, v11}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 5621
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v5

    instance-of v5, v5, Landroidx/compose/runtime/Applier;

    if-nez v5, :cond_e

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 5622
    :cond_e
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 5623
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v5

    if-eqz v5, :cond_f

    .line 5624
    invoke-interface {v10, v6}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_a

    .line 5626
    :cond_f
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 5628
    :goto_a
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v5

    .local v5, "$this$Layout_u24lambda_u240$iv$iv":Landroidx/compose/runtime/Composer;
    const/16 v23, 0x0

    .line 5629
    .local v23, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1$iv$iv":I
    sget-object v26, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v27, v6

    .end local v6    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .local v27, "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v26 .. v26}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v6

    invoke-static {v5, v0, v6}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5630
    sget-object v6, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v6}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v6

    invoke-static {v5, v1, v6}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5631
    sget-object v6, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v6}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v6

    .local v6, "block$iv$iv$iv":Lkotlin/jvm/functions/Function2;
    const/16 v26, 0x0

    .line 5632
    .local v26, "$i$f$set-impl":I
    move-object/from16 v28, v5

    .local v28, "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    const/16 v29, 0x0

    .line 5633
    .local v29, "$i$a$-with-Updater$set$1$iv$iv$iv":I
    invoke-interface/range {v28 .. v28}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v30

    if-nez v30, :cond_11

    move-object/from16 v39, v0

    .end local v0    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v39, "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-interface/range {v28 .. v28}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v40, v1

    .end local v1    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    .local v40, "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_b

    :cond_10
    move-object/from16 v1, v28

    goto :goto_c

    .end local v39    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v40    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v0    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v1    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    :cond_11
    move-object/from16 v39, v0

    move-object/from16 v40, v1

    .line 5634
    .end local v0    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v1    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v39    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v40    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    :goto_b
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v1, v28

    .end local v28    # "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    .local v1, "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5635
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v0, v6}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5637
    :goto_c
    nop

    .line 5632
    .end local v1    # "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    .end local v29    # "$i$a$-with-Updater$set$1$iv$iv$iv":I
    nop

    .line 5637
    nop

    .line 5638
    .end local v6    # "block$iv$iv$iv":Lkotlin/jvm/functions/Function2;
    .end local v26    # "$i$f$set-impl":I
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v5, v15, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5639
    nop

    .line 5628
    .end local v5    # "$this$Layout_u24lambda_u240$iv$iv":Landroidx/compose/runtime/Composer;
    .end local v23    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1$iv$iv":I
    nop

    .line 5640
    shr-int/lit8 v0, v37, 0x6

    and-int/lit8 v0, v0, 0xe

    .local v0, "$changed$iv":I
    move-object/from16 v1, p2

    .local v1, "$composer$iv":Landroidx/compose/runtime/Composer;
    const/16 v41, 0x0

    .line 5611
    .local v41, "$i$a$-Layout-RowKt$Row$1$iv":I
    const v6, -0x184d8b46

    invoke-static {v1, v6, v14}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v5, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v23, v17, 0x6

    and-int/lit8 v23, v23, 0x70

    or-int/lit8 v42, v23, 0x6

    .local v42, "$changed":I
    move-object/from16 v43, v5

    check-cast v43, Landroidx/compose/foundation/layout/RowScope;

    .local v43, "$this$invoke_u24lambda_u246":Landroidx/compose/foundation/layout/RowScope;
    move-object v5, v1

    .local v5, "$composer":Landroidx/compose/runtime/Composer;
    const/16 v53, 0x0

    .line 3396
    .local v53, "$i$a$-Row-YearKt$Recovery$5$3$3$5":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v54, v0

    .end local v0    # "$changed$iv":I
    .local v54, "$changed$iv":I
    invoke-virtual {v2}, Lexplorer/BreakDays;->getReason()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Lexplorer/BreakDays;->getFrom()Ljava/time/LocalDate;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u2013 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Lexplorer/BreakDays;->getUntil()Ljava/time/LocalDate;

    move-result-object v6

    if-eqz v6, :cond_12

    invoke-virtual {v6, v3}, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_13

    :cond_12
    const-string v3, "Ongoing"

    :cond_13
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v28

    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object/from16 v44, v3

    check-cast v44, Landroidx/compose/ui/Modifier;

    const/16 v47, 0x2

    const/16 v48, 0x0

    const/high16 v45, 0x3f800000    # 1.0f

    const/16 v46, 0x0

    invoke-static/range {v43 .. v48}, Landroidx/compose/foundation/layout/RowScope;->weight$default(Landroidx/compose/foundation/layout/RowScope;Landroidx/compose/ui/Modifier;FZILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v48

    const/16 v51, 0x1b0

    const/16 v52, 0x10

    const/high16 v45, 0x41500000    # 13.0f

    const/16 v49, 0x0

    move-object/from16 v44, v0

    move-wide/from16 v46, v28

    move-object/from16 v50, v5

    invoke-static/range {v44 .. v52}, Lexplorer/YearKt;->access$Label-T042LqI(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    const v0, -0x4ce44264

    invoke-interface {v5, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 3397
    invoke-virtual {v2, v7}, Lexplorer/BreakDays;->covers(Ljava/time/LocalDate;)Z

    move-result v0

    const v6, -0x48fade91

    if-eqz v0, :cond_16

    invoke-virtual {v2}, Lexplorer/BreakDays;->getFrom()Ljava/time/LocalDate;

    move-result-object v0

    move-object v3, v7

    check-cast v3, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {v0, v3}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v0

    if-gez v0, :cond_16

    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object/from16 v44, v0

    check-cast v44, Landroidx/compose/ui/Modifier;

    invoke-interface {v5, v6}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v5, v4}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v0

    invoke-interface {v5, v9}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v0, v3

    invoke-interface {v5, v2}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v0, v3

    invoke-interface {v5, v7}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v0, v3

    .local v0, "invalid$iv":Z
    move-object v3, v5

    .local v3, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/16 v26, 0x0

    .line 5641
    .local v26, "$i$f$cache":I
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v10

    .local v10, "it$iv":Ljava/lang/Object;
    const/16 v28, 0x0

    .line 5642
    .local v28, "$i$a$-let-ComposerKt$cache$1$iv":I
    if-nez v0, :cond_15

    sget-object v29, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v29 .. v29}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v6

    if-ne v10, v6, :cond_14

    goto :goto_d

    .line 5646
    :cond_14
    move/from16 v23, v0

    move-object v0, v3

    move-object/from16 v51, v4

    move-object/from16 v57, v5

    move-object/from16 v22, v8

    move-object v3, v10

    move-wide/from16 v55, v24

    move-object/from16 v60, v27

    const v10, -0x48fade91

    const v59, -0x2942ffcf

    const v61, -0x184d8b46

    const/16 v62, 0x1

    goto :goto_e

    .line 5643
    :cond_15
    :goto_d
    const/16 v29, 0x0

    .line 3397
    .local v29, "$i$a$-cache-YearKt$Recovery$5$3$3$5$1":I
    new-instance v31, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;

    move-object v6, v3

    .end local v3    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .local v6, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    move-object/from16 v3, v31

    move-object/from16 v51, v4

    move-object/from16 v57, v5

    move-wide/from16 v55, v24

    const v59, -0x2942ffcf

    .end local v5    # "$composer":Landroidx/compose/runtime/Composer;
    .local v57, "$composer":Landroidx/compose/runtime/Composer;
    move-object v5, v9

    move/from16 v23, v0

    move-object v0, v6

    move-object/from16 v24, v10

    move-object/from16 v60, v27

    const v10, -0x48fade91

    const v61, -0x184d8b46

    .end local v6    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v10    # "it$iv":Ljava/lang/Object;
    .end local v27    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .local v0, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .local v23, "invalid$iv":Z
    .local v24, "it$iv":Ljava/lang/Object;
    .local v60, "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    move-object v6, v2

    move-object/from16 v22, v8

    const/16 v62, 0x1

    .end local v8    # "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    .local v22, "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    move-object v8, v13

    invoke-direct/range {v3 .. v8}, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;Lexplorer/BreakDays;Ljava/time/LocalDate;Landroidx/compose/runtime/MutableState;)V

    check-cast v31, Lkotlin/jvm/functions/Function0;

    .line 5643
    .end local v29    # "$i$a$-cache-YearKt$Recovery$5$3$3$5$1":I
    move-object/from16 v3, v31

    .line 5644
    .local v3, "value$iv":Ljava/lang/Object;
    invoke-interface {v0, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5645
    nop

    .line 5641
    .end local v3    # "value$iv":Ljava/lang/Object;
    .end local v24    # "it$iv":Ljava/lang/Object;
    .end local v28    # "$i$a$-let-ComposerKt$cache$1$iv":I
    :goto_e
    nop

    .line 3397
    .end local v0    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v23    # "invalid$iv":Z
    .end local v26    # "$i$f$cache":I
    move-object/from16 v48, v3

    check-cast v48, Lkotlin/jvm/functions/Function0;

    invoke-interface/range {v57 .. v57}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/16 v49, 0x7

    const/16 v50, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    invoke-static/range {v44 .. v50}, Landroidx/compose/foundation/ClickableKt;->clickable-XHw0xAI$default(Landroidx/compose/ui/Modifier;ZLjava/lang/String;Landroidx/compose/ui/semantics/Role;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 3399
    const/16 v3, 0x9

    .local v3, "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5647
    .local v4, "$i$f$getDp":I
    int-to-float v5, v3

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 3399
    .end local v3    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-static {v0, v3}, Landroidx/compose/foundation/layout/PaddingKt;->padding-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v27

    .line 3397
    const-string v23, "Resume"

    const/high16 v24, 0x41600000    # 14.0f

    const/16 v28, 0x0

    const/16 v30, 0x36

    const/16 v31, 0x10

    move-wide/from16 v25, v55

    move-object/from16 v29, v57

    invoke-static/range {v23 .. v31}, Lexplorer/YearKt;->access$Label-T042LqI(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    goto :goto_f

    .end local v22    # "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    .end local v57    # "$composer":Landroidx/compose/runtime/Composer;
    .end local v60    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .restart local v5    # "$composer":Landroidx/compose/runtime/Composer;
    .restart local v8    # "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    .restart local v27    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    :cond_16
    move-object/from16 v51, v4

    move-object/from16 v57, v5

    move v10, v6

    move-object/from16 v22, v8

    move-object/from16 v60, v27

    const v59, -0x2942ffcf

    const v61, -0x184d8b46

    const/16 v62, 0x1

    .end local v5    # "$composer":Landroidx/compose/runtime/Composer;
    .end local v8    # "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    .end local v27    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .restart local v22    # "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    .restart local v57    # "$composer":Landroidx/compose/runtime/Composer;
    .restart local v60    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    :goto_f
    invoke-interface/range {v57 .. v57}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 3400
    const-wide v3, 0xffff8585L

    invoke-static {v3, v4}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v46

    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object/from16 v23, v0

    check-cast v23, Landroidx/compose/ui/Modifier;

    move-object/from16 v0, v57

    .end local v57    # "$composer":Landroidx/compose/runtime/Composer;
    .local v0, "$composer":Landroidx/compose/runtime/Composer;
    invoke-interface {v0, v10}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    move-object/from16 v3, v51

    invoke-interface {v0, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    invoke-interface {v0, v9}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v4, v5

    invoke-interface {v0, v2}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v5

    or-int/2addr v4, v5

    .local v4, "invalid$iv":Z
    move-object v5, v0

    .local v5, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/4 v6, 0x0

    .line 5648
    .local v6, "$i$f$cache":I
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    .local v7, "it$iv":Ljava/lang/Object;
    const/4 v8, 0x0

    .line 5649
    .local v8, "$i$a$-let-ComposerKt$cache$1$iv":I
    if-nez v4, :cond_18

    sget-object v10, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v10}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v10

    if-ne v7, v10, :cond_17

    goto :goto_10

    .line 5653
    :cond_17
    move/from16 v24, v4

    goto :goto_11

    .line 5650
    :cond_18
    :goto_10
    const/4 v10, 0x0

    .line 3400
    .local v10, "$i$a$-cache-YearKt$Recovery$5$3$3$5$2":I
    move/from16 v24, v4

    .end local v4    # "invalid$iv":Z
    .local v24, "invalid$iv":Z
    new-instance v4, Lexplorer/YearKt$Recovery$5$3$3$5$2$1;

    invoke-direct {v4, v3, v9, v2, v13}, Lexplorer/YearKt$Recovery$5$3$3$5$2$1;-><init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;Lexplorer/BreakDays;Landroidx/compose/runtime/MutableState;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    .line 5650
    .end local v10    # "$i$a$-cache-YearKt$Recovery$5$3$3$5$2":I
    move-object v3, v4

    .line 5651
    .local v3, "value$iv":Ljava/lang/Object;
    invoke-interface {v5, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5652
    move-object v7, v3

    .line 5648
    .end local v3    # "value$iv":Ljava/lang/Object;
    .end local v7    # "it$iv":Ljava/lang/Object;
    .end local v8    # "$i$a$-let-ComposerKt$cache$1$iv":I
    :goto_11
    nop

    .line 3400
    .end local v5    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v6    # "$i$f$cache":I
    .end local v24    # "invalid$iv":Z
    move-object/from16 v27, v7

    check-cast v27, Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/16 v28, 0x7

    const/16 v29, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-static/range {v23 .. v29}, Landroidx/compose/foundation/ClickableKt;->clickable-XHw0xAI$default(Landroidx/compose/ui/Modifier;ZLjava/lang/String;Landroidx/compose/ui/semantics/Role;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    const/16 v4, 0x9

    .local v4, "$this$dp$iv":I
    const/4 v5, 0x0

    .line 5654
    .local v5, "$i$f$getDp":I
    int-to-float v6, v4

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    .line 3400
    .end local v4    # "$this$dp$iv":I
    .end local v5    # "$i$f$getDp":I
    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/PaddingKt;->padding-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v48

    const/16 v51, 0x1b6

    const/16 v52, 0x10

    const-string v44, "Remove"

    const/high16 v45, 0x41500000    # 13.0f

    const/16 v49, 0x0

    move-object/from16 v50, v0

    invoke-static/range {v44 .. v52}, Lexplorer/YearKt;->access$Label-T042LqI(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    .line 3401
    nop

    .line 5611
    .end local v0    # "$composer":Landroidx/compose/runtime/Composer;
    .end local v42    # "$changed":I
    .end local v43    # "$this$invoke_u24lambda_u246":Landroidx/compose/foundation/layout/RowScope;
    .end local v53    # "$i$a$-Row-YearKt$Recovery$5$3$3$5":I
    invoke-static {v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5640
    .end local v1    # "$composer$iv":Landroidx/compose/runtime/Composer;
    .end local v41    # "$i$a$-Layout-RowKt$Row$1$iv":I
    .end local v54    # "$changed$iv":I
    nop

    .line 5655
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 5620
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5656
    nop

    .line 5614
    .end local v37    # "$changed$iv$iv$iv":I
    .end local v38    # "$i$f$ReusableComposeNode":I
    .end local v60    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5657
    nop

    .line 5604
    .end local v12    # "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    .end local v15    # "materialized$iv$iv":Landroidx/compose/ui/Modifier;
    .end local v19    # "$changed$iv$iv":I
    .end local v21    # "compositeKeyHash$iv$iv":I
    .end local v33    # "$i$f$Layout":I
    .end local v40    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5658
    move-object/from16 v0, p0

    move-object/from16 v10, p2

    move-object/from16 v15, v32

    move-object/from16 v1, v34

    const v12, 0x2952b718

    .end local v2    # "b":Lexplorer/BreakDays;
    .end local v16    # "modifier$iv":Landroidx/compose/ui/Modifier;
    .end local v17    # "$changed$iv":I
    .end local v18    # "$i$f$Row":I
    .end local v22    # "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    .end local v36    # "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v39    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    goto/16 :goto_8

    :cond_19
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 3403
    :cond_1a
    :goto_12
    return-void
.end method
