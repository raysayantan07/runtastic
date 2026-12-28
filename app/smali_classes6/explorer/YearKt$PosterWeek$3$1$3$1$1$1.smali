.class final Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $completion:Landroid/content/SharedPreferences;

.field final synthetic $date:Ljava/time/LocalDate;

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
.method constructor <init>(Lexplorer/BreakDays;Lkotlin/jvm/functions/Function2;Ljava/time/LocalDate;Ljava/util/List;ZLjava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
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
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$pause:Lexplorer/BreakDays;

    iput-object p2, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$recover:Lkotlin/jvm/functions/Function2;

    iput-object p3, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$date:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$matches:Ljava/util/List;

    iput-boolean p5, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$open:Z

    iput-object p6, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$today:Ljava/time/LocalDate;

    iput-object p7, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$view:Landroid/view/View;

    iput-object p8, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$completion:Landroid/content/SharedPreferences;

    iput-object p9, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$stamp:Ljava/lang/String;

    iput-object p10, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$marked:Lkotlin/jvm/functions/Function0;

    iput p11, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$i:I

    iput-object p12, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p13, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p14, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$manual$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;

    .line 5283
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->invoke-k-4lQ0M(J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-k-4lQ0M(J)V
    .locals 15
    .param p1, "it"    # J

    .line 5286
    move-object v0, p0

    iget-object v1, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$pause:Lexplorer/BreakDays;

    iget-object v2, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$recover:Lkotlin/jvm/functions/Function2;

    iget-object v3, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$date:Ljava/time/LocalDate;

    iget-object v4, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$matches:Ljava/util/List;

    iget-boolean v5, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$open:Z

    iget-object v6, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$today:Ljava/time/LocalDate;

    iget-object v7, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$view:Landroid/view/View;

    iget-object v8, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$completion:Landroid/content/SharedPreferences;

    iget-object v9, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$stamp:Ljava/lang/String;

    iget-object v10, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$marked:Lkotlin/jvm/functions/Function0;

    iget v11, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$i:I

    iget-object v12, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v13, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v14, v0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$1;->$manual$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static/range {v1 .. v14}, Lexplorer/YearKt$PosterWeek$3;->access$invoke$lambda$37$complete(Lexplorer/BreakDays;Lkotlin/jvm/functions/Function2;Ljava/time/LocalDate;Ljava/util/List;ZLjava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;)V

    return-void
.end method
