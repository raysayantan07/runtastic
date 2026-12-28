.class final Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->PlanLibrary(Ljava/util/List;Ljava/time/LocalDate;Ljava/util/Map;Ljava/util/List;IILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$PlanLibrary$6$3$5$1$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n60#3:5559\n70#3:5562\n22#4:5560\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$PlanLibrary$6$3$5$1$1\n*L\n2645#1:5558\n2645#1:5561\n2645#1:5559\n2645#1:5562\n2645#1:5560\n*E\n"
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
.field final synthetic $art$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $first:Ljava/lang/String;

.field final synthetic $plan:Lexplorer/Program;

.field final synthetic $second:Ljava/lang/String;

.field final synthetic $violet:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Lexplorer/Program;Ljava/lang/String;ZLandroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lexplorer/Program;",
            "Ljava/lang/String;",
            "Z",
            "Landroidx/compose/runtime/MutableState<",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$first:Ljava/lang/String;

    iput-object p2, p0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$plan:Lexplorer/Program;

    iput-object p3, p0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$second:Ljava/lang/String;

    iput-boolean p4, p0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$violet:Z

    iput-object p5, p0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$art$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method

.method private static final invoke$extent(Landroid/graphics/Paint;Ljava/lang/String;F)F
    .locals 3
    .param p0, "paint"    # Landroid/graphics/Paint;
    .param p1, "word"    # Ljava/lang/String;
    .param p2, "tracking"    # F

    .line 2661
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    invoke-virtual {p0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    return v0
.end method

.method private static final invoke$title(Landroid/graphics/Paint;FFLexplorer/Program;Landroid/graphics/Canvas;Ljava/lang/String;FI)V
    .locals 4
    .param p0, "paint"    # Landroid/graphics/Paint;
    .param p1, "h"    # F
    .param p2, "w"    # F
    .param p3, "plan"    # Lexplorer/Program;
    .param p4, "canvas"    # Landroid/graphics/Canvas;
    .param p5, "text"    # Ljava/lang/String;
    .param p6, "y"    # F
    .param p7, "color"    # I

    .line 2650
    invoke-virtual {p0, p7}, Landroid/graphics/Paint;->setColor(I)V

    .line 2651
    const v0, 0x3e2e147b    # 0.17f

    mul-float/2addr v0, p1

    const v1, 0x3e333333    # 0.175f

    mul-float/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2652
    invoke-virtual {p0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    if-nez p3, :cond_0

    const v1, 0x3f6b851f    # 0.92f

    goto :goto_0

    :cond_0
    const v1, 0x3f0ccccd    # 0.55f

    :goto_0
    mul-float/2addr v1, p2

    invoke-virtual {p0, p5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    div-float/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v0, v1

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2653
    const/4 v0, 0x2

    int-to-float v0, v0

    div-float v0, p2, v0

    mul-float v1, p1, p6

    invoke-virtual {p4, p5, v0, v1, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2654
    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2644
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 17
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    const-string v1, "$this$Canvas"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2645
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0$iv":J
    const/4 v1, 0x0

    .line 5558
    .local v1, "$i$f$getWidth-impl":I
    move-wide v5, v3

    .local v5, "value$iv$iv":J
    const/4 v7, 0x0

    .line 5559
    .local v7, "$i$f$unpackFloat1":I
    const/16 v8, 0x20

    shr-long v8, v5, v8

    long-to-int v8, v8

    .local v8, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5560
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5559
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v5    # "value$iv$iv":J
    .end local v7    # "$i$f$unpackFloat1":I
    nop

    .line 2645
    .end local v1    # "$i$f$getWidth-impl":I
    .end local v3    # "arg0$iv":J
    move v1, v8

    .local v1, "w":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .restart local v3    # "arg0$iv":J
    const/4 v5, 0x0

    .line 5561
    .local v5, "$i$f$getHeight-impl":I
    move-wide v6, v3

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5562
    .local v8, "$i$f$unpackFloat2":I
    const-wide v9, 0xffffffffL

    and-long/2addr v9, v6

    long-to-int v9, v9

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5560
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5562
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 2645
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    move v3, v9

    .line 2646
    .local v3, "h":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v4

    invoke-interface {v4}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v4

    invoke-static {v4}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v4

    .line 2647
    .local v4, "canvas":Landroid/graphics/Canvas;
    new-instance v5, Landroid/graphics/Paint;

    const/4 v6, 0x3

    invoke-direct {v5, v6}, Landroid/graphics/Paint;-><init>(I)V

    .line 2648
    .local v5, "paint":Landroid/graphics/Paint;
    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 2655
    iget-object v6, v0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$first:Ljava/lang/String;

    const-string v7, "Workout"

    const/4 v8, 0x1

    invoke-static {v6, v7, v8}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    const/4 v7, 0x2

    if-eqz v6, :cond_2

    .line 2656
    const-string v6, "WORKOUT"

    .line 2657
    .local v6, "word":Ljava/lang/String;
    sget-object v9, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 2658
    const/4 v9, -0x1

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 2659
    const v9, 0x3e2e147b    # 0.17f

    mul-float/2addr v9, v3

    const v10, 0x3e333333    # 0.175f

    mul-float/2addr v10, v1

    invoke-static {v9, v10}, Ljava/lang/Math;->min(FF)F

    move-result v9

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2660
    const v9, -0x42b33333    # -0.05f

    .line 2662
    .local v9, "tracking":F
    invoke-virtual {v5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v10

    iget-object v11, v0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$plan:Lexplorer/Program;

    if-nez v11, :cond_0

    const v11, 0x3f666666    # 0.9f

    goto :goto_0

    :cond_0
    const v11, 0x3f0ccccd    # 0.55f

    :goto_0
    mul-float/2addr v11, v1

    invoke-static {v5, v6, v9}, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->invoke$extent(Landroid/graphics/Paint;Ljava/lang/String;F)F

    move-result v12

    div-float/2addr v11, v12

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v12, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    mul-float/2addr v10, v11

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 2663
    invoke-static {v5, v6, v9}, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->invoke$extent(Landroid/graphics/Paint;Ljava/lang/String;F)F

    move-result v10

    sub-float v10, v1, v10

    const/high16 v11, 0x40000000    # 2.0f

    div-float/2addr v10, v11

    .line 2664
    .local v10, "left":F
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v11

    const/4 v12, 0x0

    :goto_1
    if-ge v12, v11, :cond_1

    invoke-virtual {v6, v12}, Ljava/lang/String;->charAt(I)C

    move-result v13

    .line 2665
    .local v13, "letter":C
    invoke-static {v13}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v14

    .line 2666
    .local v14, "glyph":Ljava/lang/String;
    invoke-virtual {v5, v14}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v15

    .line 2667
    .local v15, "advance":F
    int-to-float v8, v7

    div-float v8, v15, v8

    add-float/2addr v8, v10

    const v16, 0x3e91eb85    # 0.285f

    mul-float v7, v3, v16

    invoke-virtual {v4, v14, v8, v7, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 2668
    invoke-virtual {v5}, Landroid/graphics/Paint;->getTextSize()F

    move-result v7

    mul-float/2addr v7, v9

    add-float/2addr v7, v15

    add-float/2addr v10, v7

    .line 2664
    .end local v13    # "letter":C
    .end local v14    # "glyph":Ljava/lang/String;
    .end local v15    # "advance":F
    add-int/lit8 v12, v12, 0x1

    const/4 v7, 0x2

    goto :goto_1

    .line 2670
    :cond_1
    sget-object v7, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    goto :goto_2

    .line 2671
    .end local v6    # "word":Ljava/lang/String;
    .end local v9    # "tracking":F
    .end local v10    # "left":F
    :cond_2
    iget-object v12, v0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$plan:Lexplorer/Program;

    iget-object v14, v0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$first:Ljava/lang/String;

    const v15, 0x3e91eb85    # 0.285f

    const/16 v16, -0x1

    move-object v9, v5

    move v10, v3

    move v11, v1

    move-object v13, v4

    invoke-static/range {v9 .. v16}, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->invoke$title(Landroid/graphics/Paint;FFLexplorer/Program;Landroid/graphics/Canvas;Ljava/lang/String;FI)V

    .line 2672
    :goto_2
    iget-object v12, v0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$plan:Lexplorer/Program;

    iget-object v6, v0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$second:Ljava/lang/String;

    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v8, "US"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v14

    const-string v6, "toUpperCase(...)"

    invoke-static {v14, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v6, v0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$violet:Z

    if-eqz v6, :cond_3

    const/16 v6, -0x46bf

    goto :goto_3

    :cond_3
    const v6, -0xd9efd4

    :goto_3
    move/from16 v16, v6

    const v15, 0x3edeb852    # 0.435f

    move-object v9, v5

    move v10, v3

    move v11, v1

    move-object v13, v4

    invoke-static/range {v9 .. v16}, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->invoke$title(Landroid/graphics/Paint;FFLexplorer/Program;Landroid/graphics/Canvas;Ljava/lang/String;FI)V

    .line 2673
    iget-object v6, v0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$art$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v6}, Lexplorer/YearKt;->access$PlanLibrary$lambda$327(Landroidx/compose/runtime/MutableState;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_7

    iget-boolean v7, v0, Lexplorer/YearKt$PlanLibrary$6$3$5$1$1;->$violet:Z

    .local v6, "bitmap":Landroid/graphics/Bitmap;
    const/4 v8, 0x0

    .line 2674
    .local v8, "$i$a$-let-YearKt$PlanLibrary$6$3$5$1$1$1":I
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    const/4 v10, 0x2

    div-int/2addr v9, v10

    .line 2675
    .local v9, "half":I
    new-instance v10, Landroid/graphics/Rect;

    if-eqz v7, :cond_4

    const/4 v11, 0x0

    goto :goto_4

    :cond_4
    move v11, v9

    :goto_4
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v12

    if-eqz v7, :cond_5

    move v13, v9

    goto :goto_5

    :cond_5
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v13

    :goto_5
    const/4 v14, 0x0

    invoke-direct {v10, v14, v11, v12, v13}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 2676
    .local v10, "src":Landroid/graphics/Rect;
    if-eqz v7, :cond_6

    const v7, 0x3f8f5c29    # 1.12f

    goto :goto_6

    :cond_6
    const v7, 0x3f9c28f6    # 1.22f

    :goto_6
    mul-float/2addr v7, v1

    const v11, 0x3fa147ae    # 1.26f

    mul-float/2addr v11, v3

    invoke-static {v7, v11}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 2677
    .local v7, "width":F
    const v11, 0x3f228f5c    # 0.635f

    mul-float/2addr v11, v3

    const v12, 0x3f0f5c29    # 0.56f

    mul-float/2addr v12, v7

    invoke-static {v11, v12}, Ljava/lang/Math;->min(FF)F

    move-result v11

    .line 2678
    .local v11, "height":F
    new-instance v12, Landroid/graphics/RectF;

    sub-float v13, v1, v7

    const/4 v14, 0x2

    int-to-float v14, v14

    div-float/2addr v13, v14

    sub-float v15, v3, v11

    add-float v16, v1, v7

    div-float v14, v16, v14

    invoke-direct {v12, v13, v15, v14, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v4, v6, v10, v12, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2679
    nop

    .line 2673
    .end local v6    # "bitmap":Landroid/graphics/Bitmap;
    .end local v7    # "width":F
    .end local v8    # "$i$a$-let-YearKt$PlanLibrary$6$3$5$1$1$1":I
    .end local v9    # "half":I
    .end local v10    # "src":Landroid/graphics/Rect;
    .end local v11    # "height":F
    nop

    .line 2680
    :cond_7
    return-void
.end method
