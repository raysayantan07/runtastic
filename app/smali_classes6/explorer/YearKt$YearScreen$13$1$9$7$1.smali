.class final Lexplorer/YearKt$YearScreen$13$1$9$7$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$13$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/util/List<",
        "+",
        "Lexplorer/WeekSession;",
        ">;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$13$1$9$7$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n1878#2,3:5558\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$YearScreen$13$1$9$7$1\n*L\n548#1:5558,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "week",
        "",
        "Lexplorer/WeekSession;",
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
.field final synthetic $editWeek$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $monday:Ljava/time/LocalDate;

.field final synthetic $offset:I

.field final synthetic $plans:Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Lexplorer/Program;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $prefs:Landroid/content/SharedPreferences;

.field final synthetic $program:Lexplorer/Program;

.field final synthetic $revision$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $running:Lexplorer/Program;

.field final synthetic $selected$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $start:Ljava/time/LocalDate;

.field final synthetic $today$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;Lexplorer/Program;Ljava/util/List;ILjava/time/LocalDate;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/snapshots/SnapshotStateList;Lexplorer/Program;Ljava/time/LocalDate;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            "Lexplorer/Program;",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;I",
            "Ljava/time/LocalDate;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Lexplorer/Program;",
            ">;",
            "Lexplorer/Program;",
            "Ljava/time/LocalDate;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$prefs:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$program:Lexplorer/Program;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$entries:Ljava/util/List;

    iput p4, p0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$offset:I

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$start:Ljava/time/LocalDate;

    iput-object p6, p0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p7, p0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$plans:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    iput-object p8, p0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$running:Lexplorer/Program;

    iput-object p9, p0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$monday:Ljava/time/LocalDate;

    iput-object p10, p0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p11, p0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$revision$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p12, p0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$editWeek$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 545
    move-object v0, p1

    check-cast v0, Ljava/util/List;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->invoke(Ljava/util/List;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Ljava/util/List;)V
    .locals 19
    .param p1, "week"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "week"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 546
    iget-object v2, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 547
    .local v2, "writer":Landroid/content/SharedPreferences$Editor;
    iget-object v3, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$program:Lexplorer/Program;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lexplorer/Program;->getDays()Ljava/util/Map;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-static {v3}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 548
    .local v3, "changes":Ljava/util/Map;
    :goto_0
    move-object v4, v1

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    iget-object v5, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$entries:Ljava/util/List;

    iget-object v6, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$program:Lexplorer/Program;

    iget v7, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$offset:I

    iget-object v8, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$start:Ljava/time/LocalDate;

    const/4 v9, 0x0

    .line 5558
    .local v9, "$i$f$forEachIndexed":I
    const/4 v10, 0x0

    .line 5559
    .local v10, "index$iv":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "item$iv":Ljava/lang/Object;
    add-int/lit8 v15, v10, 0x1

    .end local v10    # "index$iv":I
    .local v15, "index$iv":I
    if-gez v10, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_1
    move-object v14, v12

    check-cast v14, Lexplorer/WeekSession;

    .local v10, "i":I
    .local v14, "item":Lexplorer/WeekSession;
    const/16 v16, 0x0

    .line 549
    .local v16, "$i$a$-forEachIndexed-YearKt$YearScreen$13$1$9$7$1$1":I
    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    invoke-static {v14, v13}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_4

    invoke-static {v14,v8,v10}, Lexplorer/Identity;->schedule(Lexplorer/WeekSession;Ljava/time/LocalDate;I)V
    .line 550
    if-eqz v6, :cond_2

    add-int v13, v7, v10

    invoke-virtual {v6}, Lexplorer/Program;->getLength()I

    move-result v1

    if-ge v13, v1, :cond_2

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    add-int v1, v7, v10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v3, v1, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    goto :goto_3

    .line 552
    :cond_2
    invoke-virtual {v14}, Lexplorer/WeekSession;->getType()I
    move-result v1
    if-nez v1, :full_day
    iget-object v1,v14,Lexplorer/WeekSession;->extraWorkouts:Ljava/util/List;
    if-nez v1, :full_day
    invoke-virtual {v14}, Lexplorer/WeekSession;->getDetailed()Z

    move-result v1

    if-eqz v1, :cond_3

    :full_day
    new-instance v1, Lexplorer/Program;

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v13, 0x0

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v13, v14}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v13

    invoke-static {v13}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v13

    move-object/from16 v17, v4

    .end local v4    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .local v17, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    const-string v4, "Day"

    move-object/from16 v18, v5

    const/4 v5, 0x1

    invoke-direct {v1, v4, v8, v5, v13}, Lexplorer/Program;-><init>(Ljava/lang/String;Ljava/time/LocalDate;ILjava/util/Map;)V

    invoke-virtual {v1}, Lexplorer/Program;->json()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    .end local v17    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .restart local v4    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    :cond_3
    move-object/from16 v17, v4

    move-object/from16 v18, v5

    .end local v4    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .restart local v17    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    invoke-virtual {v14}, Lexplorer/WeekSession;->encode()Ljava/lang/String;

    move-result-object v1

    .line 553
    .local v1, "data":Ljava/lang/String;
    :goto_2
    int-to-long v4, v10

    invoke-virtual {v8, v4, v5}, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;

    move-result-object v4

    invoke-virtual {v4}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3

    .line 549
    .end local v1    # "data":Ljava/lang/String;
    .end local v17    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .restart local v4    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    :cond_4
    move-object/from16 v17, v4

    move-object/from16 v18, v5

    .line 556
    .end local v4    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .restart local v17    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    :goto_3
    nop

    .line 5559
    .end local v10    # "i":I
    .end local v14    # "item":Lexplorer/WeekSession;
    .end local v16    # "$i$a$-forEachIndexed-YearKt$YearScreen$13$1$9$7$1$1":I
    move-object/from16 v1, p1

    move v10, v15

    move-object/from16 v4, v17

    move-object/from16 v5, v18

    .end local v12    # "item$iv":Ljava/lang/Object;
    goto/16 :goto_1

    .line 5560
    .end local v15    # "index$iv":I
    .end local v17    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .restart local v4    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .local v10, "index$iv":I
    :cond_5
    move-object/from16 v17, v4

    .line 557
    .end local v4    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$forEachIndexed":I
    .end local v10    # "index$iv":I
    iget-object v1, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$program:Lexplorer/Program;

    if-eqz v1, :cond_6

    iget-object v1, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$plans:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    iget-object v11, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$prefs:Landroid/content/SharedPreferences;

    iget-object v12, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$running:Lexplorer/Program;

    iget-object v13, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v14, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$monday:Ljava/time/LocalDate;

    iget-object v15, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v4}, Lexplorer/YearKt;->access$YearScreen$lambda$21(Landroidx/compose/runtime/MutableIntState;)I

    move-result v16

    iget-object v4, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$program:Lexplorer/Program;

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/4 v9, 0x7

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v8, v3

    invoke-static/range {v4 .. v10}, Lexplorer/Program;->copy$default(Lexplorer/Program;Ljava/lang/String;Ljava/time/LocalDate;ILjava/util/Map;ILjava/lang/Object;)Lexplorer/Program;

    move-result-object v17

    move-object v4, v1

    move-object v5, v11

    move-object v6, v12

    move-object v7, v13

    move-object v8, v14

    move-object v9, v15

    move/from16 v10, v16

    move-object/from16 v11, v17

    invoke-static/range {v4 .. v11}, Lexplorer/YearKt;->access$YearScreen$commit(Landroidx/compose/runtime/snapshots/SnapshotStateList;Landroid/content/SharedPreferences;Lexplorer/Program;Landroidx/compose/runtime/MutableIntState;Ljava/time/LocalDate;Landroidx/compose/runtime/MutableState;ILexplorer/Program;)V

    .line 558
    :cond_6
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v1, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$revision$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt;->access$YearScreen$lambda$13(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    iget-object v4, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$revision$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v5, 0x1

    add-int/2addr v1, v5

    invoke-static {v4, v1}, Lexplorer/YearKt;->access$YearScreen$lambda$14(Landroidx/compose/runtime/MutableIntState;I)V

    iget-object v1, v0, Lexplorer/YearKt$YearScreen$13$1$9$7$1;->$editWeek$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v4, 0x0

    invoke-static {v1, v4}, Lexplorer/YearKt;->access$YearScreen$lambda$33(Landroidx/compose/runtime/MutableState;Z)V

    .line 559
    return-void
.end method
