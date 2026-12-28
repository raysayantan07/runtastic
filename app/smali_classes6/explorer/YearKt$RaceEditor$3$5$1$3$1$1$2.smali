.class final Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1;->invoke()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0006\n\u0000\n\u0002\u0010\u0002\u0010\u0000\u001a\u00020\u0001H\n"
    }
    d2 = {
        "<anonymous>",
        ""
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "explorer.YearKt$RaceEditor$3$5$1$3$1$1$2"
    f = "Year.kt"
    i = {
        0x0
    }
    l = {
        0x11d2
    }
    m = "invokeSuspend"
    n = {
        "f"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $bib$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $category$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $city$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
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

.field final synthetic $dist:Ljava/lang/Double;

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

.field final synthetic $files:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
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

.field final synthetic $name$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $original:Lexplorer/Finish;

.field final synthetic $photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $saved:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/Finish;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $secs:Ljava/lang/Double;

.field final synthetic $startText$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $wave$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field L$0:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Lexplorer/Finish;Ljava/lang/Double;Ljava/lang/Double;Landroidx/compose/runtime/snapshots/SnapshotStateList;Ljava/util/List;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lexplorer/RaceBook;Lkotlin/coroutines/Continuation;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Finish;",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/Finish;",
            "Lkotlin/Unit;",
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
            "Ljava/time/Instant;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlin/Pair<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[D>;>;",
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
            "Lexplorer/RaceBook;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$original:Lexplorer/Finish;

    move-object/from16 v2, p2

    iput-object v2, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$dist:Ljava/lang/Double;

    move-object/from16 v3, p3

    iput-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$secs:Ljava/lang/Double;

    move-object/from16 v4, p4

    iput-object v4, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-object/from16 v5, p5

    iput-object v5, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$files:Ljava/util/List;

    move-object/from16 v6, p6

    iput-object v6, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$saved:Lkotlin/jvm/functions/Function1;

    move-object/from16 v7, p7

    iput-object v7, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$name$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v8, p8

    iput-object v8, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$bib$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v9, p9

    iput-object v9, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$day$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v10, p10

    iput-object v10, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$link$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v11, p11

    iput-object v11, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v12, p12

    iput-object v12, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$city$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v13, p13

    iput-object v13, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$category$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v14, p14

    iput-object v14, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$wave$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v15, p15

    iput-object v15, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$startText$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v1, p16

    iput-object v1, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$book:Lexplorer/RaceBook;

    const/4 v1, 0x1

    move-object/from16 v2, p17

    invoke-direct {v0, v1, v2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v18, p1

    new-instance v19, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;

    move-object/from16 v1, v19

    iget-object v2, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$original:Lexplorer/Finish;

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$dist:Ljava/lang/Double;

    iget-object v4, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$secs:Ljava/lang/Double;

    iget-object v5, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    iget-object v6, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$files:Ljava/util/List;

    iget-object v7, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$saved:Lkotlin/jvm/functions/Function1;

    iget-object v8, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$name$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$bib$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$day$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$link$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v12, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v13, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$city$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v14, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$category$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v15, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$wave$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v20, v1

    iget-object v1, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$startText$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v16, v1

    iget-object v1, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$book:Lexplorer/RaceBook;

    move-object/from16 v17, v1

    move-object/from16 v1, v20

    invoke-direct/range {v1 .. v18}, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;-><init>(Lexplorer/Finish;Ljava/lang/Double;Ljava/lang/Double;Landroidx/compose/runtime/snapshots/SnapshotStateList;Ljava/util/List;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lexplorer/RaceBook;Lkotlin/coroutines/Continuation;)V

    check-cast v19, Lkotlin/coroutines/Continuation;

    return-object v19
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 4560
    iget v2, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->label:I

    packed-switch v2, :pswitch_data_0

    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_0
    move-object/from16 v1, p1

    .local v1, "$result":Ljava/lang/Object;
    iget-object v2, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->L$0:Ljava/lang/Object;

    check-cast v2, Lexplorer/Finish;

    .local v2, "f":Lexplorer/Finish;
    invoke-static {v1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto/16 :goto_0

    .end local v1    # "$result":Ljava/lang/Object;
    .end local v2    # "f":Lexplorer/Finish;
    :pswitch_1
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    .line 4561
    .local v2, "$result":Ljava/lang/Object;
    new-instance v20, Lexplorer/Finish;

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$original:Lexplorer/Finish;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lexplorer/Finish;->getId()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    :cond_0
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "toString(...)"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    move-object v4, v3

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$name$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$RaceEditor$lambda$764(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$bib$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$RaceEditor$lambda$767(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v6

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$day$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$RaceEditor$lambda$772(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v7

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$dist:Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v8

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$secs:Ljava/lang/Double;

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v3}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->toList()Ljava/util/List;

    move-result-object v12

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$link$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$RaceEditor$lambda$783(Landroidx/compose/runtime/MutableState;)Ljava/time/Instant;

    move-result-object v13

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$RaceEditor$lambda$786(Landroidx/compose/runtime/MutableState;)Lkotlin/Pair;

    move-result-object v3

    invoke-virtual {v3}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v3

    move-object v14, v3

    check-cast v14, Ljava/util/List;

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$RaceEditor$lambda$786(Landroidx/compose/runtime/MutableState;)Lkotlin/Pair;

    move-result-object v3

    invoke-virtual {v3}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v3

    move-object v15, v3

    check-cast v15, [D

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$city$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$RaceEditor$lambda$758(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v16

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$category$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$RaceEditor$lambda$761(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v17

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$wave$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$RaceEditor$lambda$752(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v18

    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$startText$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$RaceEditor$lambda$755(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v19

    move-object/from16 v3, v20

    invoke-direct/range {v3 .. v19}, Lexplorer/Finish;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDLjava/util/List;Ljava/time/Instant;Ljava/util/List;[DLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 4562
    .local v3, "f":Lexplorer/Finish;
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v4

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v5, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;

    iget-object v6, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$book:Lexplorer/RaceBook;

    iget-object v7, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$original:Lexplorer/Finish;

    const/4 v8, 0x0

    invoke-direct {v5, v6, v3, v7, v8}, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$1;-><init>(Lexplorer/RaceBook;Lexplorer/Finish;Lexplorer/Finish;Lkotlin/coroutines/Continuation;)V

    check-cast v5, Lkotlin/jvm/functions/Function2;

    move-object v6, v0

    check-cast v6, Lkotlin/coroutines/Continuation;

    iput-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->L$0:Ljava/lang/Object;

    const/4 v7, 0x1

    iput v7, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->label:I

    invoke-static {v4, v5, v6}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_2

    .line 4560
    return-object v1

    .line 4562
    :cond_2
    move-object v1, v2

    move-object v2, v3

    .line 4569
    .end local v3    # "f":Lexplorer/Finish;
    .restart local v1    # "$result":Ljava/lang/Object;
    .local v2, "f":Lexplorer/Finish;
    :goto_0
    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$files:Ljava/util/List;

    new-instance v4, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$2;

    invoke-direct {v4, v2}, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2$2;-><init>(Lexplorer/Finish;)V

    check-cast v4, Lkotlin/jvm/functions/Function1;

    invoke-static {v3, v4}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 4570
    iget-object v3, v0, Lexplorer/YearKt$RaceEditor$3$5$1$3$1$1$2;->$saved:Lkotlin/jvm/functions/Function1;

    invoke-interface {v3, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4571
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
