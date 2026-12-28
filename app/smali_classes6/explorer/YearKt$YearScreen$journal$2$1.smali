.class final Lexplorer/YearKt$YearScreen$journal$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->YearScreen(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/util/List<",
        "+",
        "Lexplorer/LogDay;",
        ">;>;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lexplorer/LogDay;",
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
.field final synthetic $breaks$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $manual:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation
.end field

.field final synthetic $recordings:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;>;"
        }
    .end annotation
.end field

.field final synthetic $schedule:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/WeekSession;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $today$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Map;Ljava/util/Map;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/WeekSession;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;>;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$journal$2$1;->$schedule:Ljava/util/Map;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$journal$2$1;->$manual:Ljava/util/Map;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$journal$2$1;->$recordings:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$journal$2$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$journal$2$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$YearScreen$journal$2$1;->$breaks$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 262
    invoke-virtual {p0}, Lexplorer/YearKt$YearScreen$journal$2$1;->invoke()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lexplorer/LogDay;",
            ">;"
        }
    .end annotation

    .line 262
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$journal$2$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lexplorer/YearKt;->access$YearScreen$lambda$6(Landroidx/compose/runtime/MutableState;)Ljava/time/LocalDate;

    move-result-object v1

    const-string v0, "access$YearScreen$lambda$6(...)"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$journal$2$1;->$schedule:Ljava/util/Map;

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$journal$2$1;->$breaks$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lexplorer/YearKt;->access$YearScreen$lambda$70(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v3

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$journal$2$1;->$manual:Ljava/util/Map;

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$journal$2$1;->$recordings:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    move-object v5, v0

    check-cast v5, Ljava/util/Map;

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$journal$2$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    move-object v6, v0

    check-cast v6, Ljava/util/Map;

    invoke-static/range {v1 .. v6}, Lexplorer/YearKt;->access$history(Ljava/time/LocalDate;Ljava/util/Map;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method
