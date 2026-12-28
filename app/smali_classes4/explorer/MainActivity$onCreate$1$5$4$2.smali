.class final Lexplorer/MainActivity$onCreate$1$5$4$2;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/MainActivity$onCreate$1$5$4;->invoke(Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/foundation/layout/BoxScope;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity$onCreate$1$5$4$2\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,439:1\n113#2:440\n113#2:441\n1247#3,6:442\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity$onCreate$1$5$4$2\n*L\n127#1:440\n128#1:441\n129#1:442,6\n*E\n"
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
.field final synthetic $choose$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $clipboard:Landroid/content/ClipboardManager;

.field final synthetic $state$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lexplorer/Snapshot;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lexplorer/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$FdSel6wGzHQrulF1rT0JzPUdbm8(Lexplorer/MainActivity;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroid/content/ClipboardManager;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lexplorer/MainActivity$onCreate$1$5$4$2;->invoke$lambda$2$lambda$1(Lexplorer/MainActivity;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroid/content/ClipboardManager;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$IQlN8pBGyy7jePkfNOMabHQ2aJM(I)Ljava/lang/Object;
    .locals 0

    invoke-static {p0}, Lexplorer/MainActivity$onCreate$1$5$4$2;->invoke$lambda$2$lambda$1$lambda$0(I)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroidx/compose/runtime/State;Lexplorer/MainActivity;Landroidx/compose/runtime/MutableState;Landroid/content/ClipboardManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "Lexplorer/Snapshot;",
            ">;",
            "Lexplorer/MainActivity;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroid/content/ClipboardManager;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/MainActivity$onCreate$1$5$4$2;->$state$delegate:Landroidx/compose/runtime/State;

    iput-object p2, p0, Lexplorer/MainActivity$onCreate$1$5$4$2;->this$0:Lexplorer/MainActivity;

    iput-object p3, p0, Lexplorer/MainActivity$onCreate$1$5$4$2;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lexplorer/MainActivity$onCreate$1$5$4$2;->$clipboard:Landroid/content/ClipboardManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$2$lambda$1(Lexplorer/MainActivity;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroid/content/ClipboardManager;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;
    .locals 9
    .param p0, "this$0"    # Lexplorer/MainActivity;
    .param p1, "$state$delegate"    # Landroidx/compose/runtime/State;
    .param p2, "$choose$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p3, "$clipboard"    # Landroid/content/ClipboardManager;
    .param p4, "$this$LazyColumn"    # Landroidx/compose/foundation/lazy/LazyListScope;

    const-string v0, "$this$LazyColumn"

    move-object v1, p4

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 130
    new-instance v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1;

    invoke-direct {v0, p0, p1, p2}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1;-><init>(Lexplorer/MainActivity;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;)V

    const v2, -0x1dfa36bf

    const/4 v8, 0x1

    invoke-static {v2, v8, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function3;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Landroidx/compose/foundation/lazy/LazyListScope;->item$default(Landroidx/compose/foundation/lazy/LazyListScope;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;ILjava/lang/Object;)V

    .line 214
    invoke-static {}, Lexplorer/SamsungHealthRepositoryKt;->getSections()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Lexplorer/MainActivity$onCreate$1$5$4$2$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lexplorer/MainActivity$onCreate$1$5$4$2$$ExternalSyntheticLambda0;-><init>()V

    new-instance v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$3;

    invoke-direct {v0, p1, p0}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$3;-><init>(Landroidx/compose/runtime/State;Lexplorer/MainActivity;)V

    const v1, -0x3c9c728

    invoke-static {v1, v8, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function4;

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v4, 0x0

    move-object v1, p4

    invoke-static/range {v1 .. v7}, Landroidx/compose/foundation/lazy/LazyListScope;->items$default(Landroidx/compose/foundation/lazy/LazyListScope;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;ILjava/lang/Object;)V

    .line 335
    new-instance v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4;

    invoke-direct {v0, p3, p1}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4;-><init>(Landroid/content/ClipboardManager;Landroidx/compose/runtime/State;)V

    const v1, 0x49868a2a    # 1102149.2f

    invoke-static {v1, v8, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function3;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p4

    invoke-static/range {v1 .. v6}, Landroidx/compose/foundation/lazy/LazyListScope;->item$default(Landroidx/compose/foundation/lazy/LazyListScope;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function3;ILjava/lang/Object;)V

    .line 363
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final invoke$lambda$2$lambda$1$lambda$0(I)Ljava/lang/Object;
    .locals 1
    .param p0, "it"    # I

    .line 214
    invoke-static {}, Lexplorer/SamsungHealthRepositoryKt;->getSections()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;

    .line 124
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/layout/BoxScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/MainActivity$onCreate$1$5$4$2;->invoke(Landroidx/compose/foundation/layout/BoxScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/BoxScope;Landroidx/compose/runtime/Composer;I)V
    .locals 17
    .param p1, "$this$PullToRefreshBox"    # Landroidx/compose/foundation/layout/BoxScope;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v11, p2

    move/from16 v14, p3

    const-string v1, "$this$PullToRefreshBox"

    move-object/from16 v15, p1

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "C128@5280L14733,124@5044L14969:MainActivity.kt#vwezlt"

    invoke-static {v11, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v14, 0x11

    const/16 v2, 0x10

    if-ne v1, v2, :cond_1

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 125
    :cond_0
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_3

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:124)"

    const v3, -0x37d4f94a

    invoke-static {v3, v14, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 126
    :cond_2
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v3}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 127
    const/16 v2, 0x10

    .local v2, "$this$dp\\1":I
    const/4 v3, 0x0

    .line 440
    .local v3, "$i$f$getDp\\1\\127":I
    int-to-float v4, v2

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 127
    .end local v2    # "$this$dp\\1":I
    .end local v3    # "$i$f$getDp\\1\\127":I
    invoke-static {v2}, Landroidx/compose/foundation/layout/PaddingKt;->PaddingValues-0680j_4(F)Landroidx/compose/foundation/layout/PaddingValues;

    move-result-object v3

    .line 128
    sget-object v2, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    const/16 v4, 0xc

    .local v4, "$this$dp\\2":I
    const/4 v5, 0x0

    .line 441
    .local v5, "$i$f$getDp\\2\\128":I
    int-to-float v6, v4

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    .line 128
    .end local v4    # "$this$dp\\2":I
    .end local v5    # "$i$f$getDp\\2\\128":I
    invoke-virtual {v2, v4}, Landroidx/compose/foundation/layout/Arrangement;->spacedBy-0680j_4(F)Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroidx/compose/foundation/layout/Arrangement$Vertical;

    const v2, -0x48fade91

    invoke-interface {v11, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v2, "CC(remember):MainActivity.kt#9igjgp"

    invoke-static {v11, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v2, v0, Lexplorer/MainActivity$onCreate$1$5$4$2;->$state$delegate:Landroidx/compose/runtime/State;

    invoke-interface {v11, v2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    iget-object v4, v0, Lexplorer/MainActivity$onCreate$1$5$4$2;->this$0:Lexplorer/MainActivity;

    invoke-interface {v11, v4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v2, v4

    iget-object v4, v0, Lexplorer/MainActivity$onCreate$1$5$4$2;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    invoke-interface {v11, v4}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v2, v4

    iget-object v4, v0, Lexplorer/MainActivity$onCreate$1$5$4$2;->$clipboard:Landroid/content/ClipboardManager;

    invoke-interface {v11, v4}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v2, v4

    .line 129
    iget-object v4, v0, Lexplorer/MainActivity$onCreate$1$5$4$2;->this$0:Lexplorer/MainActivity;

    iget-object v6, v0, Lexplorer/MainActivity$onCreate$1$5$4$2;->$state$delegate:Landroidx/compose/runtime/State;

    iget-object v7, v0, Lexplorer/MainActivity$onCreate$1$5$4$2;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, v0, Lexplorer/MainActivity$onCreate$1$5$4$2;->$clipboard:Landroid/content/ClipboardManager;

    .local v2, "invalid\\3":Z
    move-object/from16 v9, p2

    .local v9, "$this$cache\\3":Landroidx/compose/runtime/Composer;
    const/4 v10, 0x0

    .line 442
    .local v10, "$i$f$cache\\3\\129":I
    invoke-interface {v9}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v12

    .local v12, "it\\3":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 443
    .local v13, "$i$a$-let-ComposerKt$cache$1\\4\\442\\3":I
    if-nez v2, :cond_4

    sget-object v16, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v16 .. v16}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v0

    if-ne v12, v0, :cond_3

    goto :goto_1

    .line 447
    :cond_3
    goto :goto_2

    .line 444
    :cond_4
    :goto_1
    const/4 v0, 0x0

    .line 129
    .local v0, "$i$a$-cache-MainActivity$onCreate$1$5$4$2$1\\5\\444\\0":I
    move/from16 v16, v0

    .end local v0    # "$i$a$-cache-MainActivity$onCreate$1$5$4$2$1\\5\\444\\0":I
    .local v16, "$i$a$-cache-MainActivity$onCreate$1$5$4$2$1\\5\\444\\0":I
    new-instance v0, Lexplorer/MainActivity$onCreate$1$5$4$2$$ExternalSyntheticLambda1;

    invoke-direct {v0, v4, v6, v7, v8}, Lexplorer/MainActivity$onCreate$1$5$4$2$$ExternalSyntheticLambda1;-><init>(Lexplorer/MainActivity;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroid/content/ClipboardManager;)V

    .line 444
    .end local v16    # "$i$a$-cache-MainActivity$onCreate$1$5$4$2$1\\5\\444\\0":I
    nop

    .line 445
    .local v0, "value\\4":Ljava/lang/Object;
    invoke-interface {v9, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 446
    move-object v12, v0

    .line 442
    .end local v0    # "value\\4":Ljava/lang/Object;
    .end local v12    # "it\\3":Ljava/lang/Object;
    .end local v13    # "$i$a$-let-ComposerKt$cache$1\\4\\442\\3":I
    :goto_2
    nop

    .line 129
    .end local v2    # "invalid\\3":Z
    .end local v9    # "$this$cache\\3":Landroidx/compose/runtime/Composer;
    .end local v10    # "$i$f$cache\\3\\129":I
    move-object v10, v12

    check-cast v10, Lkotlin/jvm/functions/Function1;

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 125
    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v12, 0x6186

    const/16 v13, 0x1ea

    invoke-static/range {v1 .. v13}, Landroidx/compose/foundation/lazy/LazyDslKt;->LazyColumn(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/lazy/LazyListState;Landroidx/compose/foundation/layout/PaddingValues;ZLandroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/foundation/gestures/FlingBehavior;ZLandroidx/compose/foundation/OverscrollEffect;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 364
    :cond_5
    :goto_3
    return-void
.end method
