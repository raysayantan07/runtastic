.class final Lexplorer/YearKt$Recovery$5$3$4;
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$Recovery$5$3$4\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Row.kt\nandroidx/compose/foundation/layout/RowKt\n+ 4 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 5 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 6 Composer.kt\nandroidx/compose/runtime/Updater\n+ 7 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 8 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 9 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,5557:1\n113#2:5558\n113#2:5662\n99#3:5559\n95#3,10:5560\n106#3:5600\n99#3:5622\n97#3,8:5623\n106#3:5661\n79#4,6:5570\n86#4,3:5585\n89#4,2:5594\n93#4:5599\n79#4,6:5631\n86#4,3:5646\n89#4,2:5655\n93#4:5660\n347#5,9:5576\n356#5,3:5596\n347#5,9:5637\n356#5,3:5657\n4206#6,6:5588\n4206#6,6:5649\n774#7:5601\n865#7,2:5602\n774#7:5604\n865#7,2:5605\n1878#7,2:5620\n1880#7:5669\n1#8:5607\n1247#9,6:5608\n1247#9,6:5614\n1247#9,6:5663\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$Recovery$5$3$4\n*L\n3406#1:5558\n3425#1:5662\n3406#1:5559\n3406#1:5560,10\n3406#1:5600\n3421#1:5622\n3421#1:5623,8\n3421#1:5661\n3406#1:5570,6\n3406#1:5585,3\n3406#1:5594,2\n3406#1:5599\n3421#1:5631,6\n3421#1:5646,3\n3421#1:5655,2\n3421#1:5660\n3406#1:5576,9\n3406#1:5596,3\n3421#1:5637,9\n3421#1:5657,3\n3406#1:5588,6\n3421#1:5649,6\n3413#1:5601\n3413#1:5602,2\n3414#1:5604\n3414#1:5605,2\n3419#1:5620,2\n3419#1:5669\n3417#1:5608,6\n3418#1:5614,6\n3425#1:5663,6\n*E\n"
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
.field final synthetic $dateFormat:Ljava/time/format/DateTimeFormatter;

.field final synthetic $log:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/LogDay;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $tint:J

.field final synthetic $today:Ljava/time/LocalDate;


# direct methods
.method constructor <init>(Ljava/time/LocalDate;JLjava/util/List;Ljava/time/format/DateTimeFormatter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/LocalDate;",
            "J",
            "Ljava/util/List<",
            "Lexplorer/LogDay;",
            ">;",
            "Ljava/time/format/DateTimeFormatter;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$Recovery$5$3$4;->$today:Ljava/time/LocalDate;

    iput-wide p2, p0, Lexplorer/YearKt$Recovery$5$3$4;->$tint:J

    iput-object p4, p0, Lexplorer/YearKt$Recovery$5$3$4;->$log:Ljava/util/List;

    iput-object p5, p0, Lexplorer/YearKt$Recovery$5$3$4;->$dateFormat:Ljava/time/format/DateTimeFormatter;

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

    .line 3404
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/YearKt$Recovery$5$3$4;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 68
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

    .line 5669
    :cond_0
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_16

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "explorer.Recovery.<anonymous>.<anonymous>.<anonymous> (Year.kt:3404)"

    const v3, -0x221d3d3e

    invoke-static {v3, v11, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 3405
    :cond_2
    invoke-static {}, Lexplorer/YearKt;->access$getPalette$p()Ljava/util/List;

    move-result-object v1

    const/4 v13, 0x1

    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/graphics/Color;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v3

    const/16 v8, 0x6036

    const/16 v9, 0x8

    const-string v1, "WEEKLY DISTANCE"

    const/high16 v2, 0x41a80000    # 21.0f

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object/from16 v7, p2

    invoke-static/range {v1 .. v9}, Lexplorer/YearKt;->access$Label-T042LqI(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    .line 3406
    sget-object v1, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    const/16 v2, 0x12

    .local v2, "$this$dp$iv":I
    const/4 v3, 0x0

    .line 5558
    .local v3, "$i$f$getDp":I
    int-to-float v4, v2

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 3406
    .end local v2    # "$this$dp$iv":I
    .end local v3    # "$i$f$getDp":I
    invoke-virtual {v1, v2}, Landroidx/compose/foundation/layout/Arrangement;->spacedBy-0680j_4(F)Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;

    move-result-object v1

    check-cast v1, Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    .local v1, "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    iget-wide v2, v0, Lexplorer/YearKt$Recovery$5$3$4;->$tint:J

    const/16 v4, 0x30

    .local v4, "$changed$iv":I
    const/4 v5, 0x0

    .line 5559
    .local v5, "$i$f$Row":I
    const v6, 0x2952b718

    const-string v7, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo"

    invoke-static {v10, v6, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 5560
    sget-object v8, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v8, Landroidx/compose/ui/Modifier;

    .line 5562
    .local v8, "modifier$iv":Landroidx/compose/ui/Modifier;
    sget-object v9, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/Alignment$Companion;->getTop()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v9

    .line 5565
    .local v9, "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    shr-int/lit8 v14, v4, 0x3

    and-int/lit8 v14, v14, 0xe

    shr-int/lit8 v15, v4, 0x3

    and-int/lit8 v15, v15, 0x70

    or-int/2addr v14, v15

    invoke-static {v1, v9, v10, v14}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v15

    .line 5569
    .local v15, "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v14, v4, 0x3

    and-int/lit8 v14, v14, 0x70

    .line 5566
    move-object/from16 v23, v8

    .local v23, "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    move/from16 v24, v14

    .local v24, "$changed$iv$iv":I
    const/16 v25, 0x0

    .line 5570
    .local v25, "$i$f$Layout":I
    const v14, -0x4ee9b9da

    const-string v6, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh"

    invoke-static {v10, v14, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 5571
    const/4 v13, 0x0

    invoke-static {v10, v13}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v26

    .line 5572
    .local v26, "compositeKeyHash$iv$iv":I
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v13

    .line 5573
    .local v13, "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    move-object/from16 v28, v1

    move-object/from16 v1, v23

    move/from16 v23, v5

    .end local v5    # "$i$f$Row":I
    .local v1, "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    .local v23, "$i$f$Row":I
    .local v28, "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    invoke-static {v10, v1}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v5

    .line 5575
    .local v5, "materialized$iv$iv":Landroidx/compose/ui/Modifier;
    sget-object v16, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v16

    shl-int/lit8 v14, v24, 0x6

    and-int/lit16 v14, v14, 0x380

    move-object/from16 v29, v1

    .end local v1    # "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    .local v29, "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    const/4 v1, 0x6

    or-int/2addr v14, v1

    .line 5574
    move/from16 v30, v14

    .local v30, "$changed$iv$iv$iv":I
    move-object/from16 v14, v16

    .local v14, "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    const/16 v31, 0x0

    .line 5576
    .local v31, "$i$f$ReusableComposeNode":I
    const v1, -0x2942ffcf

    move-object/from16 v33, v8

    .end local v8    # "modifier$iv":Landroidx/compose/ui/Modifier;
    .local v33, "modifier$iv":Landroidx/compose/ui/Modifier;
    const-string v8, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp"

    invoke-static {v10, v1, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 5577
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v1

    instance-of v1, v1, Landroidx/compose/runtime/Applier;

    if-nez v1, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 5578
    :cond_3
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 5579
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 5580
    invoke-interface {v10, v14}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_1

    .line 5582
    :cond_4
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 5584
    :goto_1
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v1

    .local v1, "$this$Layout_u24lambda_u240$iv$iv":Landroidx/compose/runtime/Composer;
    const/16 v16, 0x0

    .line 5585
    .local v16, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1$iv$iv":I
    sget-object v18, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v34, v9

    .end local v9    # "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    .local v34, "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    invoke-virtual/range {v18 .. v18}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    invoke-static {v1, v15, v9}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5586
    sget-object v9, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    invoke-static {v1, v13, v9}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5587
    sget-object v9, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    .local v9, "block$iv$iv$iv":Lkotlin/jvm/functions/Function2;
    const/16 v18, 0x0

    .line 5588
    .local v18, "$i$f$set-impl":I
    move-object/from16 v19, v1

    .local v19, "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    const/16 v20, 0x0

    .line 5589
    .local v20, "$i$a$-with-Updater$set$1$iv$iv$iv":I
    invoke-interface/range {v19 .. v19}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v21

    if-nez v21, :cond_6

    invoke-interface/range {v19 .. v19}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v11

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v11, v12}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_5

    goto :goto_2

    :cond_5
    move-object/from16 v12, v19

    goto :goto_3

    .line 5590
    :cond_6
    :goto_2
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    move-object/from16 v12, v19

    .end local v19    # "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    .local v12, "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    invoke-interface {v12, v11}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5591
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v1, v11, v9}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5593
    :goto_3
    nop

    .line 5588
    .end local v12    # "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    .end local v20    # "$i$a$-with-Updater$set$1$iv$iv$iv":I
    nop

    .line 5593
    nop

    .line 5594
    .end local v9    # "block$iv$iv$iv":Lkotlin/jvm/functions/Function2;
    .end local v18    # "$i$f$set-impl":I
    sget-object v9, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    invoke-static {v1, v5, v9}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5595
    nop

    .line 5584
    .end local v1    # "$this$Layout_u24lambda_u240$iv$iv":Landroidx/compose/runtime/Composer;
    .end local v16    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1$iv$iv":I
    nop

    .line 5596
    shr-int/lit8 v1, v30, 0x6

    and-int/lit8 v1, v1, 0xe

    .local v1, "$changed$iv":I
    move-object/from16 v9, p2

    .local v9, "$composer$iv":Landroidx/compose/runtime/Composer;
    const/4 v11, 0x0

    .line 5567
    .local v11, "$i$a$-Layout-RowKt$Row$1$iv":I
    const v12, -0x184d8b46

    move-object/from16 v16, v15

    .end local v15    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v16, "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    const-string v15, "C101@5232L9:Row.kt#2w3rfo"

    invoke-static {v9, v12, v15}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v18, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v19, v4, 0x6

    and-int/lit8 v19, v19, 0x70

    const/16 v20, 0x6

    or-int/lit8 v44, v19, 0x6

    .local v44, "$changed":I
    move-object/from16 v45, v18

    check-cast v45, Landroidx/compose/foundation/layout/RowScope;

    .local v45, "$this$invoke_u24lambda_u240":Landroidx/compose/foundation/layout/RowScope;
    move-object/from16 v41, v9

    .local v41, "$composer":Landroidx/compose/runtime/Composer;
    const/16 v46, 0x0

    .line 3407
    .local v46, "$i$a$-Row-YearKt$Recovery$5$3$4$1":I
    invoke-static {}, Lexplorer/YearKt;->access$getGray$p()J

    move-result-wide v37

    const/16 v42, 0x1b6

    const/16 v43, 0x18

    const-string v35, "\u25cf  Planned"

    const/high16 v36, 0x41500000    # 13.0f

    const/16 v39, 0x0

    const/16 v40, 0x0

    invoke-static/range {v35 .. v43}, Lexplorer/YearKt;->access$Label-T042LqI(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    .line 3408
    const/16 v21, 0x36

    const/16 v22, 0x18

    const-string v18, "\u25cf  Recorded"

    const/high16 v19, 0x41500000    # 13.0f

    const/16 v20, 0x0

    const/16 v35, 0x0

    move-object/from16 v36, v14

    const v12, -0x4ee9b9da

    .end local v14    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .local v36, "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    move-object/from16 v14, v18

    move-object/from16 v47, v15

    move-object/from16 v38, v16

    .end local v16    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v38, "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    move/from16 v15, v19

    move-wide/from16 v16, v2

    move-object/from16 v18, v20

    move/from16 v19, v35

    move-object/from16 v20, v41

    invoke-static/range {v14 .. v22}, Lexplorer/YearKt;->access$Label-T042LqI(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    .line 3409
    nop

    .line 5567
    .end local v41    # "$composer":Landroidx/compose/runtime/Composer;
    .end local v44    # "$changed":I
    .end local v45    # "$this$invoke_u24lambda_u240":Landroidx/compose/foundation/layout/RowScope;
    .end local v46    # "$i$a$-Row-YearKt$Recovery$5$3$4$1":I
    invoke-static {v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5596
    .end local v1    # "$changed$iv":I
    .end local v9    # "$composer$iv":Landroidx/compose/runtime/Composer;
    .end local v11    # "$i$a$-Layout-RowKt$Row$1$iv":I
    nop

    .line 5597
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 5576
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5598
    nop

    .line 5570
    .end local v30    # "$changed$iv$iv$iv":I
    .end local v31    # "$i$f$ReusableComposeNode":I
    .end local v36    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5599
    nop

    .line 5559
    .end local v5    # "materialized$iv$iv":Landroidx/compose/ui/Modifier;
    .end local v13    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v24    # "$changed$iv$iv":I
    .end local v25    # "$i$f$Layout":I
    .end local v26    # "compositeKeyHash$iv$iv":I
    .end local v29    # "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5600
    nop

    .line 3410
    .end local v4    # "$changed$iv":I
    .end local v23    # "$i$f$Row":I
    .end local v28    # "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v33    # "modifier$iv":Landroidx/compose/ui/Modifier;
    .end local v34    # "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    .end local v38    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    iget-object v1, v0, Lexplorer/YearKt$Recovery$5$3$4;->$today:Ljava/time/LocalDate;

    iget-object v2, v0, Lexplorer/YearKt$Recovery$5$3$4;->$today:Ljava/time/LocalDate;

    invoke-virtual {v2}, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/DayOfWeek;->getValue()I

    move-result v2

    int-to-long v2, v2

    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;

    move-result-object v1

    .line 3411
    .local v1, "monday":Ljava/time/LocalDate;
    iget-object v2, v0, Lexplorer/YearKt$Recovery$5$3$4;->$log:Ljava/util/List;

    new-instance v3, Ljava/util/ArrayList;

    const/4 v9, 0x6

    invoke-direct {v3, v9}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v11, 0x0

    :goto_4
    if-ge v11, v9, :cond_f

    move v9, v11

    .local v9, "n":I
    const/4 v13, 0x0

    .line 3412
    .local v13, "$i$a$-List-YearKt$Recovery$5$3$4$weeks$1":I
    int-to-long v14, v9

    invoke-virtual {v1, v14, v15}, Ljava/time/LocalDate;->minusWeeks(J)Ljava/time/LocalDate;

    move-result-object v14

    .line 3413
    .local v14, "start":Ljava/time/LocalDate;
    move-object v15, v2

    check-cast v15, Ljava/lang/Iterable;

    .local v15, "$this$filter$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 5601
    .local v16, "$i$f$filter":I
    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    check-cast v17, Ljava/util/Collection;

    .local v17, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v18, v15

    .local v18, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    move-object/from16 v19, v17

    .end local v17    # "destination$iv$iv":Ljava/util/Collection;
    .local v19, "destination$iv$iv":Ljava/util/Collection;
    const/16 v17, 0x0

    .line 5602
    .local v17, "$i$f$filterTo":I
    invoke-interface/range {v18 .. v18}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v20

    :goto_5
    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->hasNext()Z

    move-result v21

    if-eqz v21, :cond_a

    invoke-interface/range {v20 .. v20}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v22, v12

    check-cast v22, Lexplorer/LogDay;

    .local v22, "it":Lexplorer/LogDay;
    const/16 v23, 0x0

    .line 3413
    .local v23, "$i$a$-filter-YearKt$Recovery$5$3$4$weeks$1$rows$1":I
    invoke-virtual/range {v22 .. v22}, Lexplorer/LogDay;->getDate()Ljava/time/LocalDate;

    move-result-object v4

    move-object v5, v14

    check-cast v5, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {v4, v5}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v4

    if-ltz v4, :cond_7

    invoke-virtual/range {v22 .. v22}, Lexplorer/LogDay;->getDate()Ljava/time/LocalDate;

    move-result-object v4

    move-object v5, v8

    move/from16 v26, v9

    const-wide/16 v8, 0x1

    .end local v9    # "n":I
    .local v26, "n":I
    invoke-virtual {v14, v8, v9}, Ljava/time/LocalDate;->plusWeeks(J)Ljava/time/LocalDate;

    move-result-object v24

    move-object/from16 v8, v24

    check-cast v8, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {v4, v8}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v4

    if-gez v4, :cond_8

    const/4 v4, 0x1

    goto :goto_6

    .end local v26    # "n":I
    .restart local v9    # "n":I
    :cond_7
    move-object v5, v8

    move/from16 v26, v9

    .end local v9    # "n":I
    .restart local v26    # "n":I
    :cond_8
    const/4 v4, 0x0

    .line 5602
    .end local v22    # "it":Lexplorer/LogDay;
    .end local v23    # "$i$a$-filter-YearKt$Recovery$5$3$4$weeks$1$rows$1":I
    :goto_6
    if-eqz v4, :cond_9

    move-object/from16 v4, v19

    .end local v19    # "destination$iv$iv":Ljava/util/Collection;
    .local v4, "destination$iv$iv":Ljava/util/Collection;
    invoke-interface {v4, v12}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v19    # "destination$iv$iv":Ljava/util/Collection;
    :cond_9
    move-object/from16 v4, v19

    .end local v19    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v4    # "destination$iv$iv":Ljava/util/Collection;
    :goto_7
    move-object v8, v5

    move/from16 v9, v26

    const-wide/16 v4, 0x1

    const v12, -0x4ee9b9da

    goto :goto_5

    .line 5603
    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    .end local v26    # "n":I
    .restart local v9    # "n":I
    .restart local v19    # "destination$iv$iv":Ljava/util/Collection;
    :cond_a
    move-object v5, v8

    move/from16 v26, v9

    move-object/from16 v4, v19

    .end local v9    # "n":I
    .end local v17    # "$i$f$filterTo":I
    .end local v18    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v19    # "destination$iv$iv":Ljava/util/Collection;
    .restart local v26    # "n":I
    check-cast v4, Ljava/util/List;

    .line 5601
    nop

    .line 3413
    .end local v15    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$filter":I
    nop

    .line 3414
    .local v4, "rows":Ljava/util/List;
    move-object v8, v4

    check-cast v8, Ljava/lang/Iterable;

    .local v8, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 5604
    .local v9, "$i$f$filter":I
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    check-cast v12, Ljava/util/Collection;

    .local v12, "destination$iv$iv":Ljava/util/Collection;
    move-object v15, v8

    .local v15, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 5605
    .local v16, "$i$f$filterTo":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_8
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_c

    move-object/from16 v18, v2

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .local v2, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v19, v2

    check-cast v19, Lexplorer/LogDay;

    .local v19, "it":Lexplorer/LogDay;
    const/16 v20, 0x0

    .line 3414
    .local v20, "$i$a$-filter-YearKt$Recovery$5$3$4$weeks$1$1":I
    move-object/from16 v22, v8

    .end local v8    # "$this$filter$iv":Ljava/lang/Iterable;
    .local v22, "$this$filter$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v19 .. v19}, Lexplorer/LogDay;->getResult()Ljava/lang/String;

    move-result-object v8

    move/from16 v23, v9

    .end local v9    # "$i$f$filter":I
    .local v23, "$i$f$filter":I
    const-string v9, "Protected"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x1

    .line 5605
    .end local v19    # "it":Lexplorer/LogDay;
    .end local v20    # "$i$a$-filter-YearKt$Recovery$5$3$4$weeks$1$1":I
    xor-int/2addr v8, v9

    if-eqz v8, :cond_b

    invoke-interface {v12, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_b
    move-object/from16 v2, v18

    move-object/from16 v8, v22

    move/from16 v9, v23

    goto :goto_8

    .line 5606
    .end local v2    # "element$iv$iv":Ljava/lang/Object;
    .end local v22    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$filter":I
    .restart local v8    # "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v9    # "$i$f$filter":I
    :cond_c
    move-object/from16 v18, v2

    move-object/from16 v22, v8

    move/from16 v23, v9

    .end local v8    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$filter":I
    .end local v12    # "destination$iv$iv":Ljava/util/Collection;
    .end local v15    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$filterTo":I
    .restart local v22    # "$this$filter$iv":Ljava/lang/Iterable;
    .restart local v23    # "$i$f$filter":I
    move-object v2, v12

    check-cast v2, Ljava/util/List;

    .line 5604
    nop

    .end local v22    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$filter":I
    check-cast v2, Ljava/lang/Iterable;

    .line 3414
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v8, 0x0

    move-wide v15, v8

    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lexplorer/LogDay;

    .line 5607
    nop

    .local v12, "it":Lexplorer/LogDay;
    const/16 v17, 0x0

    .line 3414
    .local v17, "$i$a$-sumOfDouble-YearKt$Recovery$5$3$4$weeks$1$2":I
    invoke-virtual {v12}, Lexplorer/LogDay;->getWork()Lexplorer/WeekSession;

    move-result-object v19

    invoke-virtual/range {v19 .. v19}, Lexplorer/WeekSession;->getDistance()D

    move-result-wide v19

    .end local v12    # "it":Lexplorer/LogDay;
    .end local v17    # "$i$a$-sumOfDouble-YearKt$Recovery$5$3$4$weeks$1$2":I
    add-double v15, v15, v19

    goto :goto_9

    :cond_d
    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    move-object v12, v4

    check-cast v12, Ljava/lang/Iterable;

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_a
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_e

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lexplorer/LogDay;

    .line 5607
    nop

    .local v15, "it":Lexplorer/LogDay;
    const/16 v16, 0x0

    .line 3414
    .local v16, "$i$a$-sumOfDouble-YearKt$Recovery$5$3$4$weeks$1$3":I
    invoke-virtual {v15}, Lexplorer/LogDay;->getActual()D

    move-result-wide v15

    .end local v15    # "it":Lexplorer/LogDay;
    .end local v16    # "$i$a$-sumOfDouble-YearKt$Recovery$5$3$4$weeks$1$3":I
    add-double/2addr v8, v15

    goto :goto_a

    :cond_e
    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    invoke-static {v2, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    .line 3411
    .end local v4    # "rows":Ljava/util/List;
    .end local v13    # "$i$a$-List-YearKt$Recovery$5$3$4$weeks$1":I
    .end local v14    # "start":Ljava/time/LocalDate;
    .end local v26    # "n":I
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    move-object v8, v5

    move-object/from16 v2, v18

    const-wide/16 v4, 0x1

    const/4 v9, 0x6

    const v12, -0x4ee9b9da

    goto/16 :goto_4

    :cond_f
    move-object v5, v8

    move-object v2, v3

    check-cast v2, Ljava/util/List;

    .line 3416
    .local v2, "weeks":Ljava/util/List;
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlin/Pair;

    .line 5607
    .local v4, "it":Lkotlin/Pair;
    const/4 v8, 0x0

    .line 3416
    .local v8, "$i$a$-maxOf-YearKt$Recovery$5$3$4$peak$1":I
    invoke-virtual {v4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v11

    invoke-virtual {v4}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v13

    invoke-static {v11, v12, v13, v14}, Ljava/lang/Math;->max(DD)D

    move-result-wide v11

    .end local v4    # "it":Lkotlin/Pair;
    .end local v8    # "$i$a$-maxOf-YearKt$Recovery$5$3$4$peak$1":I
    :goto_b
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkotlin/Pair;

    .line 5607
    .restart local v4    # "it":Lkotlin/Pair;
    const/4 v8, 0x0

    .line 3416
    .restart local v8    # "$i$a$-maxOf-YearKt$Recovery$5$3$4$peak$1":I
    invoke-virtual {v4}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v13

    invoke-virtual {v4}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    move-object v15, v3

    move-object/from16 v16, v4

    .end local v4    # "it":Lkotlin/Pair;
    .local v16, "it":Lkotlin/Pair;
    invoke-virtual {v9}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v3

    invoke-static {v13, v14, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    .end local v8    # "$i$a$-maxOf-YearKt$Recovery$5$3$4$peak$1":I
    .end local v16    # "it":Lkotlin/Pair;
    invoke-static {v11, v12, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v11

    move-object v3, v15

    goto :goto_b

    :cond_10
    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    invoke-static {v3, v4, v11, v12}, Ljava/lang/Math;->max(DD)D

    move-result-wide v3

    .local v3, "peak":D
    const v8, 0x6e3c21fe

    invoke-interface {v10, v8}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    .line 3417
    const/4 v8, 0x0

    move v9, v8

    .local v9, "invalid$iv":Z
    move-object/from16 v8, p2

    .local v8, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/4 v11, 0x0

    .line 5608
    .local v11, "$i$f$cache":I
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v12

    .local v12, "it$iv":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 5609
    .local v13, "$i$a$-let-ComposerKt$cache$1$iv":I
    sget-object v14, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v14}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v14

    const/4 v15, 0x0

    if-ne v12, v14, :cond_11

    .line 5610
    const/4 v14, 0x0

    .line 3417
    .local v14, "$i$a$-cache-YearKt$Recovery$5$3$4$grow$1":I
    move/from16 v18, v9

    move/from16 v19, v11

    const/4 v9, 0x2

    const/4 v11, 0x0

    .end local v9    # "invalid$iv":Z
    .end local v11    # "$i$f$cache":I
    .local v18, "invalid$iv":Z
    .local v19, "$i$f$cache":I
    invoke-static {v15, v15, v9, v11}, Landroidx/compose/animation/core/AnimatableKt;->Animatable$default(FFILjava/lang/Object;)Landroidx/compose/animation/core/Animatable;

    move-result-object v14

    .line 5610
    .end local v14    # "$i$a$-cache-YearKt$Recovery$5$3$4$grow$1":I
    move-object v9, v14

    .line 5611
    .local v9, "value$iv":Ljava/lang/Object;
    invoke-interface {v8, v9}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5612
    move-object v12, v9

    .end local v9    # "value$iv":Ljava/lang/Object;
    goto :goto_c

    .line 5613
    .end local v18    # "invalid$iv":Z
    .end local v19    # "$i$f$cache":I
    .local v9, "invalid$iv":Z
    .restart local v11    # "$i$f$cache":I
    :cond_11
    move/from16 v18, v9

    move/from16 v19, v11

    .line 5608
    .end local v9    # "invalid$iv":Z
    .end local v11    # "$i$f$cache":I
    .end local v12    # "it$iv":Ljava/lang/Object;
    .end local v13    # "$i$a$-let-ComposerKt$cache$1$iv":I
    .restart local v18    # "invalid$iv":Z
    .restart local v19    # "$i$f$cache":I
    :goto_c
    nop

    .line 3417
    .end local v8    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v18    # "invalid$iv":Z
    .end local v19    # "$i$f$cache":I
    move-object v8, v12

    check-cast v8, Landroidx/compose/animation/core/Animatable;

    .local v8, "grow":Landroidx/compose/animation/core/Animatable;
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 3418
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const v11, 0x4c5de2

    invoke-interface {v10, v11}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v10, v8}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v11

    .local v11, "invalid$iv":Z
    move-object/from16 v12, p2

    .local v12, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/4 v13, 0x0

    .line 5614
    .local v13, "$i$f$cache":I
    invoke-interface {v12}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v14

    .local v14, "it$iv":Ljava/lang/Object;
    const/16 v18, 0x0

    .line 5615
    .local v18, "$i$a$-let-ComposerKt$cache$1$iv":I
    if-nez v11, :cond_13

    sget-object v19, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v15

    if-ne v14, v15, :cond_12

    goto :goto_d

    .line 5619
    :cond_12
    move/from16 v19, v11

    move/from16 v22, v13

    goto :goto_e

    .line 5616
    :cond_13
    :goto_d
    const/4 v15, 0x0

    .line 3418
    .local v15, "$i$a$-cache-YearKt$Recovery$5$3$4$2":I
    move/from16 v19, v11

    .end local v11    # "invalid$iv":Z
    .local v19, "invalid$iv":Z
    new-instance v11, Lexplorer/YearKt$Recovery$5$3$4$2$1;

    move/from16 v22, v13

    const/4 v13, 0x0

    .end local v13    # "$i$f$cache":I
    .local v22, "$i$f$cache":I
    invoke-direct {v11, v8, v13}, Lexplorer/YearKt$Recovery$5$3$4$2$1;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    check-cast v11, Lkotlin/jvm/functions/Function2;

    .line 5616
    .end local v15    # "$i$a$-cache-YearKt$Recovery$5$3$4$2":I
    nop

    .line 5617
    .local v11, "value$iv":Ljava/lang/Object;
    invoke-interface {v12, v11}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5618
    move-object v14, v11

    .line 5614
    .end local v11    # "value$iv":Ljava/lang/Object;
    .end local v14    # "it$iv":Ljava/lang/Object;
    .end local v18    # "$i$a$-let-ComposerKt$cache$1$iv":I
    :goto_e
    nop

    .line 3418
    .end local v12    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v19    # "invalid$iv":Z
    .end local v22    # "$i$f$cache":I
    check-cast v14, Lkotlin/jvm/functions/Function2;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/4 v11, 0x6

    invoke-static {v9, v14, v10, v11}, Landroidx/compose/runtime/EffectsKt;->LaunchedEffect(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    .line 3419
    move-object v9, v2

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    iget-wide v11, v0, Lexplorer/YearKt$Recovery$5$3$4;->$tint:J

    iget-object v15, v0, Lexplorer/YearKt$Recovery$5$3$4;->$dateFormat:Ljava/time/format/DateTimeFormatter;

    const/16 v22, 0x0

    .line 5620
    .local v22, "$i$f$forEachIndexed":I
    const/4 v13, 0x0

    .line 5621
    .local v13, "index$iv":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v23

    :goto_f
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1c

    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v24

    .local v24, "item$iv":Ljava/lang/Object;
    add-int/lit8 v25, v13, 0x1

    .end local v13    # "index$iv":I
    .local v25, "index$iv":I
    if-gez v13, :cond_14

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_14
    move-object/from16 v14, v24

    check-cast v14, Lkotlin/Pair;

    .local v13, "n":I
    .local v14, "pair":Lkotlin/Pair;
    const/16 v26, 0x0

    .line 3420
    .local v26, "$i$a$-forEachIndexed-YearKt$Recovery$5$3$4$3":I
    move-wide/from16 v28, v11

    int-to-long v11, v13

    invoke-virtual {v1, v11, v12}, Ljava/time/LocalDate;->minusWeeks(J)Ljava/time/LocalDate;

    move-result-object v11

    .line 3421
    .local v11, "start":Ljava/time/LocalDate;
    sget-object v12, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v12, Landroidx/compose/ui/Modifier;

    move-object/from16 v30, v1

    move-object/from16 v31, v2

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    .end local v1    # "monday":Ljava/time/LocalDate;
    .end local v2    # "weeks":Ljava/util/List;
    .local v30, "monday":Ljava/time/LocalDate;
    .local v31, "weeks":Ljava/util/List;
    invoke-static {v12, v1, v2, v0}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v12

    .local v12, "modifier$iv":Landroidx/compose/ui/Modifier;
    sget-object v0, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v0}, Landroidx/compose/foundation/layout/Arrangement;->getSpaceBetween()Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;

    move-result-object v0

    check-cast v0, Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    .local v0, "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    const/16 v1, 0x36

    .local v1, "$changed$iv":I
    const/4 v2, 0x0

    .line 5622
    .local v2, "$i$f$Row":I
    move/from16 v18, v2

    const v2, 0x2952b718

    .end local v2    # "$i$f$Row":I
    .local v18, "$i$f$Row":I
    invoke-static {v10, v2, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 5623
    sget-object v19, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/ui/Alignment$Companion;->getTop()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v2

    .line 5626
    .local v2, "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    shr-int/lit8 v19, v1, 0x3

    and-int/lit8 v19, v19, 0xe

    shr-int/lit8 v33, v1, 0x3

    and-int/lit8 v33, v33, 0x70

    move-object/from16 v34, v7

    or-int v7, v19, v33

    invoke-static {v0, v2, v10, v7}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v7

    .line 5630
    .local v7, "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v19, v1, 0x3

    and-int/lit8 v19, v19, 0x70

    .line 5627
    nop

    .local v19, "$changed$iv$iv":I
    move-object/from16 v33, v12

    .local v33, "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    const/16 v35, 0x0

    .line 5631
    .local v35, "$i$f$Layout":I
    move-object/from16 v36, v0

    const v0, -0x4ee9b9da

    .end local v0    # "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .local v36, "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    invoke-static {v10, v0, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 5632
    const/4 v0, 0x0

    invoke-static {v10, v0}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v27

    .line 5633
    .local v27, "compositeKeyHash$iv$iv":I
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v0

    .line 5634
    .local v0, "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    move-object/from16 v39, v2

    move-object/from16 v2, v33

    move-object/from16 v33, v6

    .end local v33    # "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    .local v2, "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    .local v39, "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    invoke-static {v10, v2}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v6

    .line 5636
    .local v6, "materialized$iv$iv":Landroidx/compose/ui/Modifier;
    sget-object v40, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v40 .. v40}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v40

    move-object/from16 v41, v2

    .end local v2    # "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    .local v41, "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v2, v19, 0x6

    and-int/lit16 v2, v2, 0x380

    const/16 v32, 0x6

    or-int/lit8 v2, v2, 0x6

    .line 5635
    nop

    .local v2, "$changed$iv$iv$iv":I
    move-object/from16 v42, v40

    .local v42, "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    const/16 v40, 0x0

    .line 5637
    .local v40, "$i$f$ReusableComposeNode":I
    move-object/from16 v43, v9

    const v9, -0x2942ffcf

    .end local v9    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .local v43, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    invoke-static {v10, v9, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 5638
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v9

    instance-of v9, v9, Landroidx/compose/runtime/Applier;

    if-nez v9, :cond_15

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 5639
    :cond_15
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 5640
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v9

    if-eqz v9, :cond_16

    .line 5641
    move-object/from16 v9, v42

    .end local v42    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .local v9, "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    invoke-interface {v10, v9}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_10

    .line 5643
    .end local v9    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .restart local v42    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    :cond_16
    move-object/from16 v9, v42

    .end local v42    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .restart local v9    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 5645
    :goto_10
    move-object/from16 v42, v5

    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v5

    .local v5, "$this$Layout_u24lambda_u240$iv$iv":Landroidx/compose/runtime/Composer;
    const/16 v44, 0x0

    .line 5646
    .local v44, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1$iv$iv":I
    sget-object v45, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v46, v9

    .end local v9    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .local v46, "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v45 .. v45}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    invoke-static {v5, v7, v9}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5647
    sget-object v9, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    invoke-static {v5, v0, v9}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5648
    sget-object v9, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v9

    .local v9, "block$iv$iv$iv":Lkotlin/jvm/functions/Function2;
    const/16 v45, 0x0

    .line 5649
    .local v45, "$i$f$set-impl":I
    move-object/from16 v48, v5

    .local v48, "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    const/16 v49, 0x0

    .line 5650
    .local v49, "$i$a$-with-Updater$set$1$iv$iv$iv":I
    invoke-interface/range {v48 .. v48}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v50

    if-nez v50, :cond_18

    move-object/from16 v50, v0

    .end local v0    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    .local v50, "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-interface/range {v48 .. v48}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v51, v7

    .end local v7    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v51, "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v0, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    goto :goto_11

    :cond_17
    move-object/from16 v7, v48

    goto :goto_12

    .end local v50    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v51    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v0    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v7    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    :cond_18
    move-object/from16 v50, v0

    move-object/from16 v51, v7

    .line 5651
    .end local v0    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v7    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v50    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v51    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    :goto_11
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v7, v48

    .end local v48    # "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    .local v7, "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    invoke-interface {v7, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5652
    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v0, v9}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5654
    :goto_12
    nop

    .line 5649
    .end local v7    # "$this$set_impl_u24lambda_u240$iv$iv$iv":Landroidx/compose/runtime/Composer;
    .end local v49    # "$i$a$-with-Updater$set$1$iv$iv$iv":I
    nop

    .line 5654
    nop

    .line 5655
    .end local v9    # "block$iv$iv$iv":Lkotlin/jvm/functions/Function2;
    .end local v45    # "$i$f$set-impl":I
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v5, v6, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 5656
    nop

    .line 5645
    .end local v5    # "$this$Layout_u24lambda_u240$iv$iv":Landroidx/compose/runtime/Composer;
    .end local v44    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1$iv$iv":I
    nop

    .line 5657
    shr-int/lit8 v0, v2, 0x6

    and-int/lit8 v0, v0, 0xe

    .local v0, "$changed$iv":I
    move-object/from16 v5, p2

    .local v5, "$composer$iv":Landroidx/compose/runtime/Composer;
    const/4 v7, 0x0

    .line 5628
    .local v7, "$i$a$-Layout-RowKt$Row$1$iv":I
    move/from16 v37, v0

    move-object/from16 v9, v47

    const v0, -0x184d8b46

    .end local v0    # "$changed$iv":I
    .local v37, "$changed$iv":I
    invoke-static {v5, v0, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v44, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v45, v1, 0x6

    and-int/lit8 v45, v45, 0x70

    const/16 v32, 0x6

    or-int/lit8 v45, v45, 0x6

    .local v45, "$changed":I
    check-cast v44, Landroidx/compose/foundation/layout/RowScope;

    .local v44, "$this$invoke_u24lambda_u2411_u24lambda_u249":Landroidx/compose/foundation/layout/RowScope;
    move-object/from16 v58, v5

    .local v58, "$composer":Landroidx/compose/runtime/Composer;
    const/16 v47, 0x0

    .line 3422
    .local v47, "$i$a$-Row-YearKt$Recovery$5$3$4$3$1":I
    if-nez v13, :cond_19

    const-string v48, "This week"

    goto :goto_13

    :cond_19
    invoke-virtual {v11, v15}, Ljava/time/LocalDate;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;

    move-result-object v48

    :goto_13
    move-object/from16 v52, v48

    invoke-static/range {v52 .. v52}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v48, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual/range {v48 .. v48}, Landroidx/compose/ui/graphics/Color$Companion;->getLightGray-0d7_KjU()J

    move-result-wide v54

    const/16 v59, 0x1b0

    const/16 v60, 0x18

    const/high16 v53, 0x41500000    # 13.0f

    const/16 v56, 0x0

    const/16 v57, 0x0

    invoke-static/range {v52 .. v60}, Lexplorer/YearKt;->access$Label-T042LqI(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    .line 3423
    sget-object v48, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    move/from16 v49, v1

    .end local v1    # "$changed$iv":I
    .local v49, "$changed$iv":I
    invoke-virtual {v14}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v1

    move/from16 v52, v2

    .end local v2    # "$changed$iv$iv$iv":I
    .local v52, "$changed$iv$iv$iv":I
    invoke-virtual {v14}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x2

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.1f / %.1f km"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v61

    const/16 v66, 0x1b0

    const/16 v67, 0x18

    const/high16 v60, 0x41600000    # 14.0f

    const/16 v63, 0x0

    const/16 v64, 0x0

    move-object/from16 v59, v0

    move-object/from16 v65, v58

    invoke-static/range {v59 .. v67}, Lexplorer/YearKt;->access$Label-T042LqI(Ljava/lang/String;FJLandroidx/compose/ui/Modifier;ZLandroidx/compose/runtime/Composer;II)V

    .line 3424
    nop

    .line 5628
    .end local v44    # "$this$invoke_u24lambda_u2411_u24lambda_u249":Landroidx/compose/foundation/layout/RowScope;
    .end local v45    # "$changed":I
    .end local v47    # "$i$a$-Row-YearKt$Recovery$5$3$4$3$1":I
    .end local v58    # "$composer":Landroidx/compose/runtime/Composer;
    invoke-static {v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5657
    .end local v5    # "$composer$iv":Landroidx/compose/runtime/Composer;
    .end local v7    # "$i$a$-Layout-RowKt$Row$1$iv":I
    .end local v37    # "$changed$iv":I
    nop

    .line 5658
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 5637
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5659
    nop

    .line 5631
    .end local v40    # "$i$f$ReusableComposeNode":I
    .end local v46    # "factory$iv$iv$iv":Lkotlin/jvm/functions/Function0;
    .end local v52    # "$changed$iv$iv$iv":I
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5660
    nop

    .line 5622
    .end local v6    # "materialized$iv$iv":Landroidx/compose/ui/Modifier;
    .end local v19    # "$changed$iv$iv":I
    .end local v27    # "compositeKeyHash$iv$iv":I
    .end local v35    # "$i$f$Layout":I
    .end local v41    # "modifier$iv$iv":Landroidx/compose/ui/Modifier;
    .end local v50    # "localMap$iv$iv":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 5661
    nop

    .line 3425
    .end local v12    # "modifier$iv":Landroidx/compose/ui/Modifier;
    .end local v18    # "$i$f$Row":I
    .end local v36    # "horizontalArrangement$iv":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v39    # "verticalAlignment$iv":Landroidx/compose/ui/Alignment$Vertical;
    .end local v49    # "$changed$iv":I
    .end local v51    # "measurePolicy$iv":Landroidx/compose/ui/layout/MeasurePolicy;
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v5, 0x1

    invoke-static {v0, v2, v5, v1}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    const/16 v6, 0xd

    .local v6, "$this$dp$iv":I
    const/4 v7, 0x0

    .line 5662
    .local v7, "$i$f$getDp":I
    int-to-float v12, v6

    invoke-static {v12}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 3425
    .end local v6    # "$this$dp$iv":I
    .end local v7    # "$i$f$getDp":I
    invoke-static {v0, v6}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v0

    const v6, -0x48fade91

    invoke-interface {v10, v6}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-interface {v10, v14}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v6

    invoke-interface {v10, v3, v4}, Landroidx/compose/runtime/Composer;->changed(D)Z

    move-result v7

    or-int/2addr v6, v7

    invoke-interface {v10, v8}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v6, v7

    move-wide/from16 v1, v28

    invoke-interface {v10, v1, v2}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v7

    or-int/2addr v6, v7

    .local v6, "invalid$iv":Z
    move-object/from16 v7, p2

    .local v7, "$this$cache$iv":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .line 5663
    .local v12, "$i$f$cache":I
    invoke-interface {v7}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    .local v5, "it$iv":Ljava/lang/Object;
    const/16 v27, 0x0

    .line 5664
    .local v27, "$i$a$-let-ComposerKt$cache$1$iv":I
    if-nez v6, :cond_1b

    sget-object v18, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move/from16 v28, v6

    .end local v6    # "invalid$iv":Z
    .local v28, "invalid$iv":Z
    invoke-virtual/range {v18 .. v18}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v6

    if-ne v5, v6, :cond_1a

    goto :goto_14

    .line 5668
    :cond_1a
    move/from16 v35, v13

    move-object/from16 v36, v14

    move-object/from16 v20, v15

    const/16 v37, 0x2

    const/16 v39, 0x0

    const/16 v40, 0x0

    goto :goto_15

    .line 5664
    .end local v28    # "invalid$iv":Z
    .restart local v6    # "invalid$iv":Z
    :cond_1b
    move/from16 v28, v6

    .line 5665
    .end local v6    # "invalid$iv":Z
    .restart local v28    # "invalid$iv":Z
    :goto_14
    const/4 v6, 0x0

    .line 3425
    .local v6, "$i$a$-cache-YearKt$Recovery$5$3$4$3$2":I
    new-instance v29, Lexplorer/YearKt$Recovery$5$3$4$3$2$1;

    move/from16 v35, v13

    .end local v13    # "n":I
    .local v35, "n":I
    move-object/from16 v13, v29

    move-object/from16 v36, v14

    .end local v14    # "pair":Lkotlin/Pair;
    .local v36, "pair":Lkotlin/Pair;
    move-object/from16 v20, v15

    const/16 v37, 0x2

    const/16 v39, 0x0

    const/16 v40, 0x0

    move-wide v15, v3

    move-object/from16 v17, v8

    move-wide/from16 v18, v1

    invoke-direct/range {v13 .. v19}, Lexplorer/YearKt$Recovery$5$3$4$3$2$1;-><init>(Lkotlin/Pair;DLandroidx/compose/animation/core/Animatable;J)V

    check-cast v29, Lkotlin/jvm/functions/Function1;

    .line 5665
    .end local v6    # "$i$a$-cache-YearKt$Recovery$5$3$4$3$2":I
    move-object/from16 v6, v29

    .line 5666
    .local v6, "value$iv":Ljava/lang/Object;
    invoke-interface {v7, v6}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 5667
    move-object v5, v6

    .line 5663
    .end local v5    # "it$iv":Ljava/lang/Object;
    .end local v6    # "value$iv":Ljava/lang/Object;
    .end local v27    # "$i$a$-let-ComposerKt$cache$1$iv":I
    :goto_15
    nop

    .line 3425
    .end local v7    # "$this$cache$iv":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$cache":I
    .end local v28    # "invalid$iv":Z
    check-cast v5, Lkotlin/jvm/functions/Function1;

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/4 v6, 0x6

    invoke-static {v0, v5, v10, v6}, Landroidx/compose/foundation/CanvasKt;->Canvas(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    .line 3434
    nop

    .line 5621
    .end local v11    # "start":Ljava/time/LocalDate;
    .end local v26    # "$i$a$-forEachIndexed-YearKt$Recovery$5$3$4$3":I
    .end local v35    # "n":I
    .end local v36    # "pair":Lkotlin/Pair;
    move-object/from16 v0, p0

    move-wide v11, v1

    move-object/from16 v47, v9

    move-object/from16 v15, v20

    move/from16 v13, v25

    move-object/from16 v1, v30

    move-object/from16 v2, v31

    move-object/from16 v6, v33

    move-object/from16 v7, v34

    move-object/from16 v5, v42

    move-object/from16 v9, v43

    .end local v24    # "item$iv":Ljava/lang/Object;
    goto/16 :goto_f

    .line 5669
    .end local v25    # "index$iv":I
    .end local v30    # "monday":Ljava/time/LocalDate;
    .end local v31    # "weeks":Ljava/util/List;
    .end local v43    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .local v1, "monday":Ljava/time/LocalDate;
    .local v2, "weeks":Ljava/util/List;
    .local v9, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .local v13, "index$iv":I
    :cond_1c
    move-object/from16 v30, v1

    move-object/from16 v31, v2

    move-object/from16 v43, v9

    .end local v1    # "monday":Ljava/time/LocalDate;
    .end local v2    # "weeks":Ljava/util/List;
    .end local v9    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v13    # "index$iv":I
    .end local v22    # "$i$f$forEachIndexed":I
    .restart local v30    # "monday":Ljava/time/LocalDate;
    .restart local v31    # "weeks":Ljava/util/List;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 3435
    .end local v3    # "peak":D
    .end local v8    # "grow":Landroidx/compose/animation/core/Animatable;
    .end local v30    # "monday":Ljava/time/LocalDate;
    .end local v31    # "weeks":Ljava/util/List;
    :cond_1d
    :goto_16
    return-void

    .line 3416
    .restart local v1    # "monday":Ljava/time/LocalDate;
    .restart local v2    # "weeks":Ljava/util/List;
    :cond_1e
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
