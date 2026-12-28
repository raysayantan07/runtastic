.class final Lexplorer/RecordedRunKt$RecordedPage$1$1$4$1;
.super Ljava/lang/Object;
.source "RecordedRun.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/RecordedRunKt$RecordedPage$1$1$4;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;Landroidx/compose/runtime/Composer;I)V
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

.field final synthetic $running:Z


# direct methods
.method constructor <init>(Lexplorer/Run;Z)V
    .locals 0

    iput-object p1, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$4$1;->$run:Lexplorer/Run;

    iput-boolean p2, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$4$1;->$running:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;

    .line 236
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/RecordedRunKt$RecordedPage$1$1$4$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 9
    .param p1, "$this$Section"    # Landroidx/compose/foundation/layout/ColumnScope;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    const-string v0, "$this$Section"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "C236@12312L116,237@12469L128:RecordedRun.kt#vwezlt"

    invoke-static {p2, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p3, 0x11

    const/16 v1, 0x10

    if-ne v0, v1, :cond_1

    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 238
    :cond_0
    invoke-interface {p2}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_1

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, -0x1

    const-string v1, "explorer.RecordedPage.<anonymous>.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:236)"

    const v2, -0x252cc53e

    invoke-static {v2, p3, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 237
    :cond_2
    const/4 v0, 0x3

    new-array v1, v0, [Lkotlin/Pair;

    iget-object v2, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$4$1;->$run:Lexplorer/Run;

    invoke-virtual {v2}, Lexplorer/Run;->getMeanHr()Ljava/lang/Double;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Lexplorer/RecordedRunKt;->fmt$default(Ljava/lang/Double;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "AVG BPM"

    invoke-static {v6, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v3

    iget-object v2, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$4$1;->$run:Lexplorer/Run;

    invoke-virtual {v2}, Lexplorer/Run;->getMinHr()Ljava/lang/Double;

    move-result-object v2

    invoke-static {v2, v3, v4, v5}, Lexplorer/RecordedRunKt;->fmt$default(Ljava/lang/Double;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "MIN BPM"

    invoke-static {v6, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    aput-object v2, v1, v4

    iget-object v2, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$4$1;->$run:Lexplorer/Run;

    invoke-virtual {v2}, Lexplorer/Run;->getMaxHr()Ljava/lang/Double;

    move-result-object v2

    invoke-static {v2, v3, v4, v5}, Lexplorer/RecordedRunKt;->fmt$default(Ljava/lang/Double;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v6, "MAX BPM"

    invoke-static {v6, v2}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v2

    const/4 v6, 0x2

    aput-object v2, v1, v6

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sget-object v2, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v7

    const/16 v2, 0x30

    invoke-static {v1, v7, v8, p2, v2}, Lexplorer/RecordedRunKt;->access$Metrics-RPmYEkk(Ljava/util/List;JLandroidx/compose/runtime/Composer;I)V

    .line 238
    iget-boolean v1, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$4$1;->$running:Z

    if-eqz v1, :cond_3

    new-array v0, v0, [Lkotlin/Pair;

    iget-object v1, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$4$1;->$run:Lexplorer/Run;

    invoke-virtual {v1}, Lexplorer/Run;->getMeanCadence()Ljava/lang/Double;

    move-result-object v1

    invoke-static {v1, v3, v4, v5}, Lexplorer/RecordedRunKt;->fmt$default(Ljava/lang/Double;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v7, "AVG SPM"

    invoke-static {v7, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v0, v3

    iget-object v1, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$4$1;->$run:Lexplorer/Run;

    invoke-virtual {v1}, Lexplorer/Run;->getMaxCadence()Ljava/lang/Double;

    move-result-object v1

    invoke-static {v1, v3, v4, v5}, Lexplorer/RecordedRunKt;->fmt$default(Ljava/lang/Double;IILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "MAX SPM"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v0, v4

    iget-object v1, p0, Lexplorer/RecordedRunKt$RecordedPage$1$1$4$1;->$run:Lexplorer/Run;

    invoke-virtual {v1}, Lexplorer/Run;->getVo2Max()Ljava/lang/Double;

    move-result-object v1

    invoke-static {v1, v4}, Lexplorer/RecordedRunKt;->access$fmt(Ljava/lang/Double;I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "VO\u2082 MAX"

    invoke-static {v3, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    aput-object v1, v0, v6

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v3

    invoke-static {v0, v3, v4, p2, v2}, Lexplorer/RecordedRunKt;->access$Metrics-RPmYEkk(Ljava/util/List;JLandroidx/compose/runtime/Composer;I)V

    :cond_3
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 239
    :cond_4
    :goto_1
    return-void
.end method
