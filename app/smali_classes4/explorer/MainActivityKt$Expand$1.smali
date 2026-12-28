.class final Lexplorer/MainActivityKt$Expand$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/MainActivityKt;->Expand(Ljava/lang/String;ZZLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V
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
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivityKt$Expand$1\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 4 Column.kt\nandroidx/compose/foundation/layout/ColumnKt\n+ 5 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 6 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 7 Composer.kt\nandroidx/compose/runtime/Updater\n*L\n1#1,439:1\n1247#2,6:440\n113#3:446\n113#3:447\n113#3:448\n87#4:449\n85#4,8:450\n94#4:488\n79#5,6:458\n86#5,3:473\n89#5,2:482\n93#5:487\n347#6,9:464\n356#6,3:484\n4206#7,6:476\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivityKt$Expand$1\n*L\n385#1:440,6\n385#1:446\n391#1:447\n392#1:448\n390#1:449\n390#1:450,8\n390#1:488\n390#1:458,6\n390#1:473,3\n390#1:482,2\n390#1:487\n390#1:464,9\n390#1:484,3\n390#1:476,6\n*E\n"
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
.field final synthetic $content:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Landroidx/compose/runtime/Composer;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $loading:Z

.field final synthetic $open$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $title:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$c7BTmbs2fH6zwiukZeuvHY3u2QE(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lexplorer/MainActivityKt$Expand$1;->invoke$lambda$1$lambda$0(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Ljava/lang/String;Landroidx/compose/runtime/MutableState;ZLkotlin/jvm/functions/Function2;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;Z",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Landroidx/compose/runtime/Composer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/MainActivityKt$Expand$1;->$title:Ljava/lang/String;

    iput-object p2, p0, Lexplorer/MainActivityKt$Expand$1;->$open$delegate:Landroidx/compose/runtime/MutableState;

    iput-boolean p3, p0, Lexplorer/MainActivityKt$Expand$1;->$loading:Z

    iput-object p4, p0, Lexplorer/MainActivityKt$Expand$1;->$content:Lkotlin/jvm/functions/Function2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$1$lambda$0(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1
    .param p0, "$open$delegate"    # Landroidx/compose/runtime/MutableState;

    .line 385
    invoke-static {p0}, Lexplorer/MainActivityKt;->access$Expand$lambda$2(Landroidx/compose/runtime/MutableState;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p0, v0}, Lexplorer/MainActivityKt;->access$Expand$lambda$3(Landroidx/compose/runtime/MutableState;Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;

    .line 382
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/MainActivityKt$Expand$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 28
    .param p1, "$this$Card"    # Landroidx/compose/foundation/layout/ColumnScope;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v8, p2

    move/from16 v1, p3

    const-string v2, "$this$Card"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "C384@20557L16,385@20624L10,382@20455L202,389@20758L215:MainActivity.kt#vwezlt"

    invoke-static {v8, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, v1, 0x11

    const/16 v4, 0x10

    if-ne v2, v4, :cond_1

    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 488
    :cond_0
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_8

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v4, "explorer.Expand.<anonymous> (MainActivity.kt:382)"

    const v5, 0x7f486091    # 2.66347E38f

    invoke-static {v5, v1, v2, v4}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 384
    :cond_2
    iget-object v2, v0, Lexplorer/MainActivityKt$Expand$1;->$open$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/MainActivityKt;->access$Expand$lambda$2(Landroidx/compose/runtime/MutableState;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "\u2212  "

    goto :goto_1

    :cond_3
    const-string v2, "+  "

    :goto_1
    iget-object v4, v0, Lexplorer/MainActivityKt$Expand$1;->$title:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 385
    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v4, Landroidx/compose/ui/Modifier;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static {v4, v5, v6, v7}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v9

    const v4, 0x4c5de2

    invoke-interface {v8, v4}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v4, "CC(remember):MainActivity.kt#9igjgp"

    invoke-static {v8, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v4, v0, Lexplorer/MainActivityKt$Expand$1;->$open$delegate:Landroidx/compose/runtime/MutableState;

    invoke-interface {v8, v4}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    .local v4, "invalid\\1":Z
    iget-object v10, v0, Lexplorer/MainActivityKt$Expand$1;->$open$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v11, p2

    .local v11, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .line 440
    .local v12, "$i$f$cache\\1\\385":I
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v13

    .local v13, "it\\1":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 441
    .local v14, "$i$a$-let-ComposerKt$cache$1\\2\\440\\1":I
    if-nez v4, :cond_5

    sget-object v15, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v15}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v15

    if-ne v13, v15, :cond_4

    goto :goto_2

    .line 445
    :cond_4
    goto :goto_3

    .line 442
    :cond_5
    :goto_2
    const/4 v15, 0x0

    .line 385
    .local v15, "$i$a$-cache-MainActivityKt$Expand$1$1\\3\\442\\0":I
    new-instance v5, Lexplorer/MainActivityKt$Expand$1$$ExternalSyntheticLambda0;

    invoke-direct {v5, v10}, Lexplorer/MainActivityKt$Expand$1$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/runtime/MutableState;)V

    .line 442
    .end local v15    # "$i$a$-cache-MainActivityKt$Expand$1$1\\3\\442\\0":I
    nop

    .line 443
    .local v5, "value\\2":Ljava/lang/Object;
    invoke-interface {v11, v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 444
    move-object v13, v5

    .line 440
    .end local v5    # "value\\2":Ljava/lang/Object;
    .end local v13    # "it\\1":Ljava/lang/Object;
    .end local v14    # "$i$a$-let-ComposerKt$cache$1\\2\\440\\1":I
    :goto_3
    nop

    .line 385
    .end local v4    # "invalid\\1":Z
    .end local v11    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$cache\\1\\385":I
    check-cast v13, Lkotlin/jvm/functions/Function0;

    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/4 v14, 0x7

    const/4 v15, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v15}, Landroidx/compose/foundation/ClickableKt;->clickable-XHw0xAI$default(Landroidx/compose/ui/Modifier;ZLjava/lang/String;Landroidx/compose/ui/semantics/Role;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    const/16 v5, 0x10

    .local v5, "$this$dp\\4":I
    const/4 v9, 0x0

    .line 446
    .local v9, "$i$f$getDp\\4\\385":I
    int-to-float v10, v5

    invoke-static {v10}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 385
    .end local v5    # "$this$dp\\4":I
    .end local v9    # "$i$f$getDp\\4\\385":I
    invoke-static {v4, v5}, Landroidx/compose/foundation/layout/PaddingKt;->padding-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .line 386
    sget-object v5, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v9, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v5, v8, v9}, Landroidx/compose/material3/MaterialTheme;->getTypography(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/Typography;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/compose/material3/Typography;->getTitleMedium()Landroidx/compose/ui/text/TextStyle;

    move-result-object v21

    .line 383
    move-object v1, v2

    move-object v2, v4

    const-wide/16 v3, 0x0

    move v9, v6

    const-wide/16 v5, 0x0

    move-object v10, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    move v11, v9

    const/4 v9, 0x0

    move-object v12, v10

    move v13, v11

    const-wide/16 v10, 0x0

    move-object v14, v12

    const/4 v12, 0x0

    move v15, v13

    const/4 v13, 0x0

    move-object/from16 v17, v14

    move/from16 v18, v15

    const-wide/16 v14, 0x0

    const/16 v19, 0x0

    const/16 v16, 0x0

    move-object/from16 v20, v17

    const/16 v17, 0x0

    move/from16 v22, v18

    const/16 v18, 0x0

    move/from16 v23, v19

    const/16 v19, 0x0

    move-object/from16 v24, v20

    const/16 v20, 0x0

    move/from16 v25, v23

    const/16 v23, 0x0

    move-object/from16 v26, v24

    const/16 v24, 0x0

    move/from16 v27, v25

    const v25, 0xfffc

    move-object/from16 v22, p2

    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    move-object/from16 v8, v22

    const v1, -0x314d63d2

    invoke-interface {v8, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "387@20679L48"

    invoke-static {v8, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 388
    iget-boolean v1, v0, Lexplorer/MainActivityKt$Expand$1;->$loading:Z

    if-eqz v1, :cond_6

    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    invoke-static {v1, v11, v13, v12}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    const/4 v9, 0x6

    const/16 v10, 0x1e

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v1 .. v10}, Landroidx/compose/material3/ProgressIndicatorKt;->LinearProgressIndicator-rIrjwxo(Landroidx/compose/ui/Modifier;JJIFLandroidx/compose/runtime/Composer;II)V

    goto :goto_4

    :cond_6
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    :goto_4
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 389
    iget-object v1, v0, Lexplorer/MainActivityKt$Expand$1;->$open$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/MainActivityKt;->access$Expand$lambda$2(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 391
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    invoke-static {v1, v11, v13, v12}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    const/16 v2, 0xe

    .local v2, "$this$dp\\5":I
    const/4 v3, 0x0

    .line 447
    .local v3, "$i$f$getDp\\5\\391":I
    int-to-float v4, v2

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 391
    .end local v2    # "$this$dp\\5":I
    .end local v3    # "$i$f$getDp\\5\\391":I
    const/16 v3, 0x8

    .local v3, "$this$dp\\6":I
    const/4 v4, 0x0

    .line 447
    .local v4, "$i$f$getDp\\6\\391":I
    int-to-float v5, v3

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 391
    .end local v3    # "$this$dp\\6":I
    .end local v4    # "$i$f$getDp\\6\\391":I
    invoke-static {v1, v2, v3}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 392
    sget-object v2, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    const/16 v3, 0x8

    .local v3, "$this$dp\\7":I
    const/4 v4, 0x0

    .line 448
    .local v4, "$i$f$getDp\\7\\392":I
    int-to-float v5, v3

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 392
    .end local v3    # "$this$dp\\7":I
    .end local v4    # "$i$f$getDp\\7\\392":I
    invoke-virtual {v2, v3}, Landroidx/compose/foundation/layout/Arrangement;->spacedBy-0680j_4(F)Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;

    move-result-object v2

    check-cast v2, Landroidx/compose/foundation/layout/Arrangement$Vertical;

    .line 390
    iget-object v3, v0, Lexplorer/MainActivityKt$Expand$1;->$content:Lkotlin/jvm/functions/Function2;

    const/16 v4, 0x36

    .local v1, "modifier\\8":Landroidx/compose/ui/Modifier;
    .local v2, "verticalArrangement\\8":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .local v4, "$changed\\8":I
    const/4 v5, 0x0

    .line 449
    .local v5, "$i$f$Column\\8\\390":I
    const v6, -0x1cd0f17e

    const-string v7, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo"

    invoke-static {v8, v6, v7}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 450
    sget-object v6, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v6}, Landroidx/compose/ui/Alignment$Companion;->getStart()Landroidx/compose/ui/Alignment$Horizontal;

    move-result-object v6

    .line 453
    .local v6, "horizontalAlignment\\8":Landroidx/compose/ui/Alignment$Horizontal;
    shr-int/lit8 v7, v4, 0x3

    and-int/lit8 v7, v7, 0xe

    shr-int/lit8 v9, v4, 0x3

    and-int/lit8 v9, v9, 0x70

    or-int/2addr v7, v9

    invoke-static {v2, v6, v8, v7}, Landroidx/compose/foundation/layout/ColumnKt;->columnMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v7

    .line 457
    .local v7, "measurePolicy\\8":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v9, v4, 0x3

    and-int/lit8 v9, v9, 0x70

    .line 454
    nop

    .local v9, "$changed\\9":I
    move-object v10, v1

    .local v10, "modifier\\9":Landroidx/compose/ui/Modifier;
    const/4 v11, 0x0

    .line 458
    .local v11, "$i$f$Layout\\9\\454":I
    const v12, -0x4ee9b9da

    const-string v13, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh"

    invoke-static {v8, v12, v13}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 459
    const/4 v12, 0x0

    invoke-static {v8, v12}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v13

    .line 460
    .local v13, "compositeKeyHash\\9":I
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v14

    .line 461
    .local v14, "localMap\\9":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v8, v10}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v15

    .line 463
    .local v15, "materialized\\9":Landroidx/compose/ui/Modifier;
    sget-object v16, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v16

    move/from16 v17, v12

    shl-int/lit8 v12, v9, 0x6

    and-int/lit16 v12, v12, 0x380

    or-int/lit8 v12, v12, 0x6

    .line 462
    move-object/from16 v18, v16

    .local v12, "$changed\\10":I
    .local v18, "factory\\10":Lkotlin/jvm/functions/Function0;
    const/16 v16, 0x0

    .line 464
    .local v16, "$i$f$ReusableComposeNode\\10\\462":I
    const v0, -0x2942ffcf

    move-object/from16 v19, v1

    .end local v1    # "modifier\\8":Landroidx/compose/ui/Modifier;
    .local v19, "modifier\\8":Landroidx/compose/ui/Modifier;
    const-string v1, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp"

    invoke-static {v8, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 465
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v0

    instance-of v0, v0, Landroidx/compose/runtime/Applier;

    if-nez v0, :cond_7

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 466
    :cond_7
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 467
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 468
    move-object/from16 v0, v18

    .end local v18    # "factory\\10":Lkotlin/jvm/functions/Function0;
    .local v0, "factory\\10":Lkotlin/jvm/functions/Function0;
    invoke-interface {v8, v0}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_5

    .line 470
    .end local v0    # "factory\\10":Lkotlin/jvm/functions/Function0;
    .restart local v18    # "factory\\10":Lkotlin/jvm/functions/Function0;
    :cond_8
    move-object/from16 v0, v18

    .end local v18    # "factory\\10":Lkotlin/jvm/functions/Function0;
    .restart local v0    # "factory\\10":Lkotlin/jvm/functions/Function0;
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 472
    :goto_5
    invoke-static {v8}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v1

    .local v1, "$this$Layout_u24lambda_u240\\11":Landroidx/compose/runtime/Composer;
    const/16 v18, 0x0

    .line 473
    .local v18, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\11\\472\\9":I
    sget-object v20, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v21, v0

    .end local v0    # "factory\\10":Lkotlin/jvm/functions/Function0;
    .local v21, "factory\\10":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v20 .. v20}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v1, v7, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 474
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v1, v14, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 475
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    .local v0, "block\\12":Lkotlin/jvm/functions/Function2;
    const/16 v20, 0x0

    .line 476
    .local v20, "$i$f$set-impl\\12\\475":I
    move-object/from16 v22, v1

    .local v22, "$this$set_impl_u24lambda_u240\\12":Landroidx/compose/runtime/Composer;
    const/16 v23, 0x0

    .line 477
    .local v23, "$i$a$-with-Updater$set$1\\13\\476\\12":I
    invoke-interface/range {v22 .. v22}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v24

    if-nez v24, :cond_a

    move-object/from16 v24, v2

    .end local v2    # "verticalArrangement\\8":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .local v24, "verticalArrangement\\8":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    invoke-interface/range {v22 .. v22}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    move/from16 v25, v4

    .end local v4    # "$changed\\8":I
    .local v25, "$changed\\8":I
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    goto :goto_6

    :cond_9
    move-object/from16 v4, v22

    goto :goto_7

    .end local v24    # "verticalArrangement\\8":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v25    # "$changed\\8":I
    .restart local v2    # "verticalArrangement\\8":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .restart local v4    # "$changed\\8":I
    :cond_a
    move-object/from16 v24, v2

    move/from16 v25, v4

    .line 478
    .end local v2    # "verticalArrangement\\8":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v4    # "$changed\\8":I
    .restart local v24    # "verticalArrangement\\8":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .restart local v25    # "$changed\\8":I
    :goto_6
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v4, v22

    .end local v22    # "$this$set_impl_u24lambda_u240\\12":Landroidx/compose/runtime/Composer;
    .local v4, "$this$set_impl_u24lambda_u240\\12":Landroidx/compose/runtime/Composer;
    invoke-interface {v4, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 479
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 481
    :goto_7
    nop

    .line 476
    .end local v4    # "$this$set_impl_u24lambda_u240\\12":Landroidx/compose/runtime/Composer;
    .end local v23    # "$i$a$-with-Updater$set$1\\13\\476\\12":I
    nop

    .line 481
    nop

    .line 482
    .end local v0    # "block\\12":Lkotlin/jvm/functions/Function2;
    .end local v20    # "$i$f$set-impl\\12\\475":I
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v1, v15, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 483
    nop

    .line 472
    .end local v1    # "$this$Layout_u24lambda_u240\\11":Landroidx/compose/runtime/Composer;
    .end local v18    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\11\\472\\9":I
    nop

    .line 484
    shr-int/lit8 v0, v12, 0x6

    and-int/lit8 v0, v0, 0xe

    .local v0, "$changed\\14":I
    move-object/from16 v1, p2

    .local v1, "$composer\\14":Landroidx/compose/runtime/Composer;
    const/4 v2, 0x0

    .line 455
    .local v2, "$i$a$-Layout-ColumnKt$Column$1\\14\\484\\8":I
    const v4, -0x16eda499

    move/from16 v18, v0

    .end local v0    # "$changed\\14":I
    .local v18, "$changed\\14":I
    const-string v0, "C89@4556L9:Column.kt#2w3rfo"

    invoke-static {v1, v4, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/ColumnScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/ColumnScopeInstance;

    shr-int/lit8 v4, v25, 0x6

    and-int/lit8 v4, v4, 0x70

    or-int/lit8 v4, v4, 0x6

    .local v4, "$changed\\15":I
    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    .local v0, "$this$invoke_u24lambda_u242\\15":Landroidx/compose/foundation/layout/ColumnScope;
    move-object/from16 v20, v1

    .local v20, "$composer\\15":Landroidx/compose/runtime/Composer;
    const/16 v22, 0x0

    .line 394
    .local v22, "$i$a$-Column-MainActivityKt$Expand$1$2\\15\\455\\0":I
    move-object/from16 v23, v0

    .end local v0    # "$this$invoke_u24lambda_u242\\15":Landroidx/compose/foundation/layout/ColumnScope;
    .local v23, "$this$invoke_u24lambda_u242\\15":Landroidx/compose/foundation/layout/ColumnScope;
    const v0, -0x60c6320f

    move-object/from16 v26, v1

    .end local v1    # "$composer\\14":Landroidx/compose/runtime/Composer;
    .local v26, "$composer\\14":Landroidx/compose/runtime/Composer;
    const-string v1, "C393@20950L9:MainActivity.kt#vwezlt"

    move/from16 v27, v2

    move-object/from16 v2, v20

    .end local v20    # "$composer\\15":Landroidx/compose/runtime/Composer;
    .local v2, "$composer\\15":Landroidx/compose/runtime/Composer;
    .local v27, "$i$a$-Layout-ColumnKt$Column$1\\14\\484\\8":I
    invoke-static {v2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v3, v2, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 395
    nop

    .line 455
    .end local v2    # "$composer\\15":Landroidx/compose/runtime/Composer;
    .end local v4    # "$changed\\15":I
    .end local v22    # "$i$a$-Column-MainActivityKt$Expand$1$2\\15\\455\\0":I
    .end local v23    # "$this$invoke_u24lambda_u242\\15":Landroidx/compose/foundation/layout/ColumnScope;
    invoke-static/range {v26 .. v26}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 484
    .end local v18    # "$changed\\14":I
    .end local v26    # "$composer\\14":Landroidx/compose/runtime/Composer;
    .end local v27    # "$i$a$-Layout-ColumnKt$Column$1\\14\\484\\8":I
    nop

    .line 485
    invoke-interface {v8}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 464
    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 486
    nop

    .line 458
    .end local v12    # "$changed\\10":I
    .end local v16    # "$i$f$ReusableComposeNode\\10\\462":I
    .end local v21    # "factory\\10":Lkotlin/jvm/functions/Function0;
    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 487
    nop

    .line 449
    .end local v9    # "$changed\\9":I
    .end local v10    # "modifier\\9":Landroidx/compose/ui/Modifier;
    .end local v11    # "$i$f$Layout\\9\\454":I
    .end local v13    # "compositeKeyHash\\9":I
    .end local v14    # "localMap\\9":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v15    # "materialized\\9":Landroidx/compose/ui/Modifier;
    invoke-static {v8}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 488
    nop

    .end local v5    # "$i$f$Column\\8\\390":I
    .end local v6    # "horizontalAlignment\\8":Landroidx/compose/ui/Alignment$Horizontal;
    .end local v7    # "measurePolicy\\8":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v19    # "modifier\\8":Landroidx/compose/ui/Modifier;
    .end local v24    # "verticalArrangement\\8":Landroidx/compose/foundation/layout/Arrangement$Vertical;
    .end local v25    # "$changed\\8":I
    :cond_b
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 396
    :cond_c
    :goto_8
    return-void
.end method
