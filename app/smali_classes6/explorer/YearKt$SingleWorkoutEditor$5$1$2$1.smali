.class final Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->SingleWorkoutEditor(Lexplorer/DayEdit;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$SingleWorkoutEditor$5$1$2$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n1761#2,3:5558\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$SingleWorkoutEditor$5$1$2$1\n*L\n3181#1:5558,3\n*E\n"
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
.field final synthetic $item$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/WeekSession;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $message$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $save:Lkotlin/jvm/functions/Function1;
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
.method constructor <init>(Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/WeekSession;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/WeekSession;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->$save:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->$item$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 3178
    invoke-virtual {p0}, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 17

    .line 3179
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    .line 3180
    iget-object v2, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->$item$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$486(Landroidx/compose/runtime/MutableState;)Lexplorer/WeekSession;

    move-result-object v2

    invoke-virtual {v2}, Lexplorer/WeekSession;->getType()I

    move-result v2

    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne v2, v3, :cond_1

    iget-object v2, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->$item$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$486(Landroidx/compose/runtime/MutableState;)Lexplorer/WeekSession;

    move-result-object v2

    invoke-virtual {v2}, Lexplorer/WeekSession;->getIntervals()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->$item$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$486(Landroidx/compose/runtime/MutableState;)Lexplorer/WeekSession;

    move-result-object v2

    invoke-virtual {v2}, Lexplorer/WeekSession;->getKm()D

    move-result-wide v2

    const-wide/16 v6, 0x0

    cmpg-double v2, v2, v6

    if-nez v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v5

    :goto_0
    if-eqz v2, :cond_1

    iget-object v2, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->$item$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$486(Landroidx/compose/runtime/MutableState;)Lexplorer/WeekSession;

    move-result-object v2

    invoke-virtual {v2}, Lexplorer/WeekSession;->getMinutes()I

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "Add an interval first."

    goto/16 :goto_5

    .line 3181
    :cond_1
    iget-object v2, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->$item$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$486(Landroidx/compose/runtime/MutableState;)Lexplorer/WeekSession;

    move-result-object v2

    invoke-virtual {v2}, Lexplorer/WeekSession;->getGroups()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 5558
    .local v3, "$i$f$any":I
    instance-of v6, v2, Ljava/util/Collection;

    if-eqz v6, :cond_2

    move-object v6, v2

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    move v2, v5

    goto/16 :goto_4

    .line 5559
    :cond_2
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lexplorer/Circuit;

    .local v8, "g":Lexplorer/Circuit;
    const/4 v9, 0x0

    .line 3181
    .local v9, "$i$a$-any-YearKt$SingleWorkoutEditor$5$1$2$1$1":I
    invoke-virtual {v8}, Lexplorer/Circuit;->getMoves()Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    .local v10, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 5558
    .local v11, "$i$f$any":I
    instance-of v12, v10, Ljava/util/Collection;

    if-eqz v12, :cond_4

    move-object v12, v10

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_4

    move v10, v5

    goto :goto_3

    .line 5559
    :cond_4
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_5
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_8

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lexplorer/Exercise;

    .local v14, "it":Lexplorer/Exercise;
    const/4 v15, 0x0

    .line 3181
    .local v15, "$i$a$-any-YearKt$SingleWorkoutEditor$5$1$2$1$1$1":I
    invoke-virtual {v14}, Lexplorer/Exercise;->getName()Ljava/lang/String;

    move-result-object v16

    check-cast v16, Ljava/lang/CharSequence;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_7

    invoke-virtual {v14}, Lexplorer/Exercise;->getReps()Ljava/lang/String;

    move-result-object v16

    check-cast v16, Ljava/lang/CharSequence;

    invoke-static/range {v16 .. v16}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_6

    goto :goto_1

    :cond_6
    move v14, v5

    goto :goto_2

    :cond_7
    :goto_1
    move v14, v4

    .line 5559
    .end local v14    # "it":Lexplorer/Exercise;
    .end local v15    # "$i$a$-any-YearKt$SingleWorkoutEditor$5$1$2$1$1$1":I
    :goto_2
    if-eqz v14, :cond_5

    move v10, v4

    goto :goto_3

    .line 5560
    .end local v13    # "element$iv":Ljava/lang/Object;
    :cond_8
    move v10, v5

    .line 3181
    .end local v10    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$any":I
    :goto_3
    nop

    .line 5559
    .end local v8    # "g":Lexplorer/Circuit;
    .end local v9    # "$i$a$-any-YearKt$SingleWorkoutEditor$5$1$2$1$1":I
    if-eqz v10, :cond_3

    move v2, v4

    goto :goto_4

    .line 5560
    .end local v7    # "element$iv":Ljava/lang/Object;
    :cond_9
    move v2, v5

    .line 3181
    .end local v2    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$any":I
    :goto_4
    if-eqz v2, :cond_a

    const-string v2, "Complete the exercise names and reps."

    goto :goto_5

    .line 3182
    :cond_a
    const-string v2, ""

    .line 3179
    :goto_5
    invoke-static {v1, v2}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$490(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 3184
    iget-object v1, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$489(Landroidx/compose/runtime/MutableState;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_b

    goto :goto_6

    :cond_b
    move v4, v5

    :goto_6
    if-eqz v4, :cond_c

    iget-object v1, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->$save:Lkotlin/jvm/functions/Function1;

    iget-object v2, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$1$2$1;->$item$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$486(Landroidx/compose/runtime/MutableState;)Lexplorer/WeekSession;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3185
    :cond_c
    return-void
.end method
