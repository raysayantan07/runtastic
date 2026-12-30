.class final Lexplorer/YearKt$YearScreen$13$1$18$4$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$13$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$13$1$18$4$1$1$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,5557:1\n57#2:5558\n60#3:5559\n22#4:5560\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$13$1$18$4$1$1$1\n*L\n686#1:5558\n686#1:5559\n686#1:5560\n*E\n"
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
.field final synthetic $i:I

.field final synthetic $lift:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $position$delegate:Landroidx/compose/runtime/MutableFloatState;


# direct methods
.method constructor <init>(ILandroidx/compose/animation/core/Animatable;Landroidx/compose/runtime/MutableFloatState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            ")V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$1$1;->$i:I

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$1$1;->$lift:Landroidx/compose/animation/core/Animatable;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$1$1;->$position$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 679
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/GraphicsLayerScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$YearScreen$13$1$18$4$1$1$1;->invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/GraphicsLayerScope;)V
    .locals 14
    .param p1, "$this$graphicsLayer"    # Landroidx/compose/ui/graphics/GraphicsLayerScope;

    const-string v0, "$this$graphicsLayer"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 680
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$1$1;->$position$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v0}, Lexplorer/YearKt;->access$YearScreen$lambda$93(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v0

    iget v1, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$1$1;->$i:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    .line 681
    .local v0, "delta":F
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v1, v2}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v1

    .line 682
    .local v1, "t":F
    mul-float v3, v1, v1

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v5, v1, v4

    const/high16 v6, 0x40400000    # 3.0f

    sub-float/2addr v6, v5

    mul-float/2addr v3, v6

    .line 683
    .local v3, "smooth":F
    const v5, 0x3f07ae14    # 0.53f

    mul-float/2addr v5, v3

    sub-float v5, v2, v5

    invoke-interface {p1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V

    .line 684
    invoke-interface {p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getScaleX()F

    move-result v5

    invoke-interface {p1, v5}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V

    .line 685
    const v5, 0x3f170a3d    # 0.59f

    mul-float v6, v3, v5

    sub-float v6, v2, v6

    const/4 v7, 0x1

    int-to-float v7, v7

    iget-object v8, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$1$1;->$lift:Landroidx/compose/animation/core/Animatable;

    invoke-virtual {v8}, Landroidx/compose/animation/core/Animatable;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->floatValue()F

    move-result v8
    invoke-static {v8}, Lexplorer/FooterDrag;->lift(F)F
    move-result v8

    const/4 v9, 0x0

    invoke-static {v8, v9, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v8

    mul-float/2addr v8, v1

    sub-float/2addr v7, v8

    mul-float/2addr v6, v7

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v7

    sub-float/2addr v4, v7

    invoke-static {v4, v9, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    mul-float/2addr v6, v4

    invoke-interface {p1, v6}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setAlpha(F)V

    .line 686
    neg-float v4, v0

    invoke-interface {p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J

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

    shr-long v12, v9, v12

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
    .end local v9    # "value$iv$iv":J
    .end local v11    # "$i$f$unpackFloat1":I
    nop

    .line 686
    .end local v6    # "arg0$iv":J
    .end local v8    # "$i$f$getWidth-impl":I
    mul-float/2addr v4, v12

    iget-object v6, p0, Lexplorer/YearKt$YearScreen$13$1$18$4$1$1$1;->$position$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v6}, Lexplorer/YearKt;->access$YearScreen$lambda$93(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v6

    sub-float/2addr v6, v2

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-static {v6, v2}, Lkotlin/ranges/RangesKt;->coerceAtMost(FF)F

    move-result v2

    const v6, 0x3da3d70a    # 0.08f

    mul-float/2addr v2, v6

    add-float/2addr v2, v5

    mul-float/2addr v4, v2

    invoke-interface {p1, v4}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationX(F)V

    .line 687
    return-void
.end method
