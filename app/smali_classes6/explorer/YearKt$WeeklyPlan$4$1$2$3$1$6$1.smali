.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;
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
        "Landroidx/compose/ui/graphics/GraphicsLayerScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,5557:1\n113#2:5558\n113#2:5559\n113#2:5565\n113#2:5566\n61#3:5560\n57#3:5563\n70#4:5561\n60#4:5564\n22#5:5562\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1\n*L\n2183#1:5558\n2185#1:5559\n2188#1:5565\n2194#1:5566\n2187#1:5560\n2187#1:5563\n2187#1:5561\n2187#1:5564\n2187#1:5562\n*E\n"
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
.field final synthetic $compression$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $current:Z

.field final synthetic $i:I

.field final synthetic $lag$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $lift$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $push$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $radius:Landroidx/compose/foundation/shape/RoundedCornerShape;

.field final synthetic $squeeze:F

.field final synthetic $wiggle:Landroidx/compose/animation/core/Animatable;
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
.method constructor <init>(IFZLandroidx/compose/animation/core/Animatable;Landroidx/compose/foundation/shape/RoundedCornerShape;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;Landroidx/compose/runtime/State;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IFZ",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Landroidx/compose/foundation/shape/RoundedCornerShape;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/runtime/State<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$i:I

    iput p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$squeeze:F

    iput-boolean p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$current:Z

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$wiggle:Landroidx/compose/animation/core/Animatable;

    iput-object p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$radius:Landroidx/compose/foundation/shape/RoundedCornerShape;

    iput-object p6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$push$delegate:Landroidx/compose/runtime/State;

    iput-object p7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$lag$delegate:Landroidx/compose/runtime/State;

    iput-object p8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$compression$delegate:Landroidx/compose/runtime/State;

    iput-object p9, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$lift$delegate:Landroidx/compose/runtime/State;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2177
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V
    .locals 17
    .param p1, "$this$graphicsLayer"    # Landroidx/compose/ui/graphics/GraphicsLayerScope;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "$this$graphicsLayer"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2178
    iget-object v2, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$push$delegate:Landroidx/compose/runtime/State;

    invoke-static {v2}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$35(Landroidx/compose/runtime/State;)F

    move-result v2

    iget-object v3, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$lag$delegate:Landroidx/compose/runtime/State;

    invoke-static {v3}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$36(Landroidx/compose/runtime/State;)F

    move-result v3

    sub-float/2addr v2, v3

    .line 2179
    .local v2, "kick":F
    iget v3, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$i:I

    add-int/lit8 v3, v3, -0x3

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40400000    # 3.0f

    div-float/2addr v3, v4

    .line 2180
    .local v3, "edge":F
    iget-object v4, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$compression$delegate:Landroidx/compose/runtime/State;

    invoke-static {v4}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$4(Landroidx/compose/runtime/State;)F

    move-result v4

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$lift$delegate:Landroidx/compose/runtime/State;

    invoke-static {v5}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$37(Landroidx/compose/runtime/State;)F

    move-result v5

    sub-float/2addr v4, v5

    const/4 v5, 0x0

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const v6, 0x3da1cac1    # 0.079f

    mul-float/2addr v6, v3

    const v7, 0x3cc49ba6    # 0.024f

    add-float/2addr v6, v7

    mul-float/2addr v4, v6

    .line 2181
    .local v4, "taper":F
    const v6, 0x3ccccccd    # 0.025f

    iget v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$squeeze:F

    mul-float/2addr v7, v6

    mul-float/2addr v7, v3

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v7, v6, v7

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$lift$delegate:Landroidx/compose/runtime/State;

    invoke-static {v8}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$37(Landroidx/compose/runtime/State;)F

    move-result v8

    const v9, 0x3d2c0831    # 0.042f

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    sub-float/2addr v7, v4

    invoke-interface {v1, v7}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 2182
    iget-boolean v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$current:Z

    if-eqz v7, :cond_0

    const v7, 0x3f849ba6    # 1.036f

    goto :goto_0

    :cond_0
    move v7, v6

    :goto_0
    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$lift$delegate:Landroidx/compose/runtime/State;

    invoke-static {v8}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$37(Landroidx/compose/runtime/State;)F

    move-result v8

    const v9, 0x3dc28f5c    # 0.095f

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    const v8, 0x3f9d70a4    # 1.23f

    mul-float/2addr v8, v4

    sub-float/2addr v7, v8

    invoke-interface {v1, v7}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 2183
    const/high16 v7, 0x40a00000    # 5.0f

    mul-float/2addr v7, v2

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$wiggle:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v8}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    const/high16 v9, 0x40c00000    # 6.0f

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    const/4 v8, 0x1

    .local v8, "$this$dp$iv":I
    const/4 v9, 0x0

    .line 5558
    .local v9, "$i$f$getDp":I
    int-to-float v10, v8

    invoke-static {v10}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v8

    .line 2183
    .end local v8    # "$this$dp$iv":I
    .end local v9    # "$i$f$getDp":I
    invoke-interface {v1, v8}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v8

    mul-float/2addr v7, v8

    invoke-interface {v1, v7}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationX(F)V

    .line 2184
    iget v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$i:I

    rem-int/lit8 v7, v7, 0x2

    if-nez v7, :cond_1

    const v7, 0x4039999a    # 2.9f

    goto :goto_1

    :cond_1
    const v7, -0x3fc66666    # -2.9f

    :goto_1
    mul-float/2addr v7, v2

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$wiggle:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v8}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8

    const v9, 0x3fb9999a    # 1.45f

    mul-float/2addr v8, v9

    add-float/2addr v7, v8

    invoke-interface {v1, v7}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationZ(F)V

    .line 2185
    iget-object v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$push$delegate:Landroidx/compose/runtime/State;

    invoke-static {v7}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$35(Landroidx/compose/runtime/State;)F

    move-result v7

    const/16 v8, 0x9

    .restart local v8    # "$this$dp$iv":I
    const/4 v9, 0x0

    .line 5559
    .restart local v9    # "$i$f$getDp":I
    int-to-float v10, v8

    invoke-static {v10}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v8

    .line 2185
    .end local v8    # "$this$dp$iv":I
    .end local v9    # "$i$f$getDp":I
    invoke-interface {v1, v8}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v8

    mul-float/2addr v7, v8

    const v8, 0x3f3851ec    # 0.72f

    mul-float/2addr v8, v3

    mul-float/2addr v8, v3

    sub-float v8, v6, v8

    mul-float/2addr v7, v8

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$lift$delegate:Landroidx/compose/runtime/State;

    invoke-static {v8}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$37(Landroidx/compose/runtime/State;)F

    move-result v8

    const/4 v9, 0x3

    .local v9, "$this$dp$iv":I
    const/4 v10, 0x0

    .line 5559
    .local v10, "$i$f$getDp":I
    int-to-float v11, v9

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v9

    .line 2185
    .end local v9    # "$this$dp$iv":I
    .end local v10    # "$i$f$getDp":I
    invoke-interface {v1, v9}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v9

    mul-float/2addr v8, v9

    sub-float/2addr v7, v8

    .line 2187
    .local v7, "travel":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v8

    .local v8, "arg0$iv":J
    const/4 v10, 0x0

    .line 5560
    .local v10, "$i$f$getHeight-impl":I
    move-wide v11, v8

    .local v11, "value$iv$iv":J
    const/4 v13, 0x0

    .line 5561
    .local v13, "$i$f$unpackFloat2":I
    const-wide v14, 0xffffffffL

    and-long/2addr v14, v11

    long-to-int v14, v14

    .local v14, "bits$iv$iv$iv":I
    const/4 v15, 0x0

    .line 5562
    .local v15, "$i$f$floatFromBits":I
    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    .line 5561
    .end local v14    # "bits$iv$iv$iv":I
    .end local v15    # "$i$f$floatFromBits":I
    nop

    .line 5560
    .end local v11    # "value$iv$iv":J
    .end local v13    # "$i$f$unpackFloat2":I
    nop

    .line 2187
    .end local v8    # "arg0$iv":J
    .end local v10    # "$i$f$getHeight-impl":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getScaleY()F

    move-result v8

    sub-float/2addr v8, v6

    mul-float/2addr v14, v8

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

    move-result-wide v8

    .restart local v8    # "arg0$iv":J
    const/4 v6, 0x0

    .line 5563
    .local v6, "$i$f$getWidth-impl":I
    move-wide v10, v8

    .local v10, "value$iv$iv":J
    const/4 v12, 0x0

    .line 5564
    .local v12, "$i$f$unpackFloat1":I
    const/16 v13, 0x20

    move/from16 v16, v6

    .end local v6    # "$i$f$getWidth-impl":I
    .local v16, "$i$f$getWidth-impl":I
    shr-long v5, v10, v13

    long-to-int v5, v5

    .local v5, "bits$iv$iv$iv":I
    const/4 v6, 0x0

    .line 5562
    .local v6, "$i$f$floatFromBits":I
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 5564
    .end local v5    # "bits$iv$iv$iv":I
    .end local v6    # "$i$f$floatFromBits":I
    nop

    .line 5563
    .end local v10    # "value$iv$iv":J
    .end local v12    # "$i$f$unpackFloat1":I
    nop

    .line 2187
    .end local v8    # "arg0$iv":J
    .end local v16    # "$i$f$getWidth-impl":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getScaleX()F

    move-result v6

    mul-float/2addr v5, v6

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getRotationZ()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    mul-float/2addr v5, v6

    const v6, 0x3c8efbb1    # 0.017454f

    mul-float/2addr v5, v6

    add-float/2addr v14, v5

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v14, v5

    .line 2188
    .local v14, "extraY":F
    const/4 v5, 0x2

    .local v5, "$this$dp$iv":I
    const/4 v6, 0x0

    .line 5565
    .local v6, "$i$f$getDp":I
    int-to-float v8, v5

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v5

    .line 2188
    .end local v5    # "$this$dp$iv":I
    .end local v6    # "$i$f$getDp":I
    invoke-interface {v1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v5

    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$compression$delegate:Landroidx/compose/runtime/State;

    invoke-static {v6}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$4(Landroidx/compose/runtime/State;)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    mul-float/2addr v5, v6

    add-float/2addr v5, v14

    .line 2189
    .local v5, "clearance":F
    iget v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$i:I

    sparse-switch v6, :sswitch_data_0

    .line 2192
    move v6, v7

    goto :goto_2

    .line 2191
    :sswitch_0
    neg-float v6, v5

    invoke-static {v7, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    goto :goto_2

    .line 2190
    :sswitch_1
    invoke-static {v7, v5}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 2189
    :goto_2
    invoke-interface {v1, v6}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V

    .line 2194
    iget-boolean v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$current:Z

    if-eqz v6, :cond_2

    const/16 v6, 0xc

    .local v6, "$this$dp$iv":I
    const/4 v8, 0x0

    .line 5566
    .local v8, "$i$f$getDp":I
    int-to-float v9, v6

    invoke-static {v9}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 2194
    .end local v6    # "$this$dp$iv":I
    .end local v8    # "$i$f$getDp":I
    invoke-interface {v1, v6}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v6

    goto :goto_3

    :cond_2
    const/4 v6, 0x0

    :goto_3
    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$lift$delegate:Landroidx/compose/runtime/State;

    invoke-static {v8}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$37(Landroidx/compose/runtime/State;)F

    move-result v8

    const/4 v9, 0x0

    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    const/16 v9, 0x18

    .restart local v9    # "$this$dp$iv":I
    const/4 v10, 0x0

    .line 5566
    .local v10, "$i$f$getDp":I
    int-to-float v11, v9

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v9

    .line 2194
    .end local v9    # "$this$dp$iv":I
    .end local v10    # "$i$f$getDp":I
    invoke-interface {v1, v9}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->toPx-0680j_4(F)F

    move-result v9

    mul-float/2addr v8, v9

    add-float/2addr v6, v8

    invoke-interface {v1, v6}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setShadowElevation(F)V

    .line 2195
    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$6$1;->$radius:Landroidx/compose/foundation/shape/RoundedCornerShape;

    check-cast v6, Landroidx/compose/ui/graphics/Shape;

    invoke-interface {v1, v6}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setShape(Landroidx/compose/ui/graphics/Shape;)V

    .line 2196
    const/4 v6, 0x1

    invoke-interface {v1, v6}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setClip(Z)V

    .line 2197
    return-void

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_1
        0x6 -> :sswitch_0
    .end sparse-switch
.end method
