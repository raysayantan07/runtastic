.class final Lexplorer/YearKt$RaceImage$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceImage(Lexplorer/RaceBook;Ljava/lang/String;Landroidx/compose/ui/Modifier;ZILandroidx/compose/runtime/Composer;II)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceImage$2$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Offset.kt\nandroidx/compose/ui/geometry/Offset\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n60#3:5559\n70#3:5562\n60#3:5564\n70#3:5567\n60#3,11:5568\n22#4:5560\n22#4:5565\n65#5:5563\n69#5:5566\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceImage$2$1\n*L\n3722#1:5558\n3722#1:5561\n3722#1:5559\n3722#1:5562\n3725#1:5564\n3725#1:5567\n3725#1:5568,11\n3722#1:5560\n3725#1:5565\n3725#1:5563\n3725#1:5566\n*E\n"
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
.field final synthetic $fit:Z

.field final synthetic $image$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;ZLandroid/graphics/Paint;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Landroid/graphics/Bitmap;",
            ">;Z",
            "Landroid/graphics/Paint;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceImage$2$1;->$image$delegate:Landroidx/compose/runtime/MutableState;

    iput-boolean p2, p0, Lexplorer/YearKt$RaceImage$2$1;->$fit:Z

    iput-object p3, p0, Lexplorer/YearKt$RaceImage$2$1;->$paint:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 3720
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$RaceImage$2$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 24
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    const-string v1, "$this$Canvas"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3721
    iget-object v1, v0, Lexplorer/YearKt$RaceImage$2$1;->$image$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$RaceImage$lambda$619(Landroidx/compose/runtime/MutableState;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-boolean v3, v0, Lexplorer/YearKt$RaceImage$2$1;->$fit:Z

    iget-object v4, v0, Lexplorer/YearKt$RaceImage$2$1;->$paint:Landroid/graphics/Paint;

    .local v1, "b":Landroid/graphics/Bitmap;
    const/4 v5, 0x0

    .line 3722
    .local v5, "$i$a$-let-YearKt$RaceImage$2$1$1":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .local v6, "arg0$iv":J
    const/4 v8, 0x0

    .line 5558
    .local v8, "$i$f$getWidth-impl":I
    move-wide v9, v6

    .local v9, "value$iv$iv":J
    const/4 v11, 0x0

    .line 5559
    .local v11, "$i$f$unpackFloat1":I
    const/16 v12, 0x20

    shr-long v13, v9, v12

    long-to-int v13, v13

    .local v13, "bits$iv$iv$iv":I
    const/4 v14, 0x0

    .line 5560
    .local v14, "$i$f$floatFromBits":I
    invoke-static {v13}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    .line 5559
    .end local v13    # "bits$iv$iv$iv":I
    .end local v14    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v9    # "value$iv$iv":J
    .end local v11    # "$i$f$unpackFloat1":I
    nop

    .line 3722
    .end local v6    # "arg0$iv":J
    .end local v8    # "$i$f$getWidth-impl":I
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v13, v6

    .local v13, "x":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .restart local v6    # "arg0$iv":J
    const/4 v8, 0x0

    .line 5561
    .local v8, "$i$f$getHeight-impl":I
    move-wide v9, v6

    .restart local v9    # "value$iv$iv":J
    const/4 v11, 0x0

    .line 5562
    .local v11, "$i$f$unpackFloat2":I
    const-wide v14, 0xffffffffL

    move/from16 v17, v13

    .end local v13    # "x":F
    .local v17, "x":F
    and-long v12, v9, v14

    long-to-int v12, v12

    .local v12, "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5560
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

    .line 3722
    .end local v6    # "arg0$iv":J
    .end local v8    # "$i$f$getHeight-impl":I
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v12, v6

    .line 3723
    .local v12, "y":F
    if-eqz v3, :cond_0

    move/from16 v13, v17

    .end local v17    # "x":F
    .local v13, "x":F
    invoke-static {v13, v12}, Ljava/lang/Math;->min(FF)F

    move-result v3

    goto :goto_0

    .end local v13    # "x":F
    .restart local v17    # "x":F
    :cond_0
    move/from16 v13, v17

    .end local v17    # "x":F
    .restart local v13    # "x":F
    invoke-static {v13, v12}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 3724
    .local v3, "scale":F
    :goto_0
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v3

    const/4 v7, 0x2

    int-to-float v7, v7

    div-float/2addr v6, v7

    .local v6, "w":F
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v3

    div-float/2addr v8, v7

    .line 3725
    .local v8, "h":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v7

    invoke-interface {v7}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v7

    invoke-static {v7}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v7

    new-instance v9, Landroid/graphics/RectF;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getCenter-F1C5BW0()J

    move-result-wide v10

    .local v10, "arg0$iv":J
    const/16 v17, 0x0

    .line 5563
    .local v17, "$i$f$getX-impl":I
    move-wide/from16 v18, v10

    .local v18, "value$iv$iv":J
    const/16 v20, 0x0

    .line 5564
    .local v20, "$i$f$unpackFloat1":I
    const/16 v16, 0x20

    shr-long v14, v18, v16

    long-to-int v14, v14

    .local v14, "bits$iv$iv$iv":I
    const/4 v15, 0x0

    .line 5565
    .local v15, "$i$f$floatFromBits":I
    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    .line 5564
    .end local v14    # "bits$iv$iv$iv":I
    .end local v15    # "$i$f$floatFromBits":I
    nop

    .line 5563
    .end local v18    # "value$iv$iv":J
    .end local v20    # "$i$f$unpackFloat1":I
    nop

    .line 3725
    .end local v10    # "arg0$iv":J
    .end local v17    # "$i$f$getX-impl":I
    sub-float/2addr v14, v6

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getCenter-F1C5BW0()J

    move-result-wide v10

    .restart local v10    # "arg0$iv":J
    const/4 v15, 0x0

    .line 5566
    .local v15, "$i$f$getY-impl":I
    move-wide/from16 v17, v10

    .local v17, "value$iv$iv":J
    const/16 v19, 0x0

    .line 5567
    .local v19, "$i$f$unpackFloat2":I
    move/from16 v23, v3

    const-wide v20, 0xffffffffL

    .end local v3    # "scale":F
    .local v23, "scale":F
    and-long v2, v17, v20

    long-to-int v2, v2

    .local v2, "bits$iv$iv$iv":I
    const/4 v3, 0x0

    .line 5565
    .local v3, "$i$f$floatFromBits":I
    invoke-static {v2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v2

    .line 5567
    .end local v2    # "bits$iv$iv$iv":I
    .end local v3    # "$i$f$floatFromBits":I
    nop

    .line 5566
    .end local v17    # "value$iv$iv":J
    .end local v19    # "$i$f$unpackFloat2":I
    nop

    .line 3725
    .end local v10    # "arg0$iv":J
    .end local v15    # "$i$f$getY-impl":I
    sub-float/2addr v2, v8

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getCenter-F1C5BW0()J

    move-result-wide v10

    .restart local v10    # "arg0$iv":J
    const/4 v3, 0x0

    .line 5563
    .local v3, "$i$f$getX-impl":I
    move-wide/from16 v17, v10

    .restart local v17    # "value$iv$iv":J
    const/4 v15, 0x0

    .line 5568
    .local v15, "$i$f$unpackFloat1":I
    move-wide/from16 v19, v10

    const/16 v16, 0x20

    .end local v10    # "arg0$iv":J
    .local v19, "arg0$iv":J
    shr-long v10, v17, v16

    long-to-int v10, v10

    .local v10, "bits$iv$iv$iv":I
    const/4 v11, 0x0

    .line 5565
    .local v11, "$i$f$floatFromBits":I
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    .line 5568
    .end local v10    # "bits$iv$iv$iv":I
    .end local v11    # "$i$f$floatFromBits":I
    nop

    .line 5563
    .end local v15    # "$i$f$unpackFloat1":I
    .end local v17    # "value$iv$iv":J
    nop

    .line 3725
    .end local v3    # "$i$f$getX-impl":I
    .end local v19    # "arg0$iv":J
    add-float/2addr v10, v6

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getCenter-F1C5BW0()J

    move-result-wide v15

    .local v15, "arg0$iv":J
    const/4 v3, 0x0

    .line 5566
    .local v3, "$i$f$getY-impl":I
    move-wide/from16 v17, v15

    .restart local v17    # "value$iv$iv":J
    const/4 v11, 0x0

    .line 5578
    .local v11, "$i$f$unpackFloat2":I
    move/from16 v21, v5

    move/from16 v22, v6

    const-wide v19, 0xffffffffL

    .end local v5    # "$i$a$-let-YearKt$RaceImage$2$1$1":I
    .end local v6    # "w":F
    .local v21, "$i$a$-let-YearKt$RaceImage$2$1$1":I
    .local v22, "w":F
    and-long v5, v17, v19

    long-to-int v5, v5

    .local v5, "bits$iv$iv$iv":I
    const/4 v6, 0x0

    .line 5565
    .local v6, "$i$f$floatFromBits":I
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 5578
    .end local v5    # "bits$iv$iv$iv":I
    .end local v6    # "$i$f$floatFromBits":I
    nop

    .line 5566
    .end local v11    # "$i$f$unpackFloat2":I
    .end local v17    # "value$iv$iv":J
    nop

    .line 3725
    .end local v3    # "$i$f$getY-impl":I
    .end local v15    # "arg0$iv":J
    add-float/2addr v5, v8

    invoke-direct {v9, v14, v2, v10, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v2, 0x0

    invoke-virtual {v7, v1, v2, v9, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 3726
    nop

    .line 3721
    .end local v1    # "b":Landroid/graphics/Bitmap;
    .end local v8    # "h":F
    .end local v12    # "y":F
    .end local v13    # "x":F
    .end local v21    # "$i$a$-let-YearKt$RaceImage$2$1$1":I
    .end local v22    # "w":F
    .end local v23    # "scale":F
    nop

    .line 3727
    :cond_1
    return-void
.end method
