.class final Lexplorer/RecordedRunKt$RecordedPage$1$1$5$1;
.super Ljava/lang/Object;
.source "RecordedRun.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/RecordedRunKt$RecordedPage$1$1$5;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $run:Lexplorer/Run;


# direct methods
.method constructor <init>(Lexplorer/Run;)V
    .locals 0

    iput-object p1, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$5$1;->$run:Lexplorer/Run;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;

    .line 242
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/RecordedRunKt$RecordedPage$1$1$5$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 10
    .param p1, "$this$Section"    # Landroidx/compose/foundation/layout/ColumnScope;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    const-string v0, "$this$Section"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "C242@12767L169,244@13041L137:RecordedRun.kt#vwezlt"

    invoke-static {p2, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p3, 0x11

    const/16 v1, 0x10

    if-ne v0, v1, :cond_1

    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 245
    :cond_0
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_2

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, -0x1

    const-string v1, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:242)"

    const v2, 0x6efddadc

    invoke-static {v2, p3, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 243
    :cond_2
    const/4 v0, 0x3

    new-array v1, v0, [Lkotlin/Pair;

    iget-object v2, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$5$1;->$run:Lexplorer/Run;

    invoke-static {v2}, Lexplorer/TicketBridge;->detailMeanSpeed(Lexplorer/Run;)Ljava/lang/Double;

    move-result-object v2

    const-wide v3, 0x400ccccccccccccdL    # 3.6

    const/4 v5, 0x0

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v6

    mul-double/2addr v6, v3

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    goto :goto_1

    :cond_3
    move-object v2, v5

    :goto_1
    const/4 v6, 0x1

    invoke-static {v2, v6}, Lexplorer/RecordedRunKt;->access$fmt(Ljava/lang/Double;I)Ljava/lang/String;

    move-result-object v2

    const-string v7, "AVG KM/H"

    invoke-static {v7, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v7, 0x0

    aput-object v2, v1, v7

    iget-object v2, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$5$1;->$run:Lexplorer/Run;

    invoke-virtual {v2}, Lexplorer/Run;->getMaxSpeed()Ljava/lang/Double;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    mul-double/2addr v8, v3

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    :cond_4
    invoke-static {v5, v6}, Lexplorer/RecordedRunKt;->access$fmt(Ljava/lang/Double;I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "MAX KM/H"

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v6

    iget-object v2, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$5$1;->$run:Lexplorer/Run;

    invoke-virtual {v2}, Lexplorer/Run;->getMaxSpeed()Ljava/lang/Double;

    move-result-object v2

    invoke-static {v2}, Lexplorer/ModelKt;->paceLabel(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_5

    const-string v2, "\u2014"

    :cond_5
    const-string v3, "BEST MIN/KM"

    invoke-static {v3, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sget-object v2, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v4

    const/16 v2, 0x30

    invoke-static {v1, v4, v5, p2, v2}, Lexplorer/RecordedRunKt;->access$Metrics-RPmYEkk(Ljava/util/List;JLandroidx/compose/runtime/Composer;I)V

    .line 244
    iget-object v1, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$5$1;->$run:Lexplorer/Run;

    invoke-virtual {v1}, Lexplorer/Run;->getStart()Ljava/time/Instant;

    move-result-object v1

    check-cast v1, Ljava/time/temporal/Temporal;

    iget-object v4, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$5$1;->$run:Lexplorer/Run;

    invoke-virtual {v4}, Lexplorer/Run;->getEnd()Ljava/time/Instant;

    move-result-object v4

    check-cast v4, Ljava/time/temporal/Temporal;

    invoke-static {v1, v4}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v1

    .line 245
    .local v1, "elapsed":Ljava/time/Duration;
    new-array v0, v0, [Lkotlin/Pair;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v1}, Lexplorer/RecordedRunKt;->access$watch(Ljava/time/Duration;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ELAPSED"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v0, v7

    iget-object v4, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$5$1;->$run:Lexplorer/Run;

    invoke-virtual {v4}, Lexplorer/Run;->getDuration()Ljava/time/Duration;

    move-result-object v4

    invoke-static {v4}, Lexplorer/RecordedRunKt;->access$watch(Ljava/time/Duration;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "ACTIVE"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v0, v6

    iget-object v4, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$5$1;->$run:Lexplorer/Run;

    invoke-virtual {v4}, Lexplorer/Run;->getDuration()Ljava/time/Duration;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/time/Duration;->minus(Ljava/time/Duration;)Ljava/time/Duration;

    move-result-object v4

    const-string v5, "minus(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4}, Lexplorer/RecordedRunKt;->access$watch(Ljava/time/Duration;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "DIFFERENCE"

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    aput-object v4, v0, v3

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sget-object v3, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v3

    invoke-static {v0, v3, v4, p2, v2}, Lexplorer/RecordedRunKt;->access$Metrics-RPmYEkk(Ljava/util/List;JLandroidx/compose/runtime/Composer;I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 246
    .end local v1    # "elapsed":Ljava/time/Duration;
    :cond_6
    :goto_2
    return-void
.end method
