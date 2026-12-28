.class final Lexplorer/YearKt$TicketBarcode$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->TicketBarcode(Ljava/time/Instant;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$TicketBarcode$1$1$1\n+ 2 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 6 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n+ 7 Size.kt\nandroidx/compose/ui/geometry/SizeKt\n*L\n1#1,5557:1\n57#2:5558\n61#2:5570\n60#3:5559\n53#3,3:5567\n70#3:5571\n22#4:5560\n22#4:5572\n1803#5,3:5561\n1878#5,2:5564\n1880#5:5574\n30#6:5566\n33#7:5573\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$TicketBarcode$1$1$1\n*L\n5064#1:5558\n5067#1:5570\n5064#1:5559\n5067#1:5567,3\n5067#1:5571\n5064#1:5560\n5067#1:5572\n5064#1:5561,3\n5066#1:5564,2\n5066#1:5574\n5067#1:5566\n5067#1:5573\n*E\n"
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
.field final synthetic $linked:Z

.field final synthetic $widths:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;Z)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$TicketBarcode$1$1$1;->$widths:Ljava/util/List;

    iput-boolean p2, p0, Lexplorer/YearKt$TicketBarcode$1$1$1;->$linked:Z

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 5063
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$TicketBarcode$1$1$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 32
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p0

    const-string v1, "$this$Canvas"

    move-object/from16 v15, p1

    invoke-static {v15, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5064
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v3, 0x0

    .line 5558
    .local v3, "$i$f$getWidth-impl":I
    move-wide v4, v1

    .local v4, "value$iv$iv":J
    const/4 v6, 0x0

    .line 5559
    .local v6, "$i$f$unpackFloat1":I
    const/16 v16, 0x20

    shr-long v7, v4, v16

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
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat1":I
    nop

    .line 5064
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getWidth-impl":I
    iget-object v1, v0, Lexplorer/YearKt$TicketBarcode$1$1$1;->$widths:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$fold$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .local v2, "initial$iv":I
    const/4 v3, 0x0

    .line 5561
    .local v3, "$i$f$fold":I
    move v4, v2

    .line 5562
    .local v4, "accumulator$iv":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v8, v6

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    .local v8, "v":I
    move v9, v4

    .local v9, "total":I
    const/4 v10, 0x0

    .line 5064
    .local v10, "$i$a$-fold-YearKt$TicketBarcode$1$1$1$step$1":I
    add-int/2addr v9, v8

    .line 5562
    .end local v8    # "v":I
    .end local v9    # "total":I
    .end local v10    # "$i$a$-fold-YearKt$TicketBarcode$1$1$1$step$1":I
    move v4, v9

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 5563
    :cond_0
    nop

    .end local v1    # "$this$fold$iv":Ljava/lang/Iterable;
    .end local v2    # "initial$iv":I
    .end local v3    # "$i$f$fold":I
    .end local v4    # "accumulator$iv":I
    int-to-float v1, v4

    .line 5064
    div-float v1, v7, v1

    .line 5065
    .local v1, "step":F
    const/4 v2, 0x0

    .line 5066
    .local v2, "x":F
    iget-object v3, v0, Lexplorer/YearKt$TicketBarcode$1$1$1;->$widths:Ljava/util/List;

    move-object/from16 v17, v3

    check-cast v17, Ljava/lang/Iterable;

    .local v17, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    iget-boolean v14, v0, Lexplorer/YearKt$TicketBarcode$1$1$1;->$linked:Z

    const/16 v18, 0x0

    .line 5564
    .local v18, "$i$f$forEachIndexed":I
    const/4 v3, 0x0

    .line 5565
    .local v3, "index$iv":I
    invoke-interface/range {v17 .. v17}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    move/from16 v20, v2

    .end local v2    # "x":F
    .local v20, "x":F
    :goto_1
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v21

    .local v21, "item$iv":Ljava/lang/Object;
    add-int/lit8 v22, v3, 0x1

    .end local v3    # "index$iv":I
    .local v22, "index$iv":I
    if-gez v3, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object/from16 v2, v21

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v13

    .local v13, "v":I
    move/from16 v23, v3

    .local v23, "i":I
    const/16 v24, 0x0

    .line 5067
    .local v24, "$i$a$-forEachIndexed-YearKt$TicketBarcode$1$1$1$1":I
    rem-int/lit8 v2, v23, 0x2

    if-nez v2, :cond_3

    if-eqz v14, :cond_2

    invoke-static {}, Lexplorer/YearKt;->access$getTicketOrange$p()J

    move-result-wide v2

    goto :goto_2

    :cond_2
    const-wide v2, 0xff82828bL

    invoke-static {v2, v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v2

    :goto_2
    move-wide v3, v2

    const/4 v2, 0x0

    .local v2, "y$iv":F
    move/from16 v5, v20

    .local v5, "x$iv":F
    const/4 v6, 0x0

    .line 5566
    .local v6, "$i$f$Offset":I
    const/4 v7, 0x0

    .line 5567
    .local v7, "$i$f$packFloats":I
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5568
    .local v8, "v1$iv$iv":J
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    .line 5569
    .local v10, "v2$iv$iv":J
    shl-long v25, v8, v16

    const-wide v27, 0xffffffffL

    and-long v29, v10, v27

    or-long v7, v25, v29

    .line 5566
    .end local v7    # "$i$f$packFloats":I
    .end local v8    # "v1$iv$iv":J
    .end local v10    # "v2$iv$iv":J
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v5

    .line 5067
    .end local v2    # "y$iv":F
    .end local v5    # "x$iv":F
    .end local v6    # "$i$f$Offset":I
    int-to-float v2, v13

    mul-float/2addr v2, v1

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v7

    .local v7, "arg0$iv":J
    const/4 v9, 0x0

    .line 5570
    .local v9, "$i$f$getHeight-impl":I
    move-wide v10, v7

    .local v10, "value$iv$iv":J
    const/4 v12, 0x0

    .line 5571
    .local v12, "$i$f$unpackFloat2":I
    move-wide/from16 v25, v7

    .end local v7    # "arg0$iv":J
    .local v25, "arg0$iv":J
    and-long v7, v10, v27

    long-to-int v7, v7

    .local v7, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5572
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5571
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5570
    .end local v10    # "value$iv$iv":J
    .end local v12    # "$i$f$unpackFloat2":I
    nop

    .line 5067
    .end local v9    # "$i$f$getHeight-impl":I
    .end local v25    # "arg0$iv":J
    nop

    .local v2, "width$iv":F
    .local v7, "height$iv":F
    const/4 v8, 0x0

    .line 5573
    .local v8, "$i$f$Size":I
    const/4 v9, 0x0

    .line 5567
    .local v9, "$i$f$packFloats":I
    invoke-static {v2}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    .line 5568
    .local v10, "v1$iv$iv":J
    invoke-static {v7}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v12

    move/from16 v25, v7

    move/from16 v26, v8

    .end local v7    # "height$iv":F
    .end local v8    # "$i$f$Size":I
    .local v25, "height$iv":F
    .local v26, "$i$f$Size":I
    int-to-long v7, v12

    .line 5569
    .local v7, "v2$iv$iv":J
    shl-long v29, v10, v16

    and-long v27, v7, v27

    or-long v7, v29, v27

    .line 5573
    .end local v7    # "v2$iv$iv":J
    .end local v9    # "$i$f$packFloats":I
    .end local v10    # "v1$iv$iv":J
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Size;->constructor-impl(J)J

    move-result-wide v7

    .line 5067
    .end local v2    # "width$iv":F
    .end local v25    # "height$iv":F
    .end local v26    # "$i$f$Size":I
    const/16 v25, 0x78

    const/16 v26, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v2, p1

    move/from16 v31, v13

    .end local v13    # "v":I
    .local v31, "v":I
    move/from16 v13, v25

    move/from16 v25, v14

    move-object/from16 v14, v26

    invoke-static/range {v2 .. v14}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawRect-n-J9OG0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_3

    .end local v31    # "v":I
    .restart local v13    # "v":I
    :cond_3
    move/from16 v31, v13

    move/from16 v25, v14

    .line 5068
    .end local v13    # "v":I
    .restart local v31    # "v":I
    :goto_3
    move/from16 v2, v31

    .end local v31    # "v":I
    .local v2, "v":I
    int-to-float v3, v2

    mul-float/2addr v3, v1

    add-float v20, v20, v3

    .line 5069
    nop

    .line 5565
    .end local v2    # "v":I
    .end local v23    # "i":I
    .end local v24    # "$i$a$-forEachIndexed-YearKt$TicketBarcode$1$1$1$1":I
    move/from16 v3, v22

    move/from16 v14, v25

    .end local v21    # "item$iv":Ljava/lang/Object;
    goto/16 :goto_1

    .line 5574
    .end local v22    # "index$iv":I
    .restart local v3    # "index$iv":I
    :cond_4
    nop

    .line 5070
    .end local v3    # "index$iv":I
    .end local v17    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v18    # "$i$f$forEachIndexed":I
    return-void
.end method
