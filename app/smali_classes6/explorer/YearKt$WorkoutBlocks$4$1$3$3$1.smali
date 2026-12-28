.class final Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->WorkoutBlocks(Lexplorer/WeekSession;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$WorkoutBlocks$4$1$3$3$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,5557:1\n785#2:5558\n796#2:5559\n1878#2,2:5560\n797#2,2:5562\n1880#2:5564\n799#2:5565\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$WorkoutBlocks$4$1$3$3$1\n*L\n3053#1:5558\n3053#1:5559\n3053#1:5560,2\n3053#1:5562,2\n3053#1:5564\n3053#1:5565\n*E\n"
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
.field final synthetic $g:Lexplorer/Circuit;

.field final synthetic $item:Lexplorer/WeekSession;

.field final synthetic $j:I

.field final synthetic $n:I

.field final synthetic $update:Lkotlin/jvm/functions/Function1;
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
.method constructor <init>(Lexplorer/Circuit;ILkotlin/jvm/functions/Function1;Lexplorer/WeekSession;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Circuit;",
            "I",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/WeekSession;",
            "Lkotlin/Unit;",
            ">;",
            "Lexplorer/WeekSession;",
            "I)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;->$g:Lexplorer/Circuit;

    iput p2, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;->$j:I

    iput-object p3, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;->$update:Lkotlin/jvm/functions/Function1;

    iput-object p4, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;->$item:Lexplorer/WeekSession;

    iput p5, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;->$n:I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 3053
    invoke-virtual {p0}, Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 21

    .line 3053
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;->$update:Lkotlin/jvm/functions/Function1;

    iget-object v2, v0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;->$item:Lexplorer/WeekSession;

    iget v3, v0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;->$n:I

    iget-object v4, v0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;->$g:Lexplorer/Circuit;

    iget-object v5, v0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;->$g:Lexplorer/Circuit;

    invoke-virtual {v5}, Lexplorer/Circuit;->getMoves()Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$filterIndexed$iv":Ljava/lang/Iterable;
    iget v6, v0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$3$1;->$j:I

    const/4 v7, 0x0

    .line 5558
    .local v7, "$i$f$filterIndexed":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v5

    .local v9, "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 5559
    .local v10, "$i$f$filterIndexedTo":I
    move-object v11, v9

    .local v11, "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 5560
    .local v12, "$i$f$forEachIndexed":I
    const/4 v13, 0x0

    .line 5561
    .local v13, "index$iv$iv$iv":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_0
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_3

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "item$iv$iv$iv":Ljava/lang/Object;
    add-int/lit8 v16, v13, 0x1

    .end local v13    # "index$iv$iv$iv":I
    .local v16, "index$iv$iv$iv":I
    if-gez v13, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    .local v13, "index$iv$iv":I
    :cond_0
    move-object/from16 v17, v15

    .local v17, "element$iv$iv":Ljava/lang/Object;
    const/16 v18, 0x0

    .line 5562
    .local v18, "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move-object/from16 v0, v17

    .end local v17    # "element$iv$iv":Ljava/lang/Object;
    .local v0, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v17, v0

    check-cast v17, Lexplorer/Exercise;

    move/from16 v17, v13

    .local v17, "k":I
    const/16 v19, 0x0

    .line 3053
    .local v19, "$i$a$-filterIndexed-YearKt$WorkoutBlocks$4$1$3$3$1$1":I
    move-object/from16 v20, v5

    move/from16 v5, v17

    .end local v17    # "k":I
    .local v5, "k":I
    .local v20, "$this$filterIndexed$iv":Ljava/lang/Iterable;
    if-eq v5, v6, :cond_1

    const/16 v17, 0x1

    goto :goto_1

    :cond_1
    const/16 v17, 0x0

    .line 5562
    .end local v5    # "k":I
    .end local v19    # "$i$a$-filterIndexed-YearKt$WorkoutBlocks$4$1$3$3$1$1":I
    :goto_1
    if-eqz v17, :cond_2

    invoke-interface {v8, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 5563
    :cond_2
    nop

    .line 5561
    .end local v0    # "element$iv$iv":Ljava/lang/Object;
    .end local v13    # "index$iv$iv":I
    .end local v18    # "$i$a$-forEachIndexed-CollectionsKt___CollectionsKt$filterIndexedTo$1$iv$iv":I
    move-object/from16 v0, p0

    move/from16 v13, v16

    move-object/from16 v5, v20

    .end local v15    # "item$iv$iv$iv":Ljava/lang/Object;
    goto :goto_0

    .line 5564
    .end local v16    # "index$iv$iv$iv":I
    .end local v20    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    .local v5, "$this$filterIndexed$iv":Ljava/lang/Iterable;
    .local v13, "index$iv$iv$iv":I
    :cond_3
    move-object/from16 v20, v5

    .line 5565
    .end local v5    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    .end local v11    # "$this$forEachIndexed$iv$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEachIndexed":I
    .end local v13    # "index$iv$iv$iv":I
    .restart local v20    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$filterIndexedTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$filterIndexedTo":I
    move-object v0, v8

    check-cast v0, Ljava/util/List;

    .line 5558
    nop

    .line 3053
    .end local v7    # "$i$f$filterIndexed":I
    .end local v20    # "$this$filterIndexed$iv":Ljava/lang/Iterable;
    const/4 v8, 0x3

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v7, v0

    invoke-static/range {v4 .. v9}, Lexplorer/Circuit;->copy$default(Lexplorer/Circuit;IILjava/util/List;ILjava/lang/Object;)Lexplorer/Circuit;

    move-result-object v0

    invoke-static {v1, v2, v3, v0}, Lexplorer/YearKt;->access$WorkoutBlocks$lambda$461$replace$450(Lkotlin/jvm/functions/Function1;Lexplorer/WeekSession;ILexplorer/Circuit;)V

    return-void
.end method
