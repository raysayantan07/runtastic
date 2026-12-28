.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/foundation/gestures/PressGestureScope;",
        "Landroidx/compose/ui/geometry/Offset;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/foundation/gestures/PressGestureScope;",
        "it",
        "Landroidx/compose/ui/geometry/Offset;"
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "explorer.YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1"
    f = "Year.kt"
    i = {}
    l = {
        0x8c7
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $burst$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $charge$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $completion:Landroid/content/SharedPreferences;

.field final synthetic $date:Ljava/time/LocalDate;

.field final synthetic $held:Lkotlin/jvm/internal/Ref$BooleanRef;

.field final synthetic $i:I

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

.field final synthetic $pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $stamp:Ljava/lang/String;

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $view:Landroid/view/View;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;ILjava/time/LocalDate;Ljava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "I",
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
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$held:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$i:I

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$date:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$today:Ljava/time/LocalDate;

    iput-object p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$view:Landroid/view/View;

    iput-object p6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$completion:Landroid/content/SharedPreferences;

    iput-object p7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$stamp:Ljava/lang/String;

    iput-object p8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$marked:Lkotlin/jvm/functions/Function0;

    iput-object p9, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p10, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p11, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p12, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$burst$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v0, 0x3

    invoke-direct {p0, v0, p13}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/gestures/PressGestureScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v1

    move-object v3, p3

    check-cast v3, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, v0, v1, v2, v3}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->invoke-d-4ec7I(Landroidx/compose/foundation/gestures/PressGestureScope;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke-d-4ec7I(Landroidx/compose/foundation/gestures/PressGestureScope;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/foundation/gestures/PressGestureScope;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v15, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;

    iget-object v2, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$held:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget v3, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$i:I

    iget-object v4, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$date:Ljava/time/LocalDate;

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$today:Ljava/time/LocalDate;

    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$view:Landroid/view/View;

    iget-object v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$completion:Landroid/content/SharedPreferences;

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$stamp:Ljava/lang/String;

    iget-object v9, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$marked:Lkotlin/jvm/functions/Function0;

    iget-object v10, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v11, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v12, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$burst$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object v1, v15

    move-object/from16 v14, p4

    invoke-direct/range {v1 .. v14}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;ILjava/time/LocalDate;Ljava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v1, p1

    iput-object v1, v15, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->L$0:Ljava/lang/Object;

    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v15, v2}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    return-object v2
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 2246
    iget v2, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    move-object/from16 v1, p1

    .local v1, "$result":Ljava/lang/Object;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local v1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .local v2, "$result":Ljava/lang/Object;
    iget-object v3, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->L$0:Ljava/lang/Object;

    check-cast v3, Landroidx/compose/foundation/gestures/PressGestureScope;

    .line 2247
    .local v3, "$this$detectTapGestures":Landroidx/compose/foundation/gestures/PressGestureScope;
    new-instance v19, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$held:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$i:I

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$date:Ljava/time/LocalDate;

    iget-object v9, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$today:Ljava/time/LocalDate;

    iget-object v10, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$view:Landroid/view/View;

    iget-object v11, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$completion:Landroid/content/SharedPreferences;

    iget-object v12, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$stamp:Ljava/lang/String;

    iget-object v13, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$marked:Lkotlin/jvm/functions/Function0;

    iget-object v14, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v15, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->$burst$delegate:Landroidx/compose/runtime/MutableIntState;

    const/16 v18, 0x0

    move-object/from16 v17, v4

    move-object/from16 v4, v19

    move-object/from16 v16, v6

    move-object v6, v3

    invoke-direct/range {v4 .. v18}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Landroidx/compose/foundation/gestures/PressGestureScope;ILjava/time/LocalDate;Ljava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v4, v19

    check-cast v4, Lkotlin/jvm/functions/Function2;

    move-object v5, v0

    check-cast v5, Lkotlin/coroutines/Continuation;

    const/4 v6, 0x1

    iput v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1;->label:I

    invoke-static {v4, v5}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    .end local v3    # "$this$detectTapGestures":Landroidx/compose/foundation/gestures/PressGestureScope;
    if-ne v3, v1, :cond_0

    .line 2246
    return-object v1

    .line 2247
    :cond_0
    move-object v1, v2

    .line 2273
    .end local v2    # "$result":Ljava/lang/Object;
    .restart local v1    # "$result":Ljava/lang/Object;
    :goto_0
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
