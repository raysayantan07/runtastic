.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;
.super Ljava/lang/Object;
.source "Year.kt"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4$1$2;->invoke(Landroidx/compose/foundation/pager/PagerScope;ILandroidx/compose/runtime/Composer;I)V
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
.field final synthetic $date:Ljava/time/LocalDate;

.field final synthetic $days:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $detail:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/DayEdit;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $draft$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $editing:Z

.field final synthetic $i:I

.field final synthetic $item:Lexplorer/WeekSession;

.field final synthetic $open$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $pause:Lexplorer/BreakDays;

.field final synthetic $planned:Z

.field final synthetic $save:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $saved:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $shake$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $source$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Lkotlin/jvm/functions/Function1;Ljava/time/LocalDate;Lexplorer/WeekSession;Ljava/util/List;ZLkotlin/jvm/functions/Function1;ILandroidx/compose/runtime/MutableState;Lexplorer/BreakDays;ZLjava/util/List;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/DayEdit;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/time/LocalDate;",
            "Lexplorer/WeekSession;",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Lkotlin/Unit;",
            ">;I",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;>;",
            "Lexplorer/BreakDays;",
            "Z",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableIntState;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$view:Landroid/view/View;

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$detail:Lkotlin/jvm/functions/Function1;

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$date:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$item:Lexplorer/WeekSession;

    iput-object p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$days:Ljava/util/List;

    iput-boolean p6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$editing:Z

    iput-object p7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$save:Lkotlin/jvm/functions/Function1;

    iput p8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$i:I

    iput-object p9, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p10, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$pause:Lexplorer/BreakDays;

    iput-boolean p11, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$planned:Z

    iput-object p12, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$saved:Ljava/util/List;

    iput-object p13, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$shake$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p14, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$open$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p15, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$source$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 20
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

    .line 2278
    move-object/from16 v0, p0

    new-instance v11, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;

    iget-object v2, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$view:Landroid/view/View;

    iget-object v3, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$detail:Lkotlin/jvm/functions/Function1;

    iget-object v4, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$date:Ljava/time/LocalDate;

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$item:Lexplorer/WeekSession;

    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$days:Ljava/util/List;

    iget-boolean v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$editing:Z

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$save:Lkotlin/jvm/functions/Function1;

    iget v9, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$i:I

    iget-object v10, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    move-object v1, v11

    invoke-direct/range {v1 .. v10}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$1;-><init>(Landroid/view/View;Lkotlin/jvm/functions/Function1;Ljava/time/LocalDate;Lexplorer/WeekSession;Ljava/util/List;ZLkotlin/jvm/functions/Function1;ILandroidx/compose/runtime/MutableState;)V

    move-object v14, v11

    check-cast v14, Lkotlin/jvm/functions/Function1;

    new-instance v13, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$2;

    iget-object v2, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$view:Landroid/view/View;

    iget-object v3, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$pause:Lexplorer/BreakDays;

    iget-boolean v4, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$editing:Z

    iget v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$i:I

    iget-boolean v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$planned:Z

    iget-object v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$item:Lexplorer/WeekSession;

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$saved:Ljava/util/List;

    iget-object v9, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$shake$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v10, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$open$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v11, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v12, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1;->$source$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object v1, v13

    invoke-direct/range {v1 .. v12}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$5$1$2;-><init>(Landroid/view/View;Lexplorer/BreakDays;ZIZLexplorer/WeekSession;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;)V

    move-object/from16 v16, v13

    check-cast v16, Lkotlin/jvm/functions/Function1;

    const/16 v18, 0x5

    const/16 v19, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    move-object/from16 v12, p1

    move-object/from16 v17, p2

    invoke-static/range {v12 .. v19}, Landroidx/compose/foundation/gestures/TapGestureDetectorKt;->detectTapGestures$default(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_0

    return-object v1

    :cond_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 2279
    return-object v1
.end method
