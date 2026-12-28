.class final Lexplorer/FlowKt$themeSwitch$4$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Flow.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/FlowKt;->themeSwitch(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nFlow.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Flow.kt\nexplorer/FlowKt$themeSwitch$4$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n*L\n1#1,67:1\n113#2:68\n30#3:69\n30#3:73\n53#4,3:70\n53#4,3:74\n*S KotlinDebug\n*F\n+ 1 Flow.kt\nexplorer/FlowKt$themeSwitch$4$1\n*L\n38#1:68\n40#1:69\n45#1:73\n40#1:70,3\n45#1:74,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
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
.field final synthetic $active:Z

.field final synthetic $ink:J


# direct methods
.method constructor <init>(ZJ)V
    .locals 1

    iput-boolean p1, p0, Lexplorer/FlowKt$themeSwitch$4$1;->$active:Z

    iput-wide p2, p0, Lexplorer/FlowKt$themeSwitch$4$1;->$ink:J

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 36
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/FlowKt$themeSwitch$4$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 34
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    const-string v1, "$this$Canvas"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroidx/compose/ui/geometry/Size;->getMinDimension-impl(J)F

    move-result v1

    const/4 v2, 0x2

    int-to-float v3, v2

    div-float v14, v1, v3

    .line 38
    .local v14, "r":F
    const/4 v1, 0x2

    .local v1, "$this$dp$iv":I
    const/4 v3, 0x0

    .line 68
    .local v3, "$i$f$getDp":I
    int-to-float v4, v1

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 38
    .end local v1    # "$this$dp$iv":I
    .end local v3    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v16

    .line 39
    .local v16, "stroke":F
    iget-boolean v1, v0, Lexplorer/FlowKt$themeSwitch$4$1;->$active:Z

    const/4 v13, 0x0

    const v17, 0x3ee66666    # 0.45f

    const-wide v18, 0xffffffffL

    const/16 v20, 0x20

    if-eqz v1, :cond_1

    .line 40
    new-array v1, v2, [Ljava/lang/Integer;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v13

    const/4 v13, 0x1

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v13

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :goto_0
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v12

    .local v12, "i":I
    iget-wide v2, v0, Lexplorer/FlowKt$themeSwitch$4$1;->$ink:J

    mul-float v1, v14, v17

    .local v1, "x$iv":F
    int-to-float v4, v13

    int-to-float v5, v12

    const v6, 0x3f0ccccd    # 0.55f

    mul-float/2addr v5, v6

    add-float/2addr v5, v4

    mul-float/2addr v5, v14

    .local v5, "y$iv":F
    const/4 v7, 0x0

    .line 69
    .local v7, "$i$f$Offset":I
    const/4 v8, 0x0

    .line 70
    .local v8, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    .line 71
    .local v9, "v1$iv$iv":J
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v11

    move/from16 v23, v7

    .end local v7    # "$i$f$Offset":I
    .local v23, "$i$f$Offset":I
    int-to-long v6, v11

    .line 72
    .local v6, "v2$iv$iv":J
    shl-long v24, v9, v20

    and-long v26, v6, v18

    or-long v6, v24, v26

    .line 69
    .end local v6    # "v2$iv$iv":J
    .end local v8    # "$i$f$packFloats":I
    .end local v9    # "v1$iv$iv":J
    invoke-static {v6, v7}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v5

    .line 40
    .end local v1    # "x$iv":F
    .end local v5    # "y$iv":F
    .end local v23    # "$i$f$Offset":I
    const v1, 0x3fc66666    # 1.55f

    mul-float/2addr v1, v14

    .restart local v1    # "x$iv":F
    int-to-float v7, v12

    const v8, 0x3f0ccccd    # 0.55f

    mul-float/2addr v7, v8

    sub-float/2addr v4, v7

    mul-float/2addr v4, v14

    .local v4, "y$iv":F
    const/4 v7, 0x0

    .line 69
    .restart local v7    # "$i$f$Offset":I
    const/4 v8, 0x0

    .line 70
    .restart local v8    # "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    .line 71
    .restart local v9    # "v1$iv$iv":J
    invoke-static {v4}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v11

    move/from16 v22, v14

    .end local v14    # "r":F
    .local v22, "r":F
    int-to-long v13, v11

    .line 72
    .local v13, "v2$iv$iv":J
    shl-long v24, v9, v20

    and-long v26, v13, v18

    or-long v8, v24, v26

    .line 69
    .end local v8    # "$i$f$packFloats":I
    .end local v9    # "v1$iv$iv":J
    .end local v13    # "v2$iv$iv":J
    invoke-static {v8, v9}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v7

    .line 40
    .end local v1    # "x$iv":F
    .end local v4    # "y$iv":F
    .end local v7    # "$i$f$Offset":I
    sget-object v1, Landroidx/compose/ui/graphics/StrokeCap;->Companion:Landroidx/compose/ui/graphics/StrokeCap$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/StrokeCap$Companion;->getRound-KaPHkGw()I

    move-result v9

    const/16 v14, 0x1e0

    const/16 v24, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/16 v25, 0x0

    move-object/from16 v1, p1

    move-wide v4, v5

    move-wide v6, v7

    move/from16 v8, v16

    move/from16 v26, v12

    .end local v12    # "i":I
    .local v26, "i":I
    move-object v12, v13

    const/16 v23, 0x1

    move/from16 v13, v25

    move/from16 v28, v22

    .end local v22    # "r":F
    .local v28, "r":F
    move-object/from16 v15, v24

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    move-object/from16 v15, p1

    move/from16 v13, v23

    move/from16 v14, v28

    .end local v26    # "i":I
    goto/16 :goto_0

    .end local v28    # "r":F
    .restart local v14    # "r":F
    :cond_0
    move/from16 v28, v14

    .end local v14    # "r":F
    .restart local v28    # "r":F
    move/from16 v24, v28

    goto/16 :goto_2

    .line 42
    .end local v28    # "r":F
    .restart local v14    # "r":F
    :cond_1
    move/from16 v28, v14

    .end local v14    # "r":F
    .restart local v28    # "r":F
    iget-wide v11, v0, Lexplorer/FlowKt$themeSwitch$4$1;->$ink:J

    move/from16 v15, v28

    .end local v28    # "r":F
    .local v15, "r":F
    mul-float v14, v15, v17

    new-instance v1, Landroidx/compose/ui/graphics/drawscope/Stroke;

    const/16 v9, 0x1e

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v3, v1

    move/from16 v4, v16

    invoke-direct/range {v3 .. v10}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v8, v1

    check-cast v8, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v17, 0x6c

    const/16 v21, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    move-wide v2, v11

    move v4, v14

    move/from16 v11, v17

    move-object/from16 v12, v21

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 43
    iget-wide v11, v0, Lexplorer/FlowKt$themeSwitch$4$1;->$ink:J

    move v14, v13

    :goto_1
    const/16 v1, 0x8

    if-ge v14, v1, :cond_2

    move v13, v14

    .local v13, "it":I
    const/16 v17, 0x0

    .line 44
    .local v17, "$i$a$-repeat-FlowKt$themeSwitch$4$1$1":I
    int-to-double v1, v13

    const-wide v3, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v1, v3

    const/4 v3, 0x4

    int-to-double v3, v3

    div-double v21, v1, v3

    .line 45
    .local v21, "a":D
    invoke-static/range {v21 .. v22}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    .restart local v1    # "x$iv":F
    invoke-static/range {v21 .. v22}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    .local v2, "y$iv":F
    const/4 v3, 0x0

    .line 73
    .local v3, "$i$f$Offset":I
    const/4 v4, 0x0

    .line 74
    .local v4, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    .line 75
    .local v5, "v1$iv$iv":J
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 76
    .local v7, "v2$iv$iv":J
    shl-long v9, v5, v20

    and-long v23, v7, v18

    or-long v4, v9, v23

    .line 73
    .end local v4    # "$i$f$packFloats":I
    .end local v5    # "v1$iv$iv":J
    .end local v7    # "v2$iv$iv":J
    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v1

    .line 45
    .end local v1    # "x$iv":F
    .end local v2    # "y$iv":F
    .end local v3    # "$i$f$Offset":I
    move-wide v9, v1

    .line 46
    .local v9, "axis":J
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getCenter-F1C5BW0()J

    move-result-wide v1

    const v3, 0x3f3851ec    # 0.72f

    mul-float/2addr v3, v15

    invoke-static {v9, v10, v3}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v4

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getCenter-F1C5BW0()J

    move-result-wide v1

    invoke-static {v9, v10, v15}, Landroidx/compose/ui/geometry/Offset;->times-tuRUvjQ(JF)J

    move-result-wide v6

    invoke-static {v1, v2, v6, v7}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v6

    sget-object v1, Landroidx/compose/ui/graphics/StrokeCap;->Companion:Landroidx/compose/ui/graphics/StrokeCap$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/StrokeCap$Companion;->getRound-KaPHkGw()I

    move-result v23

    const/16 v24, 0x1e0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v1, p1

    move-wide v2, v11

    move/from16 v8, v16

    move-wide/from16 v30, v9

    .end local v9    # "axis":J
    .local v30, "axis":J
    move/from16 v9, v23

    move-object/from16 v10, v26

    move-wide/from16 v32, v11

    move/from16 v11, v27

    move-object/from16 v12, v28

    move/from16 v23, v13

    .end local v13    # "it":I
    .local v23, "it":I
    move/from16 v13, v29

    move/from16 v26, v14

    move/from16 v14, v24

    move/from16 v24, v15

    .end local v15    # "r":F
    .local v24, "r":F
    move-object/from16 v15, v25

    invoke-static/range {v1 .. v15}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 47
    nop

    .line 43
    .end local v17    # "$i$a$-repeat-FlowKt$themeSwitch$4$1$1":I
    .end local v21    # "a":D
    .end local v23    # "it":I
    .end local v30    # "axis":J
    add-int/lit8 v14, v26, 0x1

    move/from16 v15, v24

    move-wide/from16 v11, v32

    goto/16 :goto_1

    .end local v24    # "r":F
    .restart local v15    # "r":F
    :cond_2
    move/from16 v24, v15

    .line 49
    .end local v15    # "r":F
    .restart local v24    # "r":F
    :goto_2
    return-void
.end method
