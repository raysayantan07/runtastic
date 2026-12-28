.class final Lexplorer/RecordedRunKt$RecordedPage$1$1$6$1;
.super Ljava/lang/Object;
.source "RecordedRun.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/RecordedRunKt$RecordedPage$1$1$6;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $routeNote:Ljava/lang/String;

.field final synthetic $run:Lexplorer/Run;


# direct methods
.method constructor <init>(Lexplorer/Run;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$6$1;->$run:Lexplorer/Run;

    iput-object p2, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$6$1;->$routeNote:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;

    .line 249
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/RecordedRunKt$RecordedPage$1$1$6$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 26
    .param p1, "$this$Section"    # Landroidx/compose/foundation/layout/ColumnScope;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "$this$Section"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "C249@13351L125:RecordedRun.kt#vwezlt"

    invoke-static {v1, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x11

    const/16 v5, 0x10

    if-ne v3, v5, :cond_1

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 252
    :cond_0
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_3

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, -0x1

    const-string v5, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:249)"

    const v6, 0x39b57d9d

    invoke-static {v6, v2, v3, v5}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 250
    :cond_2
    const/4 v3, 0x3

    new-array v3, v3, [Lkotlin/Pair;

    iget-object v5, v0, Lexplorer/RecordedRunKt$RecordedPage$1$1$6$1;->$run:Lexplorer/Run;

    invoke-virtual {v5}, Lexplorer/Run;->getGain()Ljava/lang/Double;

    move-result-object v5

    const/4 v6, 0x1

    invoke-static {v5, v6}, Lexplorer/RecordedRunKt;->access$fmt(Ljava/lang/Double;I)Ljava/lang/String;

    move-result-object v5

    const-string v7, "GAIN \u00b7 M"

    invoke-static {v7, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v7, 0x0

    aput-object v5, v3, v7

    iget-object v5, v0, Lexplorer/RecordedRunKt$RecordedPage$1$1$6$1;->$run:Lexplorer/Run;

    invoke-virtual {v5}, Lexplorer/Run;->getLoss()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v5, v6}, Lexplorer/RecordedRunKt;->access$fmt(Ljava/lang/Double;I)Ljava/lang/String;

    move-result-object v5

    const-string v8, "LOSS \u00b7 M"

    invoke-static {v8, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    aput-object v5, v3, v6

    iget-object v5, v0, Lexplorer/RecordedRunKt$RecordedPage$1$1$6$1;->$run:Lexplorer/Run;

    invoke-virtual {v5}, Lexplorer/Run;->getMaxAltitude()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v5, v6}, Lexplorer/RecordedRunKt;->access$fmt(Ljava/lang/Double;I)Ljava/lang/String;

    move-result-object v5

    const-string v8, "HIGH \u00b7 M"

    invoke-static {v8, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v8, 0x2

    aput-object v5, v3, v8

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    sget-object v5, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v8

    const/16 v5, 0x30

    invoke-static {v3, v8, v9, v1, v5}, Lexplorer/RecordedRunKt;->access$Metrics-RPmYEkk(Ljava/util/List;JLandroidx/compose/runtime/Composer;I)V

    .line 251
    iget-object v3, v0, Lexplorer/RecordedRunKt$RecordedPage$1$1$6$1;->$run:Lexplorer/Run;

    invoke-virtual {v3}, Lexplorer/Run;->getRoute()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    if-eqz v3, :cond_4

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    move v6, v7

    :cond_4
    :goto_1
    if-nez v6, :cond_6

    const v3, -0x5db35aa9

    invoke-interface {v1, v3}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v3, "250@13536L26"

    invoke-static {v1, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v3, v0, Lexplorer/RecordedRunKt$RecordedPage$1$1$6$1;->$run:Lexplorer/Run;

    invoke-virtual {v3}, Lexplorer/Run;->getRoute()Ljava/util/List;

    move-result-object v3

    if-nez v3, :cond_5

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :cond_5
    invoke-static {v3, v1, v7}, Lexplorer/ChartsKt;->Route(Ljava/util/List;Landroidx/compose/runtime/Composer;I)V

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    goto :goto_2

    .line 252
    :cond_6
    const v3, -0x5db35303

    invoke-interface {v1, v3}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v3, "251@13596L64"

    invoke-static {v1, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v3, v0, Lexplorer/RecordedRunKt$RecordedPage$1$1$6$1;->$routeNote:Ljava/lang/String;

    if-nez v3, :cond_7

    const-string v3, "No GPS route recorded"

    :cond_7
    sget-object v5, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/graphics/Color$Companion;->getLightGray-0d7_KjU()J

    move-result-wide v5

    const/16 v24, 0x0

    const v25, 0x1fffa

    const/4 v2, 0x0

    move-object v1, v3

    move-wide v3, v5

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0x180

    move-object/from16 v22, p2

    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    :goto_2
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 253
    :cond_8
    :goto_3
    return-void
.end method
