.class final Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RaceEditor$3$4$1$1;->invoke(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V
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
.field final synthetic $at:Ljava/time/ZonedDateTime;

.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $choosing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $day$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $e:Lexplorer/Effort;

.field final synthetic $extra$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlin/Pair<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[D>;>;"
        }
    .end annotation
.end field

.field final synthetic $km$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $link$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/Instant;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $loaded:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $message$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $startText$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $time$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $working$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Map;Ljava/time/ZonedDateTime;Lexplorer/Effort;Lexplorer/RaceBook;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "+",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;",
            "Ljava/time/ZonedDateTime;",
            "Lexplorer/Effort;",
            "Lexplorer/RaceBook;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlin/Pair<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[D>;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/Instant;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$loaded:Ljava/util/Map;

    iput-object p2, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$at:Ljava/time/ZonedDateTime;

    iput-object p3, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$e:Lexplorer/Effort;

    iput-object p4, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$book:Lexplorer/RaceBook;

    iput-object p5, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$link$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$startText$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$day$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$km$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p10, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$time$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p11, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$choosing$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p12, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p13, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$working$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p14, p0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 4485
    invoke-virtual {p0}, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 18

    .line 4486
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$working$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    new-instance v17, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;

    iget-object v5, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$loaded:Ljava/util/Map;

    iget-object v6, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$at:Ljava/time/ZonedDateTime;

    iget-object v7, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$e:Lexplorer/Effort;

    iget-object v8, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$book:Lexplorer/RaceBook;

    iget-object v9, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$link$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$startText$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v12, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$day$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$km$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v14, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$time$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1;->$choosing$delegate:Landroidx/compose/runtime/MutableState;

    const/16 v16, 0x0

    move-object/from16 v4, v17

    invoke-direct/range {v4 .. v16}, Lexplorer/YearKt$RaceEditor$3$4$1$1$2$1$1;-><init>(Ljava/util/Map;Ljava/time/ZonedDateTime;Lexplorer/Effort;Lexplorer/RaceBook;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v5, v17

    check-cast v5, Lkotlin/jvm/functions/Function1;

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v7}, Lexplorer/YearKt;->RaceEditor$job$default(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    .line 4492
    return-void
.end method
