.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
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
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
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
    c = "explorer.YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1"
    f = "Year.kt"
    i = {
        0x1
    }
    l = {
        0x8ca,
        0x8d4
    }
    m = "invokeSuspend"
    n = {
        "start"
    }
    s = {
        "J$0"
    }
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

.field J$0:J

.field label:I


# direct methods
.method constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/time/LocalDate;Ljava/time/LocalDate;Landroid/view/View;ILandroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Landroid/view/View;",
            "I",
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
            "Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$held:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$date:Ljava/time/LocalDate;

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$today:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$view:Landroid/view/View;

    iput p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$i:I

    iput-object p6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$completion:Landroid/content/SharedPreferences;

    iput-object p7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$stamp:Ljava/lang/String;

    iput-object p8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$marked:Lkotlin/jvm/functions/Function0;

    iput-object p9, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p10, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p11, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p12, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$burst$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p13}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    new-instance v15, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;

    iget-object v2, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$held:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-object v3, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$date:Ljava/time/LocalDate;

    iget-object v4, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$today:Ljava/time/LocalDate;

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$view:Landroid/view/View;

    iget v6, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$i:I

    iget-object v7, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$completion:Landroid/content/SharedPreferences;

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$stamp:Ljava/lang/String;

    iget-object v9, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$marked:Lkotlin/jvm/functions/Function0;

    iget-object v10, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v11, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v12, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$burst$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object v1, v15

    move-object/from16 v14, p2

    invoke-direct/range {v1 .. v14}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;-><init>(Lkotlin/jvm/internal/Ref$BooleanRef;Ljava/time/LocalDate;Ljava/time/LocalDate;Landroid/view/View;ILandroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Lkotlin/coroutines/Continuation;)V

    check-cast v15, Lkotlin/coroutines/Continuation;

    return-object v15
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 2249
    iget v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->label:I

    const/4 v2, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x1

    packed-switch v1, :pswitch_data_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .local p1, "$result":Ljava/lang/Object;
    :pswitch_0
    iget-wide v5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->J$0:J

    .local v5, "start":J
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object v1, v0

    move-object v0, p1

    move-object p1, p0

    goto/16 :goto_1

    .end local v5    # "start":J
    :pswitch_1
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_0

    .end local p1    # "$result":Ljava/lang/Object;
    :pswitch_2
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 2250
    .restart local p1    # "$result":Ljava/lang/Object;
    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    iput v4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->label:I

    const-wide/16 v5, 0xf5

    invoke-static {v5, v6, v1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_0

    .line 2249
    return-object v0

    .line 2251
    :cond_0
    :goto_0
    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$held:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-boolean v4, v1, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    .line 2252
    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$date:Ljava/time/LocalDate;

    iget-object v5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$today:Ljava/time/LocalDate;

    check-cast v5, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {v1, v5}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v1

    if-lez v1, :cond_1

    .line 2253
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$view:Landroid/view/View;

    invoke-static {v0}, Lexplorer/YearKt;->access$selectionTick(Landroid/view/View;)V

    .line 2254
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "Future days are locked"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    move-object v0, p1

    move-object p1, p0

    goto/16 :goto_2

    .line 2256
    :cond_1
    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    iget v5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$i:I

    invoke-static {v1, v5}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$3(Landroidx/compose/runtime/MutableIntState;I)V

    .line 2257
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    move-object v1, v0

    move-object v0, p1

    move-object p1, p0

    .line 2259
    .end local p0    # "this":Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;
    .local v0, "$result":Ljava/lang/Object;
    .restart local v5    # "start":J
    .local p1, "this":Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;
    :cond_2
    iget-object v7, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    sub-long/2addr v8, v5

    long-to-float v8, v8

    const v9, 0x44834000    # 1050.0f

    div-float/2addr v8, v9

    invoke-static {v8, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v8

    invoke-static {v7, v8}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$29(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 2260
    iget-object v7, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v7}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$28(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v7

    cmpg-float v7, v7, v3

    if-gez v7, :cond_4

    sget-object v7, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1$1;->INSTANCE:Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1$1;

    check-cast v7, Lkotlin/jvm/functions/Function1;

    move-object v8, p1

    check-cast v8, Lkotlin/coroutines/Continuation;

    iput-wide v5, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->J$0:J

    const/4 v9, 0x2

    iput v9, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->label:I

    invoke-static {v7, v8}, Landroidx/compose/runtime/MonotonicFrameClockKt;->withFrameNanos(Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v1, :cond_3

    .line 2249
    return-object v1

    .line 2261
    :cond_3
    :goto_1
    nop

    :cond_4
    iget-object v7, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v7}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$28(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v7

    cmpg-float v7, v7, v3

    if-ltz v7, :cond_2

    .line 2262
    .end local v5    # "start":J
    iget-object v1, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->hasWindowFocus()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 2263
    iget-object v1, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$25(Landroidx/compose/runtime/MutableState;)Z

    move-result v3

    xor-int/2addr v3, v4

    invoke-static {v1, v3}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$26(Landroidx/compose/runtime/MutableState;Z)V

    .line 2264
    iget-object v1, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$burst$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$42(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    iget-object v3, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$burst$delegate:Landroidx/compose/runtime/MutableIntState;

    add-int/2addr v1, v4

    invoke-static {v3, v1}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$43(Landroidx/compose/runtime/MutableIntState;I)V

    .line 2265
    iget-object v1, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$completion:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v3, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$stamp:Ljava/lang/String;

    iget-object v4, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$manualDone$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$25(Landroidx/compose/runtime/MutableState;)Z

    move-result v4

    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v1, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$marked:Lkotlin/jvm/functions/Function0;

    invoke-interface {v1}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    .line 2266
    iget-object v1, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$view:Landroid/view/View;

    invoke-static {v1}, Lexplorer/YearKt;->access$actionTap(Landroid/view/View;)V

    .line 2268
    :cond_5
    iget-object v1, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$2(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    iget v3, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$i:I

    if-ne v1, v3, :cond_6

    iget-object v1, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$pressedDay$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v3, -0x1

    invoke-static {v1, v3}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$3(Landroidx/compose/runtime/MutableIntState;I)V

    :cond_6
    iget-object v1, p1, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1;->$charge$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1, v2}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$29(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 2270
    :goto_2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
