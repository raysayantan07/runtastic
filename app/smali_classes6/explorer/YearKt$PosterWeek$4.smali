.class final Lexplorer/YearKt$PosterWeek$4;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->PosterWeek(Landroidx/compose/ui/Modifier;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/util/List;Ljava/util/Map;Ljava/util/List;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $$changed:I

.field final synthetic $breaks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $days:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $live:Z

.field final synthetic $marked:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $modifier:Landroidx/compose/ui/Modifier;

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

.field final synthetic $recordings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;>;"
        }
    .end annotation
.end field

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

.field final synthetic $start:Ljava/time/LocalDate;

.field final synthetic $today:Ljava/time/LocalDate;


# direct methods
.method constructor <init>(Landroidx/compose/ui/Modifier;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/util/List;Ljava/util/Map;Ljava/util/List;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/Modifier;",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "+",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "+",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;>;",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;Z",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/time/LocalDate;",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/WeeklyRecord;",
            "Lkotlin/Unit;",
            ">;I)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$PosterWeek$4;->$modifier:Landroidx/compose/ui/Modifier;

    iput-object p2, p0, Lexplorer/YearKt$PosterWeek$4;->$start:Ljava/time/LocalDate;

    iput-object p3, p0, Lexplorer/YearKt$PosterWeek$4;->$today:Ljava/time/LocalDate;

    iput-object p4, p0, Lexplorer/YearKt$PosterWeek$4;->$days:Ljava/util/List;

    iput-object p5, p0, Lexplorer/YearKt$PosterWeek$4;->$recordings:Ljava/util/Map;

    iput-object p6, p0, Lexplorer/YearKt$PosterWeek$4;->$breaks:Ljava/util/List;

    iput-boolean p7, p0, Lexplorer/YearKt$PosterWeek$4;->$live:Z

    iput-object p8, p0, Lexplorer/YearKt$PosterWeek$4;->$marked:Lkotlin/jvm/functions/Function0;

    iput-object p9, p0, Lexplorer/YearKt$PosterWeek$4;->$recover:Lkotlin/jvm/functions/Function2;

    iput-object p10, p0, Lexplorer/YearKt$PosterWeek$4;->$openRecord:Lkotlin/jvm/functions/Function1;

    iput p11, p0, Lexplorer/YearKt$PosterWeek$4;->$$changed:I

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$PosterWeek$4;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 12

    iget-object v0, p0, Lexplorer/YearKt$PosterWeek$4;->$modifier:Landroidx/compose/ui/Modifier;

    iget-object v1, p0, Lexplorer/YearKt$PosterWeek$4;->$start:Ljava/time/LocalDate;

    iget-object v2, p0, Lexplorer/YearKt$PosterWeek$4;->$today:Ljava/time/LocalDate;

    iget-object v3, p0, Lexplorer/YearKt$PosterWeek$4;->$days:Ljava/util/List;

    iget-object v4, p0, Lexplorer/YearKt$PosterWeek$4;->$recordings:Ljava/util/Map;

    iget-object v5, p0, Lexplorer/YearKt$PosterWeek$4;->$breaks:Ljava/util/List;

    iget-boolean v6, p0, Lexplorer/YearKt$PosterWeek$4;->$live:Z

    iget-object v7, p0, Lexplorer/YearKt$PosterWeek$4;->$marked:Lkotlin/jvm/functions/Function0;

    iget-object v8, p0, Lexplorer/YearKt$PosterWeek$4;->$recover:Lkotlin/jvm/functions/Function2;

    iget-object v9, p0, Lexplorer/YearKt$PosterWeek$4;->$openRecord:Lkotlin/jvm/functions/Function1;

    iget v10, p0, Lexplorer/YearKt$PosterWeek$4;->$$changed:I

    or-int/lit8 v10, v10, 0x1

    invoke-static {v10}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v11

    move-object v10, p1

    invoke-static/range {v0 .. v11}, Lexplorer/YearKt;->access$PosterWeek(Landroidx/compose/ui/Modifier;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/util/List;Ljava/util/Map;Ljava/util/List;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    return-void
.end method
