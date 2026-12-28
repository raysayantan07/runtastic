.class final Lexplorer/PlanEditorKt$PlanEditor$1$2;
.super Ljava/lang/Object;
.source "PlanEditor.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanEditorKt$PlanEditor$1;->invoke(Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nPlanEditor.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlanEditor.kt\nexplorer/PlanEditorKt$PlanEditor$1$2\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 3 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,135:1\n1247#2,6:136\n113#3:142\n113#3:143\n*S KotlinDebug\n*F\n+ 1 PlanEditor.kt\nexplorer/PlanEditorKt$PlanEditor$1$2\n*L\n60#1:136,6\n67#1:142\n65#1:143\n*E\n"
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
.method public static synthetic $r8$lambda$sGQb_n4UAj4PiiAwZvGaFw_A0Wg(Landroidx/compose/animation/core/Animatable;Landroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lexplorer/PlanEditorKt$PlanEditor$1$2;->invoke$lambda$1$lambda$0(Landroidx/compose/animation/core/Animatable;Landroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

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

    iput-object p1, p0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$pop:Landroidx/compose/animation/core/Animatable;

    iput-wide p2, p0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$accent:J

    iput-object p4, p0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$strength$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$split$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$run$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$distance$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$note$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$result:Lexplorer/Mark;

    iput-object p10, p0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$save:Lkotlin/jvm/functions/Function1;

    iput-object p11, p0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$day:Ljava/time/LocalDate;

    iput-object p12, p0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$dismiss:Lkotlin/jvm/functions/Function0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$1$lambda$0(Landroidx/compose/animation/core/Animatable;Landroidx/compose/ui/graphics/GraphicsLayerScope;)Lkotlin/Unit;
    .locals 6
    .param p0, "$pop"    # Landroidx/compose/animation/core/Animatable;
    .param p1, "$this$graphicsLayer"    # Landroidx/compose/ui/graphics/GraphicsLayerScope;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p0}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 62
    .local v0, "t":F
    const/4 v1, 0x2

    int-to-float v1, v1

    mul-float/2addr v1, v0

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    invoke-interface {p1, v1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setAlpha(F)V

    .line 63
    const v1, 0x3e851eb8    # 0.26f

    mul-float/2addr v1, v0

    const v2, 0x3f3d70a4    # 0.74f

    add-float/2addr v1, v2

    invoke-interface {p1, v1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 64
    invoke-interface {p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getScaleX()F

    move-result v1

    invoke-interface {p1, v1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 65
    const/4 v1, 0x1

    int-to-float v1, v1

    sub-float v2, v1, v0

    const/16 v3, 0x44

    .local v3, "$this$dp\\1":I
    const/4 v4, 0x0

    .line 143
    .local v4, "$i$f$getDp\\1\\65":I
    int-to-float v5, v3

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 65
    .end local v3    # "$this$dp\\1":I
    .end local v4    # "$i$f$getDp\\1\\65":I
    invoke-interface {p1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v3

    mul-float/2addr v2, v3

    invoke-interface {p1, v2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 66
    sub-float v1, v0, v1

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v1, v2

    invoke-interface {p1, v1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationZ(F)V

    .line 67
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 59
    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lexplorer/PlanEditorKt$PlanEditor$1$2;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 28
    .param p1, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p2, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v11, p1

    move/from16 v14, p2

    const-string v1, "C59@3058L239,66@3380L1562,59@3018L1924:PlanEditor.kt#vwezlt"

    invoke-static {v11, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v1, v14, 0x3

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 60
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

    const-string v2, "explorer.PlanEditor.<anonymous>.<anonymous> (PlanEditor.kt:59)"

    const v3, -0x26f2ab17

    invoke-static {v3, v14, v1, v2}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 60
    :cond_2
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    const v2, 0x4c5de2

    invoke-interface {v11, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v2, "CC(remember):PlanEditor.kt#9igjgp"

    invoke-static {v11, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v2, v0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$pop:Landroidx/compose/animation/core/Animatable;

    invoke-interface {v11, v2}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v2

    .local v2, "invalid\\1":Z
    iget-object v3, v0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$pop:Landroidx/compose/animation/core/Animatable;

    move-object/from16 v4, p1

    .local v4, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/4 v5, 0x0

    .line 136
    .local v5, "$i$f$cache\\1\\60":I
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    .local v6, "it\\1":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 137
    .local v7, "$i$a$-let-ComposerKt$cache$1\\2\\136\\1":I
    if-nez v2, :cond_4

    sget-object v8, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v8}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v6, v8, :cond_3

    goto :goto_1

    .line 141
    :cond_3
    goto :goto_2

    .line 138
    :cond_4
    :goto_1
    const/4 v8, 0x0

    .line 60
    .local v8, "$i$a$-cache-PlanEditorKt$PlanEditor$1$2$1\\3\\138\\0":I
    new-instance v9, Lexplorer/PlanEditorKt$PlanEditor$1$2$$ExternalSyntheticLambda0;

    invoke-direct {v9, v3}, Lexplorer/PlanEditorKt$PlanEditor$1$2$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/animation/core/Animatable;)V

    .line 138
    .end local v8    # "$i$a$-cache-PlanEditorKt$PlanEditor$1$2$1\\3\\138\\0":I
    nop

    .line 139
    .local v9, "value\\2":Ljava/lang/Object;
    invoke-interface {v4, v9}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 140
    move-object v6, v9

    .line 136
    .end local v6    # "it\\1":Ljava/lang/Object;
    .end local v7    # "$i$a$-let-ComposerKt$cache$1\\2\\136\\1":I
    .end local v9    # "value\\2":Ljava/lang/Object;
    :goto_2
    nop

    .line 60
    .end local v2    # "invalid\\1":Z
    .end local v4    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v5    # "$i$f$cache\\1\\60":I
    check-cast v6, Lkotlin/jvm/functions/Function1;

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    invoke-static {v1, v6}, Landroidx/compose/ui/graphics/GraphicsLayerModifierKt;->graphicsLayer(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    .line 67
    const/16 v2, 0x1c

    .local v2, "$this$dp\\4":I
    const/4 v3, 0x0

    .line 142
    .local v3, "$i$f$getDp\\4\\67":I
    int-to-float v4, v2

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 67
    .end local v2    # "$this$dp\\4":I
    .end local v3    # "$i$f$getDp\\4\\67":I
    invoke-static {v2}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-result-object v2

    check-cast v2, Landroidx/compose/ui/graphics/Shape;

    sget-object v3, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v3

    const-wide v5, 0xff242425L

    invoke-static {v5, v6}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v5

    new-instance v15, Lexplorer/PlanEditorKt$PlanEditor$1$2$2;

    iget-wide v7, v0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$accent:J

    iget-object v9, v0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$strength$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$split$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v12, v0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$run$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$distance$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v27, v1

    iget-object v1, v0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$note$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v22, v1

    iget-object v1, v0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$result:Lexplorer/Mark;

    move-object/from16 v23, v1

    iget-object v1, v0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$save:Lkotlin/jvm/functions/Function1;

    move-object/from16 v24, v1

    iget-object v1, v0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$day:Ljava/time/LocalDate;

    move-object/from16 v25, v1

    iget-object v1, v0, Lexplorer/PlanEditorKt$PlanEditor$1$2;->$dismiss:Lkotlin/jvm/functions/Function0;

    move-object/from16 v26, v1

    move-wide/from16 v16, v7

    move-object/from16 v18, v9

    move-object/from16 v19, v10

    move-object/from16 v20, v12

    move-object/from16 v21, v13

    invoke-direct/range {v15 .. v26}, Lexplorer/PlanEditorKt$PlanEditor$1$2$2;-><init>(JLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lexplorer/Mark;Lkotlin/jvm/functions/Function1;Ljava/time/LocalDate;Lkotlin/jvm/functions/Function0;)V

    const/16 v1, 0x36

    const v7, 0x3048c82e

    const/4 v8, 0x1

    invoke-static {v7, v8, v15, v11, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lkotlin/jvm/functions/Function2;

    .line 60
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const v12, 0xc00d80

    const/16 v13, 0x70

    move-object/from16 v1, v27

    invoke-static/range {v1 .. v13}, Landroidx/compose/material3/SurfaceKt;->Surface-T9BRK9s(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;JJFFLandroidx/compose/foundation/BorderStroke;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 90
    :cond_5
    :goto_3
    return-void
.end method
