.class final Lexplorer/YearKt$BibEditor$4$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->BibEditor(Landroidx/compose/foundation/layout/ColumnScope;Landroid/graphics/Bitmap;Ljava/util/List;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$BibEditor$4$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 6 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 7 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n57#2:5563\n61#2:5566\n61#2:5569\n57#2:5572\n60#3:5559\n70#3:5562\n60#3:5564\n70#3:5567\n70#3:5570\n60#3:5573\n53#3,3:5578\n22#4:5560\n22#4:5565\n22#4:5571\n113#5:5568\n113#5:5574\n113#5:5581\n113#5:5582\n1878#6,2:5575\n1880#6:5583\n30#7:5577\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$BibEditor$4$1\n*L\n4868#1:5558\n4868#1:5561\n4870#1:5563\n4870#1:5566\n4877#1:5569\n4877#1:5572\n4868#1:5559\n4868#1:5562\n4870#1:5564\n4870#1:5567\n4877#1:5570\n4877#1:5573\n4892#1:5578,3\n4868#1:5560\n4870#1:5565\n4877#1:5571\n4876#1:5568\n4888#1:5574\n4893#1:5581\n4894#1:5582\n4891#1:5575,2\n4891#1:5583\n4892#1:5577\n*E\n"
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
.field final synthetic $image:Landroid/graphics/Bitmap;

.field final synthetic $points$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $preview$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $valid:Z


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;ZLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Z",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$BibEditor$4$1;->$image:Landroid/graphics/Bitmap;

    iput-boolean p2, p0, Lexplorer/YearKt$BibEditor$4$1;->$valid:Z

    iput-object p3, p0, Lexplorer/YearKt$BibEditor$4$1;->$points$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lexplorer/YearKt$BibEditor$4$1;->$preview$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4867
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$BibEditor$4$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 38
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    move-object/from16 v15, p1

    const-string v1, "$this$Canvas"

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4868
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
    const/16 v19, 0x20

    shr-long v7, v4, v19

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

    .line 4868
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getWidth-impl":I
    iget-object v1, v0, Lexplorer/YearKt$BibEditor$4$1;->$image:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v7, v1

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
    const-wide v20, 0xffffffffL

    and-long v8, v4, v20

    long-to-int v8, v8

    .local v8, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5560
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5562
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat2":I
    nop

    .line 4868
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getHeight-impl":I
    iget-object v1, v0, Lexplorer/YearKt$BibEditor$4$1;->$image:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v8, v1

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v22

    .line 4869
    .local v22, "k":F
    iget-object v1, v0, Lexplorer/YearKt$BibEditor$4$1;->$image:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float v14, v22, v1

    .local v14, "w":F
    iget-object v1, v0, Lexplorer/YearKt$BibEditor$4$1;->$image:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v13, v22, v1

    .line 4870
    .local v13, "h":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .restart local v1    # "arg0$iv":J
    const/4 v3, 0x0

    .line 5563
    .local v3, "$i$f$getWidth-impl":I
    move-wide v4, v1

    .restart local v4    # "value$iv$iv":J
    const/4 v6, 0x0

    .line 5564
    .local v6, "$i$f$unpackFloat1":I
    shr-long v7, v4, v19

    long-to-int v7, v7

    .restart local v7    # "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5565
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5564
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5563
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat1":I
    nop

    .line 4870
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getWidth-impl":I
    sub-float/2addr v7, v14

    const/4 v1, 0x2

    int-to-float v2, v1

    div-float v12, v7, v2

    .local v12, "x":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0$iv":J
    const/4 v5, 0x0

    .line 5566
    .local v5, "$i$f$getHeight-impl":I
    move-wide v6, v3

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5567
    .local v8, "$i$f$unpackFloat2":I
    and-long v9, v6, v20

    long-to-int v9, v9

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5565
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5567
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5566
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 4870
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    sub-float/2addr v9, v13

    div-float v11, v9, v2

    .line 4871
    .local v11, "y":F
    iget-object v2, v0, Lexplorer/YearKt$BibEditor$4$1;->$points$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$BibEditor$lambda$876(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2, v12, v11, v14, v13}, Lexplorer/YearKt;->access$bibPath(Ljava/util/List;FFFF)Landroid/graphics/Path;

    move-result-object v10

    .line 4872
    .local v10, "path":Landroid/graphics/Path;
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v2

    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v2

    invoke-static {v2}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v9

    .line 4873
    .local v9, "c":Landroid/graphics/Canvas;
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    .line 4874
    .local v2, "paint":Landroid/graphics/Paint;
    new-instance v3, Landroid/graphics/RectF;

    add-float v4, v12, v14

    add-float v5, v11, v13

    invoke-direct {v3, v12, v11, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    move-object v8, v3

    .line 4875
    .local v8, "bounds":Landroid/graphics/RectF;
    iget-object v3, v0, Lexplorer/YearKt$BibEditor$4$1;->$preview$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$BibEditor$lambda$879(Landroidx/compose/runtime/MutableState;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 4876
    const/16 v3, 0xd

    .local v3, "$this$dp$iv":I
    const/4 v4, 0x0

    .line 5568
    .local v4, "$i$f$getDp":I
    int-to-float v5, v3

    invoke-static {v5}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 4876
    .end local v3    # "$this$dp$iv":I
    .end local v4    # "$i$f$getDp":I
    invoke-interface {v15, v3}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v16

    .line 4877
    .local v16, "step":F
    const/4 v3, 0x0

    .local v3, "row":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    .local v4, "arg0$iv":J
    const/4 v6, 0x0

    .line 5569
    .local v6, "$i$f$getHeight-impl":I
    move-wide/from16 v17, v4

    .local v17, "value$iv$iv":J
    const/16 v23, 0x0

    .line 5570
    .local v23, "$i$f$unpackFloat2":I
    move-object/from16 v24, v8

    .end local v8    # "bounds":Landroid/graphics/RectF;
    .local v24, "bounds":Landroid/graphics/RectF;
    and-long v7, v17, v20

    long-to-int v7, v7

    .restart local v7    # "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5571
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5570
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5569
    .end local v17    # "value$iv$iv":J
    .end local v23    # "$i$f$unpackFloat2":I
    nop

    .line 4877
    .end local v4    # "arg0$iv":J
    .end local v6    # "$i$f$getHeight-impl":I
    div-float v7, v7, v16

    float-to-int v8, v7

    if-gt v3, v8, :cond_4

    move v7, v3

    .end local v3    # "row":I
    .local v7, "row":I
    :goto_0
    const/4 v3, 0x0

    .local v3, "col":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    .restart local v4    # "arg0$iv":J
    const/4 v6, 0x0

    .line 5572
    .local v6, "$i$f$getWidth-impl":I
    move-wide/from16 v17, v4

    .restart local v17    # "value$iv$iv":J
    const/16 v23, 0x0

    .line 5573
    .local v23, "$i$f$unpackFloat1":I
    move-object/from16 v27, v2

    .end local v2    # "paint":Landroid/graphics/Paint;
    .local v27, "paint":Landroid/graphics/Paint;
    shr-long v1, v17, v19

    long-to-int v1, v1

    .local v1, "bits$iv$iv$iv":I
    const/4 v2, 0x0

    .line 5571
    .local v2, "$i$f$floatFromBits":I
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 5573
    .end local v1    # "bits$iv$iv$iv":I
    .end local v2    # "$i$f$floatFromBits":I
    nop

    .line 5572
    .end local v17    # "value$iv$iv":J
    .end local v23    # "$i$f$unpackFloat1":I
    nop

    .line 4877
    .end local v4    # "arg0$iv":J
    .end local v6    # "$i$f$getWidth-impl":I
    div-float v1, v1, v16

    float-to-int v1, v1

    if-gt v3, v1, :cond_1

    move v2, v3

    .line 4878
    .end local v3    # "col":I
    .local v2, "col":I
    :goto_1
    add-int v3, v7, v2

    const/16 v17, 0x2

    rem-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_0

    const v3, -0xcfcfcc

    goto :goto_2

    :cond_0
    const v3, -0xdddddb

    :goto_2
    move-object/from16 v6, v27

    .end local v27    # "paint":Landroid/graphics/Paint;
    .local v6, "paint":Landroid/graphics/Paint;
    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 4879
    int-to-float v3, v2

    mul-float v4, v3, v16

    int-to-float v3, v7

    mul-float v5, v3, v16

    add-int/lit8 v3, v2, 0x1

    int-to-float v3, v3

    mul-float v18, v3, v16

    add-int/lit8 v3, v7, 0x1

    int-to-float v3, v3

    mul-float v23, v3, v16

    move-object v3, v9

    .end local v6    # "paint":Landroid/graphics/Paint;
    .restart local v27    # "paint":Landroid/graphics/Paint;
    move/from16 v6, v18

    move/from16 v18, v11

    move/from16 v25, v13

    const/4 v13, 0x0

    move v11, v7

    .end local v7    # "row":I
    .end local v13    # "h":F
    .local v11, "row":I
    .local v18, "y":F
    .local v25, "h":F
    move/from16 v7, v23

    move v13, v8

    move/from16 v23, v12

    move-object/from16 v12, v24

    .end local v24    # "bounds":Landroid/graphics/RectF;
    .local v12, "bounds":Landroid/graphics/RectF;
    .local v23, "x":F
    move-object/from16 v8, v27

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 4877
    if-eq v2, v1, :cond_2

    add-int/lit8 v2, v2, 0x1

    move v7, v11

    move-object/from16 v24, v12

    move v8, v13

    move/from16 v11, v18

    move/from16 v12, v23

    move/from16 v13, v25

    goto :goto_1

    .end local v2    # "col":I
    .end local v18    # "y":F
    .end local v23    # "x":F
    .end local v25    # "h":F
    .restart local v3    # "col":I
    .restart local v7    # "row":I
    .local v11, "y":F
    .local v12, "x":F
    .restart local v13    # "h":F
    .restart local v24    # "bounds":Landroid/graphics/RectF;
    :cond_1
    move/from16 v18, v11

    move/from16 v23, v12

    move/from16 v25, v13

    move-object/from16 v12, v24

    const/16 v17, 0x2

    move v11, v7

    move v13, v8

    .end local v3    # "col":I
    .end local v7    # "row":I
    .end local v13    # "h":F
    .end local v24    # "bounds":Landroid/graphics/RectF;
    .local v11, "row":I
    .local v12, "bounds":Landroid/graphics/RectF;
    .restart local v18    # "y":F
    .restart local v23    # "x":F
    .restart local v25    # "h":F
    :cond_2
    if-eq v11, v13, :cond_3

    add-int/lit8 v7, v11, 0x1

    move-object/from16 v24, v12

    move v8, v13

    move/from16 v1, v17

    move/from16 v11, v18

    move/from16 v12, v23

    move/from16 v13, v25

    move-object/from16 v2, v27

    .end local v11    # "row":I
    .restart local v7    # "row":I
    goto/16 :goto_0

    .end local v7    # "row":I
    .restart local v11    # "row":I
    :cond_3
    move-object/from16 v2, v27

    const/4 v3, 0x0

    goto :goto_3

    .end local v18    # "y":F
    .end local v23    # "x":F
    .end local v25    # "h":F
    .end local v27    # "paint":Landroid/graphics/Paint;
    .local v2, "paint":Landroid/graphics/Paint;
    .local v3, "row":I
    .local v11, "y":F
    .local v12, "x":F
    .restart local v13    # "h":F
    .restart local v24    # "bounds":Landroid/graphics/RectF;
    :cond_4
    move-object/from16 v27, v2

    move/from16 v18, v11

    move/from16 v23, v12

    move/from16 v25, v13

    move-object/from16 v12, v24

    .end local v2    # "paint":Landroid/graphics/Paint;
    .end local v11    # "y":F
    .end local v13    # "h":F
    .end local v24    # "bounds":Landroid/graphics/RectF;
    .local v12, "bounds":Landroid/graphics/RectF;
    .restart local v18    # "y":F
    .restart local v23    # "x":F
    .restart local v25    # "h":F
    .restart local v27    # "paint":Landroid/graphics/Paint;
    const/4 v3, 0x0

    goto :goto_3

    .line 4882
    .end local v3    # "row":I
    .end local v16    # "step":F
    .end local v18    # "y":F
    .end local v23    # "x":F
    .end local v25    # "h":F
    .end local v27    # "paint":Landroid/graphics/Paint;
    .restart local v2    # "paint":Landroid/graphics/Paint;
    .local v8, "bounds":Landroid/graphics/RectF;
    .restart local v11    # "y":F
    .local v12, "x":F
    .restart local v13    # "h":F
    :cond_5
    move-object/from16 v27, v2

    move/from16 v18, v11

    move/from16 v23, v12

    move/from16 v25, v13

    move-object v12, v8

    .end local v2    # "paint":Landroid/graphics/Paint;
    .end local v8    # "bounds":Landroid/graphics/RectF;
    .end local v11    # "y":F
    .end local v13    # "h":F
    .local v12, "bounds":Landroid/graphics/RectF;
    .restart local v18    # "y":F
    .restart local v23    # "x":F
    .restart local v25    # "h":F
    .restart local v27    # "paint":Landroid/graphics/Paint;
    const/16 v1, 0x54

    .end local v27    # "paint":Landroid/graphics/Paint;
    .restart local v2    # "paint":Landroid/graphics/Paint;
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4883
    iget-object v1, v0, Lexplorer/YearKt$BibEditor$4$1;->$image:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    invoke-virtual {v9, v1, v3, v12, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 4885
    :goto_3
    const/16 v1, 0xff

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 4886
    invoke-virtual {v9}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v9, v10}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    iget-object v1, v0, Lexplorer/YearKt$BibEditor$4$1;->$image:Landroid/graphics/Bitmap;

    invoke-virtual {v9, v1, v3, v12, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    invoke-virtual {v9}, Landroid/graphics/Canvas;->restore()V

    .line 4887
    iget-object v1, v0, Lexplorer/YearKt$BibEditor$4$1;->$preview$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$BibEditor$lambda$879(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 4888
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v1, 0x2

    .local v1, "$this$dp$iv":I
    const/4 v3, 0x0

    .line 5574
    .local v3, "$i$f$getDp":I
    int-to-float v4, v1

    invoke-static {v4}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 4888
    .end local v1    # "$this$dp$iv":I
    .end local v3    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v1

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 4889
    iget-boolean v1, v0, Lexplorer/YearKt$BibEditor$4$1;->$valid:Z

    if-eqz v1, :cond_6

    const/16 v1, -0x20da

    goto :goto_4

    :cond_6
    const v1, -0xa8e0

    :goto_4
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 4890
    invoke-virtual {v9, v10, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4891
    iget-object v1, v0, Lexplorer/YearKt$BibEditor$4$1;->$points$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$BibEditor$lambda$876(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v1

    move-object/from16 v24, v1

    check-cast v24, Ljava/lang/Iterable;

    .local v24, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    const/16 v26, 0x0

    .line 5575
    .local v26, "$i$f$forEachIndexed":I
    const/4 v1, 0x0

    .line 5576
    .local v1, "index$iv":I
    invoke-interface/range {v24 .. v24}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v27

    :goto_5
    invoke-interface/range {v27 .. v27}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface/range {v27 .. v27}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v28

    .local v28, "item$iv":Ljava/lang/Object;
    add-int/lit8 v29, v1, 0x1

    .end local v1    # "index$iv":I
    .local v29, "index$iv":I
    if-gez v1, :cond_7

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_7
    move-object/from16 v30, v28

    check-cast v30, Lexplorer/BibPoint;

    .local v1, "i":I
    .local v30, "p":Lexplorer/BibPoint;
    move/from16 v31, v1

    .end local v1    # "i":I
    .local v31, "i":I
    const/16 v32, 0x0

    .line 4892
    .local v32, "$i$a$-forEachIndexed-YearKt$BibEditor$4$1$1":I
    invoke-virtual/range {v30 .. v30}, Lexplorer/BibPoint;->getX()F

    move-result v1

    mul-float/2addr v1, v14

    add-float v1, v23, v1

    .local v1, "x$iv":F
    invoke-virtual/range {v30 .. v30}, Lexplorer/BibPoint;->getY()F

    move-result v3

    mul-float v3, v3, v25

    add-float v11, v18, v3

    .local v11, "y$iv":F
    const/4 v3, 0x0

    .line 5577
    .local v3, "$i$f$Offset":I
    const/4 v4, 0x0

    .line 5578
    .local v4, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v5, v5

    .line 5579
    .local v5, "v1$iv$iv":J
    invoke-static {v11}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v7

    int-to-long v7, v7

    .line 5580
    .local v7, "v2$iv$iv":J
    shl-long v16, v5, v19

    and-long v33, v7, v20

    or-long v4, v16, v33

    .line 5577
    .end local v4    # "$i$f$packFloats":I
    .end local v5    # "v1$iv$iv":J
    .end local v7    # "v2$iv$iv":J
    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v5

    .line 4892
    .end local v1    # "x$iv":F
    .end local v3    # "$i$f$Offset":I
    .end local v11    # "y$iv":F
    nop

    .line 4893
    .local v5, "pos":J
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getBlack-0d7_KjU()J

    move-result-wide v3

    const/16 v1, 0x9

    .local v1, "$this$dp$iv":I
    const/4 v7, 0x0

    .line 5581
    .local v7, "$i$f$getDp":I
    int-to-float v8, v1

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 4893
    .end local v1    # "$this$dp$iv":I
    .end local v7    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v7

    const/16 v11, 0x78

    const/4 v13, 0x0

    const/4 v8, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v33, 0x0

    move-object/from16 v1, p1

    move-object/from16 v34, v2

    .end local v2    # "paint":Landroid/graphics/Paint;
    .local v34, "paint":Landroid/graphics/Paint;
    move-wide v2, v3

    move v4, v7

    move v7, v8

    move-object/from16 v8, v16

    move-object/from16 v35, v9

    .end local v9    # "c":Landroid/graphics/Canvas;
    .local v35, "c":Landroid/graphics/Canvas;
    move-object/from16 v9, v17

    move-object/from16 v36, v10

    .end local v10    # "path":Landroid/graphics/Path;
    .local v36, "path":Landroid/graphics/Path;
    move/from16 v10, v33

    move/from16 v33, v18

    .end local v18    # "y":F
    .local v33, "y":F
    move-object/from16 v37, v12

    .end local v12    # "bounds":Landroid/graphics/RectF;
    .local v37, "bounds":Landroid/graphics/RectF;
    move-object v12, v13

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 4894
    rem-int/lit8 v1, v31, 0x2

    if-nez v1, :cond_8

    invoke-static {}, Lexplorer/YearKt;->access$getPalette$p()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/graphics/Color;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J

    move-result-wide v1

    goto :goto_6

    :cond_8
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v1

    :goto_6
    move-wide v8, v1

    const/4 v1, 0x6

    .restart local v1    # "$this$dp$iv":I
    const/4 v2, 0x0

    .line 5582
    .local v2, "$i$f$getDp":I
    int-to-float v3, v1

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 4894
    .end local v1    # "$this$dp$iv":I
    .end local v2    # "$i$f$getDp":I
    invoke-interface {v15, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v10

    const/16 v17, 0x78

    const/16 v18, 0x0

    const/4 v13, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/16 v16, 0x0

    move-object/from16 v7, p1

    move-wide v11, v5

    move/from16 v3, v25

    .end local v25    # "h":F
    .local v3, "h":F
    move v4, v14

    .end local v14    # "w":F
    .local v4, "w":F
    move-object v14, v1

    move-object v15, v2

    invoke-static/range {v7 .. v18}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 4895
    nop

    .line 5576
    .end local v5    # "pos":J
    .end local v30    # "p":Lexplorer/BibPoint;
    .end local v31    # "i":I
    .end local v32    # "$i$a$-forEachIndexed-YearKt$BibEditor$4$1$1":I
    move-object/from16 v15, p1

    move v14, v4

    move/from16 v1, v29

    move/from16 v18, v33

    move-object/from16 v2, v34

    move-object/from16 v9, v35

    move-object/from16 v10, v36

    move-object/from16 v12, v37

    .end local v28    # "item$iv":Ljava/lang/Object;
    goto/16 :goto_5

    .line 5583
    .end local v3    # "h":F
    .end local v4    # "w":F
    .end local v29    # "index$iv":I
    .end local v33    # "y":F
    .end local v34    # "paint":Landroid/graphics/Paint;
    .end local v35    # "c":Landroid/graphics/Canvas;
    .end local v36    # "path":Landroid/graphics/Path;
    .end local v37    # "bounds":Landroid/graphics/RectF;
    .local v1, "index$iv":I
    .local v2, "paint":Landroid/graphics/Paint;
    .restart local v9    # "c":Landroid/graphics/Canvas;
    .restart local v10    # "path":Landroid/graphics/Path;
    .restart local v12    # "bounds":Landroid/graphics/RectF;
    .restart local v14    # "w":F
    .restart local v18    # "y":F
    .restart local v25    # "h":F
    :cond_9
    move-object/from16 v34, v2

    move-object/from16 v35, v9

    move-object/from16 v36, v10

    move-object/from16 v37, v12

    move v4, v14

    move/from16 v33, v18

    move/from16 v3, v25

    .end local v2    # "paint":Landroid/graphics/Paint;
    .end local v9    # "c":Landroid/graphics/Canvas;
    .end local v10    # "path":Landroid/graphics/Path;
    .end local v12    # "bounds":Landroid/graphics/RectF;
    .end local v14    # "w":F
    .end local v18    # "y":F
    .end local v25    # "h":F
    .restart local v3    # "h":F
    .restart local v4    # "w":F
    .restart local v33    # "y":F
    .restart local v34    # "paint":Landroid/graphics/Paint;
    .restart local v35    # "c":Landroid/graphics/Canvas;
    .restart local v36    # "path":Landroid/graphics/Path;
    .restart local v37    # "bounds":Landroid/graphics/RectF;
    goto :goto_7

    .line 4887
    .end local v1    # "index$iv":I
    .end local v3    # "h":F
    .end local v4    # "w":F
    .end local v24    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v26    # "$i$f$forEachIndexed":I
    .end local v33    # "y":F
    .end local v34    # "paint":Landroid/graphics/Paint;
    .end local v35    # "c":Landroid/graphics/Canvas;
    .end local v36    # "path":Landroid/graphics/Path;
    .end local v37    # "bounds":Landroid/graphics/RectF;
    .restart local v2    # "paint":Landroid/graphics/Paint;
    .restart local v9    # "c":Landroid/graphics/Canvas;
    .restart local v10    # "path":Landroid/graphics/Path;
    .restart local v12    # "bounds":Landroid/graphics/RectF;
    .restart local v14    # "w":F
    .restart local v18    # "y":F
    .restart local v25    # "h":F
    :cond_a
    move-object/from16 v34, v2

    move-object/from16 v35, v9

    move-object/from16 v36, v10

    move-object/from16 v37, v12

    move v4, v14

    move/from16 v33, v18

    move/from16 v3, v25

    .line 4897
    .end local v2    # "paint":Landroid/graphics/Paint;
    .end local v9    # "c":Landroid/graphics/Canvas;
    .end local v10    # "path":Landroid/graphics/Path;
    .end local v12    # "bounds":Landroid/graphics/RectF;
    .end local v14    # "w":F
    .end local v18    # "y":F
    .end local v25    # "h":F
    .restart local v3    # "h":F
    .restart local v4    # "w":F
    .restart local v33    # "y":F
    .restart local v34    # "paint":Landroid/graphics/Paint;
    .restart local v35    # "c":Landroid/graphics/Canvas;
    .restart local v36    # "path":Landroid/graphics/Path;
    .restart local v37    # "bounds":Landroid/graphics/RectF;
    :goto_7
    return-void
.end method
