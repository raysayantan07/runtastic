.class final Lexplorer/YearKt$BibEditor$3$1;
.super Ljava/lang/Object;
.source "Year.kt"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->BibEditor(Landroidx/compose/foundation/layout/ColumnScope;Landroid/graphics/Bitmap;Ljava/util/List;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$BibEditor$3$1\n+ 2 IntSize.kt\nandroidx/compose/ui/unit/IntSize\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n*L\n1#1,5557:1\n54#2:5558\n59#2:5560\n54#2:5562\n59#2:5564\n85#3:5559\n90#3:5561\n85#3:5563\n90#3:5565\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$BibEditor$3$1\n*L\n4848#1:5558\n4848#1:5560\n4850#1:5562\n4850#1:5564\n4848#1:5559\n4848#1:5561\n4850#1:5563\n4850#1:5565\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0004\u0008\u0003\u0010\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/input/pointer/PointerInputScope;",
        "invoke",
        "(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;"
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
.field final synthetic $image:Landroid/graphics/Bitmap;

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

.field final synthetic $preview$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$BibEditor$3$1;->$image:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lexplorer/YearKt$BibEditor$3$1;->$preview$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lexplorer/YearKt$BibEditor$3$1;->$points$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 22
    .param p1, "$this$pointerInput"    # Landroidx/compose/ui/input/pointer/PointerInputScope;
    .param p2, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/PointerInputScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 4847
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/YearKt$BibEditor$3$1;->$preview$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$BibEditor$lambda$879(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    .line 4848
    :cond_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getSize-YbymL2g()J

    move-result-wide v1

    .local v1, "arg0$iv":J
    const/4 v3, 0x0

    .line 5558
    .local v3, "$i$f$getWidth-impl":I
    move-wide v4, v1

    .local v4, "value$iv$iv":J
    const/4 v6, 0x0

    .line 5559
    .local v6, "$i$f$unpackInt1":I
    const/16 v7, 0x20

    shr-long v8, v4, v7

    long-to-int v4, v8

    .line 5558
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackInt1":I
    nop

    .line 4848
    .end local v1    # "arg0$iv":J
    .end local v3    # "$i$f$getWidth-impl":I
    int-to-float v1, v4

    iget-object v2, v0, Lexplorer/YearKt$BibEditor$3$1;->$image:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getSize-YbymL2g()J

    move-result-wide v2

    .local v2, "arg0$iv":J
    const/4 v4, 0x0

    .line 5560
    .local v4, "$i$f$getHeight-impl":I
    move-wide v5, v2

    .local v5, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5561
    .local v8, "$i$f$unpackInt2":I
    const-wide v9, 0xffffffffL

    and-long v11, v5, v9

    long-to-int v5, v11

    .line 5560
    .end local v5    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackInt2":I
    nop

    .line 4848
    .end local v2    # "arg0$iv":J
    .end local v4    # "$i$f$getHeight-impl":I
    int-to-float v2, v5

    iget-object v3, v0, Lexplorer/YearKt$BibEditor$3$1;->$image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 4849
    .local v1, "k":F
    iget-object v2, v0, Lexplorer/YearKt$BibEditor$3$1;->$image:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    .local v2, "w":F
    iget-object v3, v0, Lexplorer/YearKt$BibEditor$3$1;->$image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    .line 4850
    .local v3, "h":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getSize-YbymL2g()J

    move-result-wide v4

    .local v4, "arg0$iv":J
    const/4 v6, 0x0

    .line 5562
    .local v6, "$i$f$getWidth-impl":I
    move-wide v11, v4

    .local v11, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5563
    .local v8, "$i$f$unpackInt1":I
    shr-long v13, v11, v7

    long-to-int v7, v13

    .line 5562
    .end local v8    # "$i$f$unpackInt1":I
    .end local v11    # "value$iv$iv":J
    nop

    .end local v4    # "arg0$iv":J
    .end local v6    # "$i$f$getWidth-impl":I
    int-to-float v4, v7

    .line 4850
    sub-float/2addr v4, v2

    const/4 v5, 0x2

    int-to-float v5, v5

    div-float/2addr v4, v5

    .local v4, "x":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/input/pointer/PointerInputScope;->getSize-YbymL2g()J

    move-result-wide v6

    .local v6, "arg0$iv":J
    const/4 v8, 0x0

    .line 5564
    .local v8, "$i$f$getHeight-impl":I
    move-wide v11, v6

    .restart local v11    # "value$iv$iv":J
    const/4 v13, 0x0

    .line 5565
    .local v13, "$i$f$unpackInt2":I
    and-long/2addr v9, v11

    long-to-int v9, v9

    .line 5564
    .end local v11    # "value$iv$iv":J
    .end local v13    # "$i$f$unpackInt2":I
    nop

    .end local v6    # "arg0$iv":J
    .end local v8    # "$i$f$getHeight-impl":I
    int-to-float v6, v9

    .line 4850
    sub-float/2addr v6, v3

    div-float/2addr v6, v5

    .line 4851
    .local v6, "y":F
    new-instance v5, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v5}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .local v5, "handle":Lkotlin/jvm/internal/Ref$IntRef;
    const/4 v7, -0x1

    iput v7, v5, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 4852
    new-instance v7, Lexplorer/YearKt$BibEditor$3$1$1;

    iget-object v13, v0, Lexplorer/YearKt$BibEditor$3$1;->$points$delegate:Landroidx/compose/runtime/MutableState;

    move-object v11, v7

    move-object v12, v5

    move v14, v2

    move v15, v4

    move/from16 v16, v3

    move/from16 v17, v6

    invoke-direct/range {v11 .. v17}, Lexplorer/YearKt$BibEditor$3$1$1;-><init>(Lkotlin/jvm/internal/Ref$IntRef;Landroidx/compose/runtime/MutableState;FFFF)V

    move-object v15, v7

    check-cast v15, Lkotlin/jvm/functions/Function1;

    new-instance v7, Lexplorer/YearKt$BibEditor$3$1$2;

    iget-object v8, v0, Lexplorer/YearKt$BibEditor$3$1;->$points$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {v7, v5, v2, v3, v8}, Lexplorer/YearKt$BibEditor$3$1$2;-><init>(Lkotlin/jvm/internal/Ref$IntRef;FFLandroidx/compose/runtime/MutableState;)V

    move-object/from16 v18, v7

    check-cast v18, Lkotlin/jvm/functions/Function2;

    const/16 v20, 0x6

    const/16 v21, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    move-object/from16 v14, p1

    move-object/from16 v19, p2

    invoke-static/range {v14 .. v21}, Landroidx/compose/foundation/gestures/DragGestureDetectorKt;->detectDragGestures$default(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    if-ne v7, v8, :cond_1

    return-object v7

    :cond_1
    sget-object v7, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 4867
    return-object v7
.end method
