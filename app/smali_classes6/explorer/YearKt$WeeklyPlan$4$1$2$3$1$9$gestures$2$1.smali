.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4$1$2;->invoke(Landroidx/compose/foundation/pager/PagerScope;ILandroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke"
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
.method constructor <init>(Landroid/view/View;Lexplorer/BreakDays;ZIZLexplorer/WeekSession;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$view:Landroid/view/View;

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$pause:Lexplorer/BreakDays;

    iput-boolean p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$editing:Z

    iput p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$i:I

    iput-boolean p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$planned:Z

    iput-object p6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$item:Lexplorer/WeekSession;

    iput-object p7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$saved:Ljava/util/List;

    iput-object p8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$shake$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p9, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$open$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p10, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p11, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$source$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 2243
    invoke-virtual {p0}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 11

    .line 2243
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$view:Landroid/view/View;

    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$pause:Lexplorer/BreakDays;

    iget-boolean v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$editing:Z

    iget v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$i:I

    iget-boolean v4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$planned:Z

    iget-object v5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$item:Lexplorer/WeekSession;

    iget-object v6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$saved:Ljava/util/List;

    iget-object v7, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$shake$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$open$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v9, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$2$1;->$source$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static/range {v0 .. v10}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$94$tapDay(Landroid/view/View;Lexplorer/BreakDays;ZIZLexplorer/WeekSession;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;)V

    return-void
.end method
