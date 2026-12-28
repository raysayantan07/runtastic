.class final Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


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
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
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

.field final synthetic $ctx:Landroid/content/Context;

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

.field final synthetic $outline$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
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
.method constructor <init>(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lexplorer/RaceBook;Ljava/util/List;Landroidx/compose/runtime/snapshots/SnapshotStateList;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lexplorer/RaceBook;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$ctx:Landroid/content/Context;

    iput-object p2, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$working$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$book:Lexplorer/RaceBook;

    iput-object p4, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$files:Ljava/util/List;

    iput-object p5, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    iput-object p6, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$outline$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$crop$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p9, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 4537
    invoke-virtual {p0}, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 10

    .line 4537
    iget-object v0, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$ctx:Landroid/content/Context;

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$working$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$book:Lexplorer/RaceBook;

    iget-object v3, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$files:Ljava/util/List;

    iget-object v4, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    iget-object v5, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$outline$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$crop$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v8, p0, Lexplorer/YearKt$RaceEditor$3$5$1$2$1$1$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lexplorer/YearKt;->access$RaceEditor$pick(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lexplorer/RaceBook;Ljava/util/List;Landroidx/compose/runtime/snapshots/SnapshotStateList;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Z)V

    return-void
.end method
