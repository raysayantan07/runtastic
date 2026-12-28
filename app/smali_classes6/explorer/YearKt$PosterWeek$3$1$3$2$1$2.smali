.class final Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->invoke(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0004\u0008\u0002\u0010\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke",
        "()Ljava/lang/Boolean;"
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

    iput-object p1, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$pause:Lexplorer/BreakDays;

    iput-object p2, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$recover:Lkotlin/jvm/functions/Function2;

    iput-object p3, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$date:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$matches:Ljava/util/List;

    iput-boolean p5, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$open:Z

    iput-object p6, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$today:Ljava/time/LocalDate;

    iput-object p7, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$view:Landroid/view/View;

    iput-object p8, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$completion:Landroid/content/SharedPreferences;

    iput-object p9, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$stamp:Ljava/lang/String;

    iput-object p10, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$marked:Lkotlin/jvm/functions/Function0;

    iput p11, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$i:I

    iput-object p12, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p13, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p14, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$manual$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Boolean;
    .locals 14

    .line 5289
    iget-object v0, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$pause:Lexplorer/BreakDays;

    iget-object v1, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$recover:Lkotlin/jvm/functions/Function2;

    iget-object v2, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$date:Ljava/time/LocalDate;

    iget-object v3, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$matches:Ljava/util/List;

    iget-boolean v4, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$open:Z

    iget-object v5, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$today:Ljava/time/LocalDate;

    iget-object v6, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$view:Landroid/view/View;

    iget-object v7, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$completion:Landroid/content/SharedPreferences;

    iget-object v8, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$stamp:Ljava/lang/String;

    iget-object v9, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$marked:Lkotlin/jvm/functions/Function0;

    iget v10, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$i:I

    iget-object v11, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v12, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v13, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->$manual$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static/range {v0 .. v13}, Lexplorer/YearKt$PosterWeek$3;->access$invoke$lambda$37$complete(Lexplorer/BreakDays;Lkotlin/jvm/functions/Function2;Ljava/time/LocalDate;Ljava/util/List;ZLjava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;)V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 5289
    invoke-virtual {p0}, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;->invoke()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
