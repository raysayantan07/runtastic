.class final Lexplorer/YearKt$RaceReel$8$1;
.super Ljava/lang/Object;
.source "Year.kt"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceReel(Lexplorer/RaceBook;Ljava/util/List;Lkotlin/jvm/functions/Function0;Landroidx/compose/animation/core/Animatable;ZLjava/util/Map;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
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
.field final synthetic $addFace:Lkotlin/Lazy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Lazy<",
            "Lexplorer/RaceGlass;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $adding$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $cards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/Finish;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $changing:Z

.field final synthetic $end:I

.field final synthetic $focus:I

.field final synthetic $images:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/lang/Integer;",
            "Lexplorer/RaceGlass;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $job$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pos$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $reach:F

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $screen$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $speed$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $stride:F

.field final synthetic $view:Landroid/view/View;

.field final synthetic $w:F


# direct methods
.method constructor <init>(ZIFFFLexplorer/RaceBook;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/util/List;ILandroid/view/View;Lkotlin/Lazy;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ZIFFF",
            "Lexplorer/RaceBook;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/lang/Integer;",
            "Lexplorer/RaceGlass;",
            ">;",
            "Ljava/util/List<",
            "Lexplorer/Finish;",
            ">;I",
            "Landroid/view/View;",
            "Lkotlin/Lazy<",
            "Lexplorer/RaceGlass;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    iput-boolean v1, v0, Lexplorer/YearKt$RaceReel$8$1;->$changing:Z

    move/from16 v2, p2

    iput v2, v0, Lexplorer/YearKt$RaceReel$8$1;->$focus:I

    move/from16 v3, p3

    iput v3, v0, Lexplorer/YearKt$RaceReel$8$1;->$reach:F

    move/from16 v4, p4

    iput v4, v0, Lexplorer/YearKt$RaceReel$8$1;->$stride:F

    move/from16 v5, p5

    iput v5, v0, Lexplorer/YearKt$RaceReel$8$1;->$w:F

    move-object/from16 v6, p6

    iput-object v6, v0, Lexplorer/YearKt$RaceReel$8$1;->$book:Lexplorer/RaceBook;

    move-object/from16 v7, p7

    iput-object v7, v0, Lexplorer/YearKt$RaceReel$8$1;->$images:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    move-object/from16 v8, p8

    iput-object v8, v0, Lexplorer/YearKt$RaceReel$8$1;->$cards:Ljava/util/List;

    move/from16 v9, p9

    iput v9, v0, Lexplorer/YearKt$RaceReel$8$1;->$end:I

    move-object/from16 v10, p10

    iput-object v10, v0, Lexplorer/YearKt$RaceReel$8$1;->$view:Landroid/view/View;

    move-object/from16 v11, p11

    iput-object v11, v0, Lexplorer/YearKt$RaceReel$8$1;->$addFace:Lkotlin/Lazy;

    move-object/from16 v12, p12

    iput-object v12, v0, Lexplorer/YearKt$RaceReel$8$1;->$adding$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v13, p13

    iput-object v13, v0, Lexplorer/YearKt$RaceReel$8$1;->$job$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v14, p14

    iput-object v14, v0, Lexplorer/YearKt$RaceReel$8$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v15, p15

    iput-object v15, v0, Lexplorer/YearKt$RaceReel$8$1;->$speed$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v1, p16

    iput-object v1, v0, Lexplorer/YearKt$RaceReel$8$1;->$screen$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v1, p17

    iput-object v1, v0, Lexplorer/YearKt$RaceReel$8$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 30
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

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    .line 4096
    new-instance v20, Lexplorer/YearKt$RaceReel$8$1$1;

    move-object/from16 v1, v20

    iget-boolean v2, v0, Lexplorer/YearKt$RaceReel$8$1;->$changing:Z

    iget v4, v0, Lexplorer/YearKt$RaceReel$8$1;->$focus:I

    iget v5, v0, Lexplorer/YearKt$RaceReel$8$1;->$reach:F

    iget v6, v0, Lexplorer/YearKt$RaceReel$8$1;->$stride:F

    iget v7, v0, Lexplorer/YearKt$RaceReel$8$1;->$w:F

    iget-object v8, v0, Lexplorer/YearKt$RaceReel$8$1;->$book:Lexplorer/RaceBook;

    iget-object v9, v0, Lexplorer/YearKt$RaceReel$8$1;->$images:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iget-object v10, v0, Lexplorer/YearKt$RaceReel$8$1;->$cards:Ljava/util/List;

    iget v11, v0, Lexplorer/YearKt$RaceReel$8$1;->$end:I

    iget-object v12, v0, Lexplorer/YearKt$RaceReel$8$1;->$view:Landroid/view/View;

    iget-object v13, v0, Lexplorer/YearKt$RaceReel$8$1;->$addFace:Lkotlin/Lazy;

    iget-object v14, v0, Lexplorer/YearKt$RaceReel$8$1;->$adding$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lexplorer/YearKt$RaceReel$8$1;->$job$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v21, v1

    iget-object v1, v0, Lexplorer/YearKt$RaceReel$8$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v16, v1

    iget-object v1, v0, Lexplorer/YearKt$RaceReel$8$1;->$speed$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v17, v1

    iget-object v1, v0, Lexplorer/YearKt$RaceReel$8$1;->$screen$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v18, v1

    iget-object v1, v0, Lexplorer/YearKt$RaceReel$8$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    move-object/from16 v19, v1

    move-object/from16 v1, v21

    invoke-direct/range {v1 .. v19}, Lexplorer/YearKt$RaceReel$8$1$1;-><init>(ZLandroidx/compose/ui/input/pointer/PointerInputScope;IFFFLexplorer/RaceBook;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Ljava/util/List;ILandroid/view/View;Lkotlin/Lazy;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;)V

    move-object/from16 v26, v20

    check-cast v26, Lkotlin/jvm/functions/Function1;

    const/16 v28, 0x7

    const/16 v29, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v22, p1

    move-object/from16 v27, p2

    invoke-static/range {v22 .. v29}, Landroidx/compose/foundation/gestures/TapGestureDetectorKt;->detectTapGestures$default(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_0

    return-object v1

    :cond_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 4108
    return-object v1
.end method
