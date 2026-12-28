.class final Lexplorer/YearKt$StreakChip$4$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->StreakChip(IZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$StreakChip$4$2$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n60#3:5559\n70#3:5562\n53#3,3:5564\n22#4:5560\n30#5:5563\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$StreakChip$4$2$1\n*L\n3275#1:5558\n3275#1:5561\n3275#1:5559\n3275#1:5562\n3286#1:5564,3\n3275#1:5560\n3286#1:5563\n*E\n"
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
.field final synthetic $tint:J


# direct methods
.method constructor <init>(J)V
    .locals 1

    iput-wide p1, p0, Lexplorer/YearKt$StreakChip$4$2$1;->$tint:J

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 3274
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$StreakChip$4$2$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 24
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    const-string v0, "$this$Canvas"

    move-object/from16 v13, p1

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3275
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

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

    shr-long v7, v3, v6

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
    .end local v3    # "value$iv$iv":J
    .end local v5    # "$i$f$unpackFloat1":I
    nop

    .line 3275
    .end local v0    # "arg0$iv":J
    .end local v2    # "$i$f$getWidth-impl":I
    move v0, v7

    .local v0, "w":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v3, 0x0

    .line 5561
    .local v3, "$i$f$getHeight-impl":I
    move-wide v4, v1

    .local v4, "value$iv$iv":J
    const/4 v7, 0x0

    .line 5562
    .local v7, "$i$f$unpackFloat2":I
    const-wide v8, 0xffffffffL

    and-long v10, v4, v8

    long-to-int v10, v10

    .local v10, "bits$iv$iv$iv":I
    const/4 v11, 0x0

    .line 5560
    .local v11, "$i$f$floatFromBits":I
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    .line 5562
    .end local v10    # "bits$iv$iv$iv":I
    .end local v11    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v4    # "value$iv$iv":J
    .end local v7    # "$i$f$unpackFloat2":I
    nop

    .line 3275
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getHeight-impl":I
    move v14, v10

    .line 3276
    .local v14, "h":F
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    move-object v12, v1

    .line 3277
    .local v12, "flame":Landroid/graphics/Path;
    const v1, 0x3ecccccd    # 0.4f

    mul-float v2, v0, v1

    const/4 v3, 0x0

    invoke-virtual {v12, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 3278
    const v2, 0x3eeb851f    # 0.46f

    mul-float v16, v0, v2

    const v2, 0x3eb33333    # 0.35f

    mul-float v17, v14, v2

    neg-float v2, v0

    const v4, 0x3dcccccd    # 0.1f

    mul-float v18, v2, v4

    const v2, 0x3ec28f5c    # 0.38f

    mul-float v19, v14, v2

    const v2, 0x3da3d70a    # 0.08f

    mul-float v20, v0, v2

    const v2, 0x3f428f5c    # 0.76f

    mul-float v21, v14, v2

    move-object v15, v12

    invoke-virtual/range {v15 .. v21}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 3279
    const v2, 0x3e851eb8    # 0.26f

    mul-float v16, v0, v2

    const v2, 0x3f90a3d7    # 1.13f

    mul-float v17, v14, v2

    const v2, 0x3f70a3d7    # 0.94f

    mul-float v18, v0, v2

    const v2, 0x3f851eb8    # 1.04f

    mul-float v19, v14, v2

    const v2, 0x3f75c28f    # 0.96f

    mul-float v20, v0, v2

    const v2, 0x3f266666    # 0.65f

    mul-float v21, v14, v2

    invoke-virtual/range {v15 .. v21}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 3280
    const v2, 0x3f51eb85    # 0.82f

    mul-float/2addr v2, v0

    const v4, 0x3e8f5c29    # 0.28f

    mul-float/2addr v4, v14

    invoke-virtual {v12, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3281
    const v2, 0x3f3851ec    # 0.72f

    mul-float/2addr v2, v0

    const v4, 0x3ee147ae    # 0.44f

    mul-float/2addr v4, v14

    invoke-virtual {v12, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 3282
    const v2, 0x3f30a3d7    # 0.69f

    mul-float/2addr v2, v0

    const v4, 0x3e2e147b    # 0.17f

    mul-float/2addr v4, v14

    mul-float/2addr v1, v0

    invoke-virtual {v12, v2, v4, v1, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 3283
    new-instance v1, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    move-object v15, v1

    .line 3284
    .local v15, "paint":Landroid/graphics/Paint;
    move-object/from16 v11, p0

    iget-wide v1, v11, Lexplorer/YearKt$StreakChip$4$2$1;->$tint:J

    invoke-static {v1, v2}, Landroidx/compose/ui/graphics/ColorKt;->toArgb-8_81llA(J)I

    move-result v1

    invoke-virtual {v15, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3285
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v1

    invoke-interface {v1}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v1

    invoke-static {v1}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v1

    invoke-virtual {v1, v12, v15}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 3286
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v16

    const/16 v22, 0xe

    const/16 v23, 0x0

    const v18, 0x3f4ccccd    # 0.8f

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v16 .. v23}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v2

    const v1, 0x3e23d70a    # 0.16f

    mul-float v4, v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, v0

    .local v1, "x$iv":F
    const v5, 0x3f3d70a4    # 0.74f

    mul-float/2addr v5, v14

    .local v5, "y$iv":F
    const/4 v7, 0x0

    .line 5563
    .local v7, "$i$f$Offset":I
    const/4 v10, 0x0

    .line 5564
    .local v10, "$i$f$packFloats":I
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5565
    .local v8, "v1$iv$iv":J
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    move/from16 v19, v0

    move/from16 v20, v1

    .end local v0    # "w":F
    .end local v1    # "x$iv":F
    .local v19, "w":F
    .local v20, "x$iv":F
    int-to-long v0, v6

    .line 5566
    .local v0, "v2$iv$iv":J
    const/16 v6, 0x20

    shl-long v21, v8, v6

    const-wide v16, 0xffffffffL

    and-long v16, v0, v16

    or-long v0, v21, v16

    .line 5563
    .end local v0    # "v2$iv$iv":J
    .end local v8    # "v1$iv$iv":J
    .end local v10    # "$i$f$packFloats":I
    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v5

    .line 3286
    .end local v5    # "y$iv":F
    .end local v7    # "$i$f$Offset":I
    .end local v20    # "x$iv":F
    const/16 v0, 0x78

    const/16 v16, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p1

    move v11, v0

    move-object v0, v12

    .end local v12    # "flame":Landroid/graphics/Path;
    .local v0, "flame":Landroid/graphics/Path;
    move-object/from16 v12, v16

    invoke-static/range {v1 .. v12}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 3287
    return-void
.end method
