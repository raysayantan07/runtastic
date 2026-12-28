.class final Lexplorer/YearKt$RaceEditor$pick$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceEditor$pick(Landroid/content/Context;Landroidx/compose/runtime/MutableState;Lexplorer/RaceBook;Ljava/util/List;Landroidx/compose/runtime/snapshots/SnapshotStateList;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroid/net/Uri;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "uri",
        "Landroid/net/Uri;",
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

.field final synthetic $isBib:Z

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
.method constructor <init>(ZLexplorer/RaceBook;Ljava/util/List;Landroidx/compose/runtime/snapshots/SnapshotStateList;Landroid/content/Context;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lexplorer/RaceBook;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;>;",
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

    iput-boolean p1, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$isBib:Z

    iput-object p2, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$book:Lexplorer/RaceBook;

    iput-object p3, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$files:Ljava/util/List;

    iput-object p4, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    iput-object p5, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$ctx:Landroid/content/Context;

    iput-object p6, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$outline$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$crop$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p9, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$working$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p10, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4440
    move-object v0, p1

    check-cast v0, Landroid/net/Uri;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$RaceEditor$pick$1;->invoke(Landroid/net/Uri;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroid/net/Uri;)V
    .locals 14
    .param p1, "uri"    # Landroid/net/Uri;

    .line 4440
    if-eqz p1, :cond_0

    iget-object v0, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$working$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    new-instance v13, Lexplorer/YearKt$RaceEditor$pick$1$1;

    iget-boolean v4, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$isBib:Z

    iget-object v5, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$book:Lexplorer/RaceBook;

    iget-object v6, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$files:Ljava/util/List;

    iget-object v7, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$photos:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    iget-object v8, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$ctx:Landroid/content/Context;

    iget-object v10, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$outline$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, p0, Lexplorer/YearKt$RaceEditor$pick$1;->$crop$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v12, 0x0

    move-object v3, v13

    move-object v9, p1

    invoke-direct/range {v3 .. v12}, Lexplorer/YearKt$RaceEditor$pick$1$1;-><init>(ZLexplorer/RaceBook;Ljava/util/List;Landroidx/compose/runtime/snapshots/SnapshotStateList;Landroid/content/Context;Landroid/net/Uri;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    move-object v4, v13

    check-cast v4, Lkotlin/jvm/functions/Function1;

    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v6}, Lexplorer/YearKt;->RaceEditor$job$default(Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;ZLkotlin/jvm/functions/Function1;ILjava/lang/Object;)V

    .line 4455
    :cond_0
    return-void
.end method
