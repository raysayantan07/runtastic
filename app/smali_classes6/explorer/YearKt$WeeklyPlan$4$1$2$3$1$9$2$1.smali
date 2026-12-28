.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4$1$2;->invoke(Landroidx/compose/foundation/pager/PagerScope;ILandroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5561\n60#3:5559\n70#3:5562\n22#4:5560\n22#4:5563\n118#5:5564\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1\n*L\n2297#1:5558\n2298#1:5561\n2297#1:5559\n2298#1:5562\n2297#1:5560\n2298#1:5563\n2300#1:5564\n*E\n"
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
.field final synthetic $charge$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $corePull$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $corners:[F

.field final synthetic $filters:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/PorterDuffColorFilter;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $lens:Landroid/graphics/Paint;

.field final synthetic $perspective:Landroid/graphics/Matrix;

.field final synthetic $target:[F


# direct methods
.method constructor <init>([F[FLandroid/graphics/Matrix;Landroid/graphics/Paint;Ljava/util/List;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableFloatState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([F[F",
            "Landroid/graphics/Matrix;",
            "Landroid/graphics/Paint;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/PorterDuffColorFilter;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$corners:[F

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$target:[F

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$perspective:Landroid/graphics/Matrix;

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$lens:Landroid/graphics/Paint;

    iput-object p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$filters:Ljava/util/List;

    iput-object p6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$corePull$delegate:Landroidx/compose/runtime/State;

    iput-object p7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2292
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->invoke(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;)V
    .locals 27
    .param p1, "$this$drawWithContent"    # Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "$this$drawWithContent"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2293
    iget-object v2, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$corePull$delegate:Landroidx/compose/runtime/State;

    invoke-static {v2}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$39(Landroidx/compose/runtime/State;)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v2

    .line 2294
    .local v2, "amount":F
    const v4, 0x3ccccccd    # 0.025f

    cmpg-float v4, v2, v4

    if-gez v4, :cond_0

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    goto/16 :goto_6

    .line 2295
    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;

    move-result-object v4

    invoke-interface {v4}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;

    move-result-object v4

    invoke-static {v4}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;

    move-result-object v4

    .line 2297
    .local v4, "c":Landroid/graphics/Canvas;
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .local v5, "arg0$iv":J
    const/4 v7, 0x0

    .line 5558
    .local v7, "$i$f$getWidth-impl":I
    move-wide v8, v5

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

    .line 2297
    .end local v5    # "arg0$iv":J
    .end local v7    # "$i$f$getWidth-impl":I
    move v12, v11

    .line 2298
    .local v12, "w":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .restart local v5    # "arg0$iv":J
    const/4 v7, 0x0

    .line 5561
    .local v7, "$i$f$getHeight-impl":I
    move-wide v8, v5

    .restart local v8    # "value$iv$iv":J
    const/4 v10, 0x0

    .line 5562
    .local v10, "$i$f$unpackFloat2":I
    const-wide v13, 0xffffffffL

    and-long/2addr v13, v8

    long-to-int v11, v13

    .restart local v11    # "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5563
    .local v13, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5562
    .end local v11    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v8    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat2":I
    nop

    .line 2298
    .end local v5    # "arg0$iv":J
    .end local v7    # "$i$f$getHeight-impl":I
    move v13, v11

    .line 2299
    .local v13, "h":F
    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v5}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$28(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v5

    const v6, 0x3ec28f5c    # 0.38f

    mul-float/2addr v5, v6

    const v6, 0x3f1eb852    # 0.62f

    add-float/2addr v5, v6

    mul-float v14, v2, v5

    .line 2300
    .local v14, "depth":F
    const-wide v5, 0x4012666666666666L    # 4.6

    .local v5, "$this$dp$iv":D
    const/4 v7, 0x0

    .line 5564
    .local v7, "$i$f$getDp":I
    double-to-float v8, v5

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 2300
    .end local v5    # "$this$dp$iv":D
    .end local v7    # "$i$f$getDp":I
    invoke-interface {v1, v5}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->toPx-0680j_4(F)F

    move-result v5

    const v6, 0x3db43958    # 0.088f

    mul-float/2addr v6, v13

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    mul-float v15, v14, v5

    .line 2301
    .local v15, "r":F
    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$corners:[F

    const/4 v11, 0x2

    aput v12, v5, v11

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$corners:[F

    const/16 v16, 0x4

    aput v12, v5, v16

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$corners:[F

    const/4 v10, 0x5

    aput v13, v5, v10

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$corners:[F

    const/16 v17, 0x7

    aput v13, v5, v17

    .line 2303
    const/4 v5, 0x0

    move v9, v5

    .local v9, "n":I
    :goto_0
    const/16 v5, 0x8

    if-ge v9, v5, :cond_2

    .line 2304
    const/16 v18, 0x0

    packed-switch v9, :pswitch_data_0

    .line 2309
    move/from16 v5, v18

    goto :goto_1

    .line 2308
    :pswitch_0
    const v5, 0x3f051eb8    # 0.52f

    goto :goto_1

    .line 2307
    :pswitch_1
    const v5, -0x40fae148    # -0.52f

    goto :goto_1

    .line 2306
    :pswitch_2
    move v5, v3

    goto :goto_1

    .line 2305
    :pswitch_3
    const/high16 v5, -0x40800000    # -1.0f

    .line 2304
    :goto_1
    move/from16 v19, v5

    .line 2311
    .local v19, "band":F
    mul-float v5, v12, v14

    const v6, 0x3c449ba6    # 0.012f

    mul-float v6, v6, v19

    const v7, 0x3da5e354    # 0.081f

    add-float/2addr v6, v7

    mul-float v20, v5, v6

    .line 2312
    .local v20, "inset":F
    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$target:[F

    aput v12, v5, v11

    .line 2313
    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$target:[F

    sub-float v6, v12, v20

    aput v6, v5, v16

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$target:[F

    aput v13, v5, v10

    .line 2314
    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$target:[F

    const/4 v6, 0x6

    aput v20, v5, v6

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$target:[F

    aput v13, v5, v17

    .line 2315
    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$perspective:Landroid/graphics/Matrix;

    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$corners:[F

    iget-object v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$target:[F

    const/16 v25, 0x0

    const/16 v26, 0x4

    const/16 v23, 0x0

    move-object/from16 v21, v5

    move-object/from16 v22, v6

    move-object/from16 v24, v7

    invoke-virtual/range {v21 .. v26}, Landroid/graphics/Matrix;->setPolyToPoly([FI[FII)Z

    .line 2316
    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$lens:Landroid/graphics/Paint;

    if-ge v9, v10, :cond_1

    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$filters:Ljava/util/List;

    invoke-interface {v6, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/ColorFilter;

    goto :goto_2

    :cond_1
    const/4 v6, 0x0

    :goto_2
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 2317
    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$lens:Landroid/graphics/Paint;

    packed-switch v9, :pswitch_data_1

    .line 2321
    const/16 v6, 0xc0

    int-to-float v6, v6

    mul-float/2addr v6, v2

    float-to-int v6, v6

    goto :goto_3

    .line 2318
    :pswitch_4
    const/16 v6, 0xa4

    int-to-float v6, v6

    mul-float/2addr v6, v2

    float-to-int v6, v6

    rsub-int v6, v6, 0xff

    goto :goto_3

    .line 2319
    :pswitch_5
    const/16 v6, 0x2d

    int-to-float v6, v6

    mul-float/2addr v6, v2

    float-to-int v6, v6

    goto :goto_3

    .line 2320
    :pswitch_6
    const/16 v6, 0x76

    int-to-float v6, v6

    mul-float/2addr v6, v2

    float-to-int v6, v6

    .line 2317
    :goto_3
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 2323
    const/4 v5, -0x2

    int-to-float v5, v5

    mul-float v6, v5, v15

    mul-float v7, v5, v15

    int-to-float v5, v11

    mul-float v8, v5, v15

    add-float/2addr v8, v12

    mul-float/2addr v5, v15

    add-float v21, v13, v5

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$lens:Landroid/graphics/Paint;

    const/16 v22, 0x1f

    move-object/from16 v23, v5

    move-object v5, v4

    move/from16 v24, v9

    .end local v9    # "n":I
    .local v24, "n":I
    move/from16 v9, v21

    move/from16 v21, v10

    move-object/from16 v10, v23

    move/from16 v23, v11

    move/from16 v11, v22

    invoke-virtual/range {v5 .. v11}, Landroid/graphics/Canvas;->saveLayer(FFFFLandroid/graphics/Paint;I)I

    move-result v5

    .line 2324
    .local v5, "save":I
    packed-switch v24, :pswitch_data_2

    goto :goto_5

    :pswitch_7
    const v6, 0x3e4ccccd    # 0.2f

    goto :goto_4

    :pswitch_8
    const v6, -0x41b33333    # -0.2f

    :goto_4
    mul-float v18, v15, v6

    :goto_5
    move/from16 v6, v18

    mul-float v7, v19, v15

    invoke-virtual {v4, v6, v7}, Landroid/graphics/Canvas;->translate(FF)V

    .line 2325
    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$2$1;->$perspective:Landroid/graphics/Matrix;

    invoke-virtual {v4, v6}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 2326
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V

    .line 2327
    invoke-virtual {v4, v5}, Landroid/graphics/Canvas;->restoreToCount(I)V

    .line 2303
    .end local v5    # "save":I
    .end local v19    # "band":F
    .end local v20    # "inset":F
    add-int/lit8 v9, v24, 0x1

    move/from16 v10, v21

    move/from16 v11, v23

    .end local v24    # "n":I
    .restart local v9    # "n":I
    goto/16 :goto_0

    :cond_2
    move/from16 v24, v9

    .line 2330
    .end local v4    # "c":Landroid/graphics/Canvas;
    .end local v9    # "n":I
    .end local v12    # "w":F
    .end local v13    # "h":F
    .end local v14    # "depth":F
    .end local v15    # "r":F
    :goto_6
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x4
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x5
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method
