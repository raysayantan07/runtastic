.class final Lexplorer/PlanEditorKt$PlanEditor$1;
.super Ljava/lang/Object;
.source "PlanEditor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanEditorKt;->PlanEditor(Ljava/time/LocalDate;Lexplorer/Mark;Ljava/util/List;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nPlanEditor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlanEditor.kt\nexplorer/PlanEditorKt$PlanEditor$1\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,135:1\n1247#2,6:136\n*S KotlinDebug\n*F\n+ 1 PlanEditor.kt\nexplorer/PlanEditorKt$PlanEditor$1\n*L\n58#1:136,6\n*E\n"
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
.field final synthetic $accent:J

.field final synthetic $day:Ljava/time/LocalDate;

.field final synthetic $dismiss:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $distance$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $note$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pop:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $result:Lexplorer/Mark;

.field final synthetic $run$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $save:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/Mark;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $split$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $strength$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/compose/animation/core/Animatable;JLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lexplorer/Mark;Lkotlin/jvm/functions/Function1;Ljava/time/LocalDate;Lkotlin/jvm/functions/Function0;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;J",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Lexplorer/Mark;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/Mark;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/time/LocalDate;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/PlanEditorKt$PlanEditor$1;->$pop:Landroidx/compose/animation/core/Animatable;

    iput-wide p2, p0, Lexplorer/PlanEditorKt$PlanEditor$1;->$accent:J

    iput-object p4, p0, Lexplorer/PlanEditorKt$PlanEditor$1;->$strength$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/PlanEditorKt$PlanEditor$1;->$split$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/PlanEditorKt$PlanEditor$1;->$run$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/PlanEditorKt$PlanEditor$1;->$distance$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/PlanEditorKt$PlanEditor$1;->$note$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lexplorer/PlanEditorKt$PlanEditor$1;->$result:Lexplorer/Mark;

    iput-object p10, p0, Lexplorer/PlanEditorKt$PlanEditor$1;->$save:Lkotlin/jvm/functions/Function1;

    iput-object p11, p0, Lexplorer/PlanEditorKt$PlanEditor$1;->$day:Ljava/time/LocalDate;

    iput-object p12, p0, Lexplorer/PlanEditorKt$PlanEditor$1;->$dismiss:Lkotlin/jvm/functions/Function0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 57
    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lexplorer/PlanEditorKt$PlanEditor$1;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 84
    .param p1, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p2, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v5, p1

    move/from16 v8, p2

    const-string v1, "C57@2866L58,57@2845L79,58@3004L1948,58@2933L2019:PlanEditor.kt#vwezlt"

    invoke-static {v5, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v8, 0x3

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 59
    :cond_0
    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_3

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, -0x1

    const-string v2, "explorer.PlanEditor.<anonymous> (PlanEditor.kt:57)"

    const v3, -0x9d8c6eb

    invoke-static {v3, v8, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 58
    :cond_2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    const v2, 0x4c5de2

    invoke-interface {v5, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v2, "CC(remember):PlanEditor.kt#9igjgp"

    invoke-static {v5, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v2, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$pop:Landroidx/compose/animation/core/Animatable;

    invoke-interface {v5, v2}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    .local v2, "invalid\\1":Z
    iget-object v3, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$pop:Landroidx/compose/animation/core/Animatable;

    move-object/from16 v4, p1

    .local v4, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/4 v6, 0x0

    .line 136
    .local v6, "$i$f$cache\\1\\58":I
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    .local v7, "it\\1":Ljava/lang/Object;
    const/4 v9, 0x0

    .line 137
    .local v9, "$i$a$-let-ComposerKt$cache$1\\2\\136\\1":I
    if-nez v2, :cond_4

    sget-object v10, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v10}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v10

    if-ne v7, v10, :cond_3

    goto :goto_1

    .line 141
    :cond_3
    goto :goto_2

    .line 138
    :cond_4
    :goto_1
    const/4 v10, 0x0

    .line 58
    .local v10, "$i$a$-cache-PlanEditorKt$PlanEditor$1$1\\3\\138\\0":I
    new-instance v11, Lexplorer/PlanEditorKt$PlanEditor$1$1$1;

    const/4 v12, 0x0

    invoke-direct {v11, v3, v12}, Lexplorer/PlanEditorKt$PlanEditor$1$1$1;-><init>(Landroidx/compose/animation/core/Animatable;Lkotlin/coroutines/Continuation;)V

    check-cast v11, Lkotlin/jvm/functions/Function2;

    .line 138
    .end local v10    # "$i$a$-cache-PlanEditorKt$PlanEditor$1$1\\3\\138\\0":I
    nop

    .line 139
    .local v11, "value\\2":Ljava/lang/Object;
    invoke-interface {v4, v11}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 140
    move-object v7, v11

    .line 136
    .end local v7    # "it\\1":Ljava/lang/Object;
    .end local v9    # "$i$a$-let-ComposerKt$cache$1\\2\\136\\1":I
    .end local v11    # "value\\2":Ljava/lang/Object;
    :goto_2
    nop

    .line 58
    .end local v2    # "invalid\\1":Z
    .end local v4    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v6    # "$i$f$cache\\1\\58":I
    check-cast v7, Lkotlin/jvm/functions/Function2;

    invoke-interface {v5}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/4 v2, 0x6

    invoke-static {v1, v7, v5, v2}, Landroidx/compose/runtime/EffectsKt;->LaunchedEffect(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V

    .line 59
    const-wide v1, 0xff9500caL

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v9

    const/16 v82, 0xf

    const/16 v83, 0x0

    const-wide/16 v11, 0x0

    const-wide/16 v13, 0x0

    const-wide/16 v15, 0x0

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x0

    const-wide/16 v21, 0x0

    const-wide/16 v23, 0x0

    const-wide/16 v25, 0x0

    const-wide/16 v27, 0x0

    const-wide/16 v29, 0x0

    const-wide/16 v31, 0x0

    const-wide/16 v33, 0x0

    const-wide/16 v35, 0x0

    const-wide/16 v37, 0x0

    const-wide/16 v39, 0x0

    const-wide/16 v41, 0x0

    const-wide/16 v43, 0x0

    const-wide/16 v45, 0x0

    const-wide/16 v47, 0x0

    const-wide/16 v49, 0x0

    const-wide/16 v51, 0x0

    const-wide/16 v53, 0x0

    const-wide/16 v55, 0x0

    const-wide/16 v57, 0x0

    const-wide/16 v59, 0x0

    const-wide/16 v61, 0x0

    const-wide/16 v63, 0x0

    const-wide/16 v65, 0x0

    const-wide/16 v67, 0x0

    const-wide/16 v69, 0x0

    const-wide/16 v71, 0x0

    const-wide/16 v73, 0x0

    const-wide/16 v75, 0x0

    const-wide/16 v77, 0x0

    const-wide/16 v79, 0x0

    const/16 v81, -0x2

    invoke-static/range {v9 .. v83}, Landroidx/compose/material3/ColorSchemeKt;->lightColorScheme-C-Xl9yA$default(JJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJJIILjava/lang/Object;)Landroidx/compose/material3/ColorScheme;

    move-result-object v1

    new-instance v9, Lexplorer/PlanEditorKt$PlanEditor$1$2;

    iget-object v10, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$pop:Landroidx/compose/animation/core/Animatable;

    iget-wide v11, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$accent:J

    iget-object v13, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$strength$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v14, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$split$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$run$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$distance$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$note$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$result:Lexplorer/Mark;

    iget-object v6, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$save:Lkotlin/jvm/functions/Function1;

    iget-object v7, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$day:Ljava/time/LocalDate;

    move-object/from16 v22, v1

    iget-object v1, v0, Lexplorer/PlanEditorKt$PlanEditor$1;->$dismiss:Lkotlin/jvm/functions/Function0;

    move-object/from16 v21, v1

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    invoke-direct/range {v9 .. v21}, Lexplorer/PlanEditorKt$PlanEditor$1$2;-><init>(Landroidx/compose/animation/core/Animatable;JLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lexplorer/Mark;Lkotlin/jvm/functions/Function1;Ljava/time/LocalDate;Lkotlin/jvm/functions/Function0;)V

    const/16 v1, 0x36

    const v2, -0x26f2ab17

    const/4 v3, 0x1

    invoke-static {v2, v3, v9, v5, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/16 v6, 0xc00

    const/4 v7, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, v22

    invoke-static/range {v1 .. v7}, Landroidx/compose/material3/MaterialThemeKt;->MaterialTheme(Landroidx/compose/material3/ColorScheme;Landroidx/compose/material3/Shapes;Landroidx/compose/material3/Typography;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 91
    :cond_5
    :goto_3
    return-void
.end method
