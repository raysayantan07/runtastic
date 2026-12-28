.class final Lexplorer/YearKt$GoalShelf$6$3$1$touch$2$1$2;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$GoalShelf$6$3$1$touch$2$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/geometry/Offset;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0004\u0008\u0004\u0010\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
        "Landroidx/compose/ui/geometry/Offset;",
        "invoke-k-4lQ0M",
        "(J)V"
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
.field final synthetic $book:Lexplorer/GoalBook;

.field final synthetic $bounds:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $index:I


# direct methods
.method constructor <init>(Lexplorer/GoalBook;Landroidx/compose/runtime/MutableState;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/GoalBook;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;I)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$GoalShelf$6$3$1$touch$2$1$2;->$book:Lexplorer/GoalBook;

    iput-object p2, p0, Lexplorer/YearKt$GoalShelf$6$3$1$touch$2$1$2;->$bounds:Landroidx/compose/runtime/MutableState;

    iput p3, p0, Lexplorer/YearKt$GoalShelf$6$3$1$touch$2$1$2;->$index:I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1222
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$GoalShelf$6$3$1$touch$2$1$2;->invoke-k-4lQ0M(J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-k-4lQ0M(J)V
    .locals 3
    .param p1, "it"    # J

    .line 1222
    iget-object v0, p0, Lexplorer/YearKt$GoalShelf$6$3$1$touch$2$1$2;->$book:Lexplorer/GoalBook;

    iget-object v1, p0, Lexplorer/YearKt$GoalShelf$6$3$1$touch$2$1$2;->$bounds:Landroidx/compose/runtime/MutableState;

    invoke-interface {v1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/compose/ui/geometry/Rect;

    invoke-virtual {v1}, Landroidx/compose/ui/geometry/Rect;->getCenter-F1C5BW0()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lexplorer/GoalBook;->setOrigin-k-4lQ0M(J)V

    iget-object v0, p0, Lexplorer/YearKt$GoalShelf$6$3$1$touch$2$1$2;->$book:Lexplorer/GoalBook;

    iget v1, p0, Lexplorer/YearKt$GoalShelf$6$3$1$touch$2$1$2;->$index:I

    invoke-virtual {v0, v1}, Lexplorer/GoalBook;->open(I)V

    return-void
.end method
