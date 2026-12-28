.class final Lexplorer/YearKt$RaceEditor$3$5$1$1$4$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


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

.field final synthetic $link$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/Instant;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showStats$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/Instant;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlin/Pair<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;[D>;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceEditor$3$5$1$1$4$2$1;->$link$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lexplorer/YearKt$RaceEditor$3$5$1$1$4$2$1;->$showStats$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lexplorer/YearKt$RaceEditor$3$5$1$1$4$2$1;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 4505
    invoke-virtual {p0}, Lexplorer/YearKt$RaceEditor$3$5$1$1$4$2$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 3

    .line 4505
    iget-object v0, p0, Lexplorer/YearKt$RaceEditor$3$5$1$1$4$2$1;->$link$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$RaceEditor$lambda$784(Landroidx/compose/runtime/MutableState;Ljava/time/Instant;)V

    iget-object v0, p0, Lexplorer/YearKt$RaceEditor$3$5$1$1$4$2$1;->$showStats$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$RaceEditor$lambda$750(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v0, p0, Lexplorer/YearKt$RaceEditor$3$5$1$1$4$2$1;->$extra$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    new-array v1, v1, [D

    invoke-static {v2, v1}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v1

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$RaceEditor$lambda$787(Landroidx/compose/runtime/MutableState;Lkotlin/Pair;)V

    return-void
.end method
