.class final Lexplorer/YearKt$SetupGoal$1$9$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->SetupGoal(Lexplorer/GoalBook;ILandroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$SetupGoal$1$9$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n1573#2:5558\n1604#2,4:5559\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$SetupGoal$1$9$1\n*L\n1430#1:5558\n1430#1:5559,4\n*E\n"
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

.field final synthetic $error$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $event$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $index:I

.field final synthetic $kind$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $name$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $old:Lexplorer/RunAim;

.field final synthetic $sample$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $start$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $target$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $unit$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lexplorer/RunAim;Lexplorer/GoalBook;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/RunAim;",
            "Lexplorer/GoalBook;",
            "Landroidx/compose/runtime/MutableIntState;",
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
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;I)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$SetupGoal$1$9$1;->$old:Lexplorer/RunAim;

    iput-object p2, p0, Lexplorer/YearKt$SetupGoal$1$9$1;->$book:Lexplorer/GoalBook;

    iput-object p3, p0, Lexplorer/YearKt$SetupGoal$1$9$1;->$kind$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p4, p0, Lexplorer/YearKt$SetupGoal$1$9$1;->$target$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/YearKt$SetupGoal$1$9$1;->$start$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$SetupGoal$1$9$1;->$name$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/YearKt$SetupGoal$1$9$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$SetupGoal$1$9$1;->$event$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p9, p0, Lexplorer/YearKt$SetupGoal$1$9$1;->$unit$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p10, p0, Lexplorer/YearKt$SetupGoal$1$9$1;->$sample$delegate:Landroidx/compose/runtime/MutableState;

    iput p11, p0, Lexplorer/YearKt$SetupGoal$1$9$1;->$index:I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 1416
    invoke-virtual {p0}, Lexplorer/YearKt$SetupGoal$1$9$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 21

    .line 1417
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$kind$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt;->access$SetupGoal$lambda$238(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    const-string v2, "access$SetupGoal$lambda$244(...)"

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    iget-object v1, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$target$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$SetupGoal$lambda$244(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lexplorer/YearKt;->access$parseGoalTime(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$target$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$SetupGoal$lambda$244(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lexplorer/YearKt;->access$number(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v1

    .line 1418
    .local v1, "t":Ljava/lang/Double;
    :goto_0
    iget-object v2, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$kind$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v2}, Lexplorer/YearKt;->access$SetupGoal$lambda$238(Landroidx/compose/runtime/MutableIntState;)I

    move-result v2

    const-wide/16 v4, 0x0

    const/4 v6, 0x2

    if-eq v2, v6, :cond_1

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    goto :goto_1

    :cond_1
    iget-object v2, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$start$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$SetupGoal$lambda$247(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lexplorer/YearKt;->access$number(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v2

    .line 1419
    .local v2, "initial":Ljava/lang/Double;
    :goto_1
    nop

    .line 1420
    iget-object v7, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$name$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v7}, Lexplorer/YearKt;->access$SetupGoal$lambda$235(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_2

    iget-object v3, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    const-string v4, "Enter a goal name."

    invoke-static {v3, v4}, Lexplorer/YearKt;->access$SetupGoal$lambda$254(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    move-object/from16 v20, v1

    goto/16 :goto_c

    .line 1421
    :cond_2
    if-eqz v1, :cond_e

    iget-object v7, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$kind$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v7}, Lexplorer/YearKt;->access$SetupGoal$lambda$238(Landroidx/compose/runtime/MutableIntState;)I

    move-result v7

    if-eq v7, v6, :cond_3

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    cmpg-double v4, v7, v4

    if-gtz v4, :cond_3

    move-object/from16 v20, v1

    goto/16 :goto_a

    .line 1422
    :cond_3
    if-eqz v2, :cond_d

    iget-object v4, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$kind$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v4}, Lexplorer/YearKt;->access$SetupGoal$lambda$238(Landroidx/compose/runtime/MutableIntState;)I

    move-result v4

    if-ne v4, v6, :cond_4

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Double;Ljava/lang/Double;)Z

    move-result v4

    if-eqz v4, :cond_4

    move-object/from16 v20, v1

    goto/16 :goto_9

    .line 1424
    :cond_4
    iget-object v4, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$old:Lexplorer/RunAim;

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Lexplorer/RunAim;->getCreated()J

    move-result-wide v4

    goto :goto_2

    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 1425
    .local v4, "created":J
    :goto_2
    iget-object v7, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$kind$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v7}, Lexplorer/YearKt;->access$SetupGoal$lambda$238(Landroidx/compose/runtime/MutableIntState;)I

    move-result v7

    const/4 v15, 0x0

    if-ne v7, v6, :cond_8

    new-instance v6, Lexplorer/GoalSample;

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    invoke-direct {v6, v4, v5, v7, v8}, Lexplorer/GoalSample;-><init>(JD)V

    invoke-static {v6}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/util/Collection;

    iget-object v7, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$old:Lexplorer/RunAim;

    if-eqz v7, :cond_6

    invoke-virtual {v7}, Lexplorer/RunAim;->getLog()Ljava/util/List;

    move-result-object v7

    goto :goto_3

    :cond_6
    move-object v7, v15

    :goto_3
    if-nez v7, :cond_7

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v7

    :cond_7
    check-cast v7, Ljava/lang/Iterable;

    invoke-static {v7, v3}, Lkotlin/collections/CollectionsKt;->drop(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v6, v3}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3

    goto :goto_4

    :cond_8
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v3

    :goto_4
    move-object/from16 v16, v3

    .line 1426
    .local v16, "log":Ljava/util/List;
    new-instance v3, Lexplorer/RunAim;

    iget-object v6, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$name$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v6}, Lexplorer/YearKt;->access$SetupGoal$lambda$235(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v6, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$kind$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v6}, Lexplorer/YearKt;->access$SetupGoal$lambda$238(Landroidx/compose/runtime/MutableIntState;)I

    move-result v9

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v10

    iget-object v6, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$event$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v6}, Lexplorer/YearKt;->access$SetupGoal$lambda$241(Landroidx/compose/runtime/MutableIntState;)I

    move-result v12

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v13

    iget-object v6, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$kind$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v6}, Lexplorer/YearKt;->access$SetupGoal$lambda$238(Landroidx/compose/runtime/MutableIntState;)I

    move-result v6

    packed-switch v6, :pswitch_data_0

    iget-object v6, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$unit$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v6}, Lexplorer/YearKt;->access$SetupGoal$lambda$250(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v6

    check-cast v6, Ljava/lang/CharSequence;

    invoke-static {v6}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_5

    :pswitch_0
    const-string v6, ""

    goto :goto_5

    :pswitch_1
    const-string v6, "km"

    :goto_5
    iget-object v7, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$sample$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v7}, Lexplorer/YearKt;->access$SetupGoal$lambda$232(Landroidx/compose/runtime/MutableState;)Z

    move-result v19

    move-object v7, v3

    move-object/from16 v20, v1

    move-object v1, v15

    .end local v1    # "t":Ljava/lang/Double;
    .local v20, "t":Ljava/lang/Double;
    move-object v15, v6

    move-wide/from16 v17, v4

    invoke-direct/range {v7 .. v19}, Lexplorer/RunAim;-><init>(Ljava/lang/String;IDIDLjava/lang/String;Ljava/util/List;JZ)V

    .line 1427
    .local v3, "goal":Lexplorer/RunAim;
    iget-object v6, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$old:Lexplorer/RunAim;

    if-nez v6, :cond_9

    .line 1428
    iget-object v6, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$book:Lexplorer/GoalBook;

    iget-object v7, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$book:Lexplorer/GoalBook;

    invoke-virtual {v7}, Lexplorer/GoalBook;->getItems()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Lexplorer/GoalBook;->setFront(I)V

    .line 1429
    iget-object v6, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$book:Lexplorer/GoalBook;

    iget-object v7, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$book:Lexplorer/GoalBook;

    invoke-virtual {v7}, Lexplorer/GoalBook;->getItems()Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/util/Collection;

    invoke-static {v7, v3}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-virtual {v6, v7}, Lexplorer/GoalBook;->save(Ljava/util/List;)V

    goto :goto_8

    .line 1430
    :cond_9
    iget-object v6, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$book:Lexplorer/GoalBook;

    iget-object v7, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$book:Lexplorer/GoalBook;

    invoke-virtual {v7}, Lexplorer/GoalBook;->getItems()Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$mapIndexed$iv":Ljava/lang/Iterable;
    iget v8, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$index:I

    const/4 v9, 0x0

    .line 5558
    .local v9, "$i$f$mapIndexed":I
    new-instance v10, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v7, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v7

    .local v11, "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 5559
    .local v12, "$i$f$mapIndexedTo":I
    const/4 v13, 0x0

    .line 5560
    .local v13, "index$iv$iv":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_6
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_c

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .line 5561
    .local v15, "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v17, v13, 0x1

    .end local v13    # "index$iv$iv":I
    .local v17, "index$iv$iv":I
    if-gez v13, :cond_a

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_a
    move-object/from16 v18, v15

    check-cast v18, Lexplorer/RunAim;

    .local v13, "i":I
    .local v18, "g":Lexplorer/RunAim;
    const/16 v19, 0x0

    .line 1430
    .local v19, "$i$a$-mapIndexed-YearKt$SetupGoal$1$9$1$1":I
    if-ne v13, v8, :cond_b

    move-object v13, v3

    goto :goto_7

    :cond_b
    move-object/from16 v13, v18

    .line 5561
    .end local v13    # "i":I
    .end local v18    # "g":Lexplorer/RunAim;
    .end local v19    # "$i$a$-mapIndexed-YearKt$SetupGoal$1$9$1$1":I
    :goto_7
    invoke-interface {v10, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v13, v17

    goto :goto_6

    .line 5562
    .end local v15    # "item$iv$iv":Ljava/lang/Object;
    .end local v17    # "index$iv$iv":I
    .local v13, "index$iv$iv":I
    :cond_c
    nop

    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$mapIndexedTo":I
    .end local v13    # "index$iv$iv":I
    move-object v8, v10

    check-cast v8, Ljava/util/List;

    .line 5558
    nop

    .line 1430
    .end local v7    # "$this$mapIndexed$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$mapIndexed":I
    invoke-virtual {v6, v8}, Lexplorer/GoalBook;->save(Ljava/util/List;)V

    .line 1431
    :goto_8
    iget-object v6, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$book:Lexplorer/GoalBook;

    invoke-virtual {v6, v1}, Lexplorer/GoalBook;->setPage(Ljava/lang/Integer;)V

    goto :goto_c

    .line 1422
    .end local v3    # "goal":Lexplorer/RunAim;
    .end local v4    # "created":J
    .end local v16    # "log":Ljava/util/List;
    .end local v20    # "t":Ljava/lang/Double;
    .restart local v1    # "t":Ljava/lang/Double;
    :cond_d
    move-object/from16 v20, v1

    .end local v1    # "t":Ljava/lang/Double;
    .restart local v20    # "t":Ljava/lang/Double;
    :goto_9
    iget-object v1, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    const-string v3, "Enter a starting value different from your target."

    invoke-static {v1, v3}, Lexplorer/YearKt;->access$SetupGoal$lambda$254(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    goto :goto_c

    .line 1421
    .end local v20    # "t":Ljava/lang/Double;
    .restart local v1    # "t":Ljava/lang/Double;
    :cond_e
    move-object/from16 v20, v1

    .end local v1    # "t":Ljava/lang/Double;
    .restart local v20    # "t":Ljava/lang/Double;
    :goto_a
    iget-object v1, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, v0, Lexplorer/YearKt$SetupGoal$1$9$1;->$kind$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v4}, Lexplorer/YearKt;->access$SetupGoal$lambda$238(Landroidx/compose/runtime/MutableIntState;)I

    move-result v4

    if-ne v4, v3, :cond_f

    const-string v3, "Use a time like 25:00 or 1:55:00."

    goto :goto_b

    :cond_f
    const-string v3, "Enter a valid target."

    :goto_b
    invoke-static {v1, v3}, Lexplorer/YearKt;->access$SetupGoal$lambda$254(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 1434
    :goto_c
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
