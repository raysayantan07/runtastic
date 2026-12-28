.class final Lexplorer/YearKt$RacePoster$1$1$2$5$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RacePoster$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $f:Lexplorer/Finish;

.field final synthetic $origin$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $record:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/WeeklyRecord;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $ref:Lexplorer/SessionRef;


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function1;Lexplorer/Finish;Lexplorer/SessionRef;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/WeeklyRecord;",
            "Lkotlin/Unit;",
            ">;",
            "Lexplorer/Finish;",
            "Lexplorer/SessionRef;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RacePoster$1$1$2$5$1;->$record:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lexplorer/YearKt$RacePoster$1$1$2$5$1;->$f:Lexplorer/Finish;

    iput-object p3, p0, Lexplorer/YearKt$RacePoster$1$1$2$5$1;->$ref:Lexplorer/SessionRef;

    iput-object p4, p0, Lexplorer/YearKt$RacePoster$1$1$2$5$1;->$origin$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 4721
    invoke-virtual {p0}, Lexplorer/YearKt$RacePoster$1$1$2$5$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 5

    .line 4721
    iget-object v0, p0, Lexplorer/YearKt$RacePoster$1$1$2$5$1;->$record:Lkotlin/jvm/functions/Function1;

    new-instance v1, Lexplorer/WeeklyRecord;

    iget-object v2, p0, Lexplorer/YearKt$RacePoster$1$1$2$5$1;->$f:Lexplorer/Finish;

    invoke-virtual {v2}, Lexplorer/Finish;->getDay()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;

    move-result-object v2

    const-string v3, "parse(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, p0, Lexplorer/YearKt$RacePoster$1$1$2$5$1;->$ref:Lexplorer/SessionRef;

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iget-object v4, p0, Lexplorer/YearKt$RacePoster$1$1$2$5$1;->$origin$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4}, Lexplorer/YearKt$RacePoster$1;->access$invoke$lambda$33$lambda$32$lambda$25(Landroidx/compose/runtime/MutableState;)Landroidx/compose/ui/geometry/Rect;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Lexplorer/WeeklyRecord;-><init>(Ljava/time/LocalDate;Ljava/util/List;Landroidx/compose/ui/geometry/Rect;)V

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
