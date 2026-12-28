.class final Lexplorer/YearKt$RaceEditor$3$4$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceEditor(Lexplorer/RaceBook;Ljava/util/Map;ZLexplorer/Finish;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/foundation/lazy/LazyListScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/foundation/lazy/LazyListScope;",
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

.field final synthetic $list:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/Effort;",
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
.method constructor <init>(Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Ljava/util/Map;Lexplorer/RaceBook;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lexplorer/Effort;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "+",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;",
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
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$list:Ljava/util/List;

    iput-object p2, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$loaded:Ljava/util/Map;

    iput-object p4, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$book:Lexplorer/RaceBook;

    iput-object p5, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$link$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$startText$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$day$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$km$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p10, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$time$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p11, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$choosing$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p12, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$working$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p13, p0, Lexplorer/YearKt$RaceEditor$3$4$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4481
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$RaceEditor$3$4$1;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .locals 24
    .param p1, "$this$LazyColumn"    # Landroidx/compose/foundation/lazy/LazyListScope;

    move-object/from16 v0, p0

    const-string v1, "$this$LazyColumn"

    move-object/from16 v9, p1

    invoke-static {v9, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4482
    iget-object v1, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$list:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    new-instance v1, Lexplorer/YearKt$RaceEditor$3$4$1$1;

    iget-object v11, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$list:Ljava/util/List;

    iget-object v12, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v13, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$loaded:Ljava/util/Map;

    iget-object v14, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$book:Lexplorer/RaceBook;

    iget-object v15, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$link$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$startText$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$day$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$km$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$time$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$choosing$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$working$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, v0, Lexplorer/YearKt$RaceEditor$3$4$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v22, v10

    move-object v10, v1

    move-object/from16 v16, v2

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move-object/from16 v21, v8

    move-object/from16 v23, v9

    invoke-direct/range {v10 .. v23}, Lexplorer/YearKt$RaceEditor$3$4$1$1;-><init>(Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Ljava/util/Map;Lexplorer/RaceBook;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V

    const v2, -0x3f9fefd1

    const/4 v4, 0x1

    invoke-static {v2, v4, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function4;

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v8}, Landroidx/compose/foundation/lazy/LazyListScope;->items$default(Landroidx/compose/foundation/lazy/LazyListScope;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;ILjava/lang/Object;)V

    .line 4494
    return-void
.end method
