.class final Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$WeeklyPlan$4$1$2;->invoke$lambda$96$lambda$95$lambda$94$showEditor(Landroid/view/View;Lkotlin/jvm/functions/Function1;Ljava/time/LocalDate;Lexplorer/WeekSession;Ljava/util/List;ZLkotlin/jvm/functions/Function1;ILandroidx/compose/runtime/MutableState;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lexplorer/WeekSession;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n1573#2:5558\n1604#2,4:5559\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1\n*L\n2235#1:5558\n2235#1:5559,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "updated",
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
.field final synthetic $days:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $draft$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $editing:Z

.field final synthetic $i:I

.field final synthetic $save:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/List;ZLkotlin/jvm/functions/Function1;ILandroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Lkotlin/Unit;",
            ">;I",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;>;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1;->$days:Ljava/util/List;

    iput-boolean p2, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1;->$editing:Z

    iput-object p3, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1;->$save:Lkotlin/jvm/functions/Function1;

    iput p4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1;->$i:I

    iput-object p5, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2234
    move-object v0, p1

    check-cast v0, Lexplorer/WeekSession;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1;->invoke(Lexplorer/WeekSession;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Lexplorer/WeekSession;)V
    .locals 12
    .param p1, "updated"    # Lexplorer/WeekSession;

    const-string v0, "updated"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2235
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1;->$days:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$mapIndexed$iv":Ljava/lang/Iterable;
    iget v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1;->$i:I

    const/4 v2, 0x0

    .line 5558
    .local v2, "$i$f$mapIndexed":I
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v0, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v0

    .local v4, "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 5559
    .local v5, "$i$f$mapIndexedTo":I
    const/4 v6, 0x0

    .line 5560
    .local v6, "index$iv$iv":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 5561
    .local v8, "item$iv$iv":Ljava/lang/Object;
    add-int/lit8 v9, v6, 0x1

    .end local v6    # "index$iv$iv":I
    .local v9, "index$iv$iv":I
    if-gez v6, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_0
    move-object v10, v8

    check-cast v10, Lexplorer/WeekSession;

    .local v6, "k":I
    .local v10, "v":Lexplorer/WeekSession;
    const/4 v11, 0x0

    .line 2235
    .local v11, "$i$a$-mapIndexed-YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1$next$1":I
    if-ne v6, v1, :cond_1

    move-object v10, p1

    .line 5561
    .end local v6    # "k":I
    .end local v10    # "v":Lexplorer/WeekSession;
    .end local v11    # "$i$a$-mapIndexed-YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1$next$1":I
    :cond_1
    invoke-interface {v3, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v6, v9

    goto :goto_0

    .line 5562
    .end local v8    # "item$iv$iv":Ljava/lang/Object;
    .end local v9    # "index$iv$iv":I
    .local v6, "index$iv$iv":I
    :cond_2
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapIndexedTo":I
    .end local v6    # "index$iv$iv":I
    move-object v1, v3

    check-cast v1, Ljava/util/List;

    .line 5558
    nop

    .line 2235
    .end local v0    # "$this$mapIndexed$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$mapIndexed":I
    move-object v0, v1

    .line 2236
    .local v0, "next":Ljava/util/List;
    iget-boolean v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1;->$editing:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, v0}, Lexplorer/YearKt;->access$WeeklyPlan$lambda$293(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1;->$save:Lkotlin/jvm/functions/Function1;

    invoke-interface {v1, v0}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2237
    :goto_1
    return-void
.end method
