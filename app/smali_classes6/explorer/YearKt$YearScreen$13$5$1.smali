.class final Lexplorer/YearKt$YearScreen$13$5$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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
        "Lkotlin/jvm/functions/Function1<",
        "Lexplorer/Program;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "plan",
        "Lexplorer/Program;",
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
.field final synthetic $app:Landroid/content/Context;

.field final synthetic $book:Lexplorer/GoalBook;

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

.field final synthetic $marks:Landroid/content/SharedPreferences;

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


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/SharedPreferences;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lexplorer/GoalBook;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/content/SharedPreferences;",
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
            "Lexplorer/GoalBook;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$13$5$1;->$app:Landroid/content/Context;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$5$1;->$marks:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$13$5$1;->$recordings:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$13$5$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$13$5$1;->$book:Lexplorer/GoalBook;

    iput-object p6, p0, Lexplorer/YearKt$YearScreen$13$5$1;->$breaks$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 723
    move-object v0, p1

    check-cast v0, Lexplorer/Program;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$YearScreen$13$5$1;->invoke(Lexplorer/Program;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lexplorer/Program;)Ljava/lang/String;
    .locals 8
    .param p1, "plan"    # Lexplorer/Program;

    const-string v0, "plan"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 724
    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$5$1;->$app:Landroid/content/Context;

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$5$1;->$breaks$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lexplorer/YearKt;->access$YearScreen$lambda$70(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v3

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$5$1;->$marks:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v4

    const-string v0, "getAll(...)"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$5$1;->$recordings:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    move-object v5, v0

    check-cast v5, Ljava/util/Map;

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$5$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    move-object v6, v0

    check-cast v6, Ljava/util/Map;

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$5$1;->$book:Lexplorer/GoalBook;

    invoke-virtual {v0}, Lexplorer/GoalBook;->getItems()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v7

    move-object v2, p1

    invoke-static/range {v1 .. v7}, Lexplorer/YearKt;->access$exportRecovery(Landroid/content/Context;Lexplorer/Program;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
