.class final Lexplorer/YearKt$Recovery$5$3$3$2$7$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$Recovery$5$3$3$2;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$Recovery$5$3$3$2$7$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n1761#2,3:5558\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$Recovery$5$3$3$2$7$1\n*L\n3390#1:5558,3\n*E\n"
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

.field final synthetic $days$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $form$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $from$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $ongoing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $reason$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $update:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $warning$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$breaks:Ljava/util/List;

    iput-object p2, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$update:Lkotlin/jvm/functions/Function1;

    iput-object p3, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$from$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$ongoing$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$days$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p6, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$reason$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p7, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$form$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 3388
    invoke-virtual {p0}, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 11

    .line 3389
    new-instance v0, Lexplorer/BreakDays;

    iget-object v1, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$from$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$Recovery$lambda$522(Landroidx/compose/runtime/MutableState;)Ljava/time/LocalDate;

    move-result-object v1

    iget-object v2, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$ongoing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$Recovery$lambda$531(Landroidx/compose/runtime/MutableState;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$from$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$Recovery$lambda$522(Landroidx/compose/runtime/MutableState;)Ljava/time/LocalDate;

    move-result-object v2

    iget-object v3, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$days$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v3}, Lexplorer/YearKt;->access$Recovery$lambda$525(Landroidx/compose/runtime/MutableIntState;)I

    move-result v3

    int-to-long v3, v3

    const-wide/16 v5, 0x1

    sub-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;

    move-result-object v2

    :goto_0
    invoke-static {}, Lexplorer/YearKt;->access$getReasons$p()Ljava/util/List;

    move-result-object v3

    iget-object v4, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$reason$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v4}, Lexplorer/YearKt;->access$Recovery$lambda$528(Landroidx/compose/runtime/MutableIntState;)I

    move-result v4

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Lexplorer/BreakDays;-><init>(Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/lang/String;)V

    .line 3390
    .local v0, "b":Lexplorer/BreakDays;
    iget-object v1, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$breaks:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$any$iv":Ljava/lang/Iterable;
    iget-object v2, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$from$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v3, 0x0

    .line 5558
    .local v3, "$i$f$any":I
    instance-of v4, v1, Ljava/util/Collection;

    const/4 v5, 0x0

    if-eqz v4, :cond_1

    move-object v4, v1

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    move v10, v5

    goto :goto_3

    .line 5559
    :cond_1
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lexplorer/BreakDays;

    .local v7, "it":Lexplorer/BreakDays;
    const/4 v8, 0x0

    .line 3390
    .local v8, "$i$a$-any-YearKt$Recovery$5$3$3$2$7$1$1":I
    invoke-static {v2}, Lexplorer/YearKt;->access$Recovery$lambda$522(Landroidx/compose/runtime/MutableState;)Ljava/time/LocalDate;

    move-result-object v9

    invoke-virtual {v7, v9}, Lexplorer/BreakDays;->covers(Ljava/time/LocalDate;)Z

    move-result v9

    const/4 v10, 0x1

    if-nez v9, :cond_4

    invoke-virtual {v7}, Lexplorer/BreakDays;->getFrom()Ljava/time/LocalDate;

    move-result-object v9

    invoke-virtual {v0, v9}, Lexplorer/BreakDays;->covers(Ljava/time/LocalDate;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_1

    :cond_3
    move v7, v5

    goto :goto_2

    :cond_4
    :goto_1
    move v7, v10

    .line 5559
    .end local v7    # "it":Lexplorer/BreakDays;
    .end local v8    # "$i$a$-any-YearKt$Recovery$5$3$3$2$7$1$1":I
    :goto_2
    if-eqz v7, :cond_2

    goto :goto_3

    .line 5560
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_5
    move v10, v5

    .line 3390
    .end local v1    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$any":I
    :goto_3
    if-eqz v10, :cond_6

    iget-object v1, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    const-string v2, "Dates overlap an existing break."

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$Recovery$lambda$535(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    goto :goto_4

    .line 3391
    :cond_6
    iget-object v1, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$update:Lkotlin/jvm/functions/Function1;

    iget-object v2, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$breaks:Ljava/util/List;

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$form$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, v5}, Lexplorer/YearKt;->access$Recovery$lambda$538(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v1, p0, Lexplorer/YearKt$Recovery$5$3$3$2$7$1;->$warning$delegate:Landroidx/compose/runtime/MutableState;

    const-string v2, "Break saved. Use Adjust plan in the plan editor to revise training."

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$Recovery$lambda$535(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 3392
    :goto_4
    return-void
.end method
