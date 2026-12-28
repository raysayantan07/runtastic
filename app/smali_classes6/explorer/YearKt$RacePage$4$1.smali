.class final Lexplorer/YearKt$RacePage$4$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RacePage(Lexplorer/RaceBook;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RacePage$4$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n57#2:5563\n61#2:5566\n57#2:5568\n61#2:5571\n57#2:5573\n61#2:5576\n57#2:5578\n61#2:5581\n60#3:5559\n70#3:5562\n60#3:5564\n70#3:5567\n60#3:5569\n70#3:5572\n60#3:5574\n70#3:5577\n60#3:5579\n70#3:5582\n22#4:5560\n22#4:5565\n22#4:5570\n22#4:5575\n22#4:5580\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$RacePage$4$1\n*L\n4286#1:5558\n4286#1:5561\n4287#1:5563\n4287#1:5566\n4288#1:5568\n4288#1:5571\n4291#1:5573\n4291#1:5576\n4294#1:5578\n4294#1:5581\n4286#1:5559\n4286#1:5562\n4287#1:5564\n4287#1:5567\n4288#1:5569\n4288#1:5572\n4291#1:5574\n4291#1:5577\n4294#1:5579\n4294#1:5582\n4286#1:5560\n4287#1:5565\n4288#1:5570\n4291#1:5575\n4294#1:5580\n*E\n"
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
.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $burst:Lexplorer/RaceBurst;

.field final synthetic $face:Landroid/graphics/Bitmap;

.field final synthetic $fromCard:Z

.field final synthetic $reveal:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/compose/animation/core/Animatable;ZLandroid/graphics/Bitmap;Lexplorer/RaceBurst;Lexplorer/RaceBook;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;Z",
            "Landroid/graphics/Bitmap;",
            "Lexplorer/RaceBurst;",
            "Lexplorer/RaceBook;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RacePage$4$1;->$reveal:Landroidx/compose/animation/core/Animatable;

    iput-boolean p2, p0, Lexplorer/YearKt$RacePage$4$1;->$fromCard:Z

    iput-object p3, p0, Lexplorer/YearKt$RacePage$4$1;->$face:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lexplorer/YearKt$RacePage$4$1;->$burst:Lexplorer/RaceBurst;

    iput-object p5, p0, Lexplorer/YearKt$RacePage$4$1;->$book:Lexplorer/RaceBook;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4280
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$RacePage$4$1;->invoke(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V
    .locals 21
    .param p1, "$this$drawWithContent"    # Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "$this$drawWithContent"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4281
    iget-object v2, v0, Lexplorer/YearKt$RacePage$4$1;->$reveal:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v2}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->floatValue()F

    move-result v2

    .line 4282
    .local v2, "phase":F
    iget-boolean v3, v0, Lexplorer/YearKt$RacePage$4$1;->$fromCard:Z

    if-eqz v3, :cond_4

    iget-object v3, v0, Lexplorer/YearKt$RacePage$4$1;->$face:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_4

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_0

    move v14, v2

    goto/16 :goto_0

    .line 4283
    :cond_0
    const v3, 0x3eca3d71    # 0.395f

    cmpl-float v3, v2, v3

    if-ltz v3, :cond_3

    .line 4284
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v3

    invoke-interface {v3}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v3

    invoke-static {v3}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v10

    .line 4285
    .local v10, "c":Landroid/graphics/Canvas;
    const v3, 0x3f2b851f    # 0.67f

    sub-float v3, v2, v3

    const v4, 0x3ea8f5c3    # 0.33f

    div-float/2addr v3, v4

    invoke-static {v3}, Lexplorer/YearKt;->access$glassEase(F)F

    move-result v11

    .line 4286
    .local v11, "spread":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0$iv":J
    const/4 v5, 0x0

    .line 5558
    .local v5, "$i$f$getWidth-impl":I
    move-wide v6, v3

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5559
    .local v8, "$i$f$unpackFloat1":I
    const/16 v9, 0x20

    shr-long v12, v6, v9

    long-to-int v12, v12

    .local v12, "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5560
    .local v13, "$i$f$floatFromBits":I
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 5559
    .end local v12    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat1":I
    nop

    .line 4286
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getWidth-impl":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .restart local v3    # "arg0$iv":J
    const/4 v5, 0x0

    .line 5561
    .local v5, "$i$f$getHeight-impl":I
    move-wide v6, v3

    .restart local v6    # "value$iv$iv":J
    const/4 v8, 0x0

    .line 5562
    .local v8, "$i$f$unpackFloat2":I
    const-wide v13, 0xffffffffL

    move-object v15, v10

    .end local v10    # "c":Landroid/graphics/Canvas;
    .local v15, "c":Landroid/graphics/Canvas;
    and-long v9, v6, v13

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

    .line 4286
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    float-to-double v3, v12

    float-to-double v5, v9

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    double-to-float v3, v3

    const v4, 0x3f0a3d71    # 0.54f

    mul-float/2addr v3, v4

    mul-float v10, v3, v11

    .line 4287
    .local v10, "radius":F
    iget-object v3, v0, Lexplorer/YearKt$RacePage$4$1;->$burst:Lexplorer/RaceBurst;

    iget-object v5, v0, Lexplorer/YearKt$RacePage$4$1;->$face:Landroid/graphics/Bitmap;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .local v6, "arg0$iv":J
    const/4 v4, 0x0

    .line 5563
    .local v4, "$i$f$getWidth-impl":I
    move-wide v8, v6

    .local v8, "value$iv$iv":J
    const/4 v12, 0x0

    .line 5564
    .local v12, "$i$f$unpackFloat1":I
    const/16 v16, 0x20

    shr-long v13, v8, v16

    long-to-int v13, v13

    .local v13, "bits$iv$iv$iv":I
    const/4 v14, 0x0

    .line 5565
    .local v14, "$i$f$floatFromBits":I
    invoke-static {v13}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v13

    .line 5564
    .end local v13    # "bits$iv$iv$iv":I
    .end local v14    # "$i$f$floatFromBits":I
    nop

    .line 5563
    .end local v8    # "value$iv$iv":J
    .end local v12    # "$i$f$unpackFloat1":I
    nop

    .line 4287
    .end local v4    # "$i$f$getWidth-impl":I
    .end local v6    # "arg0$iv":J
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .restart local v6    # "arg0$iv":J
    const/4 v4, 0x0

    .line 5566
    .local v4, "$i$f$getHeight-impl":I
    move-wide v8, v6

    .restart local v8    # "value$iv$iv":J
    const/4 v12, 0x0

    .line 5567
    .local v12, "$i$f$unpackFloat2":I
    move-wide/from16 v19, v6

    const-wide v17, 0xffffffffL

    .end local v6    # "arg0$iv":J
    .local v19, "arg0$iv":J
    and-long v6, v8, v17

    long-to-int v6, v6

    .local v6, "bits$iv$iv$iv":I
    const/4 v7, 0x0

    .line 5565
    .local v7, "$i$f$floatFromBits":I
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5567
    .end local v6    # "bits$iv$iv$iv":I
    .end local v7    # "$i$f$floatFromBits":I
    nop

    .line 5566
    .end local v8    # "value$iv$iv":J
    .end local v12    # "$i$f$unpackFloat2":I
    nop

    .line 4287
    .end local v4    # "$i$f$getHeight-impl":I
    .end local v19    # "arg0$iv":J
    move-object v4, v15

    move v6, v13

    move v8, v2

    invoke-virtual/range {v3 .. v8}, Lexplorer/RaceBurst;->cover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFF)V

    .line 4288
    iget-object v3, v0, Lexplorer/YearKt$RacePage$4$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v3}, Lexplorer/RaceBook;->getOpening()Z

    move-result v3

    if-eqz v3, :cond_1

    move-object v3, v1

    check-cast v3, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    .local v4, "arg0$iv":J
    const/4 v6, 0x0

    .line 5568
    .local v6, "$i$f$getWidth-impl":I
    move-wide v7, v4

    .local v7, "value$iv$iv":J
    const/4 v9, 0x0

    .line 5569
    .local v9, "$i$f$unpackFloat1":I
    const/16 v12, 0x20

    shr-long v13, v7, v12

    long-to-int v12, v13

    .local v12, "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5570
    .local v13, "$i$f$floatFromBits":I
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 5569
    .end local v12    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5568
    .end local v7    # "value$iv$iv":J
    .end local v9    # "$i$f$unpackFloat1":I
    nop

    .line 4288
    .end local v4    # "arg0$iv":J
    .end local v6    # "$i$f$getWidth-impl":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    .restart local v4    # "arg0$iv":J
    const/4 v6, 0x0

    .line 5571
    .local v6, "$i$f$getHeight-impl":I
    move-wide v7, v4

    .restart local v7    # "value$iv$iv":J
    const/4 v9, 0x0

    .line 5572
    .local v9, "$i$f$unpackFloat2":I
    move-wide/from16 v19, v4

    const-wide v13, 0xffffffffL

    .end local v4    # "arg0$iv":J
    .restart local v19    # "arg0$iv":J
    and-long v4, v7, v13

    long-to-int v4, v4

    .local v4, "bits$iv$iv$iv":I
    const/4 v5, 0x0

    .line 5570
    .local v5, "$i$f$floatFromBits":I
    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 5572
    .end local v4    # "bits$iv$iv$iv":I
    .end local v5    # "$i$f$floatFromBits":I
    nop

    .line 5571
    .end local v7    # "value$iv$iv":J
    .end local v9    # "$i$f$unpackFloat2":I
    nop

    .line 4288
    .end local v6    # "$i$f$getHeight-impl":I
    .end local v19    # "arg0$iv":J
    invoke-static {v3, v12, v4, v2}, Lexplorer/YearKt;->access$raceWave(Landroidx/compose/ui/graphics/drawscope/DrawScope;FFF)V

    .line 4289
    :cond_1
    const/4 v3, 0x0

    cmpl-float v3, v10, v3

    if-lez v3, :cond_2

    .line 4290
    invoke-virtual {v15}, Landroid/graphics/Canvas;->save()I

    .line 4291
    iget-object v3, v0, Lexplorer/YearKt$RacePage$4$1;->$burst:Lexplorer/RaceBurst;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    .local v4, "arg0$iv":J
    const/4 v6, 0x0

    .line 5573
    .local v6, "$i$f$getWidth-impl":I
    move-wide v7, v4

    .restart local v7    # "value$iv$iv":J
    const/4 v9, 0x0

    .line 5574
    .local v9, "$i$f$unpackFloat1":I
    const/16 v12, 0x20

    shr-long v13, v7, v12

    long-to-int v12, v13

    .restart local v12    # "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5575
    .restart local v13    # "$i$f$floatFromBits":I
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 5574
    .end local v12    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5573
    .end local v7    # "value$iv$iv":J
    .end local v9    # "$i$f$unpackFloat1":I
    nop

    .line 4291
    .end local v4    # "arg0$iv":J
    .end local v6    # "$i$f$getWidth-impl":I
    const/4 v4, 0x2

    int-to-float v4, v4

    div-float/2addr v12, v4

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .local v5, "arg0$iv":J
    const/4 v7, 0x0

    .line 5576
    .local v7, "$i$f$getHeight-impl":I
    move-wide v8, v5

    .restart local v8    # "value$iv$iv":J
    const/4 v13, 0x0

    .line 5577
    .local v13, "$i$f$unpackFloat2":I
    move v14, v2

    const-wide v17, 0xffffffffL

    .end local v2    # "phase":F
    .local v14, "phase":F
    and-long v1, v8, v17

    long-to-int v1, v1

    .local v1, "bits$iv$iv$iv":I
    const/4 v2, 0x0

    .line 5575
    .local v2, "$i$f$floatFromBits":I
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 5577
    .end local v1    # "bits$iv$iv$iv":I
    .end local v2    # "$i$f$floatFromBits":I
    nop

    .line 5576
    .end local v8    # "value$iv$iv":J
    .end local v13    # "$i$f$unpackFloat2":I
    nop

    .line 4291
    .end local v5    # "arg0$iv":J
    .end local v7    # "$i$f$getHeight-impl":I
    div-float/2addr v1, v4

    invoke-virtual {v3, v12, v1, v10}, Lexplorer/RaceBurst;->window(FFF)Landroid/graphics/Path;

    move-result-object v1

    move-object v2, v15

    .end local v15    # "c":Landroid/graphics/Canvas;
    .local v2, "c":Landroid/graphics/Canvas;
    invoke-virtual {v2, v1}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 4292
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    .line 4293
    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V

    .line 4294
    iget-object v1, v0, Lexplorer/YearKt$RacePage$4$1;->$burst:Lexplorer/RaceBurst;

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .restart local v5    # "arg0$iv":J
    const/4 v3, 0x0

    .line 5578
    .local v3, "$i$f$getWidth-impl":I
    move-wide v7, v5

    .local v7, "value$iv$iv":J
    const/4 v9, 0x0

    .line 5579
    .restart local v9    # "$i$f$unpackFloat1":I
    const/16 v12, 0x20

    shr-long v12, v7, v12

    long-to-int v12, v12

    .restart local v12    # "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5580
    .local v13, "$i$f$floatFromBits":I
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 5579
    .end local v12    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5578
    .end local v7    # "value$iv$iv":J
    .end local v9    # "$i$f$unpackFloat1":I
    nop

    .line 4294
    .end local v3    # "$i$f$getWidth-impl":I
    .end local v5    # "arg0$iv":J
    div-float v6, v12, v4

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v7

    .local v7, "arg0$iv":J
    const/4 v3, 0x0

    .line 5581
    .local v3, "$i$f$getHeight-impl":I
    move-wide v12, v7

    .local v12, "value$iv$iv":J
    const/4 v5, 0x0

    .line 5582
    .local v5, "$i$f$unpackFloat2":I
    move-wide/from16 v17, v7

    const-wide v15, 0xffffffffL

    .end local v7    # "arg0$iv":J
    .local v17, "arg0$iv":J
    and-long v7, v12, v15

    long-to-int v7, v7

    .local v7, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5580
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5582
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5581
    .end local v5    # "$i$f$unpackFloat2":I
    .end local v12    # "value$iv$iv":J
    nop

    .line 4294
    .end local v3    # "$i$f$getHeight-impl":I
    .end local v17    # "arg0$iv":J
    div-float/2addr v7, v4

    move-object v4, v1

    move-object v5, v2

    move v8, v10

    move v9, v11

    invoke-virtual/range {v4 .. v9}, Lexplorer/RaceBurst;->front(Landroid/graphics/Canvas;FFFF)V

    goto :goto_1

    .line 4289
    .end local v14    # "phase":F
    .local v2, "phase":F
    .restart local v15    # "c":Landroid/graphics/Canvas;
    :cond_2
    move v14, v2

    move-object v2, v15

    .end local v15    # "c":Landroid/graphics/Canvas;
    .local v2, "c":Landroid/graphics/Canvas;
    .restart local v14    # "phase":F
    goto :goto_1

    .line 4283
    .end local v10    # "radius":F
    .end local v11    # "spread":F
    .end local v14    # "phase":F
    .local v2, "phase":F
    :cond_3
    move v14, v2

    .end local v2    # "phase":F
    .restart local v14    # "phase":F
    goto :goto_1

    .line 4282
    .end local v14    # "phase":F
    .restart local v2    # "phase":F
    :cond_4
    move v14, v2

    .end local v2    # "phase":F
    .restart local v14    # "phase":F
    :goto_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    .line 4297
    :goto_1
    return-void
.end method
