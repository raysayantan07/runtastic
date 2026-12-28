.class final Lexplorer/PlanEditorKt$DistanceWheel$4;
.super Ljava/lang/Object;
.source "PlanEditor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanEditorKt;->DistanceWheel(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/foundation/layout/BoxWithConstraintsScope;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlanEditor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlanEditor.kt\nexplorer/PlanEditorKt$DistanceWheel$4\n+ 2 Dp.kt\nandroidx/compose/ui/unit/Dp\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,135:1\n66#2:136\n52#2,9:138\n113#3:137\n*S KotlinDebug\n*F\n+ 1 PlanEditor.kt\nexplorer/PlanEditorKt$DistanceWheel$4\n*L\n118#1:136\n121#1:138,9\n119#1:137\n*E\n"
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
.method constructor <init>(Landroidx/compose/foundation/pager/PagerState;Lkotlinx/coroutines/CoroutineScope;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/pager/PagerState;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/PlanEditorKt$DistanceWheel$4;->$pager:Landroidx/compose/foundation/pager/PagerState;

    iput-object p2, p0, Lexplorer/PlanEditorKt$DistanceWheel$4;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lexplorer/PlanEditorKt$DistanceWheel$4;->$choices:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;

    .line 117
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/layout/BoxWithConstraintsScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/PlanEditorKt$DistanceWheel$4;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
    .locals 23
    .param p1, "$this$BoxWithConstraints"    # Landroidx/compose/foundation/layout/BoxWithConstraintsScope;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "$this$BoxWithConstraints"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "C118@6518L120,120@6797L660,119@6647L810:PlanEditor.kt#vwezlt"

    invoke-static {v2, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v3, p3

    .local v3, "$dirty":I
    and-int/lit8 v4, p3, 0x6

    const/4 v5, 0x2

    if-nez v4, :cond_1

    invoke-interface {v2, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x4

    goto :goto_0

    :cond_0
    move v4, v5

    :goto_0
    or-int/2addr v3, v4

    :cond_1
    and-int/lit8 v4, v3, 0x13

    const/16 v6, 0x12

    if-ne v4, v6, :cond_3

    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 120
    :cond_2
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move/from16 v21, v3

    goto/16 :goto_2

    .line 0
    :cond_3
    :goto_1
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v4

    if-eqz v4, :cond_4

    const/4 v4, -0x1

    const-string v6, "explorer.DistanceWheel.<anonymous> (PlanEditor.kt:117)"

    const v7, 0x37c9f3a5

    invoke-static {v7, v3, v4, v6}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 118
    :cond_4
    invoke-interface {v1}, Landroidx/compose/foundation/layout/BoxWithConstraintsScope;->getMaxWidth-D9Ej5fM()F

    move-result v4

    .local v4, "arg0\\1":F
    const v6, 0x3e4ccccd    # 0.2f

    .local v6, "other\\1":F
    const/4 v7, 0x0

    .line 136
    .local v7, "$i$f$times-u2uoSUM\\1\\118":I
    mul-float v8, v4, v6

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    .line 118
    .end local v4    # "arg0\\1":F
    .end local v6    # "other\\1":F
    .end local v7    # "$i$f$times-u2uoSUM\\1\\118":I
    nop

    .line 119
    .local v4, "width":F
    sget-object v6, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v6, Landroidx/compose/ui/Modifier;

    sget-object v7, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v7}, Landroidx/compose/ui/Alignment$Companion;->getCenter()Landroidx/compose/ui/Alignment;

    move-result-object v7

    invoke-interface {v1, v6, v7}, Landroidx/compose/foundation/layout/BoxWithConstraintsScope;->align(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/Alignment;)Landroidx/compose/ui/Modifier;

    move-result-object v6

    invoke-static {v6, v4}, Landroidx/compose/foundation/layout/SizeKt;->width-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v6

    const/16 v7, 0x36

    .local v7, "$this$dp\\2":I
    const/4 v8, 0x0

    .line 137
    .local v8, "$i$f$getDp\\2\\119":I
    int-to-float v9, v7

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v7

    .line 119
    .end local v7    # "$this$dp\\2":I
    .end local v8    # "$i$f$getDp\\2\\119":I
    invoke-static {v6, v7}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v6

    const-wide v7, 0xff9500caL

    invoke-static {v7, v8}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v7

    const/16 v9, 0x10

    .local v9, "$this$dp\\3":I
    const/4 v10, 0x0

    .line 137
    .local v10, "$i$f$getDp\\3\\119":I
    int-to-float v11, v9

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v9

    .line 119
    .end local v9    # "$this$dp\\3":I
    .end local v10    # "$i$f$getDp\\3\\119":I
    invoke-static {v9}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v9

    check-cast v9, Landroidx/compose/ui/graphics/Shape;

    invoke-static {v6, v7, v8, v9}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v6, v2, v7}, Landroidx/compose/foundation/layout/BoxKt;->Box(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;I)V

    .line 120
    sget-object v6, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v6, Landroidx/compose/ui/Modifier;

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-static {v6, v7, v8, v9}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v6

    new-instance v10, Landroidx/compose/foundation/pager/PageSize$Fixed;

    invoke-direct {v10, v4, v9}, Landroidx/compose/foundation/pager/PageSize$Fixed;-><init>(FLkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 121
    invoke-interface {v1}, Landroidx/compose/foundation/layout/BoxWithConstraintsScope;->getMaxWidth-D9Ej5fM()F

    move-result v11

    .local v11, "arg0\\4":F
    const/4 v12, 0x0

    .line 138
    .local v12, "$i$f$minus-5rwHm24\\4\\121":I
    sub-float v13, v11, v4

    invoke-static {v13}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v11

    .line 121
    .end local v11    # "arg0\\4":F
    .end local v12    # "$i$f$minus-5rwHm24\\4\\121":I
    const/4 v12, 0x2

    .local v11, "arg0\\5":F
    .local v12, "other\\5":I
    const/4 v13, 0x0

    .line 146
    .local v13, "$i$f$div-u2uoSUM\\5\\121":I
    int-to-float v14, v12

    div-float v14, v11, v14

    invoke-static {v14}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v11

    .line 121
    .end local v11    # "arg0\\5":F
    .end local v12    # "other\\5":I
    .end local v13    # "$i$f$div-u2uoSUM\\5\\121":I
    invoke-static {v11, v7, v5, v9}, Landroidx/compose/foundation/layout/PaddingKt;->PaddingValues-YgX7TsA$default(FFILjava/lang/Object;)Landroidx/compose/foundation/layout/PaddingValues;

    move-result-object v5

    .line 120
    iget-object v7, v0, Lexplorer/PlanEditorKt$DistanceWheel$4;->$pager:Landroidx/compose/foundation/pager/PagerState;

    .line 121
    nop

    .line 120
    check-cast v10, Landroidx/compose/foundation/pager/PageSize;

    .line 121
    new-instance v9, Lexplorer/PlanEditorKt$DistanceWheel$4$1;

    iget-object v11, v0, Lexplorer/PlanEditorKt$DistanceWheel$4;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v12, v0, Lexplorer/PlanEditorKt$DistanceWheel$4;->$pager:Landroidx/compose/foundation/pager/PagerState;

    iget-object v13, v0, Lexplorer/PlanEditorKt$DistanceWheel$4;->$choices:Ljava/util/List;

    invoke-direct {v9, v11, v12, v13}, Lexplorer/PlanEditorKt$DistanceWheel$4$1;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/pager/PagerState;Ljava/util/List;)V

    const/16 v11, 0x36

    const v12, -0x1c30051a

    invoke-static {v12, v8, v9, v2, v11}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v8

    move-object/from16 v16, v8

    check-cast v16, Lkotlin/jvm/functions/Function4;

    .line 120
    move v8, v3

    move-object v3, v6

    .end local v3    # "$dirty":I
    .local v8, "$dirty":I
    const/4 v6, 0x0

    move-object v2, v7

    const/4 v7, 0x0

    move v9, v8

    .end local v8    # "$dirty":I
    .local v9, "$dirty":I
    const/4 v8, 0x0

    move v11, v9

    .end local v9    # "$dirty":I
    .local v11, "$dirty":I
    const/4 v9, 0x0

    move v12, v4

    move-object v4, v5

    move-object v5, v10

    .end local v4    # "width":F
    .local v12, "width":F
    const/4 v10, 0x0

    move v13, v11

    .end local v11    # "$dirty":I
    .local v13, "$dirty":I
    const/4 v11, 0x0

    move v14, v12

    .end local v12    # "width":F
    .local v14, "width":F
    const/4 v12, 0x0

    move v15, v13

    .end local v13    # "$dirty":I
    .local v15, "$dirty":I
    const/4 v13, 0x0

    move/from16 v17, v14

    .end local v14    # "width":F
    .local v17, "width":F
    const/4 v14, 0x0

    move/from16 v18, v15

    .end local v15    # "$dirty":I
    .local v18, "$dirty":I
    const/4 v15, 0x0

    move/from16 v19, v18

    .end local v18    # "$dirty":I
    .local v19, "$dirty":I
    const/16 v18, 0x30

    move/from16 v20, v19

    .end local v19    # "$dirty":I
    .local v20, "$dirty":I
    const/16 v19, 0x6000

    move/from16 v21, v20

    .end local v20    # "$dirty":I
    .local v21, "$dirty":I
    const/16 v20, 0x3ff0

    move/from16 v22, v17

    move-object/from16 v17, p2

    .end local v17    # "width":F
    .local v22, "width":F
    invoke-static/range {v2 .. v20}, Landroidx/compose/foundation/pager/PagerKt;->HorizontalPager--8jOkeI(Landroidx/compose/foundation/pager/PagerState;Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/pager/PageSize;IFLandroidx/compose/ui/Alignment$Vertical;Landroidx/compose/foundation/gestures/TargetedFlingBehavior;ZZLkotlin/jvm/functions/Function1;Landroidx/compose/ui/input/nestedscroll/NestedScrollConnection;Landroidx/compose/foundation/gestures/snapping/SnapPosition;Landroidx/compose/foundation/OverscrollEffect;Lkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;III)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 133
    .end local v22    # "width":F
    :cond_5
    :goto_2
    return-void
.end method
