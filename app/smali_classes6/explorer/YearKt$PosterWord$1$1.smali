.class final Lexplorer/YearKt$PosterWord$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->PosterWord(ILandroidx/compose/runtime/State;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$PosterWord$1$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 6 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 7 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n57#2:5564\n61#2:5569\n57#2:5573\n61#2:5576\n57#2:5580\n61#2:5583\n60#3:5559\n70#3:5562\n60#3:5565\n70#3:5570\n60#3:5574\n70#3:5577\n60#3:5581\n70#3:5584\n53#3,3:5586\n22#4:5560\n22#4:5563\n22#4:5566\n22#4:5571\n22#4:5575\n22#4:5578\n22#4:5582\n1878#5,2:5567\n1880#5:5572\n118#6:5579\n30#7:5585\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$PosterWord$1$1\n*L\n5403#1:5558\n5404#1:5561\n5405#1:5564\n5411#1:5569\n5430#1:5573\n5431#1:5576\n5442#1:5580\n5442#1:5583\n5403#1:5559\n5404#1:5562\n5405#1:5565\n5411#1:5570\n5430#1:5574\n5431#1:5577\n5442#1:5581\n5442#1:5584\n5442#1:5586,3\n5403#1:5560\n5404#1:5563\n5405#1:5566\n5411#1:5571\n5430#1:5575\n5431#1:5578\n5442#1:5582\n5406#1:5567,2\n5406#1:5572\n5439#1:5579\n5442#1:5585\n*E\n"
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
.field final synthetic $glyphs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/compose/ui/graphics/Path;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $i:I

.field final synthetic $press:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $widths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(ILjava/util/List;Ljava/util/List;Landroidx/compose/runtime/State;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/List<",
            "+",
            "Landroidx/compose/ui/graphics/Path;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$PosterWord$1$1;->$i:I

    iput-object p2, p0, Lexplorer/YearKt$PosterWord$1$1;->$glyphs:Ljava/util/List;

    iput-object p3, p0, Lexplorer/YearKt$PosterWord$1$1;->$widths:Ljava/util/List;

    iput-object p4, p0, Lexplorer/YearKt$PosterWord$1$1;->$press:Landroidx/compose/runtime/State;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 5400
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$PosterWord$1$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 34
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    move-object/from16 v14, p1

    const-string v1, "$this$Canvas"

    invoke-static {v14, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5401
    invoke-static {}, Lexplorer/YearKt;->access$getPosterPaper$p()Ljava/util/List;

    move-result-object v1

    iget v2, v0, Lexplorer/YearKt$PosterWord$1$1;->$i:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/graphics/Color;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v2

    const/16 v12, 0x7e

    const/4 v13, 0x0

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v13}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-n-J9OG0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 5402
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v1

    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v13

    .line 5403
    .local v13, "canvas":Landroidx/compose/ui/graphics/Canvas;
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v3, 0x0

    .line 5558
    .local v3, "$i$f$getWidth-impl":I
    move-wide v4, v1

    .local v4, "value$iv$iv":J
    const/4 v6, 0x0

    .line 5559
    .local v6, "$i$f$unpackFloat1":I
    const/16 v11, 0x20

    shr-long v7, v4, v11

    long-to-int v7, v7

    .local v7, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5560
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5559
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat1":I
    nop

    .line 5403
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getWidth-impl":I
    iget v1, v0, Lexplorer/YearKt$PosterWord$1$1;->$i:I

    const/4 v15, 0x6

    if-ne v1, v15, :cond_0

    const v1, 0x3f63d70a    # 0.89f

    goto :goto_0

    :cond_0
    const v1, 0x3f70a3d7    # 0.94f

    :goto_0
    mul-float v16, v7, v1

    .line 5404
    .local v16, "width":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .restart local v1    # "arg0$iv":J
    const/4 v3, 0x0

    .line 5561
    .local v3, "$i$f$getHeight-impl":I
    move-wide v4, v1

    .restart local v4    # "value$iv$iv":J
    const/4 v6, 0x0

    .line 5562
    .local v6, "$i$f$unpackFloat2":I
    const-wide v17, 0xffffffffL

    and-long v7, v4, v17

    long-to-int v7, v7

    .restart local v7    # "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5563
    .restart local v8    # "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5562
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat2":I
    nop

    .line 5404
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getHeight-impl":I
    const v1, 0x3f68f5c3    # 0.91f

    mul-float v19, v7, v1

    .line 5405
    .local v19, "height":F
    const/4 v1, 0x0

    .local v1, "x":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    .local v2, "arg0$iv":J
    const/4 v4, 0x0

    .line 5564
    .local v4, "$i$f$getWidth-impl":I
    move-wide v5, v2

    .local v5, "value$iv$iv":J
    const/4 v7, 0x0

    .line 5565
    .local v7, "$i$f$unpackFloat1":I
    shr-long v8, v5, v11

    long-to-int v8, v8

    .local v8, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5566
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5565
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5564
    .end local v5    # "value$iv$iv":J
    .end local v7    # "$i$f$unpackFloat1":I
    nop

    .line 5405
    .end local v2    # "arg0$iv":J
    .end local v4    # "$i$f$getWidth-impl":I
    const v2, 0x3cf5c28f    # 0.03f

    mul-float/2addr v8, v2

    .line 5406
    .end local v1    # "x":F
    .local v8, "x":F
    iget-object v1, v0, Lexplorer/YearKt$PosterWord$1$1;->$glyphs:Ljava/util/List;

    move-object/from16 v20, v1

    check-cast v20, Ljava/lang/Iterable;

    .local v20, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    iget-object v10, v0, Lexplorer/YearKt$PosterWord$1$1;->$widths:Ljava/util/List;

    iget v9, v0, Lexplorer/YearKt$PosterWord$1$1;->$i:I

    iget-object v7, v0, Lexplorer/YearKt$PosterWord$1$1;->$press:Landroidx/compose/runtime/State;

    const/16 v21, 0x0

    .line 5567
    .local v21, "$i$f$forEachIndexed":I
    const/4 v1, 0x0

    .line 5568
    .local v1, "index$iv":I
    invoke-interface/range {v20 .. v20}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v22

    move/from16 v23, v8

    .end local v8    # "x":F
    .local v23, "x":F
    :goto_1
    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const v3, 0x3d3851ec    # 0.045f

    const/4 v4, 0x5

    const/4 v5, 0x1

    const/4 v6, 0x2

    if-eqz v2, :cond_6

    invoke-interface/range {v22 .. v22}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v24

    .local v24, "item$iv":Ljava/lang/Object;
    add-int/lit8 v25, v1, 0x1

    .end local v1    # "index$iv":I
    .local v25, "index$iv":I
    if-gez v1, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object/from16 v26, v24

    check-cast v26, Landroidx/compose/ui/graphics/Path;

    .local v1, "j":I
    .local v26, "path":Landroidx/compose/ui/graphics/Path;
    move v8, v1

    .end local v1    # "j":I
    .local v8, "j":I
    const/16 v27, 0x0

    .line 5407
    .local v27, "$i$a$-forEachIndexed-YearKt$PosterWord$1$1$1":I
    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    mul-float v28, v16, v1

    .line 5408
    .local v28, "cell":F
    const/4 v1, 0x0

    if-ne v9, v15, :cond_2

    const v2, 0x3e0f5c29    # 0.14f

    goto :goto_2

    :cond_2
    if-ne v9, v6, :cond_3

    if-ne v8, v5, :cond_3

    const v2, 0x3e6b851f    # 0.23f

    goto :goto_2

    :cond_3
    if-ne v9, v4, :cond_4

    rem-int/lit8 v2, v8, 0x2

    if-nez v2, :cond_4

    const v2, 0x3de147ae    # 0.11f

    goto :goto_2

    :cond_4
    move v2, v1

    :goto_2
    move v6, v2

    .line 5409
    .local v6, "slant":F
    invoke-interface {v13}, Landroidx/compose/ui/graphics/Canvas;->save()V

    .line 5410
    invoke-interface {v7}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    rem-int/lit8 v4, v8, 0x2

    if-nez v4, :cond_5

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_5
    const v4, -0x40cccccd    # -0.7f

    :goto_3
    mul-float v29, v2, v4

    .line 5411
    .local v29, "force":F
    mul-float v2, v28, v6

    add-float v2, v23, v2

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    .local v4, "arg0$iv":J
    const/16 v30, 0x0

    .line 5569
    .local v30, "$i$f$getHeight-impl":I
    move-wide/from16 v31, v4

    .local v31, "value$iv$iv":J
    const/16 v33, 0x0

    .line 5570
    .local v33, "$i$f$unpackFloat2":I
    and-long v11, v31, v17

    long-to-int v11, v11

    .local v11, "bits$iv$iv$iv":I
    const/4 v12, 0x0

    .line 5571
    .local v12, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5570
    .end local v11    # "bits$iv$iv$iv":I
    .end local v12    # "$i$f$floatFromBits":I
    nop

    .line 5569
    .end local v31    # "value$iv$iv":J
    .end local v33    # "$i$f$unpackFloat2":I
    nop

    .line 5411
    .end local v4    # "arg0$iv":J
    .end local v30    # "$i$f$getHeight-impl":I
    const v4, 0x3cdd2f1b    # 0.027f

    mul-float v4, v4, v29

    add-float/2addr v4, v3

    mul-float/2addr v11, v4

    invoke-interface {v13, v2, v11}, Landroidx/compose/ui/graphics/Canvas;->translate(FF)V

    .line 5412
    invoke-static {v13}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v3, v3, v29

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v5, v28, v4

    mul-float v4, v4, v19

    invoke-virtual {v2, v3, v5, v4}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 5413
    const v2, 0x3f74bc6a    # 0.956f

    sub-float v3, v2, v6

    mul-float v3, v3, v28

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    div-float v4, v19, v4

    invoke-interface {v13, v3, v4}, Landroidx/compose/ui/graphics/Canvas;->scale(FF)V

    .line 5414
    invoke-static {v13}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v3

    neg-float v4, v6

    sub-float/2addr v2, v6

    div-float/2addr v4, v2

    invoke-virtual {v3, v4, v1}, Landroid/graphics/Canvas;->skew(FF)V

    .line 5415
    invoke-static {}, Lexplorer/YearKt;->access$getPosterInk$p()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/graphics/Color;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v3

    const/16 v11, 0x3c

    const/4 v12, 0x0

    const/4 v5, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, v26

    move/from16 v33, v6

    .end local v6    # "slant":F
    .local v33, "slant":F
    move-object/from16 v6, v30

    move-object/from16 v30, v7

    move-object/from16 v7, v31

    move/from16 v31, v8

    .end local v8    # "j":I
    .local v31, "j":I
    move/from16 v8, v32

    move/from16 v32, v9

    move v9, v11

    move-object v11, v10

    move-object v10, v12

    invoke-static/range {v1 .. v10}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-LG529CI$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 5416
    invoke-interface {v13}, Landroidx/compose/ui/graphics/Canvas;->restore()V

    .line 5417
    add-float v23, v23, v28

    .line 5418
    nop

    .line 5568
    .end local v26    # "path":Landroidx/compose/ui/graphics/Path;
    .end local v27    # "$i$a$-forEachIndexed-YearKt$PosterWord$1$1$1":I
    .end local v28    # "cell":F
    .end local v29    # "force":F
    .end local v31    # "j":I
    .end local v33    # "slant":F
    move-object v10, v11

    move/from16 v1, v25

    move-object/from16 v7, v30

    move/from16 v9, v32

    const/16 v11, 0x20

    .end local v24    # "item$iv":Ljava/lang/Object;
    goto/16 :goto_1

    .line 5572
    .end local v25    # "index$iv":I
    .local v1, "index$iv":I
    :cond_6
    nop

    .line 5420
    .end local v1    # "index$iv":I
    .end local v20    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v21    # "$i$f$forEachIndexed":I
    iget v1, v0, Lexplorer/YearKt$PosterWord$1$1;->$i:I

    const v2, 0x3eeb851f    # 0.46f

    const v7, 0x3e570a3d    # 0.21f

    const v8, 0x3d54fdf4    # 0.052f

    const/4 v10, 0x7

    const/4 v11, 0x4

    const/4 v12, 0x3

    const/16 v3, 0x8

    const/4 v9, 0x0

    packed-switch v1, :pswitch_data_0

    .line 5425
    :pswitch_0
    const/4 v1, 0x0

    goto/16 :goto_4

    .line 5424
    :pswitch_1
    new-array v1, v3, [F

    const v3, 0x3f722d0e    # 0.946f

    aput v3, v1, v9

    aput v8, v1, v5

    const v3, 0x3f651eb8    # 0.895f

    aput v3, v1, v6

    aput v7, v1, v12

    const v3, 0x3f74fdf4    # 0.957f

    aput v3, v1, v11

    const v3, 0x3e116873    # 0.142f

    aput v3, v1, v4

    const v3, 0x3f70a3d7    # 0.94f

    aput v3, v1, v15

    aput v2, v1, v10

    goto :goto_4

    .line 5423
    :pswitch_2
    new-array v1, v3, [F

    const v3, 0x3e0a3d71    # 0.135f

    aput v3, v1, v9

    const v3, 0x3d8f5c29    # 0.07f

    aput v3, v1, v5

    aput v8, v1, v6

    const v3, 0x3e9eb852    # 0.31f

    aput v3, v1, v12

    const v3, 0x3e0c49ba    # 0.137f

    aput v3, v1, v11

    aput v7, v1, v4

    const v3, 0x3da9fbe7    # 0.083f

    aput v3, v1, v15

    aput v2, v1, v10

    goto :goto_4

    .line 5422
    :pswitch_3
    new-array v1, v3, [F

    const v2, 0x3e051eb8    # 0.13f

    aput v2, v1, v9

    const v2, 0x3e851eb8    # 0.26f

    aput v2, v1, v5

    const v2, 0x3d2c0831    # 0.042f

    aput v2, v1, v6

    const v2, 0x3f028f5c    # 0.51f

    aput v2, v1, v12

    const v2, 0x3e16872b    # 0.147f

    aput v2, v1, v11

    const v2, 0x3ed70a3d    # 0.42f

    aput v2, v1, v4

    const v2, 0x3d656042    # 0.056f

    aput v2, v1, v15

    const v2, 0x3f3851ec    # 0.72f

    aput v2, v1, v10

    goto :goto_4

    .line 5421
    :pswitch_4
    new-array v1, v3, [F

    const v2, 0x3ded9168    # 0.116f

    aput v2, v1, v9

    const v2, 0x3e3851ec    # 0.18f

    aput v2, v1, v5

    const v2, 0x3d3851ec    # 0.045f

    aput v2, v1, v6

    const v2, 0x3f07ae14    # 0.53f

    aput v2, v1, v12

    const v2, 0x3e0b4396    # 0.136f

    aput v2, v1, v11

    const v2, 0x3ec7ae14    # 0.39f

    aput v2, v1, v4

    const v2, 0x3da9fbe7    # 0.083f

    aput v2, v1, v15

    const v2, 0x3f30a3d7    # 0.69f

    aput v2, v1, v10

    .line 5420
    :goto_4
    move-object/from16 v20, v1

    .line 5427
    .local v20, "mark":[F
    if-eqz v20, :cond_8

    .line 5428
    iget v1, v0, Lexplorer/YearKt$PosterWord$1$1;->$i:I

    sparse-switch v1, :sswitch_data_0

    invoke-static {}, Lexplorer/YearKt;->access$getPosterPaper$p()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    goto :goto_6

    :sswitch_0
    invoke-static {}, Lexplorer/YearKt;->access$getPosterInk$p()Ljava/util/List;

    move-result-object v1

    goto :goto_5

    :sswitch_1
    invoke-static {}, Lexplorer/YearKt;->access$getPosterPaper$p()Ljava/util/List;

    move-result-object v1

    :goto_5
    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    goto :goto_6

    :sswitch_2
    invoke-static {}, Lexplorer/YearKt;->access$getPosterInk$p()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    :goto_6
    check-cast v1, Landroidx/compose/ui/graphics/Color;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v1

    move-wide v3, v1

    .line 5429
    .local v3, "pen":J
    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v11

    .line 5430
    .local v11, "line":Landroidx/compose/ui/graphics/Path;
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v7, 0x0

    .line 5573
    .local v7, "$i$f$getWidth-impl":I
    move-wide/from16 v21, v1

    .local v21, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5574
    .local v8, "$i$f$unpackFloat1":I
    move/from16 v24, v7

    const/16 v10, 0x20

    .end local v7    # "$i$f$getWidth-impl":I
    .local v24, "$i$f$getWidth-impl":I
    shr-long v6, v21, v10

    long-to-int v6, v6

    .local v6, "bits$iv$iv$iv":I
    const/4 v7, 0x0

    .line 5575
    .local v7, "$i$f$floatFromBits":I
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 5574
    .end local v6    # "bits$iv$iv$iv":I
    .end local v7    # "$i$f$floatFromBits":I
    nop

    .line 5573
    .end local v8    # "$i$f$unpackFloat1":I
    .end local v21    # "value$iv$iv":J
    nop

    .line 5430
    .end local v1    # "arg0$iv":J
    .end local v24    # "$i$f$getWidth-impl":I
    move/from16 v21, v6

    .line 5431
    .local v21, "w":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .restart local v1    # "arg0$iv":J
    const/4 v6, 0x0

    .line 5576
    .local v6, "$i$f$getHeight-impl":I
    move-wide v7, v1

    .local v7, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5577
    .local v10, "$i$f$unpackFloat2":I
    move-object/from16 v22, v13

    .end local v13    # "canvas":Landroidx/compose/ui/graphics/Canvas;
    .local v22, "canvas":Landroidx/compose/ui/graphics/Canvas;
    and-long v12, v7, v17

    long-to-int v12, v12

    .local v12, "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5578
    .local v13, "$i$f$floatFromBits":I
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 5577
    .end local v12    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5576
    .end local v7    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat2":I
    nop

    .line 5431
    .end local v1    # "arg0$iv":J
    .end local v6    # "$i$f$getHeight-impl":I
    nop

    .line 5432
    .local v12, "h":F
    aget v1, v20, v9

    mul-float v1, v1, v21

    aget v2, v20, v5

    mul-float/2addr v2, v12

    invoke-interface {v11, v1, v2}, Landroidx/compose/ui/graphics/Path;->moveTo(FF)V

    .line 5433
    const/4 v1, 0x2

    const/4 v2, 0x2

    .local v1, "k":I
    invoke-static {v2, v15, v2}, Lkotlin/internal/ProgressionUtilKt;->getProgressionLastElement(III)I

    move-result v2

    if-gt v1, v2, :cond_7

    .line 5434
    :goto_7
    add-int/lit8 v5, v1, -0x2

    aget v5, v20, v5

    .local v5, "x0":F
    add-int/lit8 v6, v1, -0x1

    aget v6, v20, v6

    .line 5435
    .local v6, "y0":F
    aget v7, v20, v1

    .local v7, "x1":F
    add-int/lit8 v8, v1, 0x1

    aget v8, v20, v8

    .line 5436
    .local v8, "y1":F
    const v10, 0x3f266666    # 0.65f

    mul-float v13, v5, v10

    const v24, 0x3eb33333    # 0.35f

    mul-float v24, v24, v7

    add-float v13, v13, v24

    const v24, 0x3c449ba6    # 0.012f

    sub-float v13, v13, v24

    mul-float v25, v21, v13

    mul-float/2addr v10, v6

    const v13, 0x3eb33333    # 0.35f

    mul-float/2addr v13, v8

    add-float/2addr v10, v13

    mul-float v26, v12, v10

    .line 5437
    const v10, 0x3e19999a    # 0.15f

    mul-float/2addr v10, v5

    const v13, 0x3f59999a    # 0.85f

    mul-float/2addr v13, v7

    add-float/2addr v10, v13

    mul-float v27, v21, v10

    const v10, 0x3e19999a    # 0.15f

    mul-float/2addr v10, v6

    const v13, 0x3f59999a    # 0.85f

    mul-float/2addr v13, v8

    add-float/2addr v10, v13

    const v13, 0x3d23d70a    # 0.04f

    add-float/2addr v10, v13

    mul-float v28, v12, v10

    mul-float v29, v21, v7

    mul-float v30, v12, v8

    .line 5436
    move-object/from16 v24, v11

    invoke-interface/range {v24 .. v30}, Landroidx/compose/ui/graphics/Path;->cubicTo(FFFFFF)V

    .line 5433
    .end local v5    # "x0":F
    .end local v6    # "y0":F
    .end local v7    # "x1":F
    .end local v8    # "y1":F
    if-eq v1, v2, :cond_7

    add-int/lit8 v1, v1, 0x2

    goto :goto_7

    .line 5439
    .end local v1    # "k":I
    :cond_7
    new-instance v1, Landroidx/compose/ui/graphics/drawscope/Stroke;

    const-wide v5, 0x400b333333333333L    # 3.4

    .local v5, "$this$dp$iv":D
    const/4 v2, 0x0

    .line 5579
    .local v2, "$i$f$getDp":I
    double-to-float v7, v5

    invoke-static {v7}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v2

    .line 5439
    .end local v2    # "$i$f$getDp":I
    .end local v5    # "$this$dp$iv":D
    invoke-interface {v14, v2}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v2

    const v5, 0x3cfdf3b6    # 0.031f

    mul-float/2addr v5, v12

    invoke-static {v2, v5}, Ljava/lang/Math;->min(FF)F

    move-result v25

    .line 5440
    sget-object v2, Landroidx/compose/ui/graphics/StrokeCap;->Companion:Landroidx/compose/ui/graphics/StrokeCap$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/StrokeCap$Companion;->getRound-KaPHkGw()I

    move-result v27

    sget-object v2, Landroidx/compose/ui/graphics/StrokeJoin;->Companion:Landroidx/compose/ui/graphics/StrokeJoin$Companion;

    invoke-virtual {v2}, Landroidx/compose/ui/graphics/StrokeJoin$Companion;->getRound-LxFBmk8()I

    move-result v28

    .line 5439
    const/16 v30, 0x12

    const/16 v31, 0x0

    const/16 v26, 0x0

    const/16 v29, 0x0

    move-object/from16 v24, v1

    invoke-direct/range {v24 .. v31}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v6, v1

    check-cast v6, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v10, 0x34

    const/4 v13, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v1, p1

    move-object v2, v11

    move v9, v10

    move-object v10, v13

    invoke-static/range {v1 .. v10}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-LG529CI$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_8

    .line 5427
    .end local v3    # "pen":J
    .end local v11    # "line":Landroidx/compose/ui/graphics/Path;
    .end local v12    # "h":F
    .end local v21    # "w":F
    .end local v22    # "canvas":Landroidx/compose/ui/graphics/Canvas;
    .local v13, "canvas":Landroidx/compose/ui/graphics/Canvas;
    :cond_8
    move-object/from16 v22, v13

    .line 5442
    .end local v13    # "canvas":Landroidx/compose/ui/graphics/Canvas;
    .restart local v22    # "canvas":Landroidx/compose/ui/graphics/Canvas;
    :goto_8
    iget v1, v0, Lexplorer/YearKt$PosterWord$1$1;->$i:I

    if-ne v1, v15, :cond_9

    invoke-static {}, Lexplorer/YearKt;->access$getPosterPaper$p()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/graphics/Color;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v2

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    .restart local v4    # "arg0$iv":J
    const/4 v1, 0x0

    .line 5580
    .local v1, "$i$f$getWidth-impl":I
    move-wide v6, v4

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5581
    .local v8, "$i$f$unpackFloat1":I
    const/16 v9, 0x20

    shr-long v10, v6, v9

    long-to-int v9, v10

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5582
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5581
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5580
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat1":I
    nop

    .line 5442
    .end local v1    # "$i$f$getWidth-impl":I
    .end local v4    # "arg0$iv":J
    const v1, 0x3d408312    # 0.047f

    mul-float v4, v9, v1

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .local v5, "arg0$iv":J
    const/4 v1, 0x0

    .line 5580
    .restart local v1    # "$i$f$getWidth-impl":I
    move-wide v7, v5

    .local v7, "value$iv$iv":J
    const/4 v9, 0x0

    .line 5581
    .local v9, "$i$f$unpackFloat1":I
    const/16 v10, 0x20

    shr-long v11, v7, v10

    long-to-int v10, v11

    .local v10, "bits$iv$iv$iv":I
    const/4 v11, 0x0

    .line 5582
    .local v11, "$i$f$floatFromBits":I
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    .line 5581
    .end local v10    # "bits$iv$iv$iv":I
    .end local v11    # "$i$f$floatFromBits":I
    nop

    .line 5580
    .end local v7    # "value$iv$iv":J
    .end local v9    # "$i$f$unpackFloat1":I
    nop

    .line 5442
    .end local v1    # "$i$f$getWidth-impl":I
    .end local v5    # "arg0$iv":J
    const v1, 0x3f6f9db2    # 0.936f

    mul-float/2addr v10, v1

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .restart local v5    # "arg0$iv":J
    const/4 v1, 0x0

    .line 5583
    .local v1, "$i$f$getHeight-impl":I
    move-wide v7, v5

    .restart local v7    # "value$iv$iv":J
    const/4 v9, 0x0

    .line 5584
    .local v9, "$i$f$unpackFloat2":I
    and-long v11, v7, v17

    long-to-int v11, v11

    .local v11, "bits$iv$iv$iv":I
    const/4 v12, 0x0

    .line 5582
    .local v12, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5584
    .end local v11    # "bits$iv$iv$iv":I
    .end local v12    # "$i$f$floatFromBits":I
    nop

    .line 5583
    .end local v7    # "value$iv$iv":J
    .end local v9    # "$i$f$unpackFloat2":I
    nop

    .line 5442
    .end local v1    # "$i$f$getHeight-impl":I
    .end local v5    # "arg0$iv":J
    const v1, 0x3f4e147b    # 0.805f

    mul-float/2addr v11, v1

    .local v11, "y$iv":F
    move v1, v10

    .local v1, "x$iv":F
    const/4 v5, 0x0

    .line 5585
    .local v5, "$i$f$Offset":I
    const/4 v6, 0x0

    .line 5586
    .local v6, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 5587
    .local v7, "v1$iv$iv":J
    invoke-static {v11}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    .line 5588
    .local v9, "v2$iv$iv":J
    const/16 v12, 0x20

    shl-long v12, v7, v12

    and-long v17, v9, v17

    or-long v6, v12, v17

    .line 5585
    .end local v6    # "$i$f$packFloats":I
    .end local v7    # "v1$iv$iv":J
    .end local v9    # "v2$iv$iv":J
    invoke-static {v6, v7}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v5

    .line 5442
    .end local v1    # "x$iv":F
    .end local v5    # "$i$f$Offset":I
    .end local v11    # "y$iv":F
    const/16 v11, 0x78

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 5443
    :cond_9
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_2
        0x2 -> :sswitch_1
        0x5 -> :sswitch_0
    .end sparse-switch
.end method
