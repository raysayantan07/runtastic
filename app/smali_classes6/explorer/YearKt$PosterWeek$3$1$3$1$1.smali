.class final Lexplorer/YearKt$PosterWeek$3$1$3$1$1;
.super Ljava/lang/Object;
.source "Year.kt"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$PosterWeek$3;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $completion:Landroid/content/SharedPreferences;

.field final synthetic $date:Ljava/time/LocalDate;

.field final synthetic $held$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $i:I

.field final synthetic $last$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $manual$delegate:Landroidx/compose/runtime/MutableState;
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

.field final synthetic $matches:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $open:Z

.field final synthetic $pause:Lexplorer/BreakDays;

.field final synthetic $recover:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/time/LocalDate;",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $selected$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $stamp:Ljava/lang/String;

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Lexplorer/BreakDays;Lkotlin/jvm/functions/Function2;Ljava/time/LocalDate;Ljava/util/List;ZLjava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/BreakDays;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/time/LocalDate;",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;Z",
            "Ljava/time/LocalDate;",
            "Landroid/view/View;",
            "Landroid/content/SharedPreferences;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;I",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$pause:Lexplorer/BreakDays;

    iput-object p2, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$recover:Lkotlin/jvm/functions/Function2;

    iput-object p3, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$date:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$matches:Ljava/util/List;

    iput-boolean p5, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$open:Z

    iput-object p6, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$today:Ljava/time/LocalDate;

    iput-object p7, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$view:Landroid/view/View;

    iput-object p8, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$completion:Landroid/content/SharedPreferences;

    iput-object p9, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$stamp:Ljava/lang/String;

    iput-object p10, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$marked:Lkotlin/jvm/functions/Function0;

    iput p11, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$i:I

    iput-object p12, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p13, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p14, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$manual$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p15, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$held$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 25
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

    .line 5283
    move-object/from16 v0, p0

    new-instance v16, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;

    iget-object v2, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$pause:Lexplorer/BreakDays;

    iget-object v3, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$recover:Lkotlin/jvm/functions/Function2;

    iget-object v4, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$date:Ljava/time/LocalDate;

    iget-object v5, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$matches:Ljava/util/List;

    iget-boolean v6, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$open:Z

    iget-object v7, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$today:Ljava/time/LocalDate;

    iget-object v8, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$view:Landroid/view/View;

    iget-object v9, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$completion:Landroid/content/SharedPreferences;

    iget-object v10, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$stamp:Ljava/lang/String;

    iget-object v11, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$marked:Lkotlin/jvm/functions/Function0;

    iget v12, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$i:I

    iget-object v13, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v14, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v15, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$manual$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v1, v16

    invoke-direct/range {v1 .. v15}, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;-><init>(Lexplorer/BreakDays;Lkotlin/jvm/functions/Function2;Ljava/time/LocalDate;Ljava/util/List;ZLjava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;)V

    move-object/from16 v19, v16

    check-cast v19, Lkotlin/jvm/functions/Function1;

    new-instance v1, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$2;

    iget-object v2, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$held$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$2;-><init>(Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v20, v1

    check-cast v20, Lkotlin/jvm/functions/Function3;

    new-instance v7, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;

    iget-object v2, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$view:Landroid/view/View;

    iget-boolean v3, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$open:Z

    iget v4, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$i:I

    iget-object v5, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v6, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;-><init>(Landroid/view/View;ZILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;)V

    move-object/from16 v21, v7

    check-cast v21, Lkotlin/jvm/functions/Function1;

    const/16 v23, 0x1

    const/16 v24, 0x0

    const/16 v18, 0x0

    move-object/from16 v17, p1

    move-object/from16 v22, p2

    invoke-static/range {v17 .. v24}, Landroidx/compose/foundation/gestures/TapGestureDetectorKt;->detectTapGestures$default(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_0

    return-object v1

    :cond_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 5287
    return-object v1
.end method
