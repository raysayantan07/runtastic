.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$3$4$1;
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
.field final synthetic $date:Ljava/time/LocalDate;

.field final synthetic $matches:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $openRecord:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/WeeklyRecord;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pill:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Lkotlin/jvm/functions/Function1;Ljava/time/LocalDate;Ljava/util/List;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/WeeklyRecord;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$3$4$1;->$view:Landroid/view/View;

    iput-object p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$3$4$1;->$openRecord:Lkotlin/jvm/functions/Function1;

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$3$4$1;->$date:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$3$4$1;->$matches:Ljava/util/List;

    iput-object p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$3$4$1;->$pill:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 2363
    invoke-virtual {p0}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$3$4$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 5

    .line 2363
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$3$4$1;->$view:Landroid/view/View;

    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$3$4$1;->$openRecord:Lkotlin/jvm/functions/Function1;

    iget-object v2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$3$4$1;->$date:Ljava/time/LocalDate;

    iget-object v3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$3$4$1;->$matches:Ljava/util/List;

    iget-object v4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$3$4$1;->$pill:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v1, v2, v3, v4}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$showRecord(Landroid/view/View;Lkotlin/jvm/functions/Function1;Ljava/time/LocalDate;Ljava/util/List;Landroidx/compose/runtime/MutableState;)V

    return-void
.end method
