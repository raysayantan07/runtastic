.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/geometry/Offset;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0004\u0008\u0004\u0010\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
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

.field final synthetic $held:Lkotlin/jvm/internal/Ref$BooleanRef;

.field final synthetic $i:I

.field final synthetic $item:Lexplorer/WeekSession;

.field final synthetic $open$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $pause:Lexplorer/BreakDays;

.field final synthetic $planned:Z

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
.method constructor <init>(Lkotlin/jvm/internal/Ref$BooleanRef;Landroid/view/View;Lexplorer/BreakDays;ZIZLexplorer/WeekSession;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/internal/Ref$BooleanRef;",
            "Landroid/view/View;",
            "Lexplorer/BreakDays;",
            "ZIZ",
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

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$held:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$view:Landroid/view/View;

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$pause:Lexplorer/BreakDays;

    iput-boolean p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$editing:Z

    iput p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$i:I

    iput-boolean p6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$planned:Z

    iput-object p7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$item:Lexplorer/WeekSession;

    iput-object p8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$saved:Ljava/util/List;

    iput-object p9, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$shake$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p10, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$open$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p11, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p12, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$source$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2246
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->invoke-k-4lQ0M(J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-k-4lQ0M(J)V
    .locals 12
    .param p1, "it"    # J

    .line 2273
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$held:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v0, v0, Lkotlin/jvm/internal/Ref$BooleanRef;->element:Z

    if-nez v0, :cond_0

    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$view:Landroid/view/View;

    iget-object v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$pause:Lexplorer/BreakDays;

    iget-boolean v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$editing:Z

    iget v4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$i:I

    iget-boolean v5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$planned:Z

    iget-object v6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$item:Lexplorer/WeekSession;

    iget-object v7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$saved:Ljava/util/List;

    iget-object v8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$shake$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v9, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$open$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v10, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$2;->$source$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static/range {v1 .. v11}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$94$tapDay(Landroid/view/View;Lexplorer/BreakDays;ZIZLexplorer/WeekSession;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;)V

    :cond_0
    return-void
.end method
