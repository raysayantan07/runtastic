.class final Lexplorer/RecordedRunKt$RecordedPage$1$1$3;
.super Ljava/lang/Object;
.source "RecordedRun.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/RecordedRunKt;->RecordedPage(Lexplorer/Run;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/foundation/lazy/LazyItemScope;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRecordedRun.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RecordedRun.kt\nexplorer/RecordedRunKt$RecordedPage$1$1$3\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Column.kt\nandroidx/compose/foundation/layout/ColumnKt\n+ 4 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 5 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 6 Composer.kt\nandroidx/compose/runtime/Updater\n*L\n1#1,265:1\n113#2:266\n87#3:267\n84#3,9:268\n94#3:307\n79#4,6:277\n86#4,3:292\n89#4,2:301\n93#4:306\n347#5,9:283\n356#5,3:303\n4206#6,6:295\n*S KotlinDebug\n*F\n+ 1 RecordedRun.kt\nexplorer/RecordedRunKt$RecordedPage$1$1$3\n*L\n224#1:266\n224#1:267\n224#1:268,9\n224#1:307\n224#1:277,6\n224#1:292,3\n224#1:301,2\n224#1:306\n224#1:283,9\n224#1:303,3\n224#1:295,6\n*E\n"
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
.field final synthetic $run:Lexplorer/Run;

.field final synthetic $running:Z


# direct methods
.method constructor <init>(Lexplorer/Run;Z)V
    .locals 0

    iput-object p1, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$3;->$run:Lexplorer/Run;

    iput-boolean p2, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$3;->$running:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;

    .line 223
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyItemScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/RecordedRunKt$RecordedPage$1$1$3;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyItemScope;Landroidx/compose/runtime/Composer;I)V
    .locals 56
    .param p1, "$this$item"    # Landroidx/compose/foundation/lazy/LazyItemScope;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "$this$item"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "C223@11322L862:RecordedRun.kt#vwezlt"

    invoke-static {v1, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x11

    const/16 v5, 0x10

    if-ne v3, v5, :cond_1

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 307
    :cond_0
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_5

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, -0x1

    const-string v5, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:223)"

    const v6, -0x25a28167

    invoke-static {v6, v2, v3, v5}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 224
    :cond_2
    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v3, Landroidx/compose/ui/Modifier;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static {v3, v5, v6, v7}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    invoke-static {}, Lexplorer/RecordedRunKt;->access$getCitrus$p()J

    move-result-wide v8

    const/16 v5, 0x17

    .local v5, "$this$dp\\1":I
    const/4 v10, 0x0

    .line 266
    .local v10, "$i$f$getDp\\1\\224":I
    int-to-float v11, v5

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 224
    .end local v5    # "$this$dp\\1":I
    .end local v10    # "$i$f$getDp\\1\\224":I
    invoke-static {v5}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v5

    check-cast v5, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v3, v8, v9, v5}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    const/16 v5, 0x13

    .local v5, "$this$dp\\2":I
    const/4 v8, 0x0

    .line 266
    .local v8, "$i$f$getDp\\2\\224":I
    int-to-float v9, v5

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 224
    .end local v5    # "$this$dp\\2":I
    .end local v8    # "$i$f$getDp\\2\\224":I
    invoke-static {v3, v5}, Landroidx/compose/foundation/layout/PaddingKt;->padding-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v3

    .local v3, "modifier\\3":Landroidx/compose/ui/Modifier;
    iget-object v5, v0, Lexplorer/RecordedRunKt$RecordedPage$1$1$3;->$run:Lexplorer/Run;

    iget-boolean v8, v0, Lexplorer/RecordedRunKt$RecordedPage$1$1$3;->$running:Z

    const/4 v9, 0x0

    .local v9, "$changed\\3":I
    const/4 v10, 0x0

    .line 267
    .local v10, "$i$f$Column\\3\\224":I
    const v11, -0x1cd0f17e

    const-string v12, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo"

    invoke-static {v1, v11, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 268
    sget-object v11, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v11}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object v11

    .line 269
    .local v11, "verticalArrangement\\3":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    sget-object v12, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v12}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v12

    .line 272
    .local v12, "horizontalAlignment\\3":Landroidx/compose/ui/Alignment$Horizontal;
    shr-int/lit8 v13, v9, 0x3

    and-int/lit8 v13, v13, 0xe

    shr-int/lit8 v14, v9, 0x3

    and-int/lit8 v14, v14, 0x70

    or-int/2addr v13, v14

    invoke-static {v11, v12, v1, v13}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v13

    .line 276
    .local v13, "measurePolicy\\3":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v14, v9, 0x3

    and-int/lit8 v14, v14, 0x70

    .line 273
    move-object v15, v3

    .local v14, "$changed\\4":I
    .local v15, "modifier\\4":Landroidx/compose/ui/Modifier;
    const/16 v16, 0x0

    .line 277
    .local v16, "$i$f$Layout\\4\\273":I
    const v6, -0x4ee9b9da

    const-string v7, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh"

    invoke-static {v1, v6, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 278
    const/4 v6, 0x0

    invoke-static {v1, v6}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v7

    .line 279
    .local v7, "compositeKeyHash\\4":I
    move/from16 v18, v6

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v6

    .line 280
    .local v6, "localMap\\4":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v1, v15}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v0

    .line 282
    .local v0, "materialized\\4":Landroidx/compose/ui/Modifier;
    sget-object v19, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v19

    shl-int/lit8 v2, v14, 0x6

    and-int/lit16 v2, v2, 0x380

    or-int/lit8 v2, v2, 0x6

    .line 281
    nop

    .local v2, "$changed\\5":I
    move-object/from16 v20, v19

    .local v20, "factory\\5":Lkotlin/jvm/functions/Function0;
    const/16 v19, 0x0

    .line 283
    .local v19, "$i$f$ReusableComposeNode\\5\\281":I
    move/from16 v21, v2

    .end local v2    # "$changed\\5":I
    .local v21, "$changed\\5":I
    const v2, -0x2942ffcf

    move-object/from16 v22, v3

    .end local v3    # "modifier\\3":Landroidx/compose/ui/Modifier;
    .local v22, "modifier\\3":Landroidx/compose/ui/Modifier;
    const-string v3, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp"

    invoke-static {v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 284
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v2

    instance-of v2, v2, Landroidx/compose/runtime/Applier;

    if-nez v2, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 285
    :cond_3
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 286
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 287
    move-object/from16 v2, v20

    .end local v20    # "factory\\5":Lkotlin/jvm/functions/Function0;
    .local v2, "factory\\5":Lkotlin/jvm/functions/Function0;
    invoke-interface {v1, v2}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_1

    .line 289
    .end local v2    # "factory\\5":Lkotlin/jvm/functions/Function0;
    .restart local v20    # "factory\\5":Lkotlin/jvm/functions/Function0;
    :cond_4
    move-object/from16 v2, v20

    .end local v20    # "factory\\5":Lkotlin/jvm/functions/Function0;
    .restart local v2    # "factory\\5":Lkotlin/jvm/functions/Function0;
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 291
    :goto_1
    invoke-static {v1}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v3

    .local v3, "$this$Layout_u24lambda_u240\\6":Landroidx/compose/runtime/Composer;
    const/16 v20, 0x0

    .line 292
    .local v20, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\6\\291\\4":I
    sget-object v23, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v23 .. v23}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v3, v13, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 293
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v3, v6, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 294
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    .local v1, "block\\7":Lkotlin/jvm/functions/Function2;
    const/16 v23, 0x0

    .line 295
    .local v23, "$i$f$set-impl\\7\\294":I
    move-object/from16 v24, v3

    .local v24, "$this$set_impl_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    const/16 v25, 0x0

    .line 296
    .local v25, "$i$a$-with-Updater$set$1\\8\\295\\7":I
    invoke-interface/range {v24 .. v24}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v26

    if-nez v26, :cond_6

    move-object/from16 v26, v2

    .end local v2    # "factory\\5":Lkotlin/jvm/functions/Function0;
    .local v26, "factory\\5":Lkotlin/jvm/functions/Function0;
    invoke-interface/range {v24 .. v24}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_2

    :cond_5
    move-object/from16 v4, v24

    goto :goto_3

    .end local v26    # "factory\\5":Lkotlin/jvm/functions/Function0;
    .restart local v2    # "factory\\5":Lkotlin/jvm/functions/Function0;
    :cond_6
    move-object/from16 v26, v2

    .line 297
    .end local v2    # "factory\\5":Lkotlin/jvm/functions/Function0;
    .restart local v26    # "factory\\5":Lkotlin/jvm/functions/Function0;
    :goto_2
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v4, v24

    .end local v24    # "$this$set_impl_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    .local v4, "$this$set_impl_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    invoke-interface {v4, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 298
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v3, v2, v1}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 300
    :goto_3
    nop

    .line 295
    .end local v4    # "$this$set_impl_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    .end local v25    # "$i$a$-with-Updater$set$1\\8\\295\\7":I
    nop

    .line 300
    nop

    .line 301
    .end local v1    # "block\\7":Lkotlin/jvm/functions/Function2;
    .end local v23    # "$i$f$set-impl\\7\\294":I
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v3, v0, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 302
    nop

    .line 291
    .end local v3    # "$this$Layout_u24lambda_u240\\6":Landroidx/compose/runtime/Composer;
    .end local v20    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\6\\291\\4":I
    nop

    .line 303
    shr-int/lit8 v1, v21, 0x6

    and-int/lit8 v1, v1, 0xe

    .local v1, "$changed\\9":I
    move-object/from16 v2, p2

    .local v2, "$composer\\9":Landroidx/compose/runtime/Composer;
    const/4 v3, 0x0

    .line 274
    .local v3, "$i$a$-Layout-ColumnKt$Column$1\\9\\303\\3":I
    const v4, -0x16eda499

    move-object/from16 v20, v0

    .end local v0    # "materialized\\4":Landroidx/compose/ui/Modifier;
    .local v20, "materialized\\4":Landroidx/compose/ui/Modifier;
    const-string v0, "C89@4556L9:Column.kt#2w3rfo"

    invoke-static {v2, v4, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    shr-int/lit8 v4, v9, 0x6

    and-int/lit8 v4, v4, 0x70

    or-int/lit8 v4, v4, 0x6

    .local v4, "$changed\\10":I
    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    .local v0, "$this$invoke_u24lambda_u240\\10":Landroidx/compose/foundation/layout/ColumnScope;
    move-object/from16 v48, v2

    .local v48, "$composer\\10":Landroidx/compose/runtime/Composer;
    const/16 v23, 0x0

    .line 225
    .local v23, "$i$a$-Column-RecordedRunKt$RecordedPage$1$1$3$1\\10\\274\\0":I
    move-object/from16 v24, v0

    .end local v0    # "$this$invoke_u24lambda_u240\\10":Landroidx/compose/foundation/layout/ColumnScope;
    .local v24, "$this$invoke_u24lambda_u240\\10":Landroidx/compose/foundation/layout/ColumnScope;
    const v0, -0x68e82336

    move/from16 v25, v1

    .end local v1    # "$changed\\9":I
    .local v25, "$changed\\9":I
    const-string v1, "C224@11444L124:RecordedRun.kt#vwezlt"

    move-object/from16 v52, v2

    .end local v48    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .local v2, "$composer\\10":Landroidx/compose/runtime/Composer;
    .local v52, "$composer\\9":Landroidx/compose/runtime/Composer;
    invoke-static {v2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-virtual {v5}, Lexplorer/Run;->getStart()Ljava/time/Instant;

    move-result-object v0

    invoke-static {v0}, Lexplorer/RecordedRunKt;->access$clock(Ljava/time/Instant;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5}, Lexplorer/Run;->getEnd()Ljava/time/Instant;

    move-result-object v1

    invoke-static {v1}, Lexplorer/RecordedRunKt;->access$clock(Ljava/time/Instant;)Ljava/lang/String;

    move-result-object v1

    .end local v2    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .restart local v48    # "$composer\\10":Landroidx/compose/runtime/Composer;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v53, v3

    .end local v3    # "$i$a$-Layout-ColumnKt$Column$1\\9\\303\\3":I
    .local v53, "$i$a$-Layout-ColumnKt$Column$1\\9\\303\\3":I
    const-string v3, "SAMSUNG HEALTH   \u2022   "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u2013 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    invoke-static {}, Lexplorer/RecordedRunKt;->access$getCoal$p()J

    move-result-wide v29

    const/16 v0, 0xc

    invoke-static {v0}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v31

    sget-object v0, Landroidx/compose/ui/text/font/FontWeight;->Companion:Landroidx/compose/ui/text/font/FontWeight$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getBlack()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v34

    const/16 v50, 0x0

    const v51, 0x1ffd2

    const/16 v28, 0x0

    const/16 v33, 0x0

    const/16 v35, 0x0

    const-wide/16 v36, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const-wide/16 v40, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const v49, 0x30d80

    invoke-static/range {v27 .. v51}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 226
    move-object/from16 v2, v48

    .end local v48    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .restart local v2    # "$composer\\10":Landroidx/compose/runtime/Composer;
    const-string v1, "KCAL"

    const/16 v54, 0x2

    const-string v3, "TIME"

    const/4 v0, 0x3

    if-nez v8, :cond_9

    const v8, -0x68e5d53f

    invoke-interface {v2, v8}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v8, "226@11644L60,227@11737L117"

    invoke-static {v2, v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 227
    invoke-static {v5}, Lexplorer/RecordedRunKt;->access$getKind(Lexplorer/Run;)Ljava/lang/String;

    move-result-object v27

    invoke-static {}, Lexplorer/RecordedRunKt;->access$getHeadline$p()Landroidx/compose/ui/text/font/FontFamily;

    move-result-object v35

    const/16 v8, 0x20

    invoke-static {v8}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v31

    invoke-static {}, Lexplorer/RecordedRunKt;->access$getCoal$p()J

    move-result-wide v29

    const/16 v50, 0x0

    const v51, 0x1ffb2

    const/16 v28, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const-wide/16 v36, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const-wide/16 v40, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const v49, 0x180d80

    move-object/from16 v48, v2

    .end local v2    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .restart local v48    # "$composer\\10":Landroidx/compose/runtime/Composer;
    invoke-static/range {v27 .. v51}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 228
    .end local v48    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .restart local v2    # "$composer\\10":Landroidx/compose/runtime/Composer;
    new-array v0, v0, [Lkotlin/Pair;

    invoke-virtual {v5}, Lexplorer/Run;->getDuration()Ljava/time/Duration;

    move-result-object v8

    invoke-static {v8}, Lexplorer/RecordedRunKt;->access$watch(Ljava/time/Duration;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    aput-object v3, v0, v18

    invoke-virtual {v5}, Lexplorer/Run;->getKcal()D

    move-result-wide v27

    invoke-static/range {v27 .. v28}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    move-object/from16 v17, v0

    move/from16 v55, v4

    move/from16 v0, v18

    const/4 v4, 0x1

    const/4 v8, 0x0

    .end local v4    # "$changed\\10":I
    .local v55, "$changed\\10":I
    invoke-static {v3, v0, v4, v8}, Lexplorer/RecordedRunKt;->fmt$default(Ljava/lang/Double;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v17, v4

    invoke-virtual {v5}, Lexplorer/Run;->getCount()Ljava/lang/Integer;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    :cond_7
    const-string v0, "\u2014"

    :cond_8
    const-string v1, "COUNT"

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    aput-object v0, v17, v54

    invoke-static/range {v17 .. v17}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lexplorer/RecordedRunKt;->access$getCoal$p()J

    move-result-wide v3

    const/16 v1, 0x30

    invoke-static {v0, v3, v4, v2, v1}, Lexplorer/RecordedRunKt;->access$Metrics-RPmYEkk(Ljava/util/List;JLandroidx/compose/runtime/Composer;I)V

    .line 226
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    goto/16 :goto_4

    .line 229
    .end local v55    # "$changed\\10":I
    .restart local v4    # "$changed\\10":I
    :cond_9
    move/from16 v55, v4

    .end local v4    # "$changed\\10":I
    .restart local v55    # "$changed\\10":I
    const v4, -0x68e198f9

    invoke-interface {v2, v4}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v4, "229@11920L77,230@12026L102"

    invoke-static {v2, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 230
    invoke-static {v5}, Lexplorer/RecordedRunKt;->access$getDistanceLabel(Lexplorer/Run;)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " KM"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v27

    invoke-static {}, Lexplorer/RecordedRunKt;->access$getHeadline$p()Landroidx/compose/ui/text/font/FontFamily;

    move-result-object v35

    const/16 v4, 0x38

    invoke-static {v4}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v31

    invoke-static {}, Lexplorer/RecordedRunKt;->access$getCoal$p()J

    move-result-wide v29

    const/16 v50, 0x0

    const v51, 0x1ffb2

    const/16 v28, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const-wide/16 v36, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const-wide/16 v40, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const v49, 0x180d80

    move-object/from16 v48, v2

    .end local v2    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .restart local v48    # "$composer\\10":Landroidx/compose/runtime/Composer;
    invoke-static/range {v27 .. v51}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static {v5,v2}, Lexplorer/TicketBridge;->distanceButton(Lexplorer/Run;Landroidx/compose/runtime/Composer;)V
    .line 231
    .end local v48    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .restart local v2    # "$composer\\10":Landroidx/compose/runtime/Composer;
    new-array v0, v0, [Lkotlin/Pair;

    invoke-virtual {v5}, Lexplorer/Run;->getDuration()Ljava/time/Duration;

    move-result-object v4

    invoke-static {v4}, Lexplorer/RecordedRunKt;->access$watch(Ljava/time/Duration;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v0, v4

    const-string v3, "MIN/KM"

    invoke-static {v5}, Lexplorer/RecordedRunKt;->access$getPaceText(Lexplorer/Run;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v3

    const/4 v8, 0x1

    aput-object v3, v0, v8

    invoke-virtual {v5}, Lexplorer/Run;->getKcal()D

    move-result-wide v27

    invoke-static/range {v27 .. v28}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    const/4 v5, 0x0

    invoke-static {v3, v4, v8, v5}, Lexplorer/RecordedRunKt;->fmt$default(Ljava/lang/Double;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v0, v54

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lexplorer/RecordedRunKt;->access$getCoal$p()J

    move-result-wide v3

    const/16 v1, 0x30

    invoke-static {v0, v3, v4, v2, v1}, Lexplorer/RecordedRunKt;->access$Metrics-RPmYEkk(Ljava/util/List;JLandroidx/compose/runtime/Composer;I)V

    .line 229
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 225
    :goto_4
    invoke-static {v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 233
    nop

    .line 274
    .end local v2    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .end local v23    # "$i$a$-Column-RecordedRunKt$RecordedPage$1$1$3$1\\10\\274\\0":I
    .end local v24    # "$this$invoke_u24lambda_u240\\10":Landroidx/compose/foundation/layout/ColumnScope;
    .end local v55    # "$changed\\10":I
    invoke-static/range {v52 .. v52}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 303
    .end local v25    # "$changed\\9":I
    .end local v52    # "$composer\\9":Landroidx/compose/runtime/Composer;
    .end local v53    # "$i$a$-Layout-ColumnKt$Column$1\\9\\303\\3":I
    nop

    .line 304
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 283
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 305
    nop

    .line 277
    .end local v19    # "$i$f$ReusableComposeNode\\5\\281":I
    .end local v21    # "$changed\\5":I
    .end local v26    # "factory\\5":Lkotlin/jvm/functions/Function0;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 306
    nop

    .line 267
    .end local v6    # "localMap\\4":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v7    # "compositeKeyHash\\4":I
    .end local v14    # "$changed\\4":I
    .end local v15    # "modifier\\4":Landroidx/compose/ui/Modifier;
    .end local v16    # "$i$f$Layout\\4\\273":I
    .end local v20    # "materialized\\4":Landroidx/compose/ui/Modifier;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 307
    nop

    .end local v9    # "$changed\\3":I
    .end local v10    # "$i$f$Column\\3\\224":I
    .end local v11    # "verticalArrangement\\3":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v12    # "horizontalAlignment\\3":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v13    # "measurePolicy\\3":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v22    # "modifier\\3":Landroidx/compose/ui/Modifier;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 234
    :cond_a
    :goto_5
    return-void
.end method
