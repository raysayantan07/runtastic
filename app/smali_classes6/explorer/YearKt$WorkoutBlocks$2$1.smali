.class final Lexplorer/YearKt$WorkoutBlocks$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->WorkoutBlocks(Lexplorer/WeekSession;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $item:Lexplorer/WeekSession;

.field final synthetic $update:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/WeekSession;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function1;Lexplorer/WeekSession;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/WeekSession;",
            "Lkotlin/Unit;",
            ">;",
            "Lexplorer/WeekSession;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WorkoutBlocks$2$1;->$update:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lexplorer/YearKt$WorkoutBlocks$2$1;->$item:Lexplorer/WeekSession;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 3036
    invoke-virtual {p0}, Lexplorer/YearKt$WorkoutBlocks$2$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 15

    .line 3037
    iget-object v0, p0, Lexplorer/YearKt$WorkoutBlocks$2$1;->$update:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lexplorer/YearKt$WorkoutBlocks$2$1;->$item:Lexplorer/WeekSession;

    invoke-virtual {v1}, Lexplorer/WeekSession;->getIntervals()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    iget-object v2, p0, Lexplorer/YearKt$WorkoutBlocks$2$1;->$item:Lexplorer/WeekSession;

    invoke-virtual {v2}, Lexplorer/WeekSession;->getIntervals()Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->lastOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lexplorer/RepeatPair;

    if-eqz v3, :cond_0

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-static/range {v3 .. v8}, Lexplorer/RepeatPair;->copy$default(Lexplorer/RepeatPair;Lexplorer/Leg;Lexplorer/Leg;IILjava/lang/Object;)Lexplorer/RepeatPair;

    move-result-object v2

    if-nez v2, :cond_1

    :cond_0
    new-instance v2, Lexplorer/RepeatPair;

    const/4 v7, 0x7

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, v2

    invoke-direct/range {v3 .. v8}, Lexplorer/RepeatPair;-><init>(Lexplorer/Leg;Lexplorer/Leg;IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    :cond_1
    invoke-static {v1, v2}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    iget-object v3, p0, Lexplorer/YearKt$WorkoutBlocks$2$1;->$item:Lexplorer/WeekSession;

    const/16 v13, 0xb5

    const/4 v14, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    invoke-static/range {v3 .. v14}, Lexplorer/WeekSession;->copy$default(Lexplorer/WeekSession;IILjava/lang/String;DLjava/util/List;ZLjava/util/List;Ljava/util/List;ILjava/lang/Object;)Lexplorer/WeekSession;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3038
    return-void
.end method
