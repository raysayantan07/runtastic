.class final Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 4 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,439:1\n1247#2,6:440\n1247#2,6:446\n1247#2,6:455\n216#3,2:452\n113#4:454\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1\n*L\n337#1:440,6\n338#1:446,6\n351#1:455,6\n345#1:452,2\n351#1:454\n*E\n"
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


# direct methods
.method public static synthetic $r8$lambda$2boHQR3G_TMjs40I6nNQgWgZ4GE(Ljava/lang/String;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1;->invoke$lambda$5$lambda$4(Ljava/lang/String;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$6oNA2y7n2MFTSrIcHn7zCaIKfQM(Landroid/content/ClipboardManager;Ljava/lang/String;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1;->invoke$lambda$2$lambda$1(Landroid/content/ClipboardManager;Ljava/lang/String;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/ClipboardManager;Landroidx/compose/runtime/State;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/ClipboardManager;",
            "Landroidx/compose/runtime/State<",
            "Lexplorer/Snapshot;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1;->$clipboard:Landroid/content/ClipboardManager;

    iput-object p2, p0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1;->$state$delegate:Landroidx/compose/runtime/State;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$2$lambda$1(Landroid/content/ClipboardManager;Ljava/lang/String;)Lkotlin/Unit;
    .locals 2
    .param p0, "$clipboard"    # Landroid/content/ClipboardManager;
    .param p1, "$diagnostic"    # Ljava/lang/String;

    .line 339
    if-eqz p0, :cond_0

    .line 340
    const-string v0, "Diagnostics"

    check-cast v0, Ljava/lang/CharSequence;

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v0

    .line 339
    invoke-virtual {p0, v0}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 342
    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final invoke$lambda$5$lambda$4(Ljava/lang/String;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;
    .locals 8
    .param p0, "$diagnostic"    # Ljava/lang/String;
    .param p1, "$this$LazyColumn"    # Landroidx/compose/foundation/lazy/LazyListScope;

    const-string v0, "$this$LazyColumn"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 352
    move-object v0, p0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v0

    .line 353
    .local v0, "lines":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    new-instance v1, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1$3$1$1;

    invoke-direct {v1, v0}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1$3$1$1;-><init>(Ljava/util/List;)V

    const v3, -0x6ca9e1e

    const/4 v4, 0x1

    invoke-static {v3, v4, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function4;

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p1

    .end local p1    # "$this$LazyColumn":Landroidx/compose/foundation/lazy/LazyListScope;
    .local v1, "$this$LazyColumn":Landroidx/compose/foundation/lazy/LazyListScope;
    invoke-static/range {v1 .. v7}, Landroidx/compose/foundation/lazy/LazyListScope;->items$default(Landroidx/compose/foundation/lazy/LazyListScope;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;ILjava/lang/Object;)V

    .line 360
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 336
    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 35
    .param p1, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p2, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v11, p1

    move/from16 v14, p2

    const-string v1, "C336@18476L39,337@18559L241,337@18552L354,350@19397L526,350@19346L577:MainActivity.kt#vwezlt"

    invoke-static {v11, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v14, 0x3

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 351
    :cond_0
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_a

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:336)"

    const v3, -0x63e5ea40

    invoke-static {v3, v14, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 337
    :cond_2
    iget-object v1, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1;->$state$delegate:Landroidx/compose/runtime/State;

    invoke-static {v1}, Lexplorer/MainActivity$onCreate$1;->access$invoke$lambda$11(Landroidx/compose/runtime/State;)Lexplorer/Snapshot;

    move-result-object v1

    const v15, 0x4c5de2

    invoke-interface {v11, v15}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v2, "CC(remember):MainActivity.kt#9igjgp"

    invoke-static {v11, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-interface {v11, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v1

    .local v1, "invalid\\1":Z
    iget-object v3, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1;->$state$delegate:Landroidx/compose/runtime/State;

    move-object/from16 v4, p1

    .local v4, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/4 v5, 0x0

    .line 440
    .local v5, "$i$f$cache\\1\\337":I
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    .local v6, "it\\1":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 441
    .local v7, "$i$a$-let-ComposerKt$cache$1\\2\\440\\1":I
    if-nez v1, :cond_4

    sget-object v8, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v8}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v6, v8, :cond_3

    goto :goto_1

    .line 445
    :cond_3
    goto :goto_2

    .line 442
    :cond_4
    :goto_1
    const/4 v8, 0x0

    .line 337
    .local v8, "$i$a$-cache-MainActivity$onCreate$1$5$4$2$1$1$4$1$diagnostic$1\\3\\442\\0":I
    invoke-static {v3}, Lexplorer/MainActivity$onCreate$1;->access$invoke$lambda$11(Landroidx/compose/runtime/State;)Lexplorer/Snapshot;

    move-result-object v3

    invoke-static {v3}, Lexplorer/DashboardModelKt;->diagnostics(Lexplorer/Snapshot;)Ljava/lang/String;

    move-result-object v3

    .line 442
    .end local v8    # "$i$a$-cache-MainActivity$onCreate$1$5$4$2$1$1$4$1$diagnostic$1\\3\\442\\0":I
    nop

    .line 443
    .local v3, "value\\2":Ljava/lang/Object;
    invoke-interface {v4, v3}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 444
    move-object v6, v3

    .line 440
    .end local v3    # "value\\2":Ljava/lang/Object;
    .end local v6    # "it\\1":Ljava/lang/Object;
    .end local v7    # "$i$a$-let-ComposerKt$cache$1\\2\\440\\1":I
    :goto_2
    nop

    .line 337
    .end local v1    # "invalid\\1":Z
    .end local v4    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v5    # "$i$f$cache\\1\\337":I
    move-object v1, v6

    check-cast v1, Ljava/lang/String;

    .local v1, "diagnostic":Ljava/lang/String;
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const v3, -0x615d173a

    invoke-interface {v11, v3}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    invoke-static {v11, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v3, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1;->$clipboard:Landroid/content/ClipboardManager;

    invoke-interface {v11, v3}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v3

    invoke-interface {v11, v1}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v4

    or-int/2addr v3, v4

    .line 338
    iget-object v4, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1;->$clipboard:Landroid/content/ClipboardManager;

    .local v3, "invalid\\4":Z
    move-object/from16 v5, p1

    .local v5, "$this$cache\\4":Landroidx/compose/runtime/Composer;
    const/4 v6, 0x0

    .line 446
    .local v6, "$i$f$cache\\4\\338":I
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    .local v7, "it\\4":Ljava/lang/Object;
    const/4 v8, 0x0

    .line 447
    .local v8, "$i$a$-let-ComposerKt$cache$1\\5\\446\\4":I
    if-nez v3, :cond_6

    sget-object v9, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v9}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v9

    if-ne v7, v9, :cond_5

    goto :goto_3

    .line 451
    :cond_5
    goto :goto_4

    .line 448
    :cond_6
    :goto_3
    const/4 v9, 0x0

    .line 338
    .local v9, "$i$a$-cache-MainActivity$onCreate$1$5$4$2$1$1$4$1$1\\6\\448\\0":I
    new-instance v10, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1$$ExternalSyntheticLambda0;

    invoke-direct {v10, v4, v1}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1$$ExternalSyntheticLambda0;-><init>(Landroid/content/ClipboardManager;Ljava/lang/String;)V

    .line 448
    .end local v9    # "$i$a$-cache-MainActivity$onCreate$1$5$4$2$1$1$4$1$1\\6\\448\\0":I
    nop

    .line 449
    .local v10, "value\\5":Ljava/lang/Object;
    invoke-interface {v5, v10}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 450
    move-object v7, v10

    .line 446
    .end local v7    # "it\\4":Ljava/lang/Object;
    .end local v8    # "$i$a$-let-ComposerKt$cache$1\\5\\446\\4":I
    .end local v10    # "value\\5":Ljava/lang/Object;
    :goto_4
    nop

    .line 338
    .end local v3    # "invalid\\4":Z
    .end local v5    # "$this$cache\\4":Landroidx/compose/runtime/Composer;
    .end local v6    # "$i$f$cache\\4\\338":I
    check-cast v7, Lkotlin/jvm/functions/Function0;

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    sget-object v3, Lexplorer/ComposableSingletons$MainActivityKt;->INSTANCE:Lexplorer/ComposableSingletons$MainActivityKt;

    invoke-virtual {v3}, Lexplorer/ComposableSingletons$MainActivityKt;->getLambda$1637070800$app_debug()Lkotlin/jvm/functions/Function3;

    move-result-object v10

    const/high16 v12, 0x30000000

    const/16 v13, 0x1fe

    move-object v3, v2

    const/4 v2, 0x0

    move-object v4, v3

    const/4 v3, 0x0

    move-object v5, v4

    const/4 v4, 0x0

    move-object v6, v5

    const/4 v5, 0x0

    move-object v8, v6

    const/4 v6, 0x0

    move-object v9, v1

    move-object v1, v7

    .end local v1    # "diagnostic":Ljava/lang/String;
    .local v9, "diagnostic":Ljava/lang/String;
    const/4 v7, 0x0

    move-object/from16 v16, v8

    const/4 v8, 0x0

    move-object/from16 v17, v9

    .end local v9    # "diagnostic":Ljava/lang/String;
    .local v17, "diagnostic":Ljava/lang/String;
    const/4 v9, 0x0

    move-object/from16 v27, v16

    move-object/from16 v26, v17

    .end local v17    # "diagnostic":Ljava/lang/String;
    .local v26, "diagnostic":Ljava/lang/String;
    invoke-static/range {v1 .. v13}, Landroidx/compose/material3/ButtonKt;->Button(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/ui/graphics/Shape;Landroidx/compose/material3/ButtonColors;Landroidx/compose/material3/ButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    const v1, -0x214140f

    invoke-interface {v11, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "*345@19041L230"

    invoke-static {v11, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 345
    iget-object v1, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1;->$state$delegate:Landroidx/compose/runtime/State;

    invoke-static {v1}, Lexplorer/MainActivity$onCreate$1;->access$invoke$lambda$11(Landroidx/compose/runtime/State;)Lexplorer/Snapshot;

    move-result-object v1

    invoke-virtual {v1}, Lexplorer/Snapshot;->getConnection()Lexplorer/Connection;

    move-result-object v1

    invoke-virtual {v1}, Lexplorer/Connection;->getPermissions()Ljava/util/Map;

    move-result-object v28

    .local v28, "$this$forEach\\7":Ljava/util/Map;
    const/16 v29, 0x0

    .line 452
    .local v29, "$i$f$forEach\\7\\345":I
    invoke-interface/range {v28 .. v28}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v30

    :goto_5
    invoke-interface/range {v30 .. v30}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface/range {v30 .. v30}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v31, v1

    check-cast v31, Ljava/util/Map$Entry;

    .local v31, "element\\7":Ljava/util/Map$Entry;
    const/16 v32, 0x0

    .local v32, "$i$a$-forEach-MainActivity$onCreate$1$5$4$2$1$1$4$1$2\\8\\452\\0":I
    invoke-interface/range {v31 .. v31}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .local v1, "name\\8":Ljava/lang/String;
    invoke-interface/range {v31 .. v31}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v33

    .line 347
    .local v33, "allowed\\8":Z
    if-eqz v33, :cond_7

    const-string v2, "Granted"

    goto :goto_6

    :cond_7
    const-string v2, "Not granted"

    :goto_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 348
    if-eqz v33, :cond_8

    invoke-static {}, Lexplorer/MainActivityKt;->getLime()J

    move-result-wide v3

    goto :goto_7

    :cond_8
    invoke-static {}, Lexplorer/MainActivityKt;->getOrange()J

    move-result-wide v3

    .line 346
    :goto_7
    move-object v5, v1

    move-object v1, v2

    .end local v1    # "name\\8":Ljava/lang/String;
    .local v5, "name\\8":Ljava/lang/String;
    const/4 v2, 0x0

    move-object v7, v5

    .end local v5    # "name\\8":Ljava/lang/String;
    .local v7, "name\\8":Ljava/lang/String;
    const-wide/16 v5, 0x0

    move-object v8, v7

    .end local v7    # "name\\8":Ljava/lang/String;
    .local v8, "name\\8":Ljava/lang/String;
    const/4 v7, 0x0

    move-object v9, v8

    .end local v8    # "name\\8":Ljava/lang/String;
    .local v9, "name\\8":Ljava/lang/String;
    const/4 v8, 0x0

    move-object v10, v9

    .end local v9    # "name\\8":Ljava/lang/String;
    .local v10, "name\\8":Ljava/lang/String;
    const/4 v9, 0x0

    move-object v12, v10

    .end local v10    # "name\\8":Ljava/lang/String;
    .local v12, "name\\8":Ljava/lang/String;
    const-wide/16 v10, 0x0

    move-object v13, v12

    .end local v12    # "name\\8":Ljava/lang/String;
    .local v13, "name\\8":Ljava/lang/String;
    const/4 v12, 0x0

    move-object/from16 v16, v13

    .end local v13    # "name\\8":Ljava/lang/String;
    .local v16, "name\\8":Ljava/lang/String;
    const/4 v13, 0x0

    move/from16 v17, v15

    const-wide/16 v14, 0x0

    move-object/from16 v18, v16

    .end local v16    # "name\\8":Ljava/lang/String;
    .local v18, "name\\8":Ljava/lang/String;
    const/16 v16, 0x0

    move/from16 v19, v17

    const/16 v17, 0x0

    move-object/from16 v20, v18

    .end local v18    # "name\\8":Ljava/lang/String;
    .local v20, "name\\8":Ljava/lang/String;
    const/16 v18, 0x0

    move/from16 v21, v19

    const/16 v19, 0x0

    move-object/from16 v22, v20

    .end local v20    # "name\\8":Ljava/lang/String;
    .local v22, "name\\8":Ljava/lang/String;
    const/16 v20, 0x0

    move/from16 v23, v21

    const/16 v21, 0x0

    move/from16 v24, v23

    const/16 v23, 0x0

    move/from16 v25, v24

    const/16 v24, 0x0

    move/from16 v34, v25

    const v25, 0x1fffa

    move/from16 v0, v34

    move-object/from16 v34, v22

    move-object/from16 v22, p1

    .end local v22    # "name\\8":Ljava/lang/String;
    .local v34, "name\\8":Ljava/lang/String;
    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 350
    move-object/from16 v11, v22

    .line 452
    .end local v32    # "$i$a$-forEach-MainActivity$onCreate$1$5$4$2$1$1$4$1$2\\8\\452\\0":I
    .end local v33    # "allowed\\8":Z
    .end local v34    # "name\\8":Ljava/lang/String;
    move/from16 v14, p2

    move v15, v0

    move-object/from16 v0, p0

    .end local v31    # "element\\7":Ljava/util/Map$Entry;
    goto/16 :goto_5

    .line 453
    :cond_9
    move v0, v15

    .end local v28    # "$this$forEach\\7":Ljava/util/Map;
    .end local v29    # "$i$f$forEach\\7\\345":I
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 351
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v3}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    const/16 v2, 0x140

    .local v2, "$this$dp\\9":I
    const/4 v3, 0x0

    .line 454
    .local v3, "$i$f$getDp\\9\\351":I
    int-to-float v4, v2

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 351
    .end local v2    # "$this$dp\\9":I
    .end local v3    # "$i$f$getDp\\9\\351":I
    invoke-static {v1, v2}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v1

    invoke-interface {v11, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    move-object/from16 v3, v27

    invoke-static {v11, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move-object/from16 v0, v26

    .end local v26    # "diagnostic":Ljava/lang/String;
    .local v0, "diagnostic":Ljava/lang/String;
    invoke-interface {v11, v0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    .local v2, "invalid\\10":Z
    move-object/from16 v3, p1

    .local v3, "$this$cache\\10":Landroidx/compose/runtime/Composer;
    const/4 v4, 0x0

    .line 455
    .local v4, "$i$f$cache\\10\\351":I
    invoke-interface {v3}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v5

    .local v5, "it\\10":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 456
    .local v6, "$i$a$-let-ComposerKt$cache$1\\11\\455\\10":I
    if-nez v2, :cond_b

    sget-object v7, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v7}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v7

    if-ne v5, v7, :cond_a

    goto :goto_8

    .line 460
    :cond_a
    goto :goto_9

    .line 457
    :cond_b
    :goto_8
    const/4 v7, 0x0

    .line 351
    .local v7, "$i$a$-cache-MainActivity$onCreate$1$5$4$2$1$1$4$1$3\\12\\457\\0":I
    new-instance v8, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1$$ExternalSyntheticLambda1;

    invoke-direct {v8, v0}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$4$1$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;)V

    .line 457
    .end local v7    # "$i$a$-cache-MainActivity$onCreate$1$5$4$2$1$1$4$1$3\\12\\457\\0":I
    nop

    .line 458
    .local v8, "value\\11":Ljava/lang/Object;
    invoke-interface {v3, v8}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 459
    move-object v5, v8

    .line 455
    .end local v5    # "it\\10":Ljava/lang/Object;
    .end local v6    # "$i$a$-let-ComposerKt$cache$1\\11\\455\\10":I
    .end local v8    # "value\\11":Ljava/lang/Object;
    :goto_9
    nop

    .line 351
    .end local v2    # "invalid\\10":Z
    .end local v3    # "$this$cache\\10":Landroidx/compose/runtime/Composer;
    .end local v4    # "$i$f$cache\\10\\351":I
    move-object v10, v5

    check-cast v10, Lkotlin/jvm/functions/Function1;

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/4 v12, 0x6

    const/16 v13, 0x1fe

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v1 .. v13}, Landroidx/compose/foundation/lazy/LazyDslKt;->LazyColumn(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/lazy/LazyListState;Landroidx/compose/foundation/layout/PaddingValues;ZLandroidx/compose/foundation/layout/Arrangement$Vertical;Landroidx/compose/ui/Alignment$Horizontal;Landroidx/compose/foundation/gestures/FlingBehavior;ZLandroidx/compose/foundation/OverscrollEffect;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 361
    .end local v0    # "diagnostic":Ljava/lang/String;
    :cond_c
    :goto_a
    return-void
.end method
