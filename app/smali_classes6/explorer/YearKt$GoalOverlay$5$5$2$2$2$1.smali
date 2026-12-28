.class final Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalOverlay$5$5$2$2$2$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n1573#2:5558\n1604#2,4:5559\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$GoalOverlay$5$5$2$2$2$1\n*L\n1522#1:5558\n1522#1:5559,4\n*E\n"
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

.field final synthetic $entry$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $g:Lexplorer/RunAim;

.field final synthetic $index:I

.field final synthetic $invalid$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $raw$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lexplorer/GoalBook;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;ILexplorer/RunAim;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/GoalBook;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;I",
            "Lexplorer/RunAim;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$book:Lexplorer/GoalBook;

    iput-object p2, p0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$raw$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$invalid$delegate:Landroidx/compose/runtime/MutableState;

    iput p4, p0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$index:I

    iput-object p5, p0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$g:Lexplorer/RunAim;

    iput-object p6, p0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$entry$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 1519
    invoke-virtual {p0}, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 34

    .line 1520
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$raw$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt$GoalOverlay$5;->access$invoke$lambda$27$lambda$26$lambda$16(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lexplorer/YearKt;->access$number(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v1

    .line 1521
    .local v1, "n":Ljava/lang/Double;
    if-nez v1, :cond_0

    iget-object v2, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$invalid$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Lexplorer/YearKt$GoalOverlay$5;->access$invoke$lambda$27$lambda$26$lambda$20(Landroidx/compose/runtime/MutableState;Z)V

    goto/16 :goto_2

    .line 1522
    :cond_0
    iget-object v2, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$book:Lexplorer/GoalBook;

    iget-object v3, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$book:Lexplorer/GoalBook;

    invoke-virtual {v3}, Lexplorer/GoalBook;->getItems()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$mapIndexed$iv":Ljava/lang/Iterable;
    iget v4, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$index:I

    iget-object v15, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$g:Lexplorer/RunAim;

    const/16 v20, 0x0

    .line 5558
    .local v20, "$i$f$mapIndexed":I
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v3, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v21, v3

    .local v21, "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    move-object v14, v5

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .local v14, "destination$iv$iv":Ljava/util/Collection;
    const/16 v22, 0x0

    .line 5559
    .local v22, "$i$f$mapIndexedTo":I
    const/4 v5, 0x0

    .line 5560
    .local v5, "index$iv$iv":I
    invoke-interface/range {v21 .. v21}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v23

    :goto_0
    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface/range {v23 .. v23}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v24

    .line 5561
    .local v24, "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v25, v5, 0x1

    .end local v5    # "index$iv$iv":I
    .local v25, "index$iv$iv":I
    if-gez v5, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object/from16 v26, v24

    check-cast v26, Lexplorer/RunAim;

    .local v26, "item":Lexplorer/RunAim;
    move v13, v5

    .local v13, "i":I
    const/16 v27, 0x0

    .line 1522
    .local v27, "$i$a$-mapIndexed-YearKt$GoalOverlay$5$5$2$2$2$1$1":I
    if-eq v13, v4, :cond_2

    move-object/from16 v32, v14

    move-object/from16 v33, v15

    move-object/from16 v5, v26

    goto :goto_1

    :cond_2
    invoke-virtual {v15}, Lexplorer/RunAim;->getLog()Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/util/Collection;

    new-instance v6, Lexplorer/GoalSample;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    invoke-direct {v6, v7, v8, v9, v10}, Lexplorer/GoalSample;-><init>(JD)V

    invoke-static {v5, v6}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    const/16 v18, 0x1bf

    const/16 v19, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    const/16 v17, 0x0

    const-wide/16 v28, 0x0

    const/16 v30, 0x0

    move-object v5, v15

    move/from16 v31, v13

    .end local v13    # "i":I
    .local v31, "i":I
    move-object/from16 v13, v17

    move-object/from16 v32, v14

    .end local v14    # "destination$iv$iv":Ljava/util/Collection;
    .local v32, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v14, v16

    move-object/from16 v33, v15

    move-wide/from16 v15, v28

    move/from16 v17, v30

    invoke-static/range {v5 .. v19}, Lexplorer/RunAim;->copy$default(Lexplorer/RunAim;Ljava/lang/String;IDIDLjava/lang/String;Ljava/util/List;JZILjava/lang/Object;)Lexplorer/RunAim;

    move-result-object v5

    .line 5561
    .end local v26    # "item":Lexplorer/RunAim;
    .end local v27    # "$i$a$-mapIndexed-YearKt$GoalOverlay$5$5$2$2$2$1$1":I
    .end local v31    # "i":I
    :goto_1
    move-object/from16 v6, v32

    .end local v32    # "destination$iv$iv":Ljava/util/Collection;
    .local v6, "destination$iv$iv":Ljava/util/Collection;
    invoke-interface {v6, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v14, v6

    move/from16 v5, v25

    move-object/from16 v15, v33

    goto :goto_0

    .line 5562
    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v24    # "item$iv$iv":Ljava/lang/Object;
    .end local v25    # "index$iv$iv":I
    .restart local v5    # "index$iv$iv":I
    .restart local v14    # "destination$iv$iv":Ljava/util/Collection;
    :cond_3
    move-object v6, v14

    .end local v5    # "index$iv$iv":I
    .end local v14    # "destination$iv$iv":Ljava/util/Collection;
    .end local v21    # "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$mapIndexedTo":I
    move-object v4, v6

    check-cast v4, Ljava/util/List;

    .line 5558
    nop

    .line 1522
    .end local v3    # "$this$mapIndexed$iv":Ljava/lang/Iterable;
    .end local v20    # "$i$f$mapIndexed":I
    invoke-virtual {v2, v4}, Lexplorer/GoalBook;->save(Ljava/util/List;)V

    .line 1523
    iget-object v2, v0, Lexplorer/YearKt$GoalOverlay$5$5$2$2$2$1;->$entry$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v3, 0x0

    invoke-static {v2, v3}, Lexplorer/YearKt;->access$GoalOverlay$lambda$272(Landroidx/compose/runtime/MutableState;Z)V

    .line 1525
    :goto_2
    return-void
.end method
