.class final Lexplorer/YearKt$RacePoster$1$1$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RacePoster$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RacePoster$1$1$1$1$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 6 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n60#3:5559\n70#3:5562\n22#4:5560\n1#5:5563\n113#6:5564\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$RacePoster$1$1$1$1$1\n*L\n4611#1:5558\n4611#1:5561\n4611#1:5559\n4611#1:5562\n4611#1:5560\n4613#1:5564\n*E\n"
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
.field final synthetic $accent:J

.field final synthetic $side:F


# direct methods
.method constructor <init>(JF)V
    .locals 1

    iput-wide p1, p0, Lexplorer/YearKt$RacePoster$1$1$1$1$1;->$accent:J

    iput p3, p0, Lexplorer/YearKt$RacePoster$1$1$1$1$1;->$side:F

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4610
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$RacePoster$1$1$1$1$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 19
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "$this$Canvas"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4611
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    .local v2, "arg0$iv":J
    const/4 v4, 0x0

    .line 5558
    .local v4, "$i$f$getWidth-impl":I
    move-wide v5, v2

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

    .line 4611
    .end local v2    # "arg0$iv":J
    .end local v4    # "$i$f$getWidth-impl":I
    move v2, v8

    .local v2, "w":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0$iv":J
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

    .line 4611
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    move v3, v9

    .line 4612
    .local v3, "h":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v4

    invoke-interface {v4}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v4

    invoke-static {v4}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v4

    .line 4613
    .local v4, "c":Landroid/graphics/Canvas;
    new-instance v5, Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-direct {v5, v6}, Landroid/graphics/Paint;-><init>(I)V

    move-object v6, v5

    .line 5563
    .local v6, "$this$invoke_u24lambda_u240":Landroid/graphics/Paint;
    const/4 v7, 0x0

    .line 4613
    .local v7, "$i$a$-apply-YearKt$RacePoster$1$1$1$1$1$pen$1":I
    sget-object v8, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v8, 0x70ffffff

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v8, 0x1

    .local v8, "$this$dp$iv":I
    const/4 v9, 0x0

    .line 5564
    .local v9, "$i$f$getDp":I
    int-to-float v10, v8

    invoke-static {v10}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v8

    .line 4613
    .end local v8    # "$this$dp$iv":I
    .end local v9    # "$i$f$getDp":I
    invoke-interface {v1, v8}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v8

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 4614
    .end local v6    # "$this$invoke_u24lambda_u240":Landroid/graphics/Paint;
    .end local v7    # "$i$a$-apply-YearKt$RacePoster$1$1$1$1$1$pen$1":I
    .local v5, "pen":Landroid/graphics/Paint;
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_0
    const/16 v7, 0x8

    const v8, 0x3df5c28f    # 0.12f

    if-ge v6, v7, :cond_0

    int-to-float v7, v6

    const v9, 0x3d0f5c29    # 0.035f

    mul-float/2addr v7, v9

    const v9, 0x3e2e147b    # 0.17f

    add-float/2addr v7, v9

    mul-float/2addr v7, v2

    int-to-float v9, v6

    const v10, 0x3cd4fdf4    # 0.026f

    mul-float/2addr v9, v10

    const v10, 0x3ebd70a4    # 0.37f

    add-float/2addr v9, v10

    mul-float/2addr v9, v3

    mul-float/2addr v8, v2

    invoke-virtual {v4, v7, v9, v8, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 4615
    .end local v6    # "i":I
    :cond_0
    iget-wide v6, v0, Lexplorer/YearKt$RacePoster$1$1$1$1$1;->$accent:J

    invoke-static {v6, v7}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget v6, v0, Lexplorer/YearKt$RacePoster$1$1$1$1$1;->$side:F

    invoke-interface {v1, v6}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v6

    const v7, 0x3df1a9fc    # 0.118f

    mul-float/2addr v6, v7

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 4616
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    move-object v7, v6

    .local v7, "$this$invoke_u24lambda_u241":Landroid/graphics/Path;
    const/16 v16, 0x0

    .line 4617
    .local v16, "$i$a$-apply-YearKt$RacePoster$1$1$1$1$1$1":I
    const v9, 0x3e23d70a    # 0.16f

    mul-float/2addr v9, v2

    neg-float v10, v3

    const v17, 0x3dcccccd    # 0.1f

    mul-float v10, v10, v17

    invoke-virtual {v7, v9, v10}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4618
    neg-float v9, v2

    const v10, 0x3e0f5c29    # 0.14f

    mul-float/2addr v10, v9

    const v9, 0x3f570a3d    # 0.84f

    mul-float v11, v3, v9

    const v18, 0x3f47ae14    # 0.78f

    mul-float v12, v2, v18

    const v9, 0x3d4ccccd    # 0.05f

    mul-float v13, v3, v9

    const v9, 0x3f6147ae    # 0.88f

    mul-float v14, v2, v9

    const v9, 0x3f147ae1    # 0.58f

    mul-float v15, v3, v9

    move-object v9, v7

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4619
    const v9, 0x3f70a3d7    # 0.94f

    mul-float v10, v2, v9

    const v9, 0x3f4ccccd    # 0.8f

    mul-float v11, v3, v9

    const v9, 0x3f30a3d7    # 0.69f

    mul-float v12, v2, v9

    mul-float v13, v3, v18

    const v9, 0x3efae148    # 0.49f

    mul-float v14, v2, v9

    const v9, 0x3f63d70a    # 0.89f

    mul-float v15, v3, v9

    move-object v9, v7

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4621
    mul-float v10, v2, v8

    const v8, 0x3f8f5c29    # 1.12f

    mul-float v11, v3, v8

    const v8, 0x3ec28f5c    # 0.38f

    mul-float v12, v2, v8

    const v8, 0x3ed70a3d    # 0.42f

    mul-float v13, v3, v8

    neg-float v8, v2

    mul-float v14, v8, v17

    const v8, 0x3f4a3d71    # 0.79f

    mul-float v15, v3, v8

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4622
    nop

    .line 4616
    .end local v7    # "$this$invoke_u24lambda_u241":Landroid/graphics/Path;
    .end local v16    # "$i$a$-apply-YearKt$RacePoster$1$1$1$1$1$1":I
    nop

    .line 4622
    nop

    .line 4616
    invoke-virtual {v4, v6, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4623
    return-void
.end method
