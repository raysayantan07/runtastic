.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;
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
.field final synthetic $burst$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $charge$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $completion:Landroid/content/SharedPreferences;

.field final synthetic $date:Ljava/time/LocalDate;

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

.field final synthetic $manualDone$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $marked:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $open$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $pause:Lexplorer/BreakDays;

.field final synthetic $planned:Z

.field final synthetic $pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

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

.field final synthetic $stamp:Ljava/lang/String;

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(ILjava/time/LocalDate;Ljava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Lexplorer/BreakDays;ZZLexplorer/WeekSession;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Landroid/view/View;",
            "Landroid/content/SharedPreferences;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Lexplorer/BreakDays;",
            "ZZ",
            "Lexplorer/WeekSession;",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;>;",
            "Landroidx/compose/runtime/MutableIntState;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    iput v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$i:I

    move-object/from16 v2, p2

    iput-object v2, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$date:Ljava/time/LocalDate;

    move-object/from16 v3, p3

    iput-object v3, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$today:Ljava/time/LocalDate;

    move-object/from16 v4, p4

    iput-object v4, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$view:Landroid/view/View;

    move-object/from16 v5, p5

    iput-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$completion:Landroid/content/SharedPreferences;

    move-object/from16 v6, p6

    iput-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$stamp:Ljava/lang/String;

    move-object/from16 v7, p7

    iput-object v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$marked:Lkotlin/jvm/functions/Function0;

    move-object/from16 v8, p8

    iput-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v9, p9

    iput-object v9, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    move-object/from16 v10, p10

    iput-object v10, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v11, p11

    iput-object v11, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$burst$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v12, p12

    iput-object v12, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$pause:Lexplorer/BreakDays;

    move/from16 v13, p13

    iput-boolean v13, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$editing:Z

    move/from16 v14, p14

    iput-boolean v14, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$planned:Z

    move-object/from16 v15, p15

    iput-object v15, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$item:Lexplorer/WeekSession;

    move-object/from16 v1, p16

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$saved:Ljava/util/List;

    move-object/from16 v1, p17

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$shake$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v1, p18

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$open$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v1, p19

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v1, p20

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$source$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 24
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

    .line 2245
    move-object/from16 v0, p0

    new-instance v2, Lkotlin/jvm/internal/Ref$BooleanRef;

    invoke-direct {v2}, Lkotlin/jvm/internal/Ref$BooleanRef;-><init>()V

    .line 2246
    .local v2, "held":Lkotlin/jvm/internal/Ref$BooleanRef;
    new-instance v15, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;

    iget v3, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$i:I

    iget-object v4, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$date:Ljava/time/LocalDate;

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$today:Ljava/time/LocalDate;

    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$view:Landroid/view/View;

    iget-object v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$completion:Landroid/content/SharedPreferences;

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$stamp:Ljava/lang/String;

    iget-object v9, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$marked:Lkotlin/jvm/functions/Function0;

    iget-object v10, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v11, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v12, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$burst$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v14, 0x0

    move-object v1, v15

    invoke-direct/range {v1 .. v14}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;ILjava/time/LocalDate;Ljava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v19, v15

    check-cast v19, Lkotlin/jvm/functions/Function3;

    new-instance v1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$view:Landroid/view/View;

    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$pause:Lexplorer/BreakDays;

    iget-boolean v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$editing:Z

    iget v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$i:I

    iget-boolean v9, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$planned:Z

    iget-object v10, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$item:Lexplorer/WeekSession;

    iget-object v11, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$saved:Ljava/util/List;

    iget-object v12, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$shake$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v13, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$open$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v14, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->$source$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object v3, v1

    move-object v4, v2

    invoke-direct/range {v3 .. v15}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/view/View;Lexplorer/BreakDays;ZIZLexplorer/WeekSession;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;)V

    move-object/from16 v20, v1

    check-cast v20, Lkotlin/jvm/functions/Function1;

    const/16 v22, 0x3

    const/16 v23, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v16, p1

    move-object/from16 v21, p2

    invoke-static/range {v16 .. v23}, Landroidx/compose/foundation/gestures/TapGestureDetectorKt;->detectTapGestures$default(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    if-ne v1, v3, :cond_0

    return-object v1

    :cond_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 2274
    return-object v1
.end method
