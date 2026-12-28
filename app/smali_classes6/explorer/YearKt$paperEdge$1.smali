.class final Lexplorer/YearKt$paperEdge$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->paperEdge(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/pager/PagerState;I)Landroidx/compose/ui/Modifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$paperEdge$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n60#3:5559\n70#3:5562\n22#4:5560\n22#4:5563\n113#5:5564\n113#5:5565\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$paperEdge$1\n*L\n5450#1:5558\n5451#1:5561\n5450#1:5559\n5451#1:5562\n5450#1:5560\n5451#1:5563\n5456#1:5564\n5464#1:5565\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;",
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
.field final synthetic $page:I

.field final synthetic $pager:Landroidx/compose/foundation/pager/PagerState;


# direct methods
.method constructor <init>(ILandroidx/compose/foundation/pager/PagerState;)V
    .locals 1

    iput p1, p0, Lexplorer/YearKt$paperEdge$1;->$page:I

    iput-object p2, p0, Lexplorer/YearKt$paperEdge$1;->$pager:Landroidx/compose/foundation/pager/PagerState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 5446
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$paperEdge$1;->invoke(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V
    .locals 26
    .param p1, "$this$drawWithContent"    # Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "$this$drawWithContent"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5447
    iget v2, v0, Lexplorer/YearKt$paperEdge$1;->$page:I

    iget-object v3, v0, Lexplorer/YearKt$paperEdge$1;->$pager:Landroidx/compose/foundation/pager/PagerState;

    invoke-virtual {v3}, Landroidx/compose/foundation/pager/PagerState;->getCurrentPage()I

    move-result v3

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, v0, Lexplorer/YearKt$paperEdge$1;->$pager:Landroidx/compose/foundation/pager/PagerState;

    invoke-virtual {v3}, Landroidx/compose/foundation/pager/PagerState;->getCurrentPageOffsetFraction()F

    move-result v3

    sub-float/2addr v2, v3

    .line 5448
    .local v2, "offset":F
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-static {v3, v5, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v3

    const v4, 0x40490fda

    mul-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 5449
    .local v3, "amount":F
    const v4, 0x3c23d70a    # 0.01f

    cmpg-float v4, v3, v4

    if-gez v4, :cond_0

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    goto/16 :goto_4

    .line 5450
    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .local v6, "arg0$iv":J
    const/4 v4, 0x0

    .line 5558
    .local v4, "$i$f$getWidth-impl":I
    move-wide v8, v6

    .local v8, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5559
    .local v10, "$i$f$unpackFloat1":I
    const/16 v11, 0x20

    shr-long v11, v8, v11

    long-to-int v11, v11

    .local v11, "bits$iv$iv$iv":I
    const/4 v12, 0x0

    .line 5560
    .local v12, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5559
    .end local v11    # "bits$iv$iv$iv":I
    .end local v12    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v8    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat1":I
    nop

    .line 5450
    .end local v4    # "$i$f$getWidth-impl":I
    .end local v6    # "arg0$iv":J
    move v4, v11

    .line 5451
    .local v4, "w":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .restart local v6    # "arg0$iv":J
    const/4 v8, 0x0

    .line 5561
    .local v8, "$i$f$getHeight-impl":I
    move-wide v9, v6

    .local v9, "value$iv$iv":J
    const/4 v11, 0x0

    .line 5562
    .local v11, "$i$f$unpackFloat2":I
    const-wide v12, 0xffffffffL

    and-long/2addr v12, v9

    long-to-int v12, v12

    .local v12, "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5563
    .local v13, "$i$f$floatFromBits":I
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 5562
    .end local v12    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v9    # "value$iv$iv":J
    .end local v11    # "$i$f$unpackFloat2":I
    nop

    .line 5451
    .end local v6    # "arg0$iv":J
    .end local v8    # "$i$f$getHeight-impl":I
    move v6, v12

    .line 5452
    .local v6, "h":F
    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v15

    .line 5453
    .local v15, "edge":Landroidx/compose/ui/graphics/Path;
    cmpl-float v7, v2, v5

    const/4 v8, 0x0

    if-lez v7, :cond_1

    const/4 v7, 0x1

    goto :goto_0

    :cond_1
    move v7, v8

    :goto_0
    move/from16 v17, v7

    .line 5454
    .local v17, "left":Z
    if-eqz v17, :cond_2

    move v7, v4

    goto :goto_1

    :cond_2
    move v7, v5

    :goto_1
    invoke-interface {v15, v7, v5}, Landroidx/compose/ui/graphics/Path;->moveTo(FF)V

    .line 5455
    const/4 v7, 0x0

    .local v7, "n":I
    :goto_2
    const/16 v9, 0x51

    if-ge v7, v9, :cond_4

    .line 5456
    const/16 v9, 0x9

    .local v9, "$this$dp$iv":I
    const/4 v10, 0x0

    .line 5564
    .local v10, "$i$f$getDp":I
    int-to-float v11, v9

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v9

    .line 5456
    .end local v9    # "$this$dp$iv":I
    .end local v10    # "$i$f$getDp":I
    invoke-interface {v1, v9}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->toPx-0680j_4(F)F

    move-result v9

    const v10, 0x3ccccccd    # 0.025f

    int-to-float v11, v7

    mul-float/2addr v11, v10

    const/high16 v10, 0x42a00000    # 80.0f

    div-float/2addr v11, v10

    const v12, 0x3cb43958    # 0.022f

    add-float/2addr v11, v12

    int-to-float v12, v7

    const v13, 0x42453333    # 49.3f

    mul-float/2addr v12, v13

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v12

    double-to-float v12, v12

    const v13, 0x3c449ba6    # 0.012f

    mul-float/2addr v12, v13

    add-float/2addr v11, v12

    int-to-float v12, v7

    const v13, 0x4131999a    # 11.1f

    mul-float/2addr v12, v13

    float-to-double v12, v12

    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v12

    double-to-float v12, v12

    const v13, 0x3bc49ba6    # 0.006f

    mul-float/2addr v12, v13

    add-float/2addr v11, v12

    mul-float/2addr v11, v4

    add-float/2addr v9, v11

    mul-float/2addr v9, v3

    .line 5457
    .local v9, "d":F
    if-eqz v17, :cond_3

    move v11, v9

    goto :goto_3

    :cond_3
    sub-float v11, v4, v9

    :goto_3
    int-to-float v12, v7

    mul-float/2addr v12, v6

    div-float/2addr v12, v10

    invoke-interface {v15, v11, v12}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    .line 5455
    .end local v9    # "d":F
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 5459
    .end local v7    # "n":I
    :cond_4
    if-eqz v17, :cond_5

    move v5, v4

    :cond_5
    invoke-interface {v15, v5, v6}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    .line 5460
    invoke-interface {v15}, Landroidx/compose/ui/graphics/Path;->close()V

    .line 5461
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v5

    invoke-interface {v5}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v5

    .line 5462
    .local v5, "c":Landroidx/compose/ui/graphics/Canvas;
    invoke-interface {v5}, Landroidx/compose/ui/graphics/Canvas;->save()V

    const/4 v7, 0x2

    const/4 v9, 0x0

    invoke-static {v5, v15, v8, v7, v9}, Landroidx/compose/ui/graphics/Canvas;->clipPath-mtrdD-E$default(Landroidx/compose/ui/graphics/Canvas;Landroidx/compose/ui/graphics/Path;IILjava/lang/Object;)V

    .line 5463
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    .line 5464
    move-object v7, v1

    check-cast v7, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    const-wide v8, 0xfffff3dbL

    invoke-static {v8, v9}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v9

    new-instance v8, Landroidx/compose/ui/graphics/drawscope/Stroke;

    const/4 v11, 0x5

    .local v11, "$this$dp$iv":I
    const/4 v12, 0x0

    .line 5565
    .local v12, "$i$f$getDp":I
    int-to-float v13, v11

    invoke-static {v13}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v11

    .line 5464
    .end local v11    # "$this$dp$iv":I
    .end local v12    # "$i$f$getDp":I
    invoke-interface {v1, v11}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->toPx-0680j_4(F)F

    move-result v11

    mul-float v19, v11, v3

    const/16 v24, 0x1e

    const/16 v25, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v18, v8

    invoke-direct/range {v18 .. v25}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v12, v8

    check-cast v12, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v16, 0x34

    const/16 v18, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v8, v15

    move-object/from16 v19, v15

    .end local v15    # "edge":Landroidx/compose/ui/graphics/Path;
    .local v19, "edge":Landroidx/compose/ui/graphics/Path;
    move/from16 v15, v16

    move-object/from16 v16, v18

    invoke-static/range {v7 .. v16}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-LG529CI$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 5465
    invoke-interface {v5}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 5467
    .end local v4    # "w":F
    .end local v5    # "c":Landroidx/compose/ui/graphics/Canvas;
    .end local v6    # "h":F
    .end local v17    # "left":Z
    .end local v19    # "edge":Landroidx/compose/ui/graphics/Path;
    :goto_4
    return-void
.end method
