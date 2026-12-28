.class final Lexplorer/YearKt$RaceEditor$3$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceEditor(Lexplorer/RaceBook;Ljava/util/Map;ZLexplorer/Finish;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
        "Lexplorer/BibPoint;",
        ">;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u000c\u0010\u0002\u001a\u0008\u0012\u0004\u0012\u00020\u00040\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "points",
        "",
        "Lexplorer/BibPoint;",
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
.field final synthetic $bib$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $bitmap:Landroid/graphics/Bitmap;

.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $crop$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $files:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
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

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $working$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lexplorer/RaceBook;Ljava/util/List;Landroid/graphics/Bitmap;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/RaceBook;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Landroid/graphics/Bitmap;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$book:Lexplorer/RaceBook;

    iput-object p2, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$files:Ljava/util/List;

    iput-object p3, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$bitmap:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$bib$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$crop$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p7, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$working$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4470
    move-object v0, p1

    check-cast v0, Ljava/util/List;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$RaceEditor$3$2$1;->invoke(Ljava/util/List;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Ljava/util/List;)V
    .locals 12
    .param p1, "points"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;)V"
        }
    .end annotation

    const-string v0, "points"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4470
    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$working$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    new-instance v0, Lexplorer/YearKt$RaceEditor$3$2$1$1;

    iget-object v5, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$book:Lexplorer/RaceBook;

    iget-object v6, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$files:Ljava/util/List;

    iget-object v7, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$bitmap:Landroid/graphics/Bitmap;

    iget-object v9, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$bib$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, p0, Lexplorer/YearKt$RaceEditor$3$2$1;->$crop$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v11, 0x0

    move-object v4, v0

    move-object v8, p1

    invoke-direct/range {v4 .. v11}, Lexplorer/YearKt$RaceEditor$3$2$1$1;-><init>(Lexplorer/RaceBook;Ljava/util/List;Landroid/graphics/Bitmap;Ljava/util/List;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function1;

    const/16 v6, 0x8

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v7}, Lexplorer/YearKt;->RaceEditor$job$default(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    .line 4475
    return-void
.end method
