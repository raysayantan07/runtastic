.class final Lexplorer/YearKt$GoalOverlay$5$5$2$1$3$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$GoalOverlay$5;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalOverlay$5$5$2$1$3$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n785#2:5558\n796#2:5559\n1878#2,2:5560\n797#2,2:5562\n1880#2:5564\n799#2:5565\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalOverlay$5$5$2$1$3$1\n*L\n1504#1:5558\n1504#1:5559\n1504#1:5560,2\n1504#1:5562,2\n1504#1:5564\n1504#1:5565\n*E\n"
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
.field final synthetic $book:Lexplorer/GoalBook;

.field final synthetic $index:I


# direct methods
.method constructor <init>(Lexplorer/GoalBook;I)V
    .locals 1

    iput-object p1, p0, Lexplorer/YearKt$GoalOverlay$5$5$2$1$3$1;->$book:Lexplorer/GoalBook;

    iput p2, p0, Lexplorer/YearKt$GoalOverlay$5$5$2$1$3$1;->$index:I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 1503
    invoke-virtual {p0}, Lexplorer/YearKt$GoalOverlay$5$5$2$1$3$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 19

    .line 1504
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$1$3$1;->$book:Lexplorer/GoalBook;

    iget-object v2, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$1$3$1;->$book:Lexplorer/GoalBook;

    invoke-virtual {v2}, Lexplorer/GoalBook;->getItems()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$filterIndexed$iv":Ljava/lang/Iterable;
    iget v3, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$1$3$1;->$index:I

    const/4 v4, 0x0

    .line 5558
    .local v4, "$i$f$filterIndexed":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v2

    .local v6, "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 5559
    .local v7, "$i$f$filterIndexedTo":I
    move-object v8, v6

    .local v8, "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 5560
    .local v9, "$i$f$forEachIndexed":I
    const/4 v10, 0x0

    .line 5561
    .local v10, "index$iv$iv$iv":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "item$iv$iv$iv":Ljava/lang/Object;
    add-int/lit8 v14, v10, 0x1

    .end local v10    # "index$iv$iv$iv":I
    .local v14, "index$iv$iv$iv":I
    if-gez v10, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    .local v10, "index$iv$iv":I
    :cond_0
    move-object v15, v12

    .local v15, "element$iv$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 5562
    .local v16, "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move-object/from16 v17, v15

    check-cast v17, Lexplorer/RunAim;

    move/from16 v17, v10

    .local v17, "i":I
    const/16 v18, 0x0

    .line 1504
    .local v18, "$i$a$-filterIndexed-YearKt$GoalOverlay$5$5$2$1$3$1$1":I
    move/from16 v13, v17

    .end local v17    # "i":I
    .local v13, "i":I
    if-eq v13, v3, :cond_1

    const/16 v17, 0x1

    move/from16 v13, v17

    goto :goto_1

    :cond_1
    const/4 v13, 0x0

    .line 5562
    .end local v13    # "i":I
    .end local v18    # "$i$a$-filterIndexed-YearKt$GoalOverlay$5$5$2$1$3$1$1":I
    :goto_1
    if-eqz v13, :cond_2

    invoke-interface {v5, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 5563
    :cond_2
    nop

    .line 5561
    .end local v10    # "index$iv$iv":I
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move v10, v14

    .end local v12    # "item$iv$iv$iv":Ljava/lang/Object;
    goto :goto_0

    .line 5564
    .end local v14    # "index$iv$iv$iv":I
    .local v10, "index$iv$iv$iv":I
    :cond_3
    nop

    .line 5565
    .end local v8    # "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$forEachIndexed":I
    .end local v10    # "index$iv$iv$iv":I
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filterIndexedTo":I
    move-object v3, v5

    check-cast v3, Ljava/util/List;

    .line 5558
    nop

    .line 1504
    .end local v2    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterIndexed":I
    invoke-virtual {v1, v3}, Lexplorer/GoalBook;->save(Ljava/util/List;)V

    .line 1505
    iget-object v1, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$1$3$1;->$book:Lexplorer/GoalBook;

    iget v2, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$1$3$1;->$index:I

    iget-object v3, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$1$3$1;->$book:Lexplorer/GoalBook;

    invoke-virtual {v3}, Lexplorer/GoalBook;->getItems()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-static {v2, v3}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v2

    invoke-virtual {v1, v2}, Lexplorer/GoalBook;->setFront(I)V

    .line 1506
    iget-object v1, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$1$3$1;->$book:Lexplorer/GoalBook;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lexplorer/GoalBook;->setPage(Ljava/lang/Integer;)V

    .line 1507
    return-void
.end method
