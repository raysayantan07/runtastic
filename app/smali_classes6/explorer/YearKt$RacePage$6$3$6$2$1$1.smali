.class final Lexplorer/YearKt$RacePage$6$3$6$2$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RacePage(Lexplorer/RaceBook;Ljava/util/Map;ZLkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $closing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $confirm$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $entry:Lexplorer/Finish;

.field final synthetic $failed$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $removing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method constructor <init>(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Lexplorer/RaceBook;Lexplorer/Finish;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lexplorer/RaceBook;",
            "Lexplorer/Finish;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$removing$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$book:Lexplorer/RaceBook;

    iput-object p4, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$entry:Lexplorer/Finish;

    iput-object p5, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$closing$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$failed$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 4337
    invoke-virtual {p0}, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 11

    .line 4338
    iget-object v0, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$removing$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$RacePage$lambda$745$lambda$735$lambda$719(Landroidx/compose/runtime/MutableState;Z)V

    .line 4339
    iget-object v2, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;

    iget-object v4, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$book:Lexplorer/RaceBook;

    iget-object v5, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$entry:Lexplorer/Finish;

    iget-object v6, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$closing$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$failed$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, p0, Lexplorer/YearKt$RacePage$6$3$6$2$1$1;->$removing$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v10, 0x0

    move-object v3, v0

    invoke-direct/range {v3 .. v10}, Lexplorer/YearKt$RacePage$6$3$6$2$1$1$1;-><init>(Lexplorer/RaceBook;Lexplorer/Finish;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    .line 4348
    return-void
.end method
