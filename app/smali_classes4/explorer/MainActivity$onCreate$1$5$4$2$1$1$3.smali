.class final Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$3;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/MainActivity$onCreate$1$5$4$2;->invoke(Landroidx/compose/foundation/layout/BoxScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function4<",
        "Landroidx/compose/foundation/lazy/LazyItemScope;",
        "Ljava/lang/Integer;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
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
.method constructor <init>(Landroidx/compose/runtime/State;Lexplorer/MainActivity;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "Lexplorer/Snapshot;",
            ">;",
            "Lexplorer/MainActivity;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$3;->$state$delegate:Landroidx/compose/runtime/State;

    iput-object p2, p0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$3;->this$0:Lexplorer/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;
    .param p4, "p4"    # Ljava/lang/Object;

    .line 214
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyItemScope;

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

    invoke-virtual {p0, v0, v1, v2, v3}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$3;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V
    .locals 17
    .param p1, "$this$items"    # Landroidx/compose/foundation/lazy/LazyItemScope;
    .param p2, "i"    # I
    .param p3, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p4, "$changed"    # I

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v6, p3

    const-string v2, "$this$items"

    move-object/from16 v9, p1

    invoke-static {v9, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "C217@10651L7650,217@10587L7714:MainActivity.kt#vwezlt"

    invoke-static {v6, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    move/from16 v2, p4

    .local v2, "$dirty":I
    and-int/lit8 v3, p4, 0x30

    if-nez v3, :cond_1

    invoke-interface {v6, v1}, Landroidx/compose/runtime/Composer;->changed(I)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v3, 0x20

    goto :goto_0

    :cond_0
    const/16 v3, 0x10

    :goto_0
    or-int/2addr v2, v3

    :cond_1
    move v10, v2

    .end local v2    # "$dirty":I
    .local v10, "$dirty":I
    and-int/lit16 v2, v10, 0x91

    const/16 v3, 0x90

    if-ne v2, v3, :cond_3

    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    .line 218
    :cond_2
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_5

    .line 0
    :cond_3
    :goto_1
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, -0x1

    const-string v3, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:214)"

    const v4, -0x3c9c728

    invoke-static {v4, v10, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 215
    :cond_4
    invoke-static {}, Lexplorer/SamsungHealthRepositoryKt;->getSections()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Ljava/lang/String;

    .line 216
    .local v12, "key":Ljava/lang/String;
    iget-object v2, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$3;->$state$delegate:Landroidx/compose/runtime/State;

    invoke-static {v2}, Lexplorer/MainActivity$onCreate$1;->access$invoke$lambda$11(Landroidx/compose/runtime/State;)Lexplorer/Snapshot;

    move-result-object v2

    invoke-virtual {v2}, Lexplorer/Snapshot;->getPanels()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Lexplorer/Panel;

    .line 217
    .local v15, "p":Lexplorer/Panel;
    iget-object v2, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$3;->$state$delegate:Landroidx/compose/runtime/State;

    invoke-static {v2}, Lexplorer/MainActivity$onCreate$1;->access$invoke$lambda$11(Landroidx/compose/runtime/State;)Lexplorer/Snapshot;

    move-result-object v2

    invoke-virtual {v2}, Lexplorer/Snapshot;->getPanels()Ljava/util/Map;

    move-result-object v2

    const-string v3, "Run"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lexplorer/Panel;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lexplorer/Panel;->getRun()Lexplorer/Run;

    move-result-object v2

    goto :goto_2

    :cond_5
    const/4 v2, 0x0

    :goto_2
    move-object/from16 v16, v2

    .line 218
    .local v16, "run":Lexplorer/Run;
    const-string v2, "Today"

    invoke-static {v12, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v2, :cond_7

    invoke-static {v12, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    goto :goto_3

    :cond_6
    move v3, v4

    goto :goto_4

    :cond_7
    :goto_3
    move v3, v5

    :goto_4
    if-eqz v15, :cond_8

    invoke-virtual {v15}, Lexplorer/Panel;->getLoading()Z

    move-result v2

    if-ne v2, v5, :cond_8

    move v4, v5

    :cond_8
    new-instance v11, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$3$1;

    iget-object v13, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$3;->this$0:Lexplorer/MainActivity;

    iget-object v14, v0, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$3;->$state$delegate:Landroidx/compose/runtime/State;

    invoke-direct/range {v11 .. v16}, Lexplorer/MainActivity$onCreate$1$5$4$2$1$1$3$1;-><init>(Ljava/lang/String;Lexplorer/MainActivity;Landroidx/compose/runtime/State;Lexplorer/Panel;Lexplorer/Run;)V

    const/16 v2, 0x36

    const v7, -0x7eac912

    invoke-static {v7, v5, v11, v6, v2}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/16 v7, 0xc00

    const/4 v8, 0x0

    move-object v2, v12

    .end local v12    # "key":Ljava/lang/String;
    .local v2, "key":Ljava/lang/String;
    invoke-static/range {v2 .. v8}, Lexplorer/MainActivityKt;->Expand(Ljava/lang/String;ZZLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    .end local v2    # "key":Ljava/lang/String;
    .restart local v12    # "key":Ljava/lang/String;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 334
    .end local v12    # "key":Ljava/lang/String;
    .end local v15    # "p":Lexplorer/Panel;
    .end local v16    # "run":Lexplorer/Run;
    :cond_9
    :goto_5
    return-void
.end method
