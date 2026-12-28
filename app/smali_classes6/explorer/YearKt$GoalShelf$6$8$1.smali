.class final Lexplorer/YearKt$GoalShelf$6$8$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$GoalShelf$6;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalShelf$6$8$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n*L\n1#1,5557:1\n113#2:5558\n113#2:5559\n113#2:5568\n30#3:5560\n30#3:5564\n53#4,3:5561\n53#4,3:5565\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalShelf$6$8$1\n*L\n1284#1:5558\n1286#1:5559\n1288#1:5568\n1286#1:5560\n1288#1:5564\n1286#1:5561,3\n1288#1:5565,3\n*E\n"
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
.field public static final INSTANCE:Lexplorer/YearKt$GoalShelf$6$8$1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lexplorer/YearKt$GoalShelf$6$8$1;

    invoke-direct {v0}, Lexplorer/YearKt$GoalShelf$6$8$1;-><init>()V

    sput-object v0, Lexplorer/YearKt$GoalShelf$6$8$1;->INSTANCE:Lexplorer/YearKt$GoalShelf$6$8$1;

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

    .line 1283
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$GoalShelf$6$8$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 33
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v15, p1

    const-string v0, "$this$Canvas"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1284
    const/16 v0, 0x8

    .local v0, "$this$dp$iv":I
    const/4 v1, 0x0

    .line 5558
    .local v1, "$i$f$getDp":I
    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 1284
    .end local v0    # "$this$dp$iv":I
    .end local v1    # "$i$f$getDp":I
    invoke-interface {v15, v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v14

    .line 1285
    .local v14, "r":F
    const/16 v16, 0x0

    move/from16 v13, v16

    :goto_0
    const/4 v0, 0x2

    if-ge v13, v0, :cond_2

    move/from16 v17, v13

    .local v17, "i":I
    const/16 v18, 0x0

    .line 1286
    .local v18, "$i$a$-repeat-YearKt$GoalShelf$6$8$1$1":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getCenter-F1C5BW0()J

    move-result-wide v1

    mul-int/lit8 v3, v17, 0x7

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    .local v3, "$this$dp$iv":I
    const/4 v5, 0x0

    .line 5559
    .local v5, "$i$f$getDp":I
    int-to-float v6, v3

    invoke-static {v6}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    .line 1286
    .end local v3    # "$this$dp$iv":I
    .end local v5    # "$i$f$getDp":I
    invoke-interface {v15, v3}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v3

    .local v3, "y$iv":F
    const/4 v5, 0x0

    .local v5, "x$iv":F
    const/4 v6, 0x0

    .line 5560
    .local v6, "$i$f$Offset":I
    const/4 v7, 0x0

    .line 5561
    .local v7, "$i$f$packFloats":I
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5562
    .local v8, "v1$iv$iv":J
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    .line 5563
    .local v10, "v2$iv$iv":J
    const/16 v19, 0x20

    shl-long v20, v8, v19

    const-wide v22, 0xffffffffL

    and-long v24, v10, v22

    or-long v7, v20, v24

    .line 5560
    .end local v7    # "$i$f$packFloats":I
    .end local v8    # "v1$iv$iv":J
    .end local v10    # "v2$iv$iv":J
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v5

    .line 1286
    .end local v3    # "y$iv":F
    .end local v5    # "x$iv":F
    .end local v6    # "$i$f$Offset":I
    invoke-static {v1, v2, v5, v6}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v11

    .line 1287
    .local v11, "tip":J
    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v24

    if-nez v17, :cond_0

    const v1, 0x3ea3d70a    # 0.32f

    goto :goto_1

    :cond_0
    const v1, 0x3f1eb852    # 0.62f

    :goto_1
    move/from16 v26, v1

    const/16 v30, 0xe

    const/16 v31, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    invoke-static/range {v24 .. v31}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v20

    .line 1288
    .local v20, "ink":J
    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v16

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v4

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v24

    :goto_2
    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface/range {v24 .. v24}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v10

    .local v10, "sign":I
    int-to-float v0, v10

    mul-float/2addr v0, v14

    .local v0, "x$iv":F
    neg-float v1, v14

    const v2, 0x3f266666    # 0.65f

    mul-float/2addr v1, v2

    .local v1, "y$iv":F
    const/4 v2, 0x0

    .line 5564
    .local v2, "$i$f$Offset":I
    const/4 v3, 0x0

    .line 5565
    .local v3, "$i$f$packFloats":I
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v4

    int-to-long v4, v4

    .line 5566
    .local v4, "v1$iv$iv":J
    invoke-static {v1}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v6

    int-to-long v6, v6

    .line 5567
    .local v6, "v2$iv$iv":J
    shl-long v8, v4, v19

    and-long v25, v6, v22

    or-long v3, v8, v25

    .line 5564
    .end local v3    # "$i$f$packFloats":I
    .end local v4    # "v1$iv$iv":J
    .end local v6    # "v2$iv$iv":J
    invoke-static {v3, v4}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v0

    .line 1288
    .end local v0    # "x$iv":F
    .end local v1    # "y$iv":F
    .end local v2    # "$i$f$Offset":I
    invoke-static {v11, v12, v0, v1}, Landroidx/compose/ui/geometry/Offset;->plus-MK-Hz9U(JJ)J

    move-result-wide v3

    const/4 v0, 0x2

    .local v0, "$this$dp$iv":I
    const/4 v1, 0x0

    .line 5568
    .local v1, "$i$f$getDp":I
    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 1288
    .end local v0    # "$this$dp$iv":I
    .end local v1    # "$i$f$getDp":I
    invoke-interface {v15, v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v7

    sget-object v0, Landroidx/compose/ui/graphics/StrokeCap;->Companion:Landroidx/compose/ui/graphics/StrokeCap$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/graphics/StrokeCap$Companion;->getRound-KaPHkGw()I

    move-result v8

    const/16 v25, 0x1e0

    const/16 v26, 0x0

    const/4 v9, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    move-object/from16 v0, p1

    move-wide/from16 v1, v20

    move-wide v5, v11

    move/from16 v30, v10

    .end local v10    # "sign":I
    .local v30, "sign":I
    move/from16 v10, v27

    move-wide/from16 v31, v11

    .end local v11    # "tip":J
    .local v31, "tip":J
    move-object/from16 v11, v28

    move/from16 v12, v29

    move/from16 v27, v13

    move/from16 v13, v25

    move/from16 v25, v14

    .end local v14    # "r":F
    .local v25, "r":F
    move-object/from16 v14, v26

    invoke-static/range {v0 .. v14}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    move/from16 v14, v25

    move/from16 v13, v27

    move-wide/from16 v11, v31

    .end local v30    # "sign":I
    goto :goto_2

    .line 1289
    .end local v25    # "r":F
    .end local v31    # "tip":J
    .restart local v11    # "tip":J
    .restart local v14    # "r":F
    :cond_1
    move-wide/from16 v31, v11

    move/from16 v27, v13

    move/from16 v25, v14

    .line 1285
    .end local v11    # "tip":J
    .end local v14    # "r":F
    .end local v17    # "i":I
    .end local v18    # "$i$a$-repeat-YearKt$GoalShelf$6$8$1$1":I
    .end local v20    # "ink":J
    .restart local v25    # "r":F
    add-int/lit8 v13, v27, 0x1

    goto/16 :goto_0

    .line 1290
    .end local v25    # "r":F
    .restart local v14    # "r":F
    :cond_2
    return-void
.end method
