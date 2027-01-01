.class final Lexplorer/YearKt$RaceShelf$2$4$3$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceShelf-uFdPcIQ(Lexplorer/RaceBook;FZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
.field private final bounds:Landroidx/compose/runtime/MutableState;
.field final position:Lkotlin/jvm/functions/Function1;
.field view:Landroid/view/View;
.field final synthetic $book:Lexplorer/RaceBook;


# direct methods
.method constructor <init>(Lexplorer/RaceBook;)V
    .locals 3

    iput-object p1, p0, Lexplorer/YearKt$RaceShelf$2$4$3$1;->$book:Lexplorer/RaceBook;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V
    const/4 v1, 0x2
    invoke-static {v0,v0,v1,v0}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;
    move-result-object v2
    iput-object v2,p0,Lexplorer/YearKt$RaceShelf$2$4$3$1;->bounds:Landroidx/compose/runtime/MutableState;
    new-instance v0, Lexplorer/YearKt$RaceReel$4$1;
    invoke-direct {v0,v2}, Lexplorer/YearKt$RaceReel$4$1;-><init>(Landroidx/compose/runtime/MutableState;)V
    iput-object v0,p0,Lexplorer/YearKt$RaceShelf$2$4$3$1;->position:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 4012
    invoke-virtual {p0}, Lexplorer/YearKt$RaceShelf$2$4$3$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 3

    .line 4012
    iget-object v0, p0, Lexplorer/YearKt$RaceShelf$2$4$3$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v0}, Lexplorer/RaceBook;->getOpen()Z
    move-result v1
    if-nez v1, :done
    iget-object v1,p0,Lexplorer/YearKt$RaceShelf$2$4$3$1;->bounds:Landroidx/compose/runtime/MutableState;
    invoke-interface {v1}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroidx/compose/ui/geometry/Rect;
    if-eqz v1, :fallback

    # Supply the same face and launch inputs as RaceReel.openAdd.
    iget-object v2,p0,Lexplorer/YearKt$RaceShelf$2$4$3$1;->view:Landroid/view/View;
    invoke-static {v2}, Lexplorer/YearKt;->access$actionTap(Landroid/view/View;)V
    const/4 v2, 0x0
    invoke-virtual {v0,v2}, Lexplorer/RaceBook;->setSelected(Lexplorer/Finish;)V
    invoke-static {}, Lexplorer/YearKt;->access$addRaceGlass()Lexplorer/RaceGlass;
    move-result-object v2
    invoke-virtual {v2}, Lexplorer/RaceGlass;->getPoster()Landroid/graphics/Bitmap;
    move-result-object v2
    invoke-virtual {v0,v2}, Lexplorer/RaceBook;->setLaunchFace(Landroid/graphics/Bitmap;)V
    invoke-virtual {v0,v1}, Lexplorer/RaceBook;->setOrigin(Landroidx/compose/ui/geometry/Rect;)V
    const/4 v2, 0x1
    invoke-virtual {v0,v2}, Lexplorer/RaceBook;->setOpen(Z)V
    goto :done
    :fallback
    invoke-virtual {v0}, Lexplorer/RaceBook;->add()V
    :done

    return-void
.end method
