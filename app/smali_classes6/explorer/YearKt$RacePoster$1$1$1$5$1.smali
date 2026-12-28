.class final Lexplorer/YearKt$RacePoster$1$1$1$5$1;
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RacePoster$1$1$1$5$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n60#3:5559\n70#3:5562\n22#4:5560\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$RacePoster$1$1$1$5$1\n*L\n4633#1:5558\n4633#1:5561\n4633#1:5559\n4633#1:5562\n4633#1:5560\n*E\n"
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

    iput-wide p1, p0, Lexplorer/YearKt$RacePoster$1$1$1$5$1;->$accent:J

    iput p3, p0, Lexplorer/YearKt$RacePoster$1$1$1$5$1;->$side:F

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4632
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$RacePoster$1$1$1$5$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 14
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    const-string v0, "$this$Canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4633
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v0

    .local v0, "arg0$iv":J
    const/4 v2, 0x0

    .line 5558
    .local v2, "$i$f$getWidth-impl":I
    move-wide v3, v0

    .local v3, "value$iv$iv":J
    const/4 v5, 0x0

    .line 5559
    .local v5, "$i$f$unpackFloat1":I
    const/16 v6, 0x20

    shr-long v6, v3, v6

    long-to-int v6, v6

    .local v6, "bits$iv$iv$iv":I
    const/4 v7, 0x0

    .line 5560
    .local v7, "$i$f$floatFromBits":I
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 5559
    .end local v6    # "bits$iv$iv$iv":I
    .end local v7    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v3    # "value$iv$iv":J
    .end local v5    # "$i$f$unpackFloat1":I
    nop

    .line 4633
    .end local v0    # "arg0$iv":J
    .end local v2    # "$i$f$getWidth-impl":I
    move v0, v6

    .local v0, "w":F
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v3, 0x0

    .line 5561
    .local v3, "$i$f$getHeight-impl":I
    move-wide v4, v1

    .local v4, "value$iv$iv":J
    const/4 v6, 0x0

    .line 5562
    .local v6, "$i$f$unpackFloat2":I
    const-wide v7, 0xffffffffL

    and-long/2addr v7, v4

    long-to-int v7, v7

    .local v7, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5560
    .local v8, "$i$f$floatFromBits":I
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

    .line 4633
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getHeight-impl":I
    move v1, v7

    .line 4634
    .local v1, "h":F
    invoke-interface {p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v2

    invoke-interface {v2}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v2

    invoke-static {v2}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v2

    .line 4635
    .local v2, "c":Landroid/graphics/Canvas;
    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    .line 4636
    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v0

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v4, v3, v1}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 4637
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iget-wide v4, p0, Lexplorer/YearKt$RacePoster$1$1$1$5$1;->$accent:J

    iget v6, p0, Lexplorer/YearKt$RacePoster$1$1$1$5$1;->$side:F

    move-object v7, v3

    .local v7, "$this$invoke_u24lambda_u240":Landroid/graphics/Paint;
    const/4 v8, 0x0

    .line 4638
    .local v8, "$i$a$-apply-YearKt$RacePoster$1$1$1$5$1$pen$1":I
    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 4639
    invoke-static {v4, v5}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v4

    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-interface {p1, v6}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v4

    const v5, 0x3df1a9fc    # 0.118f

    mul-float/2addr v4, v5

    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 4640
    nop

    .line 4637
    .end local v7    # "$this$invoke_u24lambda_u240":Landroid/graphics/Paint;
    .end local v8    # "$i$a$-apply-YearKt$RacePoster$1$1$1$5$1$pen$1":I
    nop

    .line 4641
    .local v3, "pen":Landroid/graphics/Paint;
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    move-object v12, v4

    .local v12, "$this$invoke_u24lambda_u241":Landroid/graphics/Path;
    const/4 v13, 0x0

    .line 4642
    .local v13, "$i$a$-apply-YearKt$RacePoster$1$1$1$5$1$1":I
    const v5, 0x3efae148    # 0.49f

    mul-float/2addr v5, v0

    const v6, 0x3f63d70a    # 0.89f

    mul-float/2addr v6, v1

    invoke-virtual {v12, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 4643
    const v5, 0x3df5c28f    # 0.12f

    mul-float v6, v0, v5

    const v5, 0x3f8f5c29    # 1.12f

    mul-float v7, v1, v5

    const v5, 0x3ec28f5c    # 0.38f

    mul-float v8, v0, v5

    const v5, 0x3ed70a3d    # 0.42f

    mul-float v9, v1, v5

    neg-float v5, v0

    const v10, 0x3dcccccd    # 0.1f

    mul-float/2addr v10, v5

    const v5, 0x3f4a3d71    # 0.79f

    mul-float v11, v1, v5

    move-object v5, v12

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 4644
    nop

    .line 4641
    .end local v12    # "$this$invoke_u24lambda_u241":Landroid/graphics/Path;
    .end local v13    # "$i$a$-apply-YearKt$RacePoster$1$1$1$5$1$1":I
    nop

    .line 4644
    nop

    .line 4641
    invoke-virtual {v2, v4, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 4645
    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V

    .line 4646
    return-void
.end method
