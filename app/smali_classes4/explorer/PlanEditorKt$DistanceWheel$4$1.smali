.class final Lexplorer/PlanEditorKt$DistanceWheel$4$1;
.super Ljava/lang/Object;
.source "PlanEditor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanEditorKt$DistanceWheel$4;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function4<",
        "Landroidx/compose/foundation/pager/PagerScope;",
        "Ljava/lang/Integer;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlanEditor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlanEditor.kt\nexplorer/PlanEditorKt$DistanceWheel$4$1\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 Box.kt\nandroidx/compose/foundation/layout/BoxKt\n+ 4 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 5 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 6 Composer.kt\nandroidx/compose/runtime/Updater\n*L\n1#1,135:1\n1247#2,6:136\n1247#2,6:178\n70#3:142\n68#3,8:143\n77#3:187\n79#4,6:151\n86#4,3:166\n89#4,2:175\n93#4:186\n347#5,9:157\n356#5:177\n357#5,2:184\n4206#6,6:169\n*S KotlinDebug\n*F\n+ 1 PlanEditor.kt\nexplorer/PlanEditorKt$DistanceWheel$4$1\n*L\n122#1:136,6\n124#1:178,6\n122#1:142\n122#1:143,8\n122#1:187\n122#1:151,6\n122#1:166,3\n122#1:175,2\n122#1:186\n122#1:157,9\n122#1:177\n122#1:184,2\n122#1:169,6\n*E\n"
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
.field final synthetic $choices:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pager:Landroidx/compose/foundation/pager/PagerState;

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public static synthetic $r8$lambda$DSZEuirEDH0HG1KzA_FLtp27LN0(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/pager/PagerState;I)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lexplorer/PlanEditorKt$DistanceWheel$4$1;->invoke$lambda$1$lambda$0(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/pager/PagerState;I)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hFjfULBt2MDRNWd8PdIZTJg2v94(ILandroidx/compose/foundation/pager/PagerState;Landroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lexplorer/PlanEditorKt$DistanceWheel$4$1;->invoke$lambda$4$lambda$3$lambda$2(ILandroidx/compose/foundation/pager/PagerState;Landroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/pager/PagerState;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/foundation/pager/PagerState;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/PlanEditorKt$DistanceWheel$4$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lexplorer/PlanEditorKt$DistanceWheel$4$1;->$pager:Landroidx/compose/foundation/pager/PagerState;

    iput-object p3, p0, Lexplorer/PlanEditorKt$DistanceWheel$4$1;->$choices:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$1$lambda$0(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/pager/PagerState;I)Lkotlin/Unit;
    .locals 8
    .param p0, "$scope"    # Lkotlinx/coroutines/CoroutineScope;
    .param p1, "$pager"    # Landroidx/compose/foundation/pager/PagerState;
    .param p2, "$page"    # I

    .line 122
    new-instance v0, Lexplorer/PlanEditorKt$DistanceWheel$4$1$1$1$1;

    const/4 v1, 0x0

    invoke-direct {v0, p1, p2, v1}, Lexplorer/PlanEditorKt$DistanceWheel$4$1$1$1$1;-><init>(Landroidx/compose/foundation/pager/PagerState;ILkotlin/coroutines/Continuation;)V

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

.method private static final invoke$lambda$4$lambda$3$lambda$2(ILandroidx/compose/foundation/pager/PagerState;Landroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;
    .locals 3
    .param p0, "$page"    # I
    .param p1, "$pager"    # Landroidx/compose/foundation/pager/PagerState;
    .param p2, "$this$graphicsLayer"    # Landroidx/compose/ui/graphics/GraphicsLayerScope;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 125
    invoke-virtual {p1}, Landroidx/compose/foundation/pager/PagerState;->getCurrentPage()I

    move-result v0

    sub-int v0, p0, v0

    int-to-float v0, v0

    invoke-virtual {p1}, Landroidx/compose/foundation/pager/PagerState;->getCurrentPageOffsetFraction()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v0

    .line 126
    .local v0, "d":F
    const/high16 v1, 0x3f800000    # 1.0f

    const v2, 0x3e23d70a    # 0.16f

    mul-float/2addr v2, v0

    sub-float v2, v1, v2

    invoke-interface {p2, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 127
    invoke-interface {p2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getScaleX()F

    move-result v2

    invoke-interface {p2, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 128
    const v2, 0x3e8f5c29    # 0.28f

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    invoke-interface {p2, v1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setAlpha(F)V

    .line 129
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;
    .param p4, "p4"    # Ljava/lang/Object;

    .line 121
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/pager/PagerScope;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    move-object v2, p3

    check-cast v2, Landroidx/compose/runtime/Composer;

    move-object v3, p4

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {p0, v0, v1, v2, v3}, Lexplorer/PlanEditorKt$DistanceWheel$4$1;->invoke(Landroidx/compose/foundation/pager/PagerScope;ILandroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/pager/PagerScope;ILandroidx/compose/runtime/Composer;I)V
    .locals 56
    .param p1, "$this$HorizontalPager"    # Landroidx/compose/foundation/pager/PagerScope;
    .param p2, "page"    # I
    .param p3, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p4, "$changed"    # I

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, p4

    const-string v4, "$this$HorizontalPager"

    move-object/from16 v5, p1

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "C121@6856L52,121@6819L628:PlanEditor.kt#vwezlt"

    invoke-static {v2, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, -0x1

    const-string v6, "explorer.DistanceWheel.<anonymous>.<anonymous> (PlanEditor.kt:121)"

    const v7, -0x1c30051a

    invoke-static {v7, v3, v4, v6}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 122
    :cond_0
    sget-object v4, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v4, Landroidx/compose/ui/Modifier;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-static {v4, v6, v8, v7}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v9

    const v4, -0x6815fd56

    invoke-interface {v2, v4}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v4, "CC(remember):PlanEditor.kt#9igjgp"

    invoke-static {v2, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v6, v0, Lexplorer/PlanEditorKt$DistanceWheel$4$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-interface {v2, v6}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v6

    iget-object v7, v0, Lexplorer/PlanEditorKt$DistanceWheel$4$1;->$pager:Landroidx/compose/foundation/pager/PagerState;

    invoke-interface {v2, v7}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v7

    or-int/2addr v6, v7

    and-int/lit8 v7, v3, 0x70

    xor-int/lit8 v7, v7, 0x30

    const/16 v11, 0x20

    if-le v7, v11, :cond_1

    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v7

    if-nez v7, :cond_2

    :cond_1
    and-int/lit8 v7, v3, 0x30

    if-ne v7, v11, :cond_3

    :cond_2
    move v7, v8

    goto :goto_0

    :cond_3
    const/4 v7, 0x0

    :goto_0
    or-int/2addr v6, v7

    .local v6, "invalid\\1":Z
    iget-object v7, v0, Lexplorer/PlanEditorKt$DistanceWheel$4$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v12, v0, Lexplorer/PlanEditorKt$DistanceWheel$4$1;->$pager:Landroidx/compose/foundation/pager/PagerState;

    move-object/from16 v13, p3

    .local v13, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/4 v14, 0x0

    .line 136
    .local v14, "$i$f$cache\\1\\122":I
    invoke-interface {v13}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v15

    .local v15, "it\\1":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 137
    .local v16, "$i$a$-let-ComposerKt$cache$1\\2\\136\\1":I
    if-nez v6, :cond_5

    sget-object v17, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v15, v8, :cond_4

    goto :goto_1

    .line 141
    :cond_4
    goto :goto_2

    .line 138
    :cond_5
    :goto_1
    const/4 v8, 0x0

    .line 122
    .local v8, "$i$a$-cache-PlanEditorKt$DistanceWheel$4$1$1\\3\\138\\0":I
    new-instance v10, Lexplorer/PlanEditorKt$DistanceWheel$4$1$$ExternalSyntheticLambda0;

    invoke-direct {v10, v7, v12, v1}, Lexplorer/PlanEditorKt$DistanceWheel$4$1$$ExternalSyntheticLambda0;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/pager/PagerState;I)V

    .line 138
    .end local v8    # "$i$a$-cache-PlanEditorKt$DistanceWheel$4$1$1\\3\\138\\0":I
    nop

    .line 139
    .local v10, "value\\2":Ljava/lang/Object;
    invoke-interface {v13, v10}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 140
    move-object v15, v10

    .line 136
    .end local v10    # "value\\2":Ljava/lang/Object;
    .end local v15    # "it\\1":Ljava/lang/Object;
    .end local v16    # "$i$a$-let-ComposerKt$cache$1\\2\\136\\1":I
    :goto_2
    nop

    .line 122
    .end local v6    # "invalid\\1":Z
    .end local v13    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v14    # "$i$f$cache\\1\\122":I
    move-object v13, v15

    check-cast v13, Lkotlin/jvm/functions/Function0;

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/4 v14, 0x7

    const/4 v15, 0x0

    const/4 v10, 0x0

    move v6, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    move v7, v6

    const/4 v6, 0x0

    invoke-static/range {v9 .. v15}, Landroidx/compose/foundation/ClickableKt;->clickable-XHw0xAI$default(Landroidx/compose/ui/Modifier;ZLjava/lang/String;Landroidx/compose/ui/semantics/Role;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v8

    .line 123
    sget-object v9, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v9}, Landroidx/compose/ui/Alignment$Companion;->getCenter()Landroidx/compose/ui/Alignment;

    move-result-object v9

    .line 122
    iget-object v10, v0, Lexplorer/PlanEditorKt$DistanceWheel$4$1;->$choices:Ljava/util/List;

    iget-object v11, v0, Lexplorer/PlanEditorKt$DistanceWheel$4$1;->$pager:Landroidx/compose/foundation/pager/PagerState;

    const/16 v12, 0x30

    .local v8, "modifier\\4":Landroidx/compose/ui/Modifier;
    .local v9, "contentAlignment\\4":Landroidx/compose/ui/Alignment;
    .local v12, "$changed\\4":I
    const/4 v13, 0x0

    .line 142
    .local v13, "$i$f$Box\\4\\122":I
    const v14, 0x2bb5b5d7

    const-string v15, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo"

    invoke-static {v2, v14, v15}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 143
    const/4 v14, 0x0

    .line 146
    .local v14, "propagateMinConstraints\\4":Z
    invoke-static {v9, v14}, Landroidx/compose/foundation/layout/BoxKt;->maybeCachedBoxMeasurePolicy(Landroidx/compose/ui/Alignment;Z)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v15

    .line 150
    .local v15, "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v16, v12, 0x3

    and-int/lit8 v16, v16, 0x70

    .line 147
    nop

    .local v16, "$changed\\5":I
    move-object/from16 v17, v8

    .local v17, "modifier\\5":Landroidx/compose/ui/Modifier;
    const/16 v19, 0x0

    .line 151
    .local v19, "$i$f$Layout\\5\\147":I
    const v7, -0x4ee9b9da

    const-string v6, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh"

    invoke-static {v2, v7, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 152
    const/4 v6, 0x0

    invoke-static {v2, v6}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v7

    .line 153
    .local v7, "compositeKeyHash\\5":I
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v6

    .line 154
    .local v6, "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    move-object/from16 v0, v17

    .end local v17    # "modifier\\5":Landroidx/compose/ui/Modifier;
    .local v0, "modifier\\5":Landroidx/compose/ui/Modifier;
    invoke-static {v2, v0}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    .line 156
    .local v3, "materialized\\5":Landroidx/compose/ui/Modifier;
    sget-object v17, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v17 .. v17}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v17

    move-object/from16 v22, v0

    .end local v0    # "modifier\\5":Landroidx/compose/ui/Modifier;
    .local v22, "modifier\\5":Landroidx/compose/ui/Modifier;
    shl-int/lit8 v0, v16, 0x6

    and-int/lit16 v0, v0, 0x380

    or-int/lit8 v0, v0, 0x6

    .line 155
    move-object/from16 v23, v17

    .local v0, "$changed\\6":I
    .local v23, "factory\\6":Lkotlin/jvm/functions/Function0;
    const/16 v17, 0x0

    .line 157
    .local v17, "$i$f$ReusableComposeNode\\6\\155":I
    move/from16 v24, v0

    .end local v0    # "$changed\\6":I
    .local v24, "$changed\\6":I
    const v0, -0x2942ffcf

    const-string v5, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp"

    invoke-static {v2, v0, v5}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 158
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v0

    instance-of v0, v0, Landroidx/compose/runtime/Applier;

    if-nez v0, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 159
    :cond_6
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 160
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 161
    move-object/from16 v0, v23

    .end local v23    # "factory\\6":Lkotlin/jvm/functions/Function0;
    .local v0, "factory\\6":Lkotlin/jvm/functions/Function0;
    invoke-interface {v2, v0}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_3

    .line 163
    .end local v0    # "factory\\6":Lkotlin/jvm/functions/Function0;
    .restart local v23    # "factory\\6":Lkotlin/jvm/functions/Function0;
    :cond_7
    move-object/from16 v0, v23

    .end local v23    # "factory\\6":Lkotlin/jvm/functions/Function0;
    .restart local v0    # "factory\\6":Lkotlin/jvm/functions/Function0;
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 165
    :goto_3
    invoke-static {v2}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v5

    .local v5, "$this$Layout_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    const/16 v23, 0x0

    .line 166
    .local v23, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\7\\165\\5":I
    sget-object v25, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v26, v0

    .end local v0    # "factory\\6":Lkotlin/jvm/functions/Function0;
    .local v26, "factory\\6":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v25 .. v25}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v5, v15, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 167
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v5, v6, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 168
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    .local v0, "block\\8":Lkotlin/jvm/functions/Function2;
    const/16 v25, 0x0

    .line 169
    .local v25, "$i$f$set-impl\\8\\168":I
    move-object/from16 v27, v5

    .local v27, "$this$set_impl_u24lambda_u240\\8":Landroidx/compose/runtime/Composer;
    const/16 v28, 0x0

    .line 170
    .local v28, "$i$a$-with-Updater$set$1\\9\\169\\8":I
    invoke-interface/range {v27 .. v27}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v29

    if-nez v29, :cond_9

    invoke-interface/range {v27 .. v27}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    move-object/from16 v29, v6

    .end local v6    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .local v29, "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_4

    :cond_8
    move-object/from16 v6, v27

    goto :goto_5

    .end local v29    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v6    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    :cond_9
    move-object/from16 v29, v6

    .line 171
    .end local v6    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v29    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    :goto_4
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v6, v27

    .end local v27    # "$this$set_impl_u24lambda_u240\\8":Landroidx/compose/runtime/Composer;
    .local v6, "$this$set_impl_u24lambda_u240\\8":Landroidx/compose/runtime/Composer;
    invoke-interface {v6, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 172
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v5, v2, v0}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 174
    :goto_5
    nop

    .line 169
    .end local v6    # "$this$set_impl_u24lambda_u240\\8":Landroidx/compose/runtime/Composer;
    .end local v28    # "$i$a$-with-Updater$set$1\\9\\169\\8":I
    nop

    .line 174
    nop

    .line 175
    .end local v0    # "block\\8":Lkotlin/jvm/functions/Function2;
    .end local v25    # "$i$f$set-impl\\8\\168":I
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v5, v3, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 176
    nop

    .line 165
    .end local v5    # "$this$Layout_u24lambda_u240\\7":Landroidx/compose/runtime/Composer;
    .end local v23    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\7\\165\\5":I
    nop

    .line 177
    shr-int/lit8 v0, v24, 0x6

    and-int/lit8 v0, v0, 0xe

    .local v0, "$changed\\10":I
    move-object/from16 v2, p3

    .local v2, "$composer\\10":Landroidx/compose/runtime/Composer;
    const/4 v5, 0x0

    .line 148
    .local v5, "$i$a$-Layout-BoxKt$Box$1\\10\\177\\4":I
    const v6, -0x7ff482d7

    move/from16 v23, v0

    .end local v0    # "$changed\\10":I
    .local v23, "$changed\\10":I
    const-string v0, "C72@3468L9:Box.kt#2w3rfo"

    invoke-static {v2, v6, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/BoxScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/BoxScopeInstance;

    shr-int/lit8 v6, v12, 0x6

    and-int/lit8 v6, v6, 0x70

    or-int/lit8 v6, v6, 0x6

    .local v6, "$changed\\11":I
    check-cast v0, Landroidx/compose/foundation/layout/BoxScope;

    .local v0, "$this$invoke_u24lambda_u244\\11":Landroidx/compose/foundation/layout/BoxScope;
    move-object/from16 v51, v2

    .local v51, "$composer\\11":Landroidx/compose/runtime/Composer;
    const/16 v25, 0x0

    .line 124
    .local v25, "$i$a$-Box-PlanEditorKt$DistanceWheel$4$1$2\\11\\148\\0":I
    move-object/from16 v27, v0

    .end local v0    # "$this$invoke_u24lambda_u244\\11":Landroidx/compose/foundation/layout/BoxScope;
    .local v27, "$this$invoke_u24lambda_u244\\11":Landroidx/compose/foundation/layout/BoxScope;
    const v0, 0x3b5540d1

    move-object/from16 v28, v2

    .end local v2    # "$composer\\10":Landroidx/compose/runtime/Composer;
    .local v28, "$composer\\10":Landroidx/compose/runtime/Composer;
    const-string v2, "C123@7021L229,123@6979L454:PlanEditor.kt#vwezlt"

    move-object/from16 v55, v3

    move-object/from16 v3, v51

    .end local v51    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .local v3, "$composer\\11":Landroidx/compose/runtime/Composer;
    .local v55, "materialized\\5":Landroidx/compose/ui/Modifier;
    invoke-static {v3, v0, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    invoke-interface {v10, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    const-string v2, "get(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v30, v0

    check-cast v30, Ljava/lang/String;

    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    const v2, -0x615d173a

    invoke-interface {v3, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-static {v3, v4}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, p4, 0x70

    xor-int/lit8 v2, v2, 0x30

    const/16 v4, 0x20

    if-le v2, v4, :cond_a

    invoke-interface {v3, v1}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v2

    if-nez v2, :cond_b

    :cond_a
    and-int/lit8 v2, p4, 0x30

    const/16 v4, 0x20

    if-ne v2, v4, :cond_c

    :cond_b
    const/16 v18, 0x1

    goto :goto_6

    :cond_c
    const/16 v18, 0x0

    :goto_6
    invoke-interface {v3, v11}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    or-int v2, v18, v2

    .local v2, "invalid\\12":Z
    move-object v4, v3

    .local v4, "$this$cache\\12":Landroidx/compose/runtime/Composer;
    const/16 v18, 0x0

    .line 178
    .local v18, "$i$f$cache\\12\\124":I
    move/from16 v20, v2

    .end local v2    # "invalid\\12":Z
    .local v20, "invalid\\12":Z
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v2

    .local v2, "it\\12":Ljava/lang/Object;
    const/16 v21, 0x0

    .line 179
    .local v21, "$i$a$-let-ComposerKt$cache$1\\13\\178\\12":I
    if-nez v20, :cond_e

    sget-object v31, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    move-object/from16 v51, v3

    .end local v3    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .restart local v51    # "$composer\\11":Landroidx/compose/runtime/Composer;
    invoke-virtual/range {v31 .. v31}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v3

    if-ne v2, v3, :cond_d

    goto :goto_7

    .line 183
    :cond_d
    goto :goto_8

    .line 179
    .end local v51    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .restart local v3    # "$composer\\11":Landroidx/compose/runtime/Composer;
    :cond_e
    move-object/from16 v51, v3

    .line 180
    .end local v3    # "$composer\\11":Landroidx/compose/runtime/Composer;
    .restart local v51    # "$composer\\11":Landroidx/compose/runtime/Composer;
    :goto_7
    const/4 v3, 0x0

    .line 124
    .local v3, "$i$a$-cache-PlanEditorKt$DistanceWheel$4$1$2$1\\14\\180\\11":I
    move-object/from16 v31, v2

    .end local v2    # "it\\12":Ljava/lang/Object;
    .local v31, "it\\12":Ljava/lang/Object;
    new-instance v2, Lexplorer/PlanEditorKt$DistanceWheel$4$1$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1, v11}, Lexplorer/PlanEditorKt$DistanceWheel$4$1$$ExternalSyntheticLambda1;-><init>(ILandroidx/compose/foundation/pager/PagerState;)V

    .line 180
    .end local v3    # "$i$a$-cache-PlanEditorKt$DistanceWheel$4$1$2$1\\14\\180\\11":I
    nop

    .line 181
    .local v2, "value\\13":Ljava/lang/Object;
    invoke-interface {v4, v2}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 182
    nop

    .line 178
    .end local v2    # "value\\13":Ljava/lang/Object;
    .end local v21    # "$i$a$-let-ComposerKt$cache$1\\13\\178\\12":I
    .end local v31    # "it\\12":Ljava/lang/Object;
    :goto_8
    nop

    .line 124
    .end local v4    # "$this$cache\\12":Landroidx/compose/runtime/Composer;
    .end local v18    # "$i$f$cache\\12\\124":I
    .end local v20    # "invalid\\12":Z
    check-cast v2, Lkotlin/jvm/functions/Function1;

    invoke-interface/range {v51 .. v51}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {v0, v2}, Landroidx/compose/ui/graphics/GraphicsLayerModifierKt;->graphicsLayer(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object v31

    .line 129
    invoke-virtual {v11}, Landroidx/compose/foundation/pager/PagerState;->getCurrentPage()I

    move-result v0

    if-ne v1, v0, :cond_f

    sget-object v0, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v2

    goto :goto_9

    :cond_f
    const-wide v2, 0xff342039L

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v2

    :goto_9
    move-wide/from16 v32, v2

    .line 130
    invoke-interface {v10, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v2, 0x5

    if-le v0, v2, :cond_10

    const/16 v0, 0x10

    goto :goto_a

    :cond_10
    const/16 v0, 0x16

    :goto_a
    invoke-static {v0}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v2

    move-wide/from16 v34, v2

    sget-object v0, Landroidx/compose/ui/text/font/FontWeight;->Companion:Landroidx/compose/ui/text/font/FontWeight$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getBlack()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v37

    .line 124
    const/16 v36, 0x0

    const/16 v38, 0x0

    const-wide/16 v39, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const-wide/16 v43, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x1

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/high16 v52, 0x30000

    const/16 v53, 0xc00

    const v54, 0x1dfd0

    invoke-static/range {v30 .. v54}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-static/range {v51 .. v51}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 131
    nop

    .line 148
    .end local v6    # "$changed\\11":I
    .end local v25    # "$i$a$-Box-PlanEditorKt$DistanceWheel$4$1$2\\11\\148\\0":I
    .end local v27    # "$this$invoke_u24lambda_u244\\11":Landroidx/compose/foundation/layout/BoxScope;
    .end local v51    # "$composer\\11":Landroidx/compose/runtime/Composer;
    invoke-static/range {v28 .. v28}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 177
    .end local v5    # "$i$a$-Layout-BoxKt$Box$1\\10\\177\\4":I
    .end local v23    # "$changed\\10":I
    .end local v28    # "$composer\\10":Landroidx/compose/runtime/Composer;
    nop

    .line 184
    invoke-interface/range {p3 .. p3}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 157
    invoke-static/range {p3 .. p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 185
    nop

    .line 151
    .end local v17    # "$i$f$ReusableComposeNode\\6\\155":I
    .end local v24    # "$changed\\6":I
    .end local v26    # "factory\\6":Lkotlin/jvm/functions/Function0;
    invoke-static/range {p3 .. p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 186
    nop

    .line 142
    .end local v7    # "compositeKeyHash\\5":I
    .end local v16    # "$changed\\5":I
    .end local v19    # "$i$f$Layout\\5\\147":I
    .end local v22    # "modifier\\5":Landroidx/compose/ui/Modifier;
    .end local v29    # "localMap\\5":Landroidx/compose/runtime/CompositionLocalMap;
    .end local v55    # "materialized\\5":Landroidx/compose/ui/Modifier;
    invoke-static/range {p3 .. p3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 187
    nop

    .end local v8    # "modifier\\4":Landroidx/compose/ui/Modifier;
    .end local v9    # "contentAlignment\\4":Landroidx/compose/ui/Alignment;
    .end local v12    # "$changed\\4":I
    .end local v13    # "$i$f$Box\\4\\122":I
    .end local v14    # "propagateMinConstraints\\4":Z
    .end local v15    # "measurePolicy\\4":Landroidx/compose/ui/layout/MeasurePolicy;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 132
    :cond_11
    return-void
.end method
