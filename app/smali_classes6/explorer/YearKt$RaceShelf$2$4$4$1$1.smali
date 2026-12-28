.class final Lexplorer/YearKt$RaceShelf$2$4$4$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceShelf-uFdPcIQ(Lexplorer/RaceBook;FZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceShelf$2$4$4$1$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 6 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n*L\n1#1,5557:1\n113#2:5558\n113#2:5566\n61#3:5559\n70#4:5560\n53#4,3:5563\n22#5:5561\n30#6:5562\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceShelf$2$4$4$1$1\n*L\n4014#1:5558\n4015#1:5566\n4015#1:5559\n4015#1:5560\n4015#1:5563,3\n4015#1:5561\n4015#1:5562\n*E\n"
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


# static fields
.field public static final INSTANCE:Lexplorer/YearKt$RaceShelf$2$4$4$1$1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lexplorer/YearKt$RaceShelf$2$4$4$1$1;

    invoke-direct {v0}, Lexplorer/YearKt$RaceShelf$2$4$4$1$1;-><init>()V

    sput-object v0, Lexplorer/YearKt$RaceShelf$2$4$4$1$1;->INSTANCE:Lexplorer/YearKt$RaceShelf$2$4$4$1$1;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4013
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$RaceShelf$2$4$4$1$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 21
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v15, p1

    const-string v0, "$this$Canvas"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4014
    const/16 v0, 0xd

    .local v0, "$this$dp$iv":I
    const/4 v1, 0x0

    .line 5558
    .local v1, "$i$f$getDp":I
    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 4014
    .end local v0    # "$this$dp$iv":I
    .end local v1    # "$i$f$getDp":I
    invoke-interface {v15, v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v16

    .line 4015
    .local v16, "step":F
    const/16 v0, -0x20

    move v14, v0

    .local v14, "i":I
    :goto_0
    const/16 v0, 0x21

    if-ge v14, v0, :cond_0

    const-wide v0, 0xff39393eL

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    int-to-float v0, v14

    mul-float v0, v0, v16

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0$iv":J
    const/4 v5, 0x0

    .line 5559
    .local v5, "$i$f$getHeight-impl":I
    move-wide v6, v3

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5560
    .local v8, "$i$f$unpackFloat2":I
    const-wide v9, 0xffffffffL

    and-long v11, v6, v9

    long-to-int v11, v11

    .local v11, "bits$iv$iv$iv":I
    const/4 v12, 0x0

    .line 5561
    .local v12, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5560
    .end local v11    # "bits$iv$iv$iv":I
    .end local v12    # "$i$f$floatFromBits":I
    nop

    .line 5559
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 4015
    .end local v3    # "arg0$iv":J
    .end local v5    # "$i$f$getHeight-impl":I
    nop

    .local v0, "x$iv":F
    move v3, v11

    .local v3, "y$iv":F
    const/4 v4, 0x0

    .line 5562
    .local v4, "$i$f$Offset":I
    const/4 v5, 0x0

    .line 5563
    .local v5, "$i$f$packFloats":I
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    .line 5564
    .local v6, "v1$iv$iv":J
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v11, v8

    .line 5565
    .local v11, "v2$iv$iv":J
    const/16 v8, 0x20

    shl-long v17, v6, v8

    and-long v19, v11, v9

    or-long v5, v17, v19

    .line 5562
    .end local v5    # "$i$f$packFloats":I
    .end local v6    # "v1$iv$iv":J
    .end local v11    # "v2$iv$iv":J
    invoke-static {v5, v6}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v3

    .line 4015
    .end local v0    # "x$iv":F
    .end local v3    # "y$iv":F
    .end local v4    # "$i$f$Offset":I
    int-to-float v0, v14

    mul-float v0, v0, v16

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v5

    .local v5, "arg0$iv":J
    const/4 v7, 0x0

    .line 5559
    .local v7, "$i$f$getHeight-impl":I
    move-wide v11, v5

    .local v11, "value$iv$iv":J
    const/4 v13, 0x0

    .line 5560
    .local v13, "$i$f$unpackFloat2":I
    move-wide/from16 v17, v5

    .end local v5    # "arg0$iv":J
    .local v17, "arg0$iv":J
    and-long v5, v11, v9

    long-to-int v5, v5

    .local v5, "bits$iv$iv$iv":I
    const/4 v6, 0x0

    .line 5561
    .local v6, "$i$f$floatFromBits":I
    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    .line 5560
    .end local v5    # "bits$iv$iv$iv":I
    .end local v6    # "$i$f$floatFromBits":I
    nop

    .line 5559
    .end local v11    # "value$iv$iv":J
    .end local v13    # "$i$f$unpackFloat2":I
    nop

    .line 4015
    .end local v7    # "$i$f$getHeight-impl":I
    .end local v17    # "arg0$iv":J
    add-float/2addr v0, v5

    .restart local v0    # "x$iv":F
    const/4 v5, 0x0

    .local v5, "y$iv":F
    const/4 v6, 0x0

    .line 5562
    .local v6, "$i$f$Offset":I
    const/4 v7, 0x0

    .line 5563
    .local v7, "$i$f$packFloats":I
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v11

    int-to-long v11, v11

    .line 5564
    .local v11, "v1$iv$iv":J
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v13

    int-to-long v9, v13

    .line 5565
    .local v9, "v2$iv$iv":J
    shl-long v19, v11, v8

    const-wide v17, 0xffffffffL

    and-long v17, v9, v17

    or-long v7, v19, v17

    .line 5562
    .end local v7    # "$i$f$packFloats":I
    .end local v9    # "v2$iv$iv":J
    .end local v11    # "v1$iv$iv":J
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v5

    .line 4015
    .end local v0    # "x$iv":F
    .end local v5    # "y$iv":F
    .end local v6    # "$i$f$Offset":I
    const/4 v0, 0x5

    .local v0, "$this$dp$iv":I
    const/4 v7, 0x0

    .line 5566
    .local v7, "$i$f$getDp":I
    int-to-float v8, v0

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 4015
    .end local v0    # "$this$dp$iv":I
    .end local v7    # "$i$f$getDp":I
    invoke-interface {v15, v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v7

    const/16 v13, 0x1f0

    const/16 v17, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v0, p1

    move/from16 v18, v14

    .end local v14    # "i":I
    .local v18, "i":I
    move-object/from16 v14, v17

    invoke-static/range {v0 .. v14}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    add-int/lit8 v14, v18, 0x1

    .end local v18    # "i":I
    .restart local v14    # "i":I
    goto/16 :goto_0

    .line 4016
    .end local v14    # "i":I
    :cond_0
    return-void
.end method
