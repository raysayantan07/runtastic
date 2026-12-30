.class final Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4;->invoke$glideTicket(Landroidx/compose/ui/Modifier;Ljava/util/List;Landroidx/compose/animation/core/Animatable;ZFI)Landroidx/compose/ui/Modifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$glideTicket$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Dp.kt\nandroidx/compose/ui/unit/DpKt\n*L\n1#1,5557:1\n61#2:5558\n57#2:5561\n70#3:5559\n60#3:5562\n22#4:5560\n22#4:5563\n113#5:5564\n113#5:5565\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$glideTicket$1\n*L\n1965#1:5558\n1972#1:5561\n1965#1:5559\n1972#1:5562\n1965#1:5560\n1972#1:5563\n1972#1:5564\n1973#1:5565\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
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
.field final synthetic $fold:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $index:I

.field final synthetic $inset:F

.field final synthetic $mirrorWeek:Z

.field final synthetic $tickets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;ILandroidx/compose/animation/core/Animatable;ZF)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;>;I",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;ZF)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->$tickets:Ljava/util/List;

    iput p2, p0, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->$index:I

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->$fold:Landroidx/compose/animation/core/Animatable;

    iput-boolean p4, p0, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->$mirrorWeek:Z

    iput p5, p0, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->$inset:F

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1961
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V
    .locals 18
    .param p1, "$this$graphicsLayer"    # Landroidx/compose/ui/graphics/GraphicsLayerScope;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "$this$graphicsLayer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1962
    iget-object v2, v0, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->$tickets:Ljava/util/List;

    iget v3, v0, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->$index:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/compose/animation/core/Animatable;

    .line 1963
    .local v2, "motion":Landroidx/compose/animation/core/Animatable;
    invoke-virtual {v2}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->floatValue()F

    move-result v3
    invoke-static {v3}, Lexplorer/FooterDrag;->weekly(F)F
    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float v3, v4, v3

    .line 1964
    .local v3, "gap":F
    iget v5, v0, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->$index:I

    const/4 v6, 0x0

    const/high16 v7, 0x40400000    # 3.0f

    if-nez v5, :cond_0

    .line 1965
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v8

    .local v8, "arg0$iv":J
    const/4 v5, 0x0

    .line 5558
    .local v5, "$i$f$getHeight-impl":I
    move-wide v10, v8

    .local v10, "value$iv$iv":J
    const/4 v12, 0x0

    .line 5559
    .local v12, "$i$f$unpackFloat2":I
    const-wide v13, 0xffffffffL

    and-long/2addr v13, v10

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
    .end local v10    # "value$iv$iv":J
    .end local v12    # "$i$f$unpackFloat2":I
    nop

    .line 1965
    .end local v5    # "$i$f$getHeight-impl":I
    .end local v8    # "arg0$iv":J
    neg-float v5, v13

    const v8, 0x3faccccd    # 1.35f

    mul-float/2addr v8, v3

    # Header follows its Training spring without extra heat-map displacement.
    mul-float/2addr v5, v8

    invoke-interface {v1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 1966
    const v5, 0x3d8f5c29    # 0.07f

    mul-float/2addr v5, v3

    add-float/2addr v5, v4

    invoke-interface {v1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 1967
    const v5, 0x3df5c28f    # 0.12f

    mul-float/2addr v5, v3

    sub-float v5, v4, v5

    invoke-interface {v1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 1968
    invoke-virtual {v2}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5
    invoke-static {v5}, Lexplorer/FooterDrag;->weekly(F)F
    move-result v5

    mul-float/2addr v5, v7

    invoke-static {v5, v6, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    invoke-interface {v1, v4}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setAlpha(F)V

    .line 1969
    return-void

    .line 1971
    :cond_0
    iget-boolean v5, v0, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->$mirrorWeek:Z

    if-eqz v5, :cond_1

    move v5, v4

    goto :goto_0

    :cond_1
    const/high16 v5, -0x40800000    # -1.0f

    .line 1972
    .local v5, "direction":F
    :goto_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v9

    .local v9, "arg0$iv":J
    const/4 v11, 0x0

    .line 5561
    .local v11, "$i$f$getWidth-impl":I
    move-wide v12, v9

    .local v12, "value$iv$iv":J
    const/4 v14, 0x0

    .line 5562
    .local v14, "$i$f$unpackFloat1":I
    const/16 v15, 0x20

    move-wide/from16 v16, v9

    .end local v9    # "arg0$iv":J
    .local v16, "arg0$iv":J
    shr-long v8, v12, v15

    long-to-int v8, v8

    .local v8, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5563
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    .line 5562
    .end local v8    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v12    # "value$iv$iv":J
    .end local v14    # "$i$f$unpackFloat1":I
    nop

    .line 1972
    .end local v11    # "$i$f$getWidth-impl":I
    .end local v16    # "arg0$iv":J
    const v9, 0x3f947ae1    # 1.16f

    mul-float/2addr v8, v9

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v9

    .local v9, "arg0$iv":J
    const/4 v11, 0x0

    .line 5561
    .restart local v11    # "$i$f$getWidth-impl":I
    move-wide v12, v9

    .restart local v12    # "value$iv$iv":J
    const/4 v14, 0x0

    .line 5562
    .restart local v14    # "$i$f$unpackFloat1":I
    shr-long v6, v12, v15

    long-to-int v6, v6

    .local v6, "bits$iv$iv$iv":I
    const/4 v7, 0x0

    .line 5563
    .local v7, "$i$f$floatFromBits":I
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 5562
    .end local v6    # "bits$iv$iv$iv":I
    .end local v7    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v12    # "value$iv$iv":J
    .end local v14    # "$i$f$unpackFloat1":I
    nop

    .line 1972
    .end local v9    # "arg0$iv":J
    .end local v11    # "$i$f$getWidth-impl":I
    iget v7, v0, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->$inset:F

    invoke-interface {v1, v7}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v7

    add-float/2addr v6, v7

    const/16 v7, 0xa

    .local v7, "$this$dp$iv":I
    const/4 v9, 0x0

    .line 5564
    .local v9, "$i$f$getDp":I
    int-to-float v10, v7

    invoke-static {v10}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v7

    .line 1972
    .end local v7    # "$this$dp$iv":I
    .end local v9    # "$i$f$getDp":I
    invoke-interface {v1, v7}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v7

    add-float/2addr v6, v7

    invoke-static {v8, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    mul-float/2addr v6, v5

    mul-float/2addr v6, v3

    invoke-interface {v1, v6}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationX(F)V

    .line 1973
    iget v6, v0, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->$index:I

    int-to-float v6, v6

    const/high16 v7, 0x40600000    # 3.5f

    sub-float/2addr v6, v7

    const/4 v7, 0x5

    .restart local v7    # "$this$dp$iv":I
    const/4 v8, 0x0

    .line 5565
    .local v8, "$i$f$getDp":I
    int-to-float v9, v7

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v7

    .line 1973
    .end local v7    # "$this$dp$iv":I
    .end local v8    # "$i$f$getDp":I
    invoke-interface {v1, v7}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v7

    mul-float/2addr v6, v7

    mul-float/2addr v6, v3

    invoke-interface {v1, v6}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 1974
    iget v6, v0, Lexplorer/YearKt$WeeklyPlan$4$glideTicket$1;->$index:I

    rem-int/lit8 v6, v6, 0x2

    if-nez v6, :cond_2

    move v8, v4

    goto :goto_1

    :cond_2
    const/high16 v8, -0x40800000    # -1.0f

    :goto_1
    move v6, v8

    .line 1975
    .local v6, "lean":F
    neg-float v7, v5

    mul-float/2addr v7, v6

    const/high16 v8, 0x40800000    # 4.0f

    mul-float/2addr v8, v3

    invoke-virtual {v2}, Landroidx/compose/animation/core/Animatable;->getVelocity()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->floatValue()F

    move-result v9

    const/high16 v10, -0x3f000000    # -8.0f

    const/high16 v11, 0x41000000    # 8.0f

    invoke-static {v9, v10, v11}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v9

    const v10, 0x3ee66666    # 0.45f

    mul-float/2addr v9, v10

    add-float/2addr v8, v9

    mul-float/2addr v7, v8

    invoke-interface {v1, v7}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationZ(F)V

    .line 1976
    invoke-virtual {v2}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->floatValue()F

    move-result v7
    invoke-static {v7}, Lexplorer/FooterDrag;->weekly(F)F
    move-result v7

    const/high16 v8, 0x40400000    # 3.0f

    mul-float/2addr v7, v8

    const/4 v8, 0x0

    invoke-static {v7, v8, v4}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    invoke-interface {v1, v4}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setAlpha(F)V

    .line 1977
    return-void
.end method
