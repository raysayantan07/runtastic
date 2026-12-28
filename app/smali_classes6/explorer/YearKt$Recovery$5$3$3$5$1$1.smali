.class final Lexplorer/YearKt$Recovery$5$3$3$5$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$Recovery$5$3$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $b:Lexplorer/BreakDays;

.field final synthetic $breaks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $update:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $warning$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function1;Ljava/util/List;Lexplorer/BreakDays;Ljava/time/LocalDate;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lexplorer/BreakDays;",
            "Ljava/time/LocalDate;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;->$update:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;->$breaks:Ljava/util/List;

    iput-object p3, p0, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;->$b:Lexplorer/BreakDays;

    iput-object p4, p0, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;->$today:Ljava/time/LocalDate;

    iput-object p5, p0, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 3397
    invoke-virtual {p0}, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 8

    .line 3398
    iget-object v0, p0, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;->$update:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;->$breaks:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    iget-object v2, p0, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;->$b:Lexplorer/BreakDays;

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->minus(Ljava/lang/Iterable;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    iget-object v2, p0, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;->$b:Lexplorer/BreakDays;

    iget-object v3, p0, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;->$today:Ljava/time/LocalDate;

    const-wide/16 v4, 0x1

    invoke-virtual {v3, v4, v5}, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;

    move-result-object v4

    const/4 v6, 0x5

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lexplorer/BreakDays;->copy$default(Lexplorer/BreakDays;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/lang/String;ILjava/lang/Object;)Lexplorer/BreakDays;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lexplorer/YearKt$Recovery$5$3$3$5$1$1;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    const-string v1, "Training resumes today."

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$Recovery$lambda$535(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 3399
    return-void
.end method
