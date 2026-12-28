.class final Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,439:1\n1869#2:440\n1870#2:447\n1247#3,6:441\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6\n*L\n168#1:440\n168#1:447\n173#1:441,6\n*E\n"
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
.field final synthetic $c:Lexplorer/Connection;

.field final synthetic $ready:Z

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
.method public static synthetic $r8$lambda$F9PVFgx-_gm-9eNj3GCFhKp4QzE(Lexplorer/MainActivity;Ljava/lang/String;Landroidx/compose/runtime/State;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;->invoke$lambda$2$lambda$1$lambda$0(Lexplorer/MainActivity;Ljava/lang/String;Landroidx/compose/runtime/State;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lexplorer/Connection;Lexplorer/MainActivity;Landroidx/compose/runtime/State;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Connection;",
            "Lexplorer/MainActivity;",
            "Landroidx/compose/runtime/State<",
            "Lexplorer/Snapshot;",
            ">;Z)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;->$c:Lexplorer/Connection;

    iput-object p2, p0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;->this$0:Lexplorer/MainActivity;

    iput-object p3, p0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;->$state$delegate:Landroidx/compose/runtime/State;

    iput-boolean p4, p0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;->$ready:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$2$lambda$1$lambda$0(Lexplorer/MainActivity;Ljava/lang/String;Landroidx/compose/runtime/State;)Lkotlin/Unit;
    .locals 3
    .param p0, "this$0"    # Lexplorer/MainActivity;
    .param p1, "$name"    # Ljava/lang/String;
    .param p2, "$state$delegate"    # Landroidx/compose/runtime/State;

    .line 174
    invoke-static {p0}, Lexplorer/MainActivity;->access$getModel(Lexplorer/MainActivity;)Lexplorer/DashboardModel;

    move-result-object v0

    .line 175
    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    .line 176
    invoke-static {p2}, Lexplorer/MainActivity$onCreate$1;->access$invoke$lambda$11(Landroidx/compose/runtime/State;)Lexplorer/Snapshot;

    move-result-object v2

    invoke-virtual {v2}, Lexplorer/Snapshot;->getOutdoor()Z

    move-result v2

    .line 177
    nop

    .line 174
    invoke-virtual {v0, v1, v2, p1}, Lexplorer/DashboardModel;->refresh(Landroid/app/Activity;ZLjava/lang/String;)V

    .line 179
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 167
    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 25
    .param p1, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p2, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v11, p1

    move/from16 v14, p2

    const-string v1, "C*172@7952L356,180@8413L638,171@7896L1155:MainActivity.kt#vwezlt"

    invoke-static {v11, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v14, 0x3

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 447
    :cond_0
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_4

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:167)"

    const v3, 0x2134257

    invoke-static {v3, v14, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 168
    :cond_2
    iget-object v1, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;->$c:Lexplorer/Connection;

    invoke-virtual {v1}, Lexplorer/Connection;->getPermissions()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    iget-object v2, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;->$c:Lexplorer/Connection;

    invoke-virtual {v2}, Lexplorer/Connection;->getCheckErrors()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v1, v2}, Lkotlin/collections/SetsKt;->plus(Ljava/util/Set;Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->sorted(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    move-object v15, v1

    check-cast v15, Ljava/lang/Iterable;

    .local v15, "$this$forEach\\1":Ljava/lang/Iterable;
    iget-object v1, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;->$c:Lexplorer/Connection;

    iget-object v2, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;->this$0:Lexplorer/MainActivity;

    iget-object v3, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;->$state$delegate:Landroidx/compose/runtime/State;

    iget-boolean v4, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6;->$ready:Z

    const/16 v16, 0x0

    .line 440
    .local v16, "$i$f$forEach\\1\\168":I
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v17

    :goto_1
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    .local v18, "element\\1":Ljava/lang/Object;
    move-object/from16 v5, v18

    check-cast v5, Ljava/lang/String;

    .local v5, "name\\2":Ljava/lang/String;
    const/16 v19, 0x0

    .line 170
    .local v19, "$i$a$-forEach-MainActivity$onCreate$1$5$4$2$1$1$1$6$1\\2\\440\\0":I
    invoke-virtual {v1}, Lexplorer/Connection;->getCheckErrors()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 171
    .local v6, "error\\2":Ljava/lang/String;
    invoke-virtual {v1}, Lexplorer/Connection;->getPermissions()Ljava/util/Map;

    move-result-object v7

    invoke-interface {v7, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    const/4 v8, 0x1

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    .local v7, "granted\\2":Z
    const v9, -0x6815fd56

    invoke-interface {v11, v9}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v9, "CC(remember):MainActivity.kt#9igjgp"

    invoke-static {v11, v9}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-interface {v11, v2}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v9

    invoke-interface {v11, v3}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v9, v10

    invoke-interface {v11, v5}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v10

    or-int/2addr v9, v10

    .line 173
    move-object/from16 v10, p1

    .local v9, "invalid\\3":Z
    .local v10, "$this$cache\\3":Landroidx/compose/runtime/Composer;
    const/4 v12, 0x0

    .line 441
    .local v12, "$i$f$cache\\3\\173":I
    invoke-interface {v10}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v13

    .local v13, "it\\3":Ljava/lang/Object;
    const/16 v20, 0x0

    .line 442
    .local v20, "$i$a$-let-ComposerKt$cache$1\\4\\441\\3":I
    if-nez v9, :cond_4

    sget-object v21, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v21 .. v21}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v13, v8, :cond_3

    goto :goto_2

    .line 446
    :cond_3
    goto :goto_3

    .line 443
    :cond_4
    :goto_2
    const/4 v8, 0x0

    .line 173
    .local v8, "$i$a$-cache-MainActivity$onCreate$1$5$4$2$1$1$1$6$1$1\\5\\443\\2":I
    new-instance v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6$$ExternalSyntheticLambda0;

    invoke-direct {v0, v2, v5, v3}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6$$ExternalSyntheticLambda0;-><init>(Lexplorer/MainActivity;Ljava/lang/String;Landroidx/compose/runtime/State;)V

    .line 443
    .end local v8    # "$i$a$-cache-MainActivity$onCreate$1$5$4$2$1$1$1$6$1$1\\5\\443\\2":I
    nop

    .line 444
    .local v0, "value\\4":Ljava/lang/Object;
    invoke-interface {v10, v0}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 445
    move-object v13, v0

    .line 441
    .end local v0    # "value\\4":Ljava/lang/Object;
    .end local v13    # "it\\3":Ljava/lang/Object;
    .end local v20    # "$i$a$-let-ComposerKt$cache$1\\4\\441\\3":I
    :goto_3
    nop

    .line 173
    .end local v9    # "invalid\\3":Z
    .end local v10    # "$this$cache\\3":Landroidx/compose/runtime/Composer;
    .end local v12    # "$i$f$cache\\3\\173":I
    check-cast v13, Lkotlin/jvm/functions/Function0;

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 180
    nop

    .line 181
    new-instance v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6$1$2;

    invoke-direct {v0, v5, v6, v7}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$1$6$1$2;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    const/16 v8, 0x36

    const v9, 0x45bb9fc4

    const/4 v10, 0x1

    invoke-static {v9, v10, v0, v11, v8}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lkotlin/jvm/functions/Function3;

    .line 172
    move-object v0, v2

    const/4 v2, 0x0

    move-object v8, v3

    move v3, v4

    const/4 v4, 0x0

    move-object v9, v5

    .end local v5    # "name\\2":Ljava/lang/String;
    .local v9, "name\\2":Ljava/lang/String;
    const/4 v5, 0x0

    move-object v12, v6

    .end local v6    # "error\\2":Ljava/lang/String;
    .local v12, "error\\2":Ljava/lang/String;
    const/4 v6, 0x0

    move/from16 v20, v7

    .end local v7    # "granted\\2":Z
    .local v20, "granted\\2":Z
    const/4 v7, 0x0

    move-object/from16 v21, v8

    const/4 v8, 0x0

    move-object/from16 v22, v9

    .end local v9    # "name\\2":Ljava/lang/String;
    .local v22, "name\\2":Ljava/lang/String;
    const/4 v9, 0x0

    move-object/from16 v23, v12

    .end local v12    # "error\\2":Ljava/lang/String;
    .local v23, "error\\2":Ljava/lang/String;
    const/high16 v12, 0x30000000

    move-object/from16 v24, v1

    move-object v1, v13

    const/16 v13, 0x1fa

    invoke-static/range {v1 .. v13}, Landroidx/compose/material3/ButtonKt;->TextButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/ui/graphics/Shape;Landroidx/compose/material3/ButtonColors;Landroidx/compose/material3/ButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    .line 192
    nop

    .line 440
    .end local v19    # "$i$a$-forEach-MainActivity$onCreate$1$5$4$2$1$1$1$6$1\\2\\440\\0":I
    .end local v20    # "granted\\2":Z
    .end local v22    # "name\\2":Ljava/lang/String;
    .end local v23    # "error\\2":Ljava/lang/String;
    move-object/from16 v11, p1

    move-object v2, v0

    move v4, v3

    move-object/from16 v3, v21

    move-object/from16 v1, v24

    move-object/from16 v0, p0

    .end local v18    # "element\\1":Ljava/lang/Object;
    goto/16 :goto_1

    .line 447
    :cond_5
    nop

    .end local v15    # "$this$forEach\\1":Ljava/lang/Iterable;
    .end local v16    # "$i$f$forEach\\1\\168":I
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 193
    :cond_6
    :goto_4
    return-void
.end method
