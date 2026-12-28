.class final Lexplorer/YearKt$GoalShelf$6$3$1$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$GoalShelf$6;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalShelf$6$3$1$2$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Dp.kt\nandroidx/compose/ui/unit/Dp\n*L\n1#1,5557:1\n113#2:5558\n123#2:5562\n49#3:5559\n68#3:5560\n49#3:5561\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalShelf$6$3$1$2$1\n*L\n1249#1:5558\n1259#1:5562\n1249#1:5559\n1249#1:5560\n1253#1:5561\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $depth:I

.field final synthetic $dir:F

.field final synthetic $dx$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $flight:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $gap:F

.field final synthetic $gridScale:F

.field final synthetic $height:F

.field final synthetic $isReturn:Z

.field final synthetic $liftDepth$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $pull$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $px:F

.field final synthetic $row:I

.field final synthetic $screen:F

.field final synthetic $scroll:Landroidx/compose/foundation/ScrollState;

.field final synthetic $shape:Landroidx/compose/foundation/shape/RoundedCornerShape;

.field final synthetic $slot:I

.field final synthetic $spread$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $stackY:F

.field final synthetic $tile:F

.field final synthetic $toss:Lexplorer/CardThrow;

.field final synthetic $twist$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $viewport:F


# direct methods
.method constructor <init>(IFLexplorer/CardThrow;IZLkotlin/jvm/functions/Function0;FLandroidx/compose/foundation/ScrollState;FFIFFFFFLandroidx/compose/foundation/shape/RoundedCornerShape;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IF",
            "Lexplorer/CardThrow;",
            "IZ",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Float;",
            ">;F",
            "Landroidx/compose/foundation/ScrollState;",
            "FFIFFFFF",
            "Landroidx/compose/foundation/shape/RoundedCornerShape;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    iput v1, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$slot:I

    move/from16 v2, p2

    iput v2, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$px:F

    move-object/from16 v3, p3

    iput-object v3, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$toss:Lexplorer/CardThrow;

    move/from16 v4, p4

    iput v4, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$depth:I

    move/from16 v5, p5

    iput-boolean v5, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$isReturn:Z

    move-object/from16 v6, p6

    iput-object v6, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$flight:Lkotlin/jvm/functions/Function0;

    move/from16 v7, p7

    iput v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$stackY:F

    move-object/from16 v8, p8

    iput-object v8, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    move/from16 v9, p9

    iput v9, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$tile:F

    move/from16 v10, p10

    iput v10, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$gap:F

    move/from16 v11, p11

    iput v11, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$row:I

    move/from16 v12, p12

    iput v12, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$viewport:F

    move/from16 v13, p13

    iput v13, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$gridScale:F

    move/from16 v14, p14

    iput v14, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$dir:F

    move/from16 v15, p15

    iput v15, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$screen:F

    move/from16 v1, p16

    iput v1, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$height:F

    move-object/from16 v1, p17

    iput-object v1, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$shape:Landroidx/compose/foundation/shape/RoundedCornerShape;

    move-object/from16 v1, p18

    iput-object v1, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$spread$delegate:Landroidx/compose/runtime/State;

    move-object/from16 v1, p19

    iput-object v1, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$dx$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v1, p20

    iput-object v1, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$liftDepth$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v1, p21

    iput-object v1, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$pull$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v1, p22

    iput-object v1, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$twist$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1236
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V
    .locals 24
    .param p1, "$this$graphicsLayer"    # Landroidx/compose/ui/graphics/GraphicsLayerScope;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "$this$graphicsLayer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1237
    iget-object v2, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$spread$delegate:Landroidx/compose/runtime/State;

    invoke-static {v2}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$215(Landroidx/compose/runtime/State;)F

    move-result v2

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v3, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    .line 1238
    .local v2, "mix":F
    iget v5, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$slot:I

    const/4 v6, 0x5

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3d408312    # 0.047f

    mul-float/2addr v5, v6

    .line 1239
    .local v5, "lag":F
    iget-object v6, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$spread$delegate:Landroidx/compose/runtime/State;

    invoke-static {v6}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$215(Landroidx/compose/runtime/State;)F

    move-result v6

    cmpg-float v6, v6, v4

    if-gez v6, :cond_0

    iget-object v6, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$spread$delegate:Landroidx/compose/runtime/State;

    invoke-static {v6}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$215(Landroidx/compose/runtime/State;)F

    move-result v6

    sub-float/2addr v6, v5

    sub-float v7, v4, v5

    div-float/2addr v6, v7

    invoke-static {v6, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v6

    goto :goto_0

    :cond_0
    iget-object v6, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$spread$delegate:Landroidx/compose/runtime/State;

    invoke-static {v6}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$215(Landroidx/compose/runtime/State;)F

    move-result v6

    .line 1240
    .local v6, "p":F
    :goto_0
    iget v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$slot:I

    if-lez v7, :cond_1

    iget-object v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$dx$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v7}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$191(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    iget v8, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$px:F

    div-float/2addr v7, v8

    const/high16 v8, 0x3fc00000    # 1.5f

    mul-float/2addr v7, v8

    invoke-static {v7, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v7

    goto :goto_1

    :cond_1
    move v7, v3

    .line 1241
    .local v7, "shift":F
    :goto_1
    iget-object v8, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$toss:Lexplorer/CardThrow;

    if-eqz v8, :cond_2

    invoke-virtual {v8}, Lexplorer/CardThrow;->getX()F

    move-result v8

    goto :goto_2

    :cond_2
    iget v8, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$slot:I

    if-nez v8, :cond_3

    iget-object v8, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$dx$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v8}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$191(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v8

    goto :goto_2

    :cond_3
    move v8, v3

    .line 1242
    .local v8, "drag":F
    :goto_2
    iget-object v9, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$toss:Lexplorer/CardThrow;

    if-eqz v9, :cond_4

    iget-object v9, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$toss:Lexplorer/CardThrow;

    invoke-virtual {v9}, Lexplorer/CardThrow;->getBehind()Z

    move-result v9

    if-nez v9, :cond_4

    move v9, v3

    goto :goto_3

    :cond_4
    iget v9, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$slot:I

    if-nez v9, :cond_5

    iget-object v9, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$liftDepth$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v9}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$198(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v9

    goto :goto_3

    :cond_5
    iget v9, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$depth:I

    int-to-float v9, v9

    sub-float/2addr v9, v7

    .line 1243
    .local v9, "behind":F
    :goto_3
    iget v10, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$slot:I

    const/high16 v11, 0x40400000    # 3.0f

    const/4 v12, 0x3

    if-lt v10, v12, :cond_8

    iget-object v10, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$toss:Lexplorer/CardThrow;

    if-eqz v10, :cond_6

    iget-object v10, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$toss:Lexplorer/CardThrow;

    invoke-virtual {v10}, Lexplorer/CardThrow;->getBehind()Z

    move-result v10

    if-nez v10, :cond_6

    goto :goto_4

    :cond_6
    iget-boolean v10, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$isReturn:Z

    if-eqz v10, :cond_7

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v10

    iget v13, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$px:F

    div-float/2addr v10, v13

    mul-float/2addr v10, v11

    invoke-static {v10, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v10

    goto :goto_5

    :cond_7
    move v10, v3

    goto :goto_5

    :cond_8
    :goto_4
    move v10, v4

    .line 1244
    .local v10, "rest":F
    :goto_5
    iget-object v13, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$flight:Lkotlin/jvm/functions/Function0;

    invoke-interface {v13}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->floatValue()F

    move-result v13

    .line 1245
    .local v13, "f":F
    sub-float v14, v4, v13

    .line 1246
    .local v14, "q":F
    invoke-static {v14}, Ljava/lang/Math;->abs(F)F

    move-result v15

    mul-float/2addr v15, v14

    .line 1247
    .local v15, "out":F
    const v16, 0x3d99999a    # 0.075f

    mul-float v16, v16, v9

    sub-float v16, v4, v16

    .line 1248
    .local v16, "stacked":F
    iget v11, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$stackY:F

    invoke-interface {v1, v11}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v11

    iget v3, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$px:F

    const v17, 0x3dac0831    # 0.084f

    mul-float v3, v3, v17

    mul-float/2addr v3, v9

    add-float/2addr v11, v3

    iget-object v3, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$pull$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v3}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$194(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v3

    iget v12, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$depth:I

    int-to-float v12, v12

    const v18, 0x3dcccccd    # 0.1f

    mul-float v12, v12, v18

    add-float/2addr v12, v4

    mul-float/2addr v3, v12

    add-float/2addr v11, v3

    iget-object v3, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v3}, Landroidx/compose/foundation/ScrollState;->getValue()I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v11, v3

    .line 1249
    .local v11, "stackTop":F
    const/16 v3, 0xa

    .local v3, "$this$dp$iv":I
    const/4 v12, 0x0

    .line 5558
    .local v12, "$i$f$getDp":I
    int-to-float v4, v3

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 1249
    .end local v3    # "$this$dp$iv":I
    .end local v12    # "$i$f$getDp":I
    iget v4, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$tile:F

    .local v4, "arg0$iv":F
    iget v12, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$gap:F

    .local v12, "other$iv":F
    const/16 v19, 0x0

    .line 5559
    .local v19, "$i$f$plus-5rwHm24":I
    add-float v20, v4, v12

    invoke-static/range {v20 .. v20}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    .line 1249
    .end local v4    # "arg0$iv":F
    .end local v12    # "other$iv":F
    .end local v19    # "$i$f$plus-5rwHm24":I
    iget v12, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$row:I

    .restart local v4    # "arg0$iv":F
    .local v12, "other$iv":I
    const/16 v19, 0x0

    .line 5560
    .local v19, "$i$f$times-u2uoSUM":I
    move/from16 v20, v5

    .end local v5    # "lag":F
    .local v20, "lag":F
    int-to-float v5, v12

    mul-float/2addr v5, v4

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    .line 1249
    .end local v4    # "arg0$iv":F
    .end local v12    # "other$iv":I
    .end local v19    # "$i$f$times-u2uoSUM":I
    nop

    .local v3, "arg0$iv":F
    .local v4, "other$iv":F
    const/4 v5, 0x0

    .line 5559
    .local v5, "$i$f$plus-5rwHm24":I
    add-float v12, v3, v4

    invoke-static {v12}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 1249
    .end local v3    # "arg0$iv":F
    .end local v4    # "other$iv":F
    .end local v5    # "$i$f$plus-5rwHm24":I
    invoke-interface {v1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v3

    iget v4, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$tile:F

    invoke-interface {v1, v4}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v4

    iget v5, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$px:F

    sub-float/2addr v4, v5

    const/4 v5, 0x2

    int-to-float v5, v5

    div-float/2addr v4, v5

    add-float/2addr v3, v4

    .line 1250
    .local v3, "gridTop":F
    iget v4, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$slot:I

    const v5, 0x3e23d70a    # 0.16f

    const/4 v12, 0x3

    if-lt v4, v12, :cond_a

    iget-boolean v4, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$isReturn:Z

    if-eqz v4, :cond_9

    goto :goto_6

    :cond_9
    iget v4, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$viewport:F

    invoke-interface {v1, v4}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v4

    iget-object v12, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v12}, Landroidx/compose/foundation/ScrollState;->getValue()I

    move-result v12

    int-to-float v12, v12

    add-float/2addr v4, v12

    iget v12, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$px:F

    mul-float/2addr v12, v5

    sub-float/2addr v4, v12

    goto :goto_7

    :cond_a
    :goto_6
    move v4, v11

    .line 1251
    .local v4, "start":F
    :goto_7
    iget v12, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$gridScale:F

    sub-float v12, v12, v16

    mul-float/2addr v12, v6

    add-float v12, v16, v12

    invoke-interface {v1, v12}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 1252
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getScaleX()F

    move-result v12

    invoke-interface {v1, v12}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 1253
    iget v12, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$dir:F

    iget v5, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$tile:F

    move/from16 v21, v7

    .end local v7    # "shift":F
    .local v5, "arg0$iv":F
    .local v21, "shift":F
    iget v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$gap:F

    .local v7, "other$iv":F
    const/16 v22, 0x0

    .line 5561
    .local v22, "$i$f$plus-5rwHm24":I
    add-float v23, v5, v7

    invoke-static/range {v23 .. v23}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 1253
    .end local v5    # "arg0$iv":F
    .end local v7    # "other$iv":F
    .end local v22    # "$i$f$plus-5rwHm24":I
    invoke-interface {v1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v5

    mul-float/2addr v12, v5

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v12, v5

    mul-float/2addr v12, v6

    add-float/2addr v12, v8

    iget v5, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$dir:F

    iget v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$screen:F

    mul-float/2addr v5, v7

    iget v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$depth:I

    int-to-float v7, v7

    const v19, 0x3e23d70a    # 0.16f

    mul-float v7, v7, v19

    const v19, 0x3f970a3d    # 1.18f

    add-float v7, v7, v19

    mul-float/2addr v5, v7

    mul-float/2addr v5, v15

    sub-float/2addr v12, v5

    invoke-interface {v1, v12}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationX(F)V

    .line 1254
    sub-float v5, v3, v4

    mul-float/2addr v5, v6

    add-float/2addr v5, v4

    .line 1255
    iget v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$slot:I

    const/4 v12, 0x3

    rem-int/2addr v7, v12

    const/4 v12, 0x1

    if-nez v7, :cond_b

    const v7, -0x40e3d70a    # -0.61f

    goto :goto_8

    :cond_b
    iget v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$slot:I

    const/16 v17, 0x3

    rem-int/lit8 v7, v7, 0x3

    if-ne v7, v12, :cond_c

    const v7, 0x3f147ae1    # 0.58f

    goto :goto_8

    :cond_c
    const v7, -0x408ccccd    # -0.95f

    :goto_8
    iget v12, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$height:F

    mul-float/2addr v7, v12

    mul-float/2addr v7, v15

    .line 1254
    add-float/2addr v5, v7

    invoke-interface {v1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 1256
    const v5, 0x3feccccd    # 1.85f

    mul-float/2addr v5, v9

    iget v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$px:F

    div-float v7, v8, v7

    const/high16 v12, 0x41600000    # 14.0f

    mul-float/2addr v7, v12

    add-float/2addr v5, v7

    iget v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$slot:I

    if-nez v7, :cond_d

    iget-object v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$twist$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v7}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$201(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v7

    goto :goto_9

    :cond_d
    const/4 v7, 0x0

    :goto_9
    add-float/2addr v5, v7

    const/4 v7, 0x1

    int-to-float v12, v7

    sub-float v7, v12, v6

    mul-float/2addr v5, v7

    iget-object v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$pull$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v7}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$194(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v7

    move/from16 v19, v3

    .end local v3    # "gridTop":F
    .local v19, "gridTop":F
    iget v3, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$px:F

    div-float/2addr v7, v3

    iget v3, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$dir:F

    mul-float/2addr v7, v3

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v7, v3

    sub-float/2addr v5, v7

    .line 1257
    sub-float v3, v6, v12

    mul-float/2addr v3, v2

    iget v7, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$dir:F

    mul-float/2addr v3, v7

    const/high16 v7, 0x41a80000    # 21.0f

    mul-float/2addr v3, v7

    .line 1256
    add-float/2addr v5, v3

    .line 1257
    iget v3, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$dir:F

    const/high16 v7, 0x423c0000    # 47.0f

    mul-float/2addr v3, v7

    mul-float/2addr v3, v15

    .line 1256
    sub-float/2addr v5, v3

    invoke-interface {v1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationZ(F)V

    .line 1258
    sub-float/2addr v12, v10

    const/4 v3, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v6, v3, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v7

    mul-float/2addr v12, v7

    add-float/2addr v12, v10

    const/high16 v7, 0x40400000    # 3.0f

    mul-float/2addr v7, v13

    invoke-static {v7, v3, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v7

    mul-float/2addr v12, v7

    invoke-interface {v1, v12}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setAlpha(F)V

    .line 1259
    invoke-static {v9, v3, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    sub-float v3, v5, v3

    const/high16 v5, 0x41300000    # 11.0f

    mul-float/2addr v3, v5

    const/high16 v5, 0x41100000    # 9.0f

    add-float/2addr v3, v5

    .local v3, "$this$dp$iv":F
    const/4 v5, 0x0

    .line 5562
    .local v5, "$i$f$getDp":I
    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 1259
    .end local v3    # "$this$dp$iv":F
    .end local v5    # "$i$f$getDp":I
    invoke-interface {v1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v3

    invoke-interface {v1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setShadowElevation(F)V

    .line 1260
    iget-object v3, v0, Lexplorer/YearKt$GoalShelf$6$3$1$2$1;->$shape:Landroidx/compose/foundation/shape/RoundedCornerShape;

    check-cast v3, Landroidx/compose/ui/graphics/Shape;

    invoke-interface {v1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setShape(Landroidx/compose/ui/graphics/Shape;)V

    .line 1261
    const/4 v3, 0x1

    invoke-interface {v1, v3}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setClip(Z)V

    .line 1262
    return-void
.end method
