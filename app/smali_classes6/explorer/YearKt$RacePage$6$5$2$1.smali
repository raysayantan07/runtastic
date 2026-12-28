.class final Lexplorer/YearKt$RacePage$6$5$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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
        "Lkotlin/jvm/functions/Function1<",
        "Lexplorer/Finish;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "f",
        "Lexplorer/Finish;",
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

.field final synthetic $editing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $entry:Lexplorer/Finish;


# direct methods
.method constructor <init>(Lexplorer/Finish;Lexplorer/RaceBook;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Finish;",
            "Lexplorer/RaceBook;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RacePage$6$5$2$1;->$entry:Lexplorer/Finish;

    iput-object p2, p0, Lexplorer/YearKt$RacePage$6$5$2$1;->$book:Lexplorer/RaceBook;

    iput-object p3, p0, Lexplorer/YearKt$RacePage$6$5$2$1;->$editing$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4365
    move-object v0, p1

    check-cast v0, Lexplorer/Finish;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$RacePage$6$5$2$1;->invoke(Lexplorer/Finish;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Lexplorer/Finish;)V
    .locals 3
    .param p1, "f"    # Lexplorer/Finish;

    const-string v0, "f"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4366
    iget-object v0, p0, Lexplorer/YearKt$RacePage$6$5$2$1;->$entry:Lexplorer/Finish;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lexplorer/YearKt$RacePage$6$5$2$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v0}, Lexplorer/RaceBook;->getEntries()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    new-instance v1, Lexplorer/YearKt$RacePage$6$5$2$1$1;

    iget-object v2, p0, Lexplorer/YearKt$RacePage$6$5$2$1;->$entry:Lexplorer/Finish;

    invoke-direct {v1, v2}, Lexplorer/YearKt$RacePage$6$5$2$1$1;-><init>(Lexplorer/Finish;)V

    check-cast v1, Lkotlin/jvm/functions/Function1;

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 4367
    :cond_0
    iget-object v0, p0, Lexplorer/YearKt$RacePage$6$5$2$1;->$editing$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$RacePage$lambda$745$lambda$706(Landroidx/compose/runtime/MutableState;Z)V

    .line 4368
    iget-object v0, p0, Lexplorer/YearKt$RacePage$6$5$2$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v0}, Lexplorer/RaceBook;->getEntries()Landroidx/compose/runtime/snapshots/SnapshotStateList;

    move-result-object v0

    invoke-virtual {v0, v1, p1}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->add(ILjava/lang/Object;)V

    .line 4369
    iget-object v0, p0, Lexplorer/YearKt$RacePage$6$5$2$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v0}, Lexplorer/RaceBook;->getYear()I

    move-result v0

    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/LocalDate;->getYear()I

    move-result v1

    if-gt v0, v1, :cond_1

    iget-object v0, p0, Lexplorer/YearKt$RacePage$6$5$2$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {p1}, Lexplorer/Finish;->getDay()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Lexplorer/RaceBook;->setYear(I)V

    .line 4370
    :cond_1
    iget-object v0, p0, Lexplorer/YearKt$RacePage$6$5$2$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v0, p1}, Lexplorer/RaceBook;->setSelected(Lexplorer/Finish;)V

    .line 4371
    return-void
.end method
