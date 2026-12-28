.class final Lexplorer/YearKt$ClearPlanButton$2$3$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$ClearPlanButton$2$3$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "explorer.YearKt$ClearPlanButton$2$3$1$1"
    f = "Year.kt"
    i = {}
    l = {
        0xc29
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $fill$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $onClear$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $view:Landroid/view/View;

.field final synthetic $warning$delegate:Landroidx/compose/runtime/MutableIntState;

.field private synthetic L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroid/view/View;",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;>;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$ClearPlanButton$2$3$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p2, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->$view:Landroid/view/View;

    iput-object p3, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->$onClear$delegate:Landroidx/compose/runtime/State;

    iput-object p4, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->$warning$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v0, 0x3

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    invoke-virtual {p0, v0, v1, v2, v3}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->invoke-d-4ec7I(Landroidx/compose/foundation/gestures/PressGestureScope;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke-d-4ec7I(Landroidx/compose/foundation/gestures/PressGestureScope;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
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

    new-instance v6, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;

    iget-object v1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v2, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->$view:Landroid/view/View;

    iget-object v3, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->$onClear$delegate:Landroidx/compose/runtime/State;

    iget-object v4, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->$warning$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object v0, v6

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;-><init>(Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v6, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->L$0:Ljava/lang/Object;

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v6, v0}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 3112
    iget v1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->label:I

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .restart local p1    # "$result":Ljava/lang/Object;
    iget-object v1, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->L$0:Ljava/lang/Object;

    check-cast v1, Landroidx/compose/foundation/gestures/PressGestureScope;

    .line 3113
    .local v1, "$this$detectTapGestures":Landroidx/compose/foundation/gestures/PressGestureScope;
    new-instance v9, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;

    iget-object v4, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->$fill$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v5, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->$view:Landroid/view/View;

    iget-object v6, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->$onClear$delegate:Landroidx/compose/runtime/State;

    iget-object v7, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->$warning$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v8, 0x0

    move-object v2, v9

    move-object v3, v1

    invoke-direct/range {v2 .. v8}, Lexplorer/YearKt$ClearPlanButton$2$3$1$1$1;-><init>(Landroidx/compose/foundation/gestures/PressGestureScope;Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    const/4 v3, 0x1

    iput v3, p0, Lexplorer/YearKt$ClearPlanButton$2$3$1$1;->label:I

    invoke-static {v9, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->coroutineScope(Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    .end local v1    # "$this$detectTapGestures":Landroidx/compose/foundation/gestures/PressGestureScope;
    if-ne v1, v0, :cond_0

    .line 3112
    return-object v0

    .line 3131
    :cond_0
    :goto_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
