.class final Lexplorer/YearKt$ProgramEditor$8$1$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->ProgramEditor(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$ProgramEditor$8$1$2$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,5557:1\n1761#2,3:5558\n1761#2,3:5561\n1761#2,3:5564\n1761#2,3:5567\n538#3:5570\n523#3,6:5571\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$ProgramEditor$8$1$2$1\n*L\n2804#1:5558,3\n2806#1:5561,3\n2807#1:5564,3\n2809#1:5567,3\n2811#1:5570\n2811#1:5571,6\n*E\n"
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
.field final synthetic $breaks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $commitOnExit$delegate:Landroidx/compose/runtime/MutableState;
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

.field final synthetic $draft$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $errorText$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $leaving$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $old:Lexplorer/Program;

.field final synthetic $result$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $reviewing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Lexplorer/Program;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lexplorer/Program;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$breaks:Ljava/util/List;

    iput-object p2, p0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$old:Lexplorer/Program;

    iput-object p3, p0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$reviewing$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$leaving$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$result$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$commitOnExit$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 2803
    invoke-virtual {p0}, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 21

    .line 2804
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$reviewing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$360(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_4

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$breaks:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$any$iv":Ljava/lang/Iterable;
    iget-object v4, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v5, 0x0

    .line 5558
    .local v5, "$i$f$any":I
    instance-of v6, v1, Ljava/util/Collection;

    if-eqz v6, :cond_0

    move-object v6, v1

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    .line 5559
    :cond_0
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lexplorer/BreakDays;

    .local v8, "it":Lexplorer/BreakDays;
    const/4 v9, 0x0

    .line 2804
    .local v9, "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$1":I
    invoke-virtual {v8}, Lexplorer/BreakDays;->getUntil()Ljava/time/LocalDate;

    move-result-object v10

    if-nez v10, :cond_2

    invoke-virtual {v8}, Lexplorer/BreakDays;->getFrom()Ljava/time/LocalDate;

    move-result-object v10

    invoke-static {v4}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v11

    invoke-virtual {v11}, Lexplorer/Program;->getStart()Ljava/time/LocalDate;

    move-result-object v11

    invoke-static {v4}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v12

    invoke-virtual {v12}, Lexplorer/Program;->getMonths()I

    move-result v12

    int-to-long v12, v12

    invoke-virtual {v11, v12, v13}, Ljava/time/LocalDate;->plusMonths(J)Ljava/time/LocalDate;

    move-result-object v11

    check-cast v11, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {v10, v11}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v10

    if-gez v10, :cond_2

    move v8, v2

    goto :goto_0

    :cond_2
    const/4 v8, 0x0

    .line 5559
    .end local v8    # "it":Lexplorer/BreakDays;
    .end local v9    # "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$1":I
    :goto_0
    if-eqz v8, :cond_1

    move v1, v2

    goto :goto_1

    .line 5560
    .end local v7    # "element$iv":Ljava/lang/Object;
    :cond_3
    const/4 v1, 0x0

    .line 2804
    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$any":I
    :goto_1
    if-eqz v1, :cond_4

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    const-string v2, "End your ongoing break before revising."

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$373(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    goto/16 :goto_13

    .line 2805
    :cond_4
    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$reviewing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$360(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$old:Lexplorer/Program;

    if-eqz v1, :cond_6

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v1

    invoke-virtual {v1}, Lexplorer/Program;->getStart()Ljava/time/LocalDate;

    move-result-object v1

    iget-object v4, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$old:Lexplorer/Program;

    invoke-virtual {v4}, Lexplorer/Program;->getStart()Ljava/time/LocalDate;

    move-result-object v4

    invoke-static {v1, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v1

    invoke-virtual {v1}, Lexplorer/Program;->getStart()Ljava/time/LocalDate;

    move-result-object v1

    iget-object v4, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v4}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v4

    invoke-virtual {v4}, Lexplorer/Program;->getMonths()I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v1, v4, v5}, Ljava/time/LocalDate;->plusMonths(J)Ljava/time/LocalDate;

    move-result-object v1

    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;

    move-result-object v4

    check-cast v4, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {v1, v4}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v1

    if-gtz v1, :cond_6

    :cond_5
    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    const-string v2, "Keep the original start and extend beyond today."

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$373(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    goto/16 :goto_13

    .line 2806
    :cond_6
    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v1

    invoke-virtual {v1}, Lexplorer/Program;->getDays()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .restart local v1    # "$this$any$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 5561
    .local v4, "$i$f$any":I
    instance-of v5, v1, Ljava/util/Collection;

    if-eqz v5, :cond_7

    move-object v5, v1

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_7

    const/4 v1, 0x0

    goto :goto_4

    .line 5562
    :cond_7
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lexplorer/WeekSession;

    .local v7, "it":Lexplorer/WeekSession;
    const/4 v8, 0x0

    .line 2806
    .local v8, "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$2":I
    invoke-virtual {v7}, Lexplorer/WeekSession;->getType()I

    move-result v9

    const/4 v10, 0x4

    if-ne v9, v10, :cond_a

    invoke-virtual {v7}, Lexplorer/WeekSession;->getDetailed()Z

    move-result v9

    if-nez v9, :cond_a

    invoke-virtual {v7}, Lexplorer/WeekSession;->getKm()D

    move-result-wide v9

    const-wide/16 v11, 0x0

    cmpg-double v9, v9, v11

    if-nez v9, :cond_9

    move v9, v2

    goto :goto_2

    :cond_9
    const/4 v9, 0x0

    :goto_2
    if-eqz v9, :cond_a

    invoke-virtual {v7}, Lexplorer/WeekSession;->getMinutes()I

    move-result v9

    if-nez v9, :cond_a

    move v7, v2

    goto :goto_3

    :cond_a
    const/4 v7, 0x0

    .line 5562
    .end local v7    # "it":Lexplorer/WeekSession;
    .end local v8    # "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$2":I
    :goto_3
    if-eqz v7, :cond_8

    move v1, v2

    goto :goto_4

    .line 5563
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_b
    const/4 v1, 0x0

    .line 2806
    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$any":I
    :goto_4
    if-eqz v1, :cond_c

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    const-string v2, "Add an interval before saving."

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$373(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    goto/16 :goto_13

    .line 2807
    :cond_c
    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v1

    invoke-virtual {v1}, Lexplorer/Program;->getDays()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .restart local v1    # "$this$any$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 5564
    .restart local v4    # "$i$f$any":I
    instance-of v5, v1, Ljava/util/Collection;

    if-eqz v5, :cond_d

    move-object v5, v1

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_d

    const/4 v3, 0x0

    goto/16 :goto_e

    .line 5565
    :cond_d
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .restart local v6    # "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lexplorer/WeekSession;

    .local v7, "work":Lexplorer/WeekSession;
    const/4 v8, 0x0

    .line 2807
    .local v8, "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$3":I
    invoke-virtual {v7}, Lexplorer/WeekSession;->getGroups()Ljava/util/List;

    move-result-object v9

    check-cast v9, Ljava/lang/Iterable;

    .local v9, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 5564
    .local v10, "$i$f$any":I
    instance-of v11, v9, Ljava/util/Collection;

    if-eqz v11, :cond_f

    move-object v11, v9

    check-cast v11, Ljava/util/Collection;

    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_f

    const/4 v3, 0x0

    goto/16 :goto_8

    .line 5565
    :cond_f
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_10
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_16

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv":Ljava/lang/Object;
    move-object v13, v12

    check-cast v13, Lexplorer/Circuit;

    .local v13, "g":Lexplorer/Circuit;
    const/4 v14, 0x0

    .line 2807
    .local v14, "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$3$1":I
    invoke-virtual {v13}, Lexplorer/Circuit;->getMoves()Ljava/util/List;

    move-result-object v15

    check-cast v15, Ljava/lang/Iterable;

    .local v15, "$this$any$iv":Ljava/lang/Iterable;
    const/16 v16, 0x0

    .line 5564
    .local v16, "$i$f$any":I
    instance-of v3, v15, Ljava/util/Collection;

    if-eqz v3, :cond_11

    move-object v3, v15

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_11

    const/4 v3, 0x0

    goto :goto_7

    .line 5565
    :cond_11
    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_12
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_15

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .local v17, "element$iv":Ljava/lang/Object;
    move-object/from16 v18, v17

    check-cast v18, Lexplorer/Exercise;

    .local v18, "it":Lexplorer/Exercise;
    const/16 v19, 0x0

    .line 2807
    .local v19, "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$3$1$1":I
    invoke-virtual/range {v18 .. v18}, Lexplorer/Exercise;->getName()Ljava/lang/String;

    move-result-object v20

    check-cast v20, Ljava/lang/CharSequence;

    invoke-static/range {v20 .. v20}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v20

    if-nez v20, :cond_14

    invoke-virtual/range {v18 .. v18}, Lexplorer/Exercise;->getReps()Ljava/lang/String;

    move-result-object v20

    check-cast v20, Ljava/lang/CharSequence;

    invoke-static/range {v20 .. v20}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v20

    if-eqz v20, :cond_13

    goto :goto_5

    :cond_13
    const/16 v18, 0x0

    goto :goto_6

    :cond_14
    :goto_5
    move/from16 v18, v2

    .line 5565
    .end local v18    # "it":Lexplorer/Exercise;
    .end local v19    # "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$3$1$1":I
    :goto_6
    if-eqz v18, :cond_12

    move v3, v2

    goto :goto_7

    .line 5566
    .end local v17    # "element$iv":Ljava/lang/Object;
    :cond_15
    const/4 v3, 0x0

    .line 2807
    .end local v15    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v16    # "$i$f$any":I
    :goto_7
    nop

    .line 5565
    .end local v13    # "g":Lexplorer/Circuit;
    .end local v14    # "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$3$1":I
    if-eqz v3, :cond_10

    move v3, v2

    goto :goto_8

    .line 5566
    .end local v12    # "element$iv":Ljava/lang/Object;
    :cond_16
    const/4 v3, 0x0

    .line 2807
    .end local v9    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$any":I
    :goto_8
    if-nez v3, :cond_1d

    invoke-virtual {v7}, Lexplorer/WeekSession;->getExercises()Ljava/util/List;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 5564
    .local v9, "$i$f$any":I
    instance-of v10, v3, Ljava/util/Collection;

    if-eqz v10, :cond_17

    move-object v10, v3

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_17

    const/4 v3, 0x0

    goto :goto_b

    .line 5565
    :cond_17
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_18
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_1b

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv":Ljava/lang/Object;
    move-object v12, v11

    check-cast v12, Lexplorer/Exercise;

    .local v12, "it":Lexplorer/Exercise;
    const/4 v13, 0x0

    .line 2807
    .local v13, "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$3$2":I
    invoke-virtual {v12}, Lexplorer/Exercise;->getName()Ljava/lang/String;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_1a

    invoke-virtual {v12}, Lexplorer/Exercise;->getReps()Ljava/lang/String;

    move-result-object v14

    check-cast v14, Ljava/lang/CharSequence;

    invoke-static {v14}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_19

    goto :goto_9

    :cond_19
    const/4 v12, 0x0

    goto :goto_a

    :cond_1a
    :goto_9
    move v12, v2

    .line 5565
    .end local v12    # "it":Lexplorer/Exercise;
    .end local v13    # "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$3$2":I
    :goto_a
    if-eqz v12, :cond_18

    move v3, v2

    goto :goto_b

    .line 5566
    .end local v11    # "element$iv":Ljava/lang/Object;
    :cond_1b
    const/4 v3, 0x0

    .line 2807
    .end local v3    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$any":I
    :goto_b
    if-eqz v3, :cond_1c

    goto :goto_c

    :cond_1c
    const/4 v3, 0x0

    goto :goto_d

    :cond_1d
    :goto_c
    move v3, v2

    .line 5565
    .end local v7    # "work":Lexplorer/WeekSession;
    .end local v8    # "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$3":I
    :goto_d
    if-eqz v3, :cond_e

    move v3, v2

    goto :goto_e

    .line 5566
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_1e
    const/4 v3, 0x0

    .line 2807
    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$any":I
    :goto_e
    if-eqz v3, :cond_1f

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    const-string v2, "Complete all exercise names and reps before saving."

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$373(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    goto/16 :goto_13

    .line 2808
    :cond_1f
    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v1

    invoke-virtual {v1}, Lexplorer/Program;->getName()Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_20

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    const-string v2, "Enter a plan name."

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$373(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    goto/16 :goto_13

    .line 2809
    :cond_20
    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v1

    invoke-virtual {v1}, Lexplorer/Program;->getDays()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .restart local v1    # "$this$any$iv":Ljava/lang/Iterable;
    iget-object v3, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v4, 0x0

    .line 5567
    .restart local v4    # "$i$f$any":I
    instance-of v5, v1, Ljava/util/Collection;

    if-eqz v5, :cond_21

    move-object v5, v1

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_21

    const/4 v1, 0x0

    goto :goto_10

    .line 5568
    :cond_21
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_22
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_24

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .restart local v6    # "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .local v7, "it":I
    const/4 v8, 0x0

    .line 2809
    .local v8, "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$4":I
    invoke-static {v3}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v9

    invoke-virtual {v9}, Lexplorer/Program;->getLength()I

    move-result v9

    if-lt v7, v9, :cond_23

    move v7, v2

    goto :goto_f

    :cond_23
    const/4 v7, 0x0

    .line 5568
    .end local v7    # "it":I
    .end local v8    # "$i$a$-any-YearKt$ProgramEditor$8$1$2$1$4":I
    :goto_f
    if-eqz v7, :cond_22

    move v1, v2

    goto :goto_10

    .line 5569
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_24
    const/4 v1, 0x0

    .line 2809
    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$any":I
    :goto_10
    if-eqz v1, :cond_25

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$375(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-nez v1, :cond_25

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$376(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    const-string v2, "Shortening removes later sessions. Tap Save again to confirm."

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$373(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    goto/16 :goto_13

    .line 2810
    :cond_25
    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$reviewing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$360(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    if-eqz v1, :cond_26

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$old:Lexplorer/Program;

    if-eqz v1, :cond_26

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$leaving$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$result$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$commitOnExit$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$old:Lexplorer/Program;

    iget-object v5, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v5}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v5

    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;

    move-result-object v6

    const-string v7, "now(...)"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$breaks:Ljava/util/List;

    invoke-static {v4, v5, v6, v7}, Lexplorer/YearKt;->access$revise(Lexplorer/Program;Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/List;)Lexplorer/Program;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lexplorer/YearKt;->access$ProgramEditor$leave(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lexplorer/Program;)V

    goto/16 :goto_13

    .line 2811
    :cond_26
    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$leaving$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$result$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v4, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$commitOnExit$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v5, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v5}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v6

    iget-object v5, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v5}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v5

    invoke-virtual {v5}, Lexplorer/Program;->getDays()Ljava/util/Map;

    move-result-object v5

    .local v5, "$this$filter$iv":Ljava/util/Map;
    iget-object v7, v0, Lexplorer/YearKt$ProgramEditor$8$1$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v8, 0x0

    .line 5570
    .local v8, "$i$f$filter":I
    new-instance v9, Ljava/util/LinkedHashMap;

    invoke-direct {v9}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v9, Ljava/util/Map;

    .local v9, "destination$iv$iv":Ljava/util/Map;
    move-object v10, v5

    .local v10, "$this$filterTo$iv$iv":Ljava/util/Map;
    move-object v11, v9

    .end local v9    # "destination$iv$iv":Ljava/util/Map;
    .local v11, "destination$iv$iv":Ljava/util/Map;
    const/4 v9, 0x0

    .line 5571
    .local v9, "$i$f$filterTo":I
    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_11
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_2a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map$Entry;

    .line 5572
    .local v13, "element$iv$iv":Ljava/util/Map$Entry;
    move-object v14, v13

    .local v14, "it":Ljava/util/Map$Entry;
    const/4 v15, 0x0

    .line 2811
    .local v15, "$i$a$-filter-YearKt$ProgramEditor$8$1$2$1$5":I
    invoke-interface {v14}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Number;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v7}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lexplorer/Program;->getLength()I

    move-result v0

    if-ge v2, v0, :cond_28

    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lexplorer/WeekSession;

    invoke-virtual {v0}, Lexplorer/WeekSession;->getType()I

    move-result v0

    if-nez v0, :cond_27

    invoke-interface {v14}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lexplorer/WeekSession;

    invoke-virtual {v0}, Lexplorer/WeekSession;->getCustom()Z

    move-result v0

    if-eqz v0, :cond_28

    :cond_27
    const/4 v0, 0x1

    goto :goto_12

    :cond_28
    const/4 v0, 0x0

    .line 5572
    .end local v14    # "it":Ljava/util/Map$Entry;
    .end local v15    # "$i$a$-filter-YearKt$ProgramEditor$8$1$2$1$5":I
    :goto_12
    if-eqz v0, :cond_29

    .line 5573
    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {v13}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v11, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x1

    move-object/from16 v0, p0

    goto :goto_11

    .line 5572
    :cond_29
    const/4 v2, 0x1

    move-object/from16 v0, p0

    goto :goto_11

    .line 5576
    .end local v13    # "element$iv$iv":Ljava/util/Map$Entry;
    :cond_2a
    nop

    .line 5570
    .end local v9    # "$i$f$filterTo":I
    .end local v10    # "$this$filterTo$iv$iv":Ljava/util/Map;
    .end local v11    # "destination$iv$iv":Ljava/util/Map;
    nop

    .line 2811
    .end local v5    # "$this$filter$iv":Ljava/util/Map;
    .end local v8    # "$i$f$filter":I
    const/4 v0, 0x7

    const/4 v12, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v10, v11

    move v11, v0

    invoke-static/range {v6 .. v12}, Lexplorer/Program;->copy$default(Lexplorer/Program;Ljava/lang/String;Ljava/time/LocalDate;ILjava/util/Map;ILjava/lang/Object;)Lexplorer/Program;

    move-result-object v0

    invoke-static {v1, v3, v4, v0}, Lexplorer/YearKt;->access$ProgramEditor$leave(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lexplorer/Program;)V

    .line 2812
    :goto_13
    return-void
.end method
