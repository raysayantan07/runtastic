.class final Lexplorer/YearKt$BibEditor$3$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$BibEditor$3$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/geometry/Offset;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$BibEditor$3$1$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,5557:1\n2423#2,5:5558\n2429#2,8:5568\n65#3:5563\n69#3:5566\n60#4:5564\n70#4:5567\n22#5:5565\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$BibEditor$3$1$1\n*L\n4853#1:5558,5\n4853#1:5568,8\n4853#1:5563\n4853#1:5566\n4853#1:5564\n4853#1:5567\n4853#1:5565\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0004\u0008\u0004\u0010\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "pos",
        "Landroidx/compose/ui/geometry/Offset;",
        "invoke-k-4lQ0M",
        "(J)V"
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
.field final synthetic $h:F

.field final synthetic $handle:Lkotlin/jvm/internal/Ref$IntRef;

.field final synthetic $points$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $w:F

.field final synthetic $x:F

.field final synthetic $y:F


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$IntRef;Landroidx/compose/runtime/MutableState;FFFF)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;>;FFFF)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$BibEditor$3$1$1;->$handle:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p2, p0, Lexplorer/YearKt$BibEditor$3$1$1;->$points$delegate:Landroidx/compose/runtime/MutableState;

    iput p3, p0, Lexplorer/YearKt$BibEditor$3$1$1;->$w:F

    iput p4, p0, Lexplorer/YearKt$BibEditor$3$1$1;->$x:F

    iput p5, p0, Lexplorer/YearKt$BibEditor$3$1$1;->$h:F

    iput p6, p0, Lexplorer/YearKt$BibEditor$3$1$1;->$y:F

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4852
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$BibEditor$3$1$1;->invoke-k-4lQ0M(J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-k-4lQ0M(J)V
    .locals 25
    .param p1, "pos"    # J

    .line 4853
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/YearKt$BibEditor$3$1$1;->$handle:Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v2, v0, Lexplorer/YearKt$BibEditor$3$1$1;->$points$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$BibEditor$lambda$876(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->getIndices(Ljava/util/Collection;)Lkotlin/ranges/IntRange;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    iget v3, v0, Lexplorer/YearKt$BibEditor$3$1$1;->$w:F

    iget v4, v0, Lexplorer/YearKt$BibEditor$3$1$1;->$x:F

    iget v5, v0, Lexplorer/YearKt$BibEditor$3$1$1;->$h:F

    iget v6, v0, Lexplorer/YearKt$BibEditor$3$1$1;->$y:F

    iget-object v7, v0, Lexplorer/YearKt$BibEditor$3$1$1;->$points$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v8, 0x0

    .line 5558
    .local v8, "$i$f$minByOrNull":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    .line 5559
    .local v9, "iterator$iv":Ljava/util/Iterator;
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_0

    const/4 v3, 0x0

    move-object/from16 v19, v1

    goto/16 :goto_1

    .line 5560
    :cond_0
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 5561
    .local v10, "minElem$iv":Ljava/lang/Object;
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_1

    move-object/from16 v19, v1

    move-object v3, v10

    goto/16 :goto_1

    .line 5562
    :cond_1
    move-object v11, v10

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    .local v11, "i":I
    const/4 v12, 0x0

    .line 4853
    .local v12, "$i$a$-minByOrNull-YearKt$BibEditor$3$1$1$1":I
    invoke-static {v7}, Lexplorer/YearKt;->access$BibEditor$lambda$876(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v13

    invoke-interface {v13, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lexplorer/BibPoint;

    invoke-virtual {v13}, Lexplorer/BibPoint;->getX()F

    move-result v13

    mul-float/2addr v13, v3

    add-float/2addr v13, v4

    const/4 v14, 0x0

    .line 5563
    .local v14, "$i$f$getX-impl":I
    move-wide/from16 v15, p1

    .local v15, "value$iv$iv":J
    const/16 v17, 0x0

    .line 5564
    .local v17, "$i$f$unpackFloat1":I
    const/16 v18, 0x20

    move-object/from16 v19, v1

    shr-long v0, v15, v18

    long-to-int v0, v0

    .local v0, "bits$iv$iv$iv":I
    const/4 v1, 0x0

    .line 5565
    .local v1, "$i$f$floatFromBits":I
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v0

    .line 5564
    .end local v0    # "bits$iv$iv$iv":I
    .end local v1    # "$i$f$floatFromBits":I
    nop

    .line 5563
    .end local v15    # "value$iv$iv":J
    .end local v17    # "$i$f$unpackFloat1":I
    nop

    .line 4853
    .end local v14    # "$i$f$getX-impl":I
    sub-float/2addr v13, v0

    invoke-static {v7}, Lexplorer/YearKt;->access$BibEditor$lambda$876(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lexplorer/BibPoint;

    invoke-virtual {v0}, Lexplorer/BibPoint;->getY()F

    move-result v0

    mul-float/2addr v0, v5

    add-float/2addr v0, v6

    const/4 v1, 0x0

    .line 5566
    .local v1, "$i$f$getY-impl":I
    move-wide/from16 v14, p1

    .local v14, "value$iv$iv":J
    const/16 v16, 0x0

    .line 5567
    .local v16, "$i$f$unpackFloat2":I
    const-wide v20, 0xffffffffL

    move/from16 v22, v1

    move-object/from16 v17, v2

    .end local v1    # "$i$f$getY-impl":I
    .end local v2    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .local v17, "$this$minByOrNull$iv":Ljava/lang/Iterable;
    .local v22, "$i$f$getY-impl":I
    and-long v1, v14, v20

    long-to-int v1, v1

    .local v1, "bits$iv$iv$iv":I
    const/4 v2, 0x0

    .line 5565
    .local v2, "$i$f$floatFromBits":I
    invoke-static {v1}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v1

    .line 5567
    .end local v1    # "bits$iv$iv$iv":I
    .end local v2    # "$i$f$floatFromBits":I
    nop

    .line 5566
    .end local v14    # "value$iv$iv":J
    .end local v16    # "$i$f$unpackFloat2":I
    nop

    .line 4853
    .end local v22    # "$i$f$getY-impl":I
    sub-float/2addr v0, v1

    float-to-double v1, v13

    float-to-double v13, v0

    invoke-static {v1, v2, v13, v14}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    .line 5562
    .end local v11    # "i":I
    .end local v12    # "$i$a$-minByOrNull-YearKt$BibEditor$3$1$1$1":I
    nop

    .line 5568
    .local v0, "minValue$iv":F
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 5569
    .local v1, "e$iv":Ljava/lang/Object;
    move-object v2, v1

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .local v2, "i":I
    const/4 v11, 0x0

    .line 4853
    .local v11, "$i$a$-minByOrNull-YearKt$BibEditor$3$1$1$1":I
    invoke-static {v7}, Lexplorer/YearKt;->access$BibEditor$lambda$876(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v12

    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lexplorer/BibPoint;

    invoke-virtual {v12}, Lexplorer/BibPoint;->getX()F

    move-result v12

    mul-float/2addr v12, v3

    add-float/2addr v12, v4

    const/4 v13, 0x0

    .line 5563
    .local v13, "$i$f$getX-impl":I
    move-wide/from16 v14, p1

    .restart local v14    # "value$iv$iv":J
    const/16 v16, 0x0

    .line 5564
    .local v16, "$i$f$unpackFloat1":I
    move/from16 v22, v3

    move/from16 v23, v4

    shr-long v3, v14, v18

    long-to-int v3, v3

    .local v3, "bits$iv$iv$iv":I
    const/4 v4, 0x0

    .line 5565
    .local v4, "$i$f$floatFromBits":I
    invoke-static {v3}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v3

    .line 5564
    .end local v3    # "bits$iv$iv$iv":I
    .end local v4    # "$i$f$floatFromBits":I
    nop

    .line 5563
    .end local v14    # "value$iv$iv":J
    .end local v16    # "$i$f$unpackFloat1":I
    nop

    .line 4853
    .end local v13    # "$i$f$getX-impl":I
    sub-float/2addr v12, v3

    invoke-static {v7}, Lexplorer/YearKt;->access$BibEditor$lambda$876(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lexplorer/BibPoint;

    invoke-virtual {v3}, Lexplorer/BibPoint;->getY()F

    move-result v3

    mul-float/2addr v3, v5

    add-float/2addr v3, v6

    const/4 v4, 0x0

    .line 5566
    .local v4, "$i$f$getY-impl":I
    move-wide/from16 v13, p1

    .local v13, "value$iv$iv":J
    const/4 v15, 0x0

    .line 5567
    .local v15, "$i$f$unpackFloat2":I
    move/from16 v24, v4

    move/from16 v16, v5

    .end local v4    # "$i$f$getY-impl":I
    .local v24, "$i$f$getY-impl":I
    and-long v4, v13, v20

    long-to-int v4, v4

    .local v4, "bits$iv$iv$iv":I
    const/4 v5, 0x0

    .line 5565
    .local v5, "$i$f$floatFromBits":I
    invoke-static {v4}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v4

    .line 5567
    .end local v4    # "bits$iv$iv$iv":I
    .end local v5    # "$i$f$floatFromBits":I
    nop

    .line 5566
    .end local v13    # "value$iv$iv":J
    .end local v15    # "$i$f$unpackFloat2":I
    nop

    .line 4853
    .end local v24    # "$i$f$getY-impl":I
    sub-float/2addr v3, v4

    float-to-double v4, v12

    float-to-double v12, v3

    invoke-static {v4, v5, v12, v13}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    double-to-float v3, v3

    .line 5569
    .end local v2    # "i":I
    .end local v11    # "$i$a$-minByOrNull-YearKt$BibEditor$3$1$1$1":I
    move v2, v3

    .line 5570
    .local v2, "v$iv":F
    invoke-static {v0, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v3

    if-lez v3, :cond_2

    .line 5571
    move-object v3, v1

    .line 5572
    .end local v10    # "minElem$iv":Ljava/lang/Object;
    .local v3, "minElem$iv":Ljava/lang/Object;
    move v0, v2

    move-object v10, v3

    .line 5574
    .end local v1    # "e$iv":Ljava/lang/Object;
    .end local v2    # "v$iv":F
    .end local v3    # "minElem$iv":Ljava/lang/Object;
    .restart local v10    # "minElem$iv":Ljava/lang/Object;
    :cond_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_4

    .line 5575
    move-object v3, v10

    .line 4853
    .end local v0    # "minValue$iv":F
    .end local v8    # "$i$f$minByOrNull":I
    .end local v9    # "iterator$iv":Ljava/util/Iterator;
    .end local v10    # "minElem$iv":Ljava/lang/Object;
    .end local v17    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    :goto_1
    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_2

    :cond_3
    const/4 v0, -0x1

    :goto_2
    move-object/from16 v1, v19

    iput v0, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 4854
    return-void

    .line 5574
    .restart local v0    # "minValue$iv":F
    .restart local v8    # "$i$f$minByOrNull":I
    .restart local v9    # "iterator$iv":Ljava/util/Iterator;
    .restart local v10    # "minElem$iv":Ljava/lang/Object;
    .restart local v17    # "$this$minByOrNull$iv":Ljava/lang/Iterable;
    :cond_4
    move-object/from16 v1, v19

    move/from16 v5, v16

    move/from16 v3, v22

    move/from16 v4, v23

    goto/16 :goto_0
.end method
