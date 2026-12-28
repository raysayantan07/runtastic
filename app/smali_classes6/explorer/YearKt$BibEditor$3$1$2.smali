.class final Lexplorer/YearKt$BibEditor$3$1$2;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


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
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/ui/input/pointer/PointerInputChange;",
        "Landroidx/compose/ui/geometry/Offset;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$BibEditor$3$1$2\n+ 2 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,5557:1\n65#2:5558\n69#2:5561\n60#3:5559\n70#3:5562\n22#4:5560\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$BibEditor$3$1$2\n*L\n4858#1:5558\n4858#1:5561\n4858#1:5559\n4858#1:5562\n4858#1:5560\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0016\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007"
    }
    d2 = {
        "<anonymous>",
        "",
        "<unused var>",
        "Landroidx/compose/ui/input/pointer/PointerInputChange;",
        "delta",
        "Landroidx/compose/ui/geometry/Offset;",
        "invoke-Uv8p0NA",
        "(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V"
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


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$IntRef;FFLandroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$IntRef;",
            "FF",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$BibEditor$3$1$2;->$handle:Lkotlin/jvm/internal/Ref$IntRef;

    iput p2, p0, Lexplorer/YearKt$BibEditor$3$1$2;->$w:F

    iput p3, p0, Lexplorer/YearKt$BibEditor$3$1$2;->$h:F

    iput-object p4, p0, Lexplorer/YearKt$BibEditor$3$1$2;->$points$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 4852
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/input/pointer/PointerInputChange;

    move-object v1, p2

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v1

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/YearKt$BibEditor$3$1$2;->invoke-Uv8p0NA(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-Uv8p0NA(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V
    .locals 15
    .param p2, "delta"    # J

    move-object v0, p0

    const-string v1, "<unused var>"

    move-object/from16 v2, p1

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4855
    iget-object v1, v0, Lexplorer/YearKt$BibEditor$3$1$2;->$handle:Lkotlin/jvm/internal/Ref$IntRef;

    iget v1, v1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-ltz v1, :cond_1

    .line 4856
    iget-object v1, v0, Lexplorer/YearKt$BibEditor$3$1$2;->$points$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$BibEditor$lambda$876(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v1

    .line 4857
    .local v1, "next":Ljava/util/List;
    iget-object v2, v0, Lexplorer/YearKt$BibEditor$3$1$2;->$handle:Lkotlin/jvm/internal/Ref$IntRef;

    iget v2, v2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lexplorer/BibPoint;

    .line 4858
    .local v2, "old":Lexplorer/BibPoint;
    new-instance v3, Lexplorer/BibPoint;

    invoke-virtual {v2}, Lexplorer/BibPoint;->getX()F

    move-result v4

    const/4 v5, 0x0

    .line 5558
    .local v5, "$i$f$getX-impl":I
    move-wide/from16 v6, p2

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5559
    .local v8, "$i$f$unpackFloat1":I
    const/16 v9, 0x20

    shr-long v9, v6, v9

    long-to-int v9, v9

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5560
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5559
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat1":I
    nop

    .line 4858
    .end local v5    # "$i$f$getX-impl":I
    iget v5, v0, Lexplorer/YearKt$BibEditor$3$1$2;->$w:F

    div-float/2addr v9, v5

    add-float/2addr v4, v9

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v4, v5, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    invoke-virtual {v2}, Lexplorer/BibPoint;->getY()F

    move-result v7

    const/4 v8, 0x0

    .line 5561
    .local v8, "$i$f$getY-impl":I
    move-wide/from16 v9, p2

    .local v9, "value$iv$iv":J
    const/4 v11, 0x0

    .line 5562
    .local v11, "$i$f$unpackFloat2":I
    const-wide v12, 0xffffffffL

    and-long/2addr v12, v9

    long-to-int v12, v12

    .local v12, "bits$iv$iv$iv":I
    const/4 v13, 0x0

    .line 5560
    .local v13, "$i$f$floatFromBits":I
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 5562
    .end local v12    # "bits$iv$iv$iv":I
    .end local v13    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v9    # "value$iv$iv":J
    .end local v11    # "$i$f$unpackFloat2":I
    nop

    .line 4858
    .end local v8    # "$i$f$getY-impl":I
    iget v8, v0, Lexplorer/YearKt$BibEditor$3$1$2;->$h:F

    div-float/2addr v12, v8

    add-float/2addr v7, v12

    invoke-static {v7, v5, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v7

    invoke-direct {v3, v4, v7}, Lexplorer/BibPoint;-><init>(FF)V

    .line 4859
    .local v3, "p":Lexplorer/BibPoint;
    iget-object v4, v0, Lexplorer/YearKt$BibEditor$3$1$2;->$handle:Lkotlin/jvm/internal/Ref$IntRef;

    iget v4, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-interface {v1, v4, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 4860
    iget-object v4, v0, Lexplorer/YearKt$BibEditor$3$1$2;->$handle:Lkotlin/jvm/internal/Ref$IntRef;

    iget v4, v4, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v7, 0x2

    rem-int/2addr v4, v7

    if-nez v4, :cond_0

    new-array v4, v7, [Ljava/lang/Integer;

    iget-object v7, v0, Lexplorer/YearKt$BibEditor$3$1$2;->$handle:Lkotlin/jvm/internal/Ref$IntRef;

    iget v7, v7, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int/lit8 v7, v7, 0x7

    rem-int/lit8 v7, v7, 0x8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v8, 0x0

    aput-object v7, v4, v8

    iget-object v7, v0, Lexplorer/YearKt$BibEditor$3$1$2;->$handle:Lkotlin/jvm/internal/Ref$IntRef;

    iget v7, v7, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v8, 0x1

    add-int/2addr v7, v8

    rem-int/lit8 v7, v7, 0x8

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v4, v8

    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 4861
    .local v7, "j":I
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lexplorer/BibPoint;

    .line 4862
    .local v8, "m":Lexplorer/BibPoint;
    new-instance v9, Lexplorer/BibPoint;

    invoke-virtual {v8}, Lexplorer/BibPoint;->getX()F

    move-result v10

    invoke-virtual {v3}, Lexplorer/BibPoint;->getX()F

    move-result v11

    invoke-virtual {v2}, Lexplorer/BibPoint;->getX()F

    move-result v12

    sub-float/2addr v11, v12

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    invoke-static {v10, v5, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v10

    invoke-virtual {v8}, Lexplorer/BibPoint;->getY()F

    move-result v11

    invoke-virtual {v3}, Lexplorer/BibPoint;->getY()F

    move-result v13

    invoke-virtual {v2}, Lexplorer/BibPoint;->getY()F

    move-result v14

    sub-float/2addr v13, v14

    mul-float/2addr v13, v12

    add-float/2addr v11, v13

    invoke-static {v11, v5, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v11

    invoke-direct {v9, v10, v11}, Lexplorer/BibPoint;-><init>(FF)V

    invoke-interface {v1, v7, v9}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .end local v7    # "j":I
    .end local v8    # "m":Lexplorer/BibPoint;
    goto :goto_0

    .line 4864
    :cond_0
    iget-object v4, v0, Lexplorer/YearKt$BibEditor$3$1$2;->$points$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4, v1}, Lexplorer/YearKt;->access$BibEditor$lambda$877(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    .line 4866
    .end local v1    # "next":Ljava/util/List;
    .end local v2    # "old":Lexplorer/BibPoint;
    .end local v3    # "p":Lexplorer/BibPoint;
    :cond_1
    return-void
.end method
