.class final Lexplorer/YearKt$ClearPlanButton$2$4$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->ClearPlanButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$ClearPlanButton$2$4$1$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,5557:1\n61#2:5558\n57#2:5561\n61#2:5564\n57#2:5566\n61#2:5569\n70#3:5559\n60#3:5562\n70#3:5565\n60#3:5567\n70#3:5570\n22#4:5560\n22#4:5563\n22#4:5568\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$ClearPlanButton$2$4$1$1\n*L\n3137#1:5558\n3141#1:5561\n3141#1:5564\n3143#1:5566\n3143#1:5569\n3137#1:5559\n3141#1:5562\n3141#1:5565\n3143#1:5567\n3143#1:5570\n3137#1:5560\n3141#1:5563\n3143#1:5568\n*E\n"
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
.field final synthetic $fill$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $red:J


# direct methods
.method constructor <init>(JLandroidx/compose/runtime/MutableFloatState;)V
    .locals 1

    iput-wide p1, p0, Lexplorer/YearKt$ClearPlanButton$2$4$1$1;->$red:J

    iput-object p3, p0, Lexplorer/YearKt$ClearPlanButton$2$4$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 3133
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$ClearPlanButton$2$4$1$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 18
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    const-string v1, "$this$Canvas"

    move-object/from16 v12, p1

    invoke-static {v12, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3134
    iget-object v1, v0, Lexplorer/YearKt$ClearPlanButton$2$4$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ClearPlanButton$lambda$467(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v1

    .line 3135
    .local v1, "f":F
    const/4 v2, 0x0

    cmpl-float v3, v1, v2

    if-lez v3, :cond_1

    .line 3136
    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v13

    .line 3137
    .local v13, "wave":Landroidx/compose/ui/graphics/Path;
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0$iv":J
    const/4 v5, 0x0

    .line 5558
    .local v5, "$i$f$getHeight-impl":I
    move-wide v6, v3

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5559
    .local v8, "$i$f$unpackFloat2":I
    const-wide v9, 0xffffffffL

    and-long v14, v6, v9

    long-to-int v11, v14

    .local v11, "bits$iv$iv$iv":I
    const/4 v14, 0x0

    .line 5560
    .local v14, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5559
    .end local v11    # "bits$iv$iv$iv":I
    .end local v14    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 3137
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    invoke-interface {v13, v2, v11}, Landroidx/compose/ui/graphics/Path;->moveTo(FF)V

    .line 3138
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    const/16 v3, 0x3d

    const/16 v4, 0x20

    if-ge v2, v3, :cond_0

    .line 3139
    int-to-float v3, v2

    const/high16 v5, 0x42700000    # 60.0f

    div-float/2addr v3, v5

    .line 3140
    .local v3, "x":F
    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v1

    float-to-double v6, v1

    const-wide v14, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v14

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v6, v6

    const v7, 0x3da3d70a    # 0.08f

    mul-float/2addr v6, v7

    const/4 v7, 0x3

    int-to-float v7, v7

    mul-float/2addr v7, v3

    const/4 v8, 0x7

    int-to-float v8, v8

    mul-float/2addr v8, v1

    add-float/2addr v7, v8

    float-to-double v7, v7

    mul-double/2addr v7, v14

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float/2addr v6, v7

    add-float/2addr v5, v6

    .line 3141
    .local v5, "y":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .local v6, "arg0$iv":J
    const/4 v8, 0x0

    .line 5561
    .local v8, "$i$f$getWidth-impl":I
    move-wide v14, v6

    .local v14, "value$iv$iv":J
    const/4 v11, 0x0

    .line 5562
    .local v11, "$i$f$unpackFloat1":I
    shr-long v9, v14, v4

    long-to-int v4, v9

    .local v4, "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5563
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 5562
    .end local v4    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v11    # "$i$f$unpackFloat1":I
    .end local v14    # "value$iv$iv":J
    nop

    .line 3141
    .end local v6    # "arg0$iv":J
    .end local v8    # "$i$f$getWidth-impl":I
    mul-float/2addr v4, v3

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v6

    .restart local v6    # "arg0$iv":J
    const/4 v8, 0x0

    .line 5564
    .local v8, "$i$f$getHeight-impl":I
    move-wide v9, v6

    .local v9, "value$iv$iv":J
    const/4 v11, 0x0

    .line 5565
    .local v11, "$i$f$unpackFloat2":I
    move-wide/from16 v16, v6

    const-wide v14, 0xffffffffL

    .end local v6    # "arg0$iv":J
    .local v16, "arg0$iv":J
    and-long v6, v9, v14

    long-to-int v6, v6

    .local v6, "bits$iv$iv$iv":I
    const/4 v7, 0x0

    .line 5563
    .local v7, "$i$f$floatFromBits":I
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 5565
    .end local v6    # "bits$iv$iv$iv":I
    .end local v7    # "$i$f$floatFromBits":I
    nop

    .line 5564
    .end local v9    # "value$iv$iv":J
    .end local v11    # "$i$f$unpackFloat2":I
    nop

    .line 3141
    .end local v8    # "$i$f$getHeight-impl":I
    .end local v16    # "arg0$iv":J
    mul-float/2addr v6, v5

    invoke-interface {v13, v4, v6}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    .line 3138
    .end local v3    # "x":F
    .end local v5    # "y":F
    add-int/lit8 v2, v2, 0x1

    const-wide v9, 0xffffffffL

    goto :goto_0

    .line 3143
    .end local v2    # "i":I
    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    .local v2, "arg0$iv":J
    const/4 v5, 0x0

    .line 5566
    .local v5, "$i$f$getWidth-impl":I
    move-wide v6, v2

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5567
    .local v8, "$i$f$unpackFloat1":I
    shr-long v9, v6, v4

    long-to-int v4, v9

    .restart local v4    # "bits$iv$iv$iv":I
    const/4 v9, 0x0

    .line 5568
    .local v9, "$i$f$floatFromBits":I
    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 5567
    .end local v4    # "bits$iv$iv$iv":I
    .end local v9    # "$i$f$floatFromBits":I
    nop

    .line 5566
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat1":I
    nop

    .line 3143
    .end local v2    # "arg0$iv":J
    .end local v5    # "$i$f$getWidth-impl":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v2

    .restart local v2    # "arg0$iv":J
    const/4 v5, 0x0

    .line 5569
    .local v5, "$i$f$getHeight-impl":I
    move-wide v6, v2

    .restart local v6    # "value$iv$iv":J
    const/4 v8, 0x0

    .line 5570
    .local v8, "$i$f$unpackFloat2":I
    const-wide v9, 0xffffffffL

    and-long/2addr v9, v6

    long-to-int v9, v9

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5568
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5570
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5569
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 3143
    .end local v2    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    invoke-interface {v13, v4, v9}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    .line 3144
    invoke-interface {v13}, Landroidx/compose/ui/graphics/Path;->close()V

    .line 3145
    iget-wide v4, v0, Lexplorer/YearKt$ClearPlanButton$2$4$1$1;->$red:J

    const/16 v10, 0x3c

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v2, p1

    move-object v3, v13

    invoke-static/range {v2 .. v11}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-LG529CI$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 3147
    .end local v13    # "wave":Landroidx/compose/ui/graphics/Path;
    :cond_1
    return-void
.end method
