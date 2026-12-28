.class final Lexplorer/RecordedRunKt$RecordedPage$1$1$1;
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
    value = "SMAP\nRecordedRun.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RecordedRun.kt\nexplorer/RecordedRunKt$RecordedPage$1$1$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Row.kt\nandroidx/compose/foundation/layout/RowKt\n+ 4 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 5 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 6 Composer.kt\nandroidx/compose/runtime/Updater\n+ 7 Column.kt\nandroidx/compose/foundation/layout/ColumnKt\n*L\n1#1,265:1\n113#2:266\n113#2:267\n113#2:305\n113#2:306\n99#3:268\n96#3,9:269\n106#3:351\n79#4,6:278\n86#4,3:293\n89#4,2:302\n79#4,6:317\n86#4,3:332\n89#4,2:341\n93#4:346\n93#4:350\n347#5,9:284\n356#5:304\n347#5,9:323\n356#5,3:343\n357#5,2:348\n4206#6,6:296\n4206#6,6:335\n87#7:307\n84#7,9:308\n94#7:347\n*S KotlinDebug\n*F\n+ 1 RecordedRun.kt\nexplorer/RecordedRunKt$RecordedPage$1$1$1\n*L\n212#1:266\n213#1:267\n214#1:305\n216#1:306\n212#1:268\n212#1:269,9\n212#1:351\n212#1:278,6\n212#1:293,3\n212#1:302,2\n216#1:317,6\n216#1:332,3\n216#1:341,2\n216#1:346\n212#1:350\n212#1:284,9\n212#1:304\n216#1:323,9\n216#1:343,3\n212#1:348,2\n212#1:296,6\n216#1:335,6\n216#1:307\n216#1:308,9\n216#1:347\n*E\n"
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
.field final synthetic $note:Ljava/lang/String;

.field final synthetic $plan:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$1;->$plan:Ljava/lang/String;

    iput-object p2, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$1;->$note:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;

    .line 211
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyItemScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/RecordedRunKt$RecordedPage$1$1$1;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyItemScope;Landroidx/compose/runtime/Composer;I)V
    .locals 98
    .param p1, "$this$item"    # Landroidx/compose/foundation/lazy/LazyItemScope;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "$this$item"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "C211@10411L744:RecordedRun.kt#vwezlt"

    invoke-static {v1, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x11

    const/16 v5, 0x10

    if-ne v3, v5, :cond_1

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 351
    :cond_0
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_8

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, -0x1

    const-string v5, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:211)"

    const v6, -0x2722f443

    invoke-static {v6, v2, v3, v5}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 212
    :cond_2
    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v3, Landroidx/compose/ui/Modifier;

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static {v3, v7, v5, v6}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    const-wide v5, 0xffff2fabL

    invoke-static {v5, v6}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v5

    const/16 v7, 0x16

    .local v7, "$this$dp\\1":I
    const/4 v8, 0x0

    .line 266
    .local v8, "$i$f$getDp\\1\\212":I
    int-to-float v9, v7

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v7

    .line 212
    .end local v7    # "$this$dp\\1":I
    .end local v8    # "$i$f$getDp\\1\\212":I
    invoke-static {v7}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v7

    check-cast v7, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v3, v5, v6, v7}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    .line 213
    const/16 v5, 0x13

    .local v5, "$this$dp\\2":I
    const/4 v6, 0x0

    .line 267
    .local v6, "$i$f$getDp\\2\\213":I
    int-to-float v7, v5

    invoke-static {v7}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 213
    .end local v5    # "$this$dp\\2":I
    .end local v6    # "$i$f$getDp\\2\\213":I
    const/16 v6, 0xf

    .local v6, "$this$dp\\3":I
    const/4 v7, 0x0

    .line 267
    .local v7, "$i$f$getDp\\3\\213":I
    int-to-float v8, v6

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 213
    .end local v6    # "$this$dp\\3":I
    .end local v7    # "$i$f$getDp\\3\\213":I
    invoke-static {v3, v5, v6}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;

    move-result-object v3

    sget-object v5, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/Alignment$Companion;->getCenterVertically()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v5

    .line 212
    iget-object v6, v0, Lexplorer/RecordedRunKt$RecordedPage$1$1$1;->$plan:Ljava/lang/String;

    iget-object v7, v0, Lexplorer/RecordedRunKt$RecordedPage$1$1$1;->$note:Ljava/lang/String;

    const/16 v8, 0x180

    .local v3, "modifier\\4":Landroidx/compose/ui/Modifier;
    .local v5, "verticalAlignment\\4":Landroidx/compose/ui/Alignment$Vertical;
    .local v8, "$changed\\4":I
    move/from16 v32, v8

    .end local v8    # "$changed\\4":I
    .local v32, "$changed\\4":I
    const/16 v33, 0x0

    .line 268
    .local v33, "$i$f$Row\\4\\212":I
    const v8, 0x2952b718

    const-string v9, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo"

    invoke-static {v1, v8, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 269
    sget-object v8, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v8}, Landroidx/compose/foundation/layout/Arrangement;->getStart()Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    move-result-object v8

    .line 273
    .local v8, "horizontalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    shr-int/lit8 v9, v32, 0x3

    and-int/lit8 v9, v9, 0xe

    shr-int/lit8 v10, v32, 0x3

    and-int/lit8 v10, v10, 0x70

    or-int/2addr v9, v10

    invoke-static {v8, v5, v1, v9}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v9

    .line 277
    .local v9, "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v10, v32, 0x3

    and-int/lit8 v10, v10, 0x70

    .line 274
    move-object v11, v3

    .local v11, "modifier\\5":Landroidx/compose/ui/Modifier;
    move/from16 v34, v10

    .local v34, "$changed\\5":I
    const/16 v35, 0x0

    .line 278
    .local v35, "$i$f$Layout\\5\\274":I
    const v10, -0x4ee9b9da

    const-string v12, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh"

    invoke-static {v1, v10, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 279
    const/4 v13, 0x0

    invoke-static {v1, v13}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v36

    .line 280
    .local v36, "compositeKeyHash\\5":I
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v14

    .line 281
    .local v14, "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v1, v11}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v15

    .line 283
    .local v15, "materialized\\5":Landroidx/compose/ui/Modifier;
    sget-object v16, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v16

    shl-int/lit8 v13, v34, 0x6

    and-int/lit16 v13, v13, 0x380

    or-int/lit8 v13, v13, 0x6

    .line 282
    move/from16 v37, v13

    .local v37, "$changed\\6":I
    move-object/from16 v13, v16

    .local v13, "factory\\6":Lkotlin/jvm/functions/Function0;
    const/16 v38, 0x0

    .line 284
    .local v38, "$i$f$ReusableComposeNode\\6\\282":I
    const v10, -0x2942ffcf

    const-string v0, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp"

    invoke-static {v1, v10, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 285
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v10

    instance-of v10, v10, Landroidx/compose/runtime/Applier;

    if-nez v10, :cond_3

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 286
    :cond_3
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 287
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v10

    if-eqz v10, :cond_4

    .line 288
    invoke-interface {v1, v13}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_1

    .line 290
    :cond_4
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 292
    :goto_1
    invoke-static {v1}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v10

    .local v10, "$this$Layout_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    const/16 v19, 0x0

    .line 293
    .local v19, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\7\\292\\5":I
    sget-object v20, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v20 .. v20}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v10, v9, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 294
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v10, v14, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 295
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    .local v1, "block\\8":Lkotlin/jvm/functions/Function2;
    const/16 v20, 0x0

    .line 296
    .local v20, "$i$f$set-impl\\8\\295":I
    move-object/from16 v21, v10

    .local v21, "$this$set_impl_u24lambda_u240\\8":Landroidx/compose/runtime/Composer;
    const/16 v22, 0x0

    .line 297
    .local v22, "$i$a$-with-Updater$set$1\\9\\296\\8":I
    invoke-interface/range {v21 .. v21}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v23

    if-nez v23, :cond_6

    invoke-interface/range {v21 .. v21}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v39, v3

    .end local v3    # "modifier\\4":Landroidx/compose/ui/Modifier;
    .local v39, "modifier\\4":Landroidx/compose/ui/Modifier;
    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_2

    :cond_5
    move-object/from16 v3, v21

    goto :goto_3

    .end local v39    # "modifier\\4":Landroidx/compose/ui/Modifier;
    .restart local v3    # "modifier\\4":Landroidx/compose/ui/Modifier;
    :cond_6
    move-object/from16 v39, v3

    .line 298
    .end local v3    # "modifier\\4":Landroidx/compose/ui/Modifier;
    .restart local v39    # "modifier\\4":Landroidx/compose/ui/Modifier;
    :goto_2
    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v3, v21

    .end local v21    # "$this$set_impl_u24lambda_u240\\8":Landroidx/compose/runtime/Composer;
    .local v3, "$this$set_impl_u24lambda_u240\\8":Landroidx/compose/runtime/Composer;
    invoke-interface {v3, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 299
    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v10, v2, v1}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 301
    :goto_3
    nop

    .line 296
    .end local v3    # "$this$set_impl_u24lambda_u240\\8":Landroidx/compose/runtime/Composer;
    .end local v22    # "$i$a$-with-Updater$set$1\\9\\296\\8":I
    nop

    .line 301
    nop

    .line 302
    .end local v1    # "block\\8":Lkotlin/jvm/functions/Function2;
    .end local v20    # "$i$f$set-impl\\8\\295":I
    sget-object v1, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v1

    invoke-static {v10, v15, v1}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 303
    nop

    .line 292
    .end local v10    # "$this$Layout_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    .end local v19    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\7\\292\\5":I
    nop

    .line 304
    shr-int/lit8 v1, v37, 0x6

    and-int/lit8 v1, v1, 0xe

    .local v1, "$changed\\10":I
    move-object/from16 v2, p2

    .local v2, "$composer\\10":Landroidx/compose/runtime/Composer;
    const/4 v3, 0x0

    .line 275
    .local v3, "$i$a$-Layout-RowKt$Row$1\\10\\304\\4":I
    const v10, -0x184d8b46

    move/from16 v40, v1

    .end local v1    # "$changed\\10":I
    .local v40, "$changed\\10":I
    const-string v1, "C101@5232L9:Row.kt#2w3rfo"

    invoke-static {v2, v10, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v1, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v10, v32, 0x6

    and-int/lit8 v10, v10, 0x70

    or-int/lit8 v41, v10, 0x6

    .local v41, "$changed\\11":I
    check-cast v1, Landroidx/compose/foundation/layout/RowScope;

    .local v1, "$this$invoke_u24lambda_u241\\11":Landroidx/compose/foundation/layout/RowScope;
    move-object v10, v2

    .local v10, "$composer\\11":Landroidx/compose/runtime/Composer;
    const/16 v67, 0x0

    .line 214
    .local v67, "$i$a$-Row-RecordedRunKt$RecordedPage$1$1$1$1\\11\\275\\0":I
    move-object/from16 v68, v1

    .end local v1    # "$this$invoke_u24lambda_u241\\11":Landroidx/compose/foundation/layout/RowScope;
    .local v68, "$this$invoke_u24lambda_u241\\11":Landroidx/compose/foundation/layout/RowScope;
    const v1, -0x2d395566

    move-object/from16 v69, v2

    .end local v2    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .local v69, "$composer\\10":Landroidx/compose/runtime/Composer;
    const-string v2, "C213@10641L184,215@10854L275:RecordedRun.kt#vwezlt"

    invoke-static {v10, v1, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    move/from16 v70, v3

    .end local v3    # "$i$a$-Layout-RowKt$Row$1\\10\\304\\4":I
    .local v70, "$i$a$-Layout-RowKt$Row$1\\10\\304\\4":I
    invoke-static {}, Lexplorer/RecordedRunKt;->access$getCoal$p()J

    move-result-wide v2

    invoke-static {}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->getCircleShape()Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v19

    move-object/from16 v4, v19

    check-cast v4, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v1, v2, v3, v4}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    const/16 v2, 0xc

    .local v2, "$this$dp\\12":I
    const/4 v3, 0x0

    .line 305
    .local v3, "$i$f$getDp\\12\\214":I
    int-to-float v4, v2

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 214
    .end local v2    # "$this$dp\\12":I
    .end local v3    # "$i$f$getDp\\12\\214":I
    const/4 v3, 0x6

    .local v3, "$this$dp\\13":I
    const/4 v4, 0x0

    .line 305
    .local v4, "$i$f$getDp\\13\\214":I
    move/from16 v19, v4

    .end local v4    # "$i$f$getDp\\13\\214":I
    .local v19, "$i$f$getDp\\13\\214":I
    int-to-float v4, v3

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 214
    .end local v3    # "$this$dp\\13":I
    .end local v19    # "$i$f$getDp\\13\\214":I
    invoke-static {v1, v2, v3}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;

    move-result-object v43

    .line 215
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v44

    const/16 v1, 0xc

    invoke-static {v1}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v46

    sget-object v1, Landroidx/compose/ui/text/font/FontWeight;->Companion:Landroidx/compose/ui/text/font/FontWeight$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getBlack()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v49

    .line 214
    const-string v42, "PLAN"

    const/16 v48, 0x0

    const/16 v50, 0x0

    const-wide/16 v51, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const-wide/16 v55, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const/16 v62, 0x0

    const v64, 0x30d86

    const/16 v65, 0x0

    const v66, 0x1ffd0

    move-object/from16 v63, v10

    .end local v10    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .local v63, "$composer\\11":Landroidx/compose/runtime/Composer;
    invoke-static/range {v42 .. v66}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 216
    move-object/from16 v2, v63

    .end local v63    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .local v2, "$composer\\11":Landroidx/compose/runtime/Composer;
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    move-object/from16 v19, v1

    check-cast v19, Landroidx/compose/ui/Modifier;

    const/16 v1, 0xe

    .local v1, "$this$dp\\14":I
    const/4 v3, 0x0

    .line 306
    .local v3, "$i$f$getDp\\14\\216":I
    int-to-float v4, v1

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v20

    .line 216
    .end local v1    # "$this$dp\\14":I
    .end local v3    # "$i$f$getDp\\14\\216":I
    const/16 v24, 0xe

    const/16 v25, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-static/range {v19 .. v25}, Landroidx/compose/foundation/layout/PaddingKt;->padding-qDBjuR0$default(Landroidx/compose/ui/Modifier;FFFFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .local v1, "modifier\\15":Landroidx/compose/ui/Modifier;
    const/4 v3, 0x6

    .local v3, "$changed\\15":I
    const/4 v4, 0x0

    .line 307
    .local v4, "$i$f$Column\\15\\216":I
    const v10, -0x1cd0f17e

    move-object/from16 v42, v1

    .end local v1    # "modifier\\15":Landroidx/compose/ui/Modifier;
    .local v42, "modifier\\15":Landroidx/compose/ui/Modifier;
    const-string v1, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo"

    invoke-static {v2, v10, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 308
    sget-object v1, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v1}, Landroidx/compose/foundation/layout/Arrangement;->getTop()Landroidx/compose/foundation/layout/Arrangement$Vertical;

    move-result-object v1

    .line 309
    .local v1, "verticalArrangement\\15":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    sget-object v10, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v10}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v10

    .line 312
    .local v10, "horizontalAlignment\\15":Landroidx/compose/ui/Alignment$Horizontal;
    shr-int/lit8 v19, v3, 0x3

    and-int/lit8 v19, v19, 0xe

    shr-int/lit8 v20, v3, 0x3

    and-int/lit8 v20, v20, 0x70

    move/from16 v43, v3

    .end local v3    # "$changed\\15":I
    .local v43, "$changed\\15":I
    or-int v3, v19, v20

    invoke-static {v1, v10, v2, v3}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v3

    .line 316
    .local v3, "measurePolicy\\15":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v19, v43, 0x3

    and-int/lit8 v19, v19, 0x70

    .line 313
    move-object/from16 v44, v42

    .local v44, "modifier\\16":Landroidx/compose/ui/Modifier;
    move/from16 v45, v19

    .local v45, "$changed\\16":I
    const/16 v46, 0x0

    .line 317
    .local v46, "$i$f$Layout\\16\\313":I
    move-object/from16 v47, v1

    const v1, -0x4ee9b9da

    .end local v1    # "verticalArrangement\\15":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .local v47, "verticalArrangement\\15":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    invoke-static {v2, v1, v12}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 318
    const/4 v1, 0x0

    invoke-static {v2, v1}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v1

    .line 319
    .local v1, "compositeKeyHash\\16":I
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v12

    .line 320
    .local v12, "localMap\\16":Landroidx/compose/runtime/CompositionLocalMap;
    move-object/from16 v16, v8

    move-object/from16 v17, v13

    move-object/from16 v8, v44

    .end local v13    # "factory\\6":Lkotlin/jvm/functions/Function0;
    .end local v44    # "modifier\\16":Landroidx/compose/ui/Modifier;
    .local v8, "modifier\\16":Landroidx/compose/ui/Modifier;
    .local v16, "horizontalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .local v17, "factory\\6":Lkotlin/jvm/functions/Function0;
    invoke-static {v2, v8}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v13

    .line 322
    .local v13, "materialized\\16":Landroidx/compose/ui/Modifier;
    sget-object v19, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v19

    move/from16 v44, v1

    .end local v1    # "compositeKeyHash\\16":I
    .local v44, "compositeKeyHash\\16":I
    shl-int/lit8 v1, v45, 0x6

    and-int/lit16 v1, v1, 0x380

    or-int/lit8 v1, v1, 0x6

    .line 321
    nop

    .local v1, "$changed\\17":I
    move-object/from16 v48, v19

    .local v48, "factory\\17":Lkotlin/jvm/functions/Function0;
    const/16 v49, 0x0

    .line 323
    .local v49, "$i$f$ReusableComposeNode\\17\\321":I
    move/from16 v50, v1

    const v1, -0x2942ffcf

    .end local v1    # "$changed\\17":I
    .local v50, "$changed\\17":I
    invoke-static {v2, v1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 324
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v0

    instance-of v0, v0, Landroidx/compose/runtime/Applier;

    if-nez v0, :cond_7

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 325
    :cond_7
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 326
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 327
    move-object/from16 v0, v48

    .end local v48    # "factory\\17":Lkotlin/jvm/functions/Function0;
    .local v0, "factory\\17":Lkotlin/jvm/functions/Function0;
    invoke-interface {v2, v0}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_4

    .line 329
    .end local v0    # "factory\\17":Lkotlin/jvm/functions/Function0;
    .restart local v48    # "factory\\17":Lkotlin/jvm/functions/Function0;
    :cond_8
    move-object/from16 v0, v48

    .end local v48    # "factory\\17":Lkotlin/jvm/functions/Function0;
    .restart local v0    # "factory\\17":Lkotlin/jvm/functions/Function0;
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 331
    :goto_4
    invoke-static {v2}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v1

    .local v1, "$this$Layout_u24lambda_u240\\18":Landroidx/compose/runtime/Composer;
    const/16 v18, 0x0

    .line 332
    .local v18, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\18\\331\\16":I
    sget-object v19, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v48, v0

    .end local v0    # "factory\\17":Lkotlin/jvm/functions/Function0;
    .restart local v48    # "factory\\17":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v19 .. v19}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v1, v3, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 333
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v1, v12, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 334
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    .local v0, "block\\19":Lkotlin/jvm/functions/Function2;
    const/16 v19, 0x0

    .line 335
    .local v19, "$i$f$set-impl\\19\\334":I
    move-object/from16 v20, v1

    .local v20, "$this$set_impl_u24lambda_u240\\19":Landroidx/compose/runtime/Composer;
    const/16 v21, 0x0

    .line 336
    .local v21, "$i$a$-with-Updater$set$1\\20\\335\\19":I
    invoke-interface/range {v20 .. v20}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v22

    if-nez v22, :cond_a

    move-object/from16 v63, v2

    .end local v2    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .restart local v63    # "$composer\\11":Landroidx/compose/runtime/Composer;
    invoke-interface/range {v20 .. v20}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v51, v3

    .end local v3    # "measurePolicy\\15":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v51, "measurePolicy\\15":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-static/range {v44 .. v44}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    goto :goto_5

    :cond_9
    move-object/from16 v3, v20

    goto :goto_6

    .end local v51    # "measurePolicy\\15":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v63    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .restart local v2    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .restart local v3    # "measurePolicy\\15":Landroidx/compose/ui/layout/MeasurePolicy;
    :cond_a
    move-object/from16 v63, v2

    move-object/from16 v51, v3

    .line 337
    .end local v2    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .end local v3    # "measurePolicy\\15":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v51    # "measurePolicy\\15":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v63    # "$composer\\11":Landroidx/compose/runtime/Composer;
    :goto_5
    invoke-static/range {v44 .. v44}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v3, v20

    .end local v20    # "$this$set_impl_u24lambda_u240\\19":Landroidx/compose/runtime/Composer;
    .local v3, "$this$set_impl_u24lambda_u240\\19":Landroidx/compose/runtime/Composer;
    invoke-interface {v3, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 338
    invoke-static/range {v44 .. v44}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 340
    :goto_6
    nop

    .line 335
    .end local v3    # "$this$set_impl_u24lambda_u240\\19":Landroidx/compose/runtime/Composer;
    .end local v21    # "$i$a$-with-Updater$set$1\\20\\335\\19":I
    nop

    .line 340
    nop

    .line 341
    .end local v0    # "block\\19":Lkotlin/jvm/functions/Function2;
    .end local v19    # "$i$f$set-impl\\19\\334":I
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v1, v13, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 342
    nop

    .line 331
    .end local v1    # "$this$Layout_u24lambda_u240\\18":Landroidx/compose/runtime/Composer;
    .end local v18    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\18\\331\\16":I
    nop

    .line 343
    shr-int/lit8 v0, v50, 0x6

    and-int/lit8 v0, v0, 0xe

    .local v0, "$changed\\21":I
    move-object/from16 v1, v63

    .local v1, "$composer\\21":Landroidx/compose/runtime/Composer;
    const/4 v2, 0x0

    .line 314
    .local v2, "$i$a$-Layout-ColumnKt$Column$1\\21\\343\\15":I
    const v3, -0x16eda499

    move/from16 v52, v0

    .end local v0    # "$changed\\21":I
    .local v52, "$changed\\21":I
    const-string v0, "C89@4556L9:Column.kt#2w3rfo"

    invoke-static {v1, v3, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    shr-int/lit8 v3, v43, 0x6

    and-int/lit8 v3, v3, 0x70

    or-int/lit8 v3, v3, 0x6

    .local v3, "$changed\\22":I
    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    .local v0, "$this$invoke_u24lambda_u241_u24lambda_u240\\22":Landroidx/compose/foundation/layout/ColumnScope;
    move-object/from16 v92, v1

    .local v92, "$composer\\22":Landroidx/compose/runtime/Composer;
    const/16 v53, 0x0

    .line 217
    .local v53, "$i$a$-Column-RecordedRunKt$RecordedPage$1$1$1$1$1\\22\\314\\11":I
    move-object/from16 v54, v0

    .end local v0    # "$this$invoke_u24lambda_u241_u24lambda_u240\\22":Landroidx/compose/foundation/layout/ColumnScope;
    .local v54, "$this$invoke_u24lambda_u241_u24lambda_u240\\22":Landroidx/compose/foundation/layout/ColumnScope;
    const v0, -0x38214441

    move-object/from16 v55, v1

    .end local v1    # "$composer\\21":Landroidx/compose/runtime/Composer;
    .local v55, "$composer\\21":Landroidx/compose/runtime/Composer;
    const-string v1, "C216@10926L75:RecordedRun.kt#vwezlt"

    move/from16 v56, v2

    move-object/from16 v2, v92

    .end local v92    # "$composer\\22":Landroidx/compose/runtime/Composer;
    .local v2, "$composer\\22":Landroidx/compose/runtime/Composer;
    .local v56, "$i$a$-Layout-ColumnKt$Column$1\\21\\343\\15":I
    invoke-static {v2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toUpperCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v73

    invoke-static {}, Lexplorer/RecordedRunKt;->access$getHeadline$p()Landroidx/compose/ui/text/font/FontFamily;

    move-result-object v79

    const/16 v1, 0x1c

    invoke-static {v1}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v75

    const/16 v94, 0x0

    const v95, 0x1ffb2

    const/16 v72, 0x0

    const/16 v77, 0x0

    const/16 v78, 0x0

    const-wide/16 v80, 0x0

    const/16 v82, 0x0

    const/16 v83, 0x0

    const-wide/16 v84, 0x0

    const/16 v86, 0x0

    const/16 v87, 0x0

    const/16 v88, 0x0

    const/16 v89, 0x0

    const/16 v90, 0x0

    const/16 v91, 0x0

    const v93, 0x180d80

    move-object/from16 v71, v0

    .end local v2    # "$composer\\22":Landroidx/compose/runtime/Composer;
    .restart local v92    # "$composer\\22":Landroidx/compose/runtime/Composer;
    invoke-static/range {v71 .. v95}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .end local v92    # "$composer\\22":Landroidx/compose/runtime/Composer;
    .restart local v2    # "$composer\\22":Landroidx/compose/runtime/Composer;
    const v0, 0x2fbce9d8

    invoke-interface {v2, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v0, "217@11056L43"

    invoke-static {v2, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 218
    move-object v0, v7

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v0

    const/16 v6, 0xf

    invoke-static {v6}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v18

    const/16 v30, 0x0

    const v31, 0x1fff2

    move-object v6, v8

    .end local v8    # "modifier\\16":Landroidx/compose/ui/Modifier;
    .local v6, "modifier\\16":Landroidx/compose/ui/Modifier;
    const/4 v8, 0x0

    move-object/from16 v20, v13

    .end local v13    # "materialized\\16":Landroidx/compose/ui/Modifier;
    .local v20, "materialized\\16":Landroidx/compose/ui/Modifier;
    const/4 v13, 0x0

    move-object/from16 v21, v14

    .end local v14    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .local v21, "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    const/4 v14, 0x0

    move-object/from16 v22, v15

    .end local v15    # "materialized\\5":Landroidx/compose/ui/Modifier;
    .local v22, "materialized\\5":Landroidx/compose/ui/Modifier;
    const/4 v15, 0x0

    move-object/from16 v23, v16

    move-object/from16 v24, v17

    .end local v16    # "horizontalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v17    # "factory\\6":Lkotlin/jvm/functions/Function0;
    .local v23, "horizontalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .local v24, "factory\\6":Lkotlin/jvm/functions/Function0;
    const-wide/16 v16, 0x0

    move-object/from16 v25, v12

    move-wide/from16 v96, v18

    move-object/from16 v19, v11

    move-wide/from16 v11, v96

    .end local v11    # "modifier\\5":Landroidx/compose/ui/Modifier;
    .end local v12    # "localMap\\16":Landroidx/compose/runtime/CompositionLocalMap;
    .local v19, "modifier\\5":Landroidx/compose/ui/Modifier;
    .local v25, "localMap\\16":Landroidx/compose/runtime/CompositionLocalMap;
    const/16 v18, 0x0

    move-object/from16 v26, v19

    .end local v19    # "modifier\\5":Landroidx/compose/ui/Modifier;
    .local v26, "modifier\\5":Landroidx/compose/ui/Modifier;
    const/16 v19, 0x0

    move-object/from16 v28, v20

    move-object/from16 v27, v21

    .end local v20    # "materialized\\16":Landroidx/compose/ui/Modifier;
    .end local v21    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .local v27, "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .local v28, "materialized\\16":Landroidx/compose/ui/Modifier;
    const-wide/16 v20, 0x0

    move-object/from16 v29, v22

    .end local v22    # "materialized\\5":Landroidx/compose/ui/Modifier;
    .local v29, "materialized\\5":Landroidx/compose/ui/Modifier;
    const/16 v22, 0x0

    move-object/from16 v57, v23

    .end local v23    # "horizontalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .local v57, "horizontalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    const/16 v23, 0x0

    move-object/from16 v58, v24

    .end local v24    # "factory\\6":Lkotlin/jvm/functions/Function0;
    .local v58, "factory\\6":Lkotlin/jvm/functions/Function0;
    const/16 v24, 0x0

    move-object/from16 v59, v25

    .end local v25    # "localMap\\16":Landroidx/compose/runtime/CompositionLocalMap;
    .local v59, "localMap\\16":Landroidx/compose/runtime/CompositionLocalMap;
    const/16 v25, 0x0

    move-object/from16 v60, v26

    .end local v26    # "modifier\\5":Landroidx/compose/ui/Modifier;
    .local v60, "modifier\\5":Landroidx/compose/ui/Modifier;
    const/16 v26, 0x0

    move-object/from16 v61, v27

    .end local v27    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .local v61, "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    const/16 v27, 0x0

    move-object/from16 v62, v29

    .end local v29    # "materialized\\5":Landroidx/compose/ui/Modifier;
    .local v62, "materialized\\5":Landroidx/compose/ui/Modifier;
    const/16 v29, 0xd80

    move-object/from16 v96, v28

    move-object/from16 v28, v2

    move-object/from16 v2, v96

    move-wide/from16 v96, v0

    move-object v0, v9

    move-object v1, v10

    move-wide/from16 v9, v96

    .end local v9    # "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v10    # "horizontalAlignment\\15":Landroidx/compose/ui/Alignment$Horizontal;
    .local v0, "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    .local v1, "horizontalAlignment\\15":Landroidx/compose/ui/Alignment$Horizontal;
    .local v2, "materialized\\16":Landroidx/compose/ui/Modifier;
    .local v28, "$composer\\22":Landroidx/compose/runtime/Composer;
    invoke-static/range {v7 .. v31}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    move-object/from16 v92, v28

    .end local v28    # "$composer\\22":Landroidx/compose/runtime/Composer;
    .restart local v92    # "$composer\\22":Landroidx/compose/runtime/Composer;
    goto :goto_7

    .end local v0    # "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v1    # "horizontalAlignment\\15":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v6    # "modifier\\16":Landroidx/compose/ui/Modifier;
    .end local v57    # "horizontalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v58    # "factory\\6":Lkotlin/jvm/functions/Function0;
    .end local v59    # "localMap\\16":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v60    # "modifier\\5":Landroidx/compose/ui/Modifier;
    .end local v61    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v62    # "materialized\\5":Landroidx/compose/ui/Modifier;
    .end local v92    # "$composer\\22":Landroidx/compose/runtime/Composer;
    .local v2, "$composer\\22":Landroidx/compose/runtime/Composer;
    .restart local v8    # "modifier\\16":Landroidx/compose/ui/Modifier;
    .restart local v9    # "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v10    # "horizontalAlignment\\15":Landroidx/compose/ui/Alignment$Horizontal;
    .restart local v11    # "modifier\\5":Landroidx/compose/ui/Modifier;
    .restart local v12    # "localMap\\16":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v13    # "materialized\\16":Landroidx/compose/ui/Modifier;
    .restart local v14    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v15    # "materialized\\5":Landroidx/compose/ui/Modifier;
    .restart local v16    # "horizontalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .restart local v17    # "factory\\6":Lkotlin/jvm/functions/Function0;
    :cond_b
    move-object/from16 v92, v2

    move-object v6, v8

    move-object v0, v9

    move-object v1, v10

    move-object/from16 v60, v11

    move-object/from16 v59, v12

    move-object v2, v13

    move-object/from16 v61, v14

    move-object/from16 v62, v15

    move-object/from16 v57, v16

    move-object/from16 v58, v17

    .end local v8    # "modifier\\16":Landroidx/compose/ui/Modifier;
    .end local v9    # "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v10    # "horizontalAlignment\\15":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v11    # "modifier\\5":Landroidx/compose/ui/Modifier;
    .end local v12    # "localMap\\16":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v13    # "materialized\\16":Landroidx/compose/ui/Modifier;
    .end local v14    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v15    # "materialized\\5":Landroidx/compose/ui/Modifier;
    .end local v16    # "horizontalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v17    # "factory\\6":Lkotlin/jvm/functions/Function0;
    .restart local v0    # "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    .restart local v1    # "horizontalAlignment\\15":Landroidx/compose/ui/Alignment$Horizontal;
    .local v2, "materialized\\16":Landroidx/compose/ui/Modifier;
    .restart local v6    # "modifier\\16":Landroidx/compose/ui/Modifier;
    .restart local v57    # "horizontalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .restart local v58    # "factory\\6":Lkotlin/jvm/functions/Function0;
    .restart local v59    # "localMap\\16":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v60    # "modifier\\5":Landroidx/compose/ui/Modifier;
    .restart local v61    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v62    # "materialized\\5":Landroidx/compose/ui/Modifier;
    .restart local v92    # "$composer\\22":Landroidx/compose/runtime/Composer;
    :goto_7
    invoke-interface/range {v92 .. v92}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 217
    invoke-static/range {v92 .. v92}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 219
    nop

    .line 314
    .end local v3    # "$changed\\22":I
    .end local v53    # "$i$a$-Column-RecordedRunKt$RecordedPage$1$1$1$1$1\\22\\314\\11":I
    .end local v54    # "$this$invoke_u24lambda_u241_u24lambda_u240\\22":Landroidx/compose/foundation/layout/ColumnScope;
    .end local v92    # "$composer\\22":Landroidx/compose/runtime/Composer;
    invoke-static/range {v55 .. v55}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 343
    .end local v52    # "$changed\\21":I
    .end local v55    # "$composer\\21":Landroidx/compose/runtime/Composer;
    .end local v56    # "$i$a$-Layout-ColumnKt$Column$1\\21\\343\\15":I
    nop

    .line 344
    invoke-interface/range {v63 .. v63}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 323
    invoke-static/range {v63 .. v63}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 345
    nop

    .line 317
    .end local v48    # "factory\\17":Lkotlin/jvm/functions/Function0;
    .end local v49    # "$i$f$ReusableComposeNode\\17\\321":I
    .end local v50    # "$changed\\17":I
    invoke-static/range {v63 .. v63}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 346
    nop

    .line 307
    .end local v2    # "materialized\\16":Landroidx/compose/ui/Modifier;
    .end local v6    # "modifier\\16":Landroidx/compose/ui/Modifier;
    .end local v44    # "compositeKeyHash\\16":I
    .end local v45    # "$changed\\16":I
    .end local v46    # "$i$f$Layout\\16\\313":I
    .end local v59    # "localMap\\16":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {v63 .. v63}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 347
    nop

    .line 214
    .end local v1    # "horizontalAlignment\\15":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v4    # "$i$f$Column\\15\\216":I
    .end local v42    # "modifier\\15":Landroidx/compose/ui/Modifier;
    .end local v43    # "$changed\\15":I
    .end local v47    # "verticalArrangement\\15":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v51    # "measurePolicy\\15":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-static/range {v63 .. v63}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 220
    nop

    .line 275
    .end local v41    # "$changed\\11":I
    .end local v63    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .end local v67    # "$i$a$-Row-RecordedRunKt$RecordedPage$1$1$1$1\\11\\275\\0":I
    .end local v68    # "$this$invoke_u24lambda_u241\\11":Landroidx/compose/foundation/layout/RowScope;
    invoke-static/range {v69 .. v69}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 304
    .end local v40    # "$changed\\10":I
    .end local v69    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .end local v70    # "$i$a$-Layout-RowKt$Row$1\\10\\304\\4":I
    nop

    .line 348
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 284
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 349
    nop

    .line 278
    .end local v37    # "$changed\\6":I
    .end local v38    # "$i$f$ReusableComposeNode\\6\\282":I
    .end local v58    # "factory\\6":Lkotlin/jvm/functions/Function0;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 350
    nop

    .line 268
    .end local v34    # "$changed\\5":I
    .end local v35    # "$i$f$Layout\\5\\274":I
    .end local v36    # "compositeKeyHash\\5":I
    .end local v60    # "modifier\\5":Landroidx/compose/ui/Modifier;
    .end local v61    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v62    # "materialized\\5":Landroidx/compose/ui/Modifier;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 351
    nop

    .end local v0    # "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v5    # "verticalAlignment\\4":Landroidx/compose/ui/Alignment$Vertical;
    .end local v32    # "$changed\\4":I
    .end local v33    # "$i$f$Row\\4\\212":I
    .end local v39    # "modifier\\4":Landroidx/compose/ui/Modifier;
    .end local v57    # "horizontalArrangement\\4":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 221
    :cond_c
    :goto_8
    return-void
.end method
