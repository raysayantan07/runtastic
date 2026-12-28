.class final Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;
.super Ljava/lang/Object;
.source "RecordedRun.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function4;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/RecordedRunKt$RunScreen$3;->invoke(Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nRecordedRun.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RecordedRun.kt\nexplorer/RecordedRunKt$RunScreen$3$4$1$2\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,265:1\n1247#2,6:266\n*S KotlinDebug\n*F\n+ 1 RecordedRun.kt\nexplorer/RecordedRunKt$RunScreen$3$4$1$2\n*L\n191#1:266,6\n*E\n"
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
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $day:Ljava/time/LocalDate;

.field final synthetic $note:Ljava/lang/String;

.field final synthetic $plan:Ljava/lang/String;

.field final synthetic $reads:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $refs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Landroid/content/Context;Ljava/time/LocalDate;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;",
            "Landroid/content/Context;",
            "Ljava/time/LocalDate;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$refs:Ljava/util/List;

    iput-object p2, p0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$app:Landroid/content/Context;

    iput-object p3, p0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$day:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$reads:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p5, p0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$plan:Ljava/lang/String;

    iput-object p6, p0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$note:Ljava/lang/String;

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

    .line 189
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

    invoke-virtual {p0, v0, v1, v2, v3}, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->invoke(Landroidx/compose/foundation/pager/PagerScope;ILandroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/pager/PagerScope;ILandroidx/compose/runtime/Composer;I)V
    .locals 28
    .param p1, "$this$HorizontalPager"    # Landroidx/compose/foundation/pager/PagerScope;
    .param p2, "page"    # I
    .param p3, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p4, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v5, p3

    const-string v1, "$this$HorizontalPager"

    move-object/from16 v7, p1

    invoke-static {v7, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "C190@9405L110,190@9385L130:RecordedRun.kt#vwezlt"

    invoke-static {v5, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, -0x1

    const-string v2, "explorer.RunScreen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (RecordedRun.kt:189)"

    const v3, -0x627e5e05

    move/from16 v8, p4

    invoke-static {v3, v8, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    goto :goto_0

    :cond_0
    move/from16 v8, p4

    .line 190
    :goto_0
    iget-object v1, v0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$refs:Ljava/util/List;

    move/from16 v9, p2

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lexplorer/SessionRef;

    .line 191
    .local v12, "ref":Lexplorer/SessionRef;
    const v1, -0x48fade91

    invoke-interface {v5, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "CC(remember):RecordedRun.kt#9igjgp"

    invoke-static {v5, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-interface {v5, v12}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    iget-object v2, v0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$app:Landroid/content/Context;

    invoke-interface {v5, v2}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    iget-object v2, v0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$day:Ljava/time/LocalDate;

    invoke-interface {v5, v2}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v1, v2

    .local v1, "invalid\\1":Z
    iget-object v11, v0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$reads:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v13, v0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$app:Landroid/content/Context;

    iget-object v14, v0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$day:Ljava/time/LocalDate;

    move-object/from16 v2, p3

    .local v2, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/4 v3, 0x0

    .line 266
    .local v3, "$i$f$cache\\1\\191":I
    invoke-interface {v2}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v4

    .local v4, "it\\1":Ljava/lang/Object;
    const/4 v6, 0x0

    .line 267
    .local v6, "$i$a$-let-ComposerKt$cache$1\\2\\266\\1":I
    if-nez v1, :cond_2

    sget-object v10, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v10}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v10

    if-ne v4, v10, :cond_1

    goto :goto_1

    .line 271
    :cond_1
    move-object v10, v12

    goto :goto_2

    .line 268
    :cond_2
    :goto_1
    const/16 v16, 0x0

    .line 191
    .local v16, "$i$a$-cache-RecordedRunKt$RunScreen$3$4$1$2$1\\3\\268\\0":I
    new-instance v10, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2$1$1;

    const/4 v15, 0x0

    invoke-direct/range {v10 .. v15}, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2$1$1;-><init>(Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lexplorer/SessionRef;Landroid/content/Context;Ljava/time/LocalDate;Lkotlin/coroutines/Continuation;)V

    move-object v11, v10

    move-object v10, v12

    .end local v12    # "ref":Lexplorer/SessionRef;
    .local v10, "ref":Lexplorer/SessionRef;
    check-cast v11, Lkotlin/jvm/functions/Function2;

    .line 268
    .end local v16    # "$i$a$-cache-RecordedRunKt$RunScreen$3$4$1$2$1\\3\\268\\0":I
    nop

    .line 269
    .local v11, "value\\2":Ljava/lang/Object;
    invoke-interface {v2, v11}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 270
    move-object v4, v11

    .line 266
    .end local v4    # "it\\1":Ljava/lang/Object;
    .end local v6    # "$i$a$-let-ComposerKt$cache$1\\2\\266\\1":I
    .end local v11    # "value\\2":Ljava/lang/Object;
    :goto_2
    nop

    .line 191
    .end local v1    # "invalid\\1":Z
    .end local v2    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v3    # "$i$f$cache\\1\\191":I
    check-cast v4, Lkotlin/jvm/functions/Function2;

    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/4 v1, 0x0

    invoke-static {v10, v4, v5, v1}, Landroidx/compose/runtime/EffectsKt;->LaunchedEffect(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    .line 194
    iget-object v1, v0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$reads:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    invoke-virtual {v1, v10}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v26, v1

    check-cast v26, Lexplorer/CalendarRead;

    .line 195
    .local v26, "read":Lexplorer/CalendarRead;
    if-eqz v26, :cond_3

    invoke-virtual/range {v26 .. v26}, Lexplorer/CalendarRead;->getRun()Lexplorer/Run;

    move-result-object v1

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    :goto_3
    if-eqz v1, :cond_5

    const v1, 0x43a1327a

    invoke-interface {v5, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "194@9596L63"

    invoke-static {v5, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    invoke-virtual/range {v26 .. v26}, Lexplorer/CalendarRead;->getRun()Lexplorer/Run;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual/range {v26 .. v26}, Lexplorer/CalendarRead;->getRouteNote()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$plan:Ljava/lang/String;

    iget-object v4, v0, Lexplorer/RecordedRunKt$RunScreen$3$4$1$2;->$note:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lexplorer/RecordedRunKt;->access$RecordedPage(Lexplorer/Run;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroidx/compose/runtime/Composer;I)V

    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    move-object/from16 v27, v10

    goto :goto_4

    :cond_4
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Required value was null."

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 196
    :cond_5
    const v1, 0x43a13d9a

    invoke-interface {v5, v1}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v1, "195@9685L63"

    invoke-static {v5, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    if-eqz v26, :cond_6

    invoke-virtual/range {v26 .. v26}, Lexplorer/CalendarRead;->getNote()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7

    :cond_6
    const-string v1, "Reading Samsung Health\u2026"

    :cond_7
    sget-object v2, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v3

    const/16 v24, 0x0

    const v25, 0x1fffa

    const/4 v2, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v12, v10

    .end local v10    # "ref":Lexplorer/SessionRef;
    .restart local v12    # "ref":Lexplorer/SessionRef;
    const-wide/16 v10, 0x0

    move-object v13, v12

    .end local v12    # "ref":Lexplorer/SessionRef;
    .local v13, "ref":Lexplorer/SessionRef;
    const/4 v12, 0x0

    move-object v14, v13

    .end local v13    # "ref":Lexplorer/SessionRef;
    .local v14, "ref":Lexplorer/SessionRef;
    const/4 v13, 0x0

    move-object/from16 v16, v14

    .end local v14    # "ref":Lexplorer/SessionRef;
    .local v16, "ref":Lexplorer/SessionRef;
    const-wide/16 v14, 0x0

    move-object/from16 v17, v16

    .end local v16    # "ref":Lexplorer/SessionRef;
    .local v17, "ref":Lexplorer/SessionRef;
    const/16 v16, 0x0

    move-object/from16 v18, v17

    .end local v17    # "ref":Lexplorer/SessionRef;
    .local v18, "ref":Lexplorer/SessionRef;
    const/16 v17, 0x0

    move-object/from16 v19, v18

    .end local v18    # "ref":Lexplorer/SessionRef;
    .local v19, "ref":Lexplorer/SessionRef;
    const/16 v18, 0x0

    move-object/from16 v20, v19

    .end local v19    # "ref":Lexplorer/SessionRef;
    .local v20, "ref":Lexplorer/SessionRef;
    const/16 v19, 0x0

    move-object/from16 v21, v20

    .end local v20    # "ref":Lexplorer/SessionRef;
    .local v21, "ref":Lexplorer/SessionRef;
    const/16 v20, 0x0

    move-object/from16 v22, v21

    .end local v21    # "ref":Lexplorer/SessionRef;
    .local v22, "ref":Lexplorer/SessionRef;
    const/16 v21, 0x0

    const/16 v23, 0x180

    move-object/from16 v27, v22

    move-object/from16 v22, p3

    .end local v22    # "ref":Lexplorer/SessionRef;
    .local v27, "ref":Lexplorer/SessionRef;
    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    invoke-interface/range {p3 .. p3}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    :goto_4
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 197
    :cond_8
    return-void
.end method
