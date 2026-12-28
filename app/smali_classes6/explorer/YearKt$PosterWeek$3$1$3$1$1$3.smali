.class final Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$PosterWeek$3$1$3$1$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
.field final synthetic $i:I

.field final synthetic $last$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $open:Z

.field final synthetic $selected$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;ZILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;)V
    .locals 1

    iput-object p1, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;->$view:Landroid/view/View;

    iput-boolean p2, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;->$open:Z

    iput p3, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;->$i:I

    iput-object p4, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p5, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;

    .line 5283
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;->invoke-k-4lQ0M(J)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke-k-4lQ0M(J)V
    .locals 5
    .param p1, "it"    # J

    .line 5286
    iget-object v0, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;->$view:Landroid/view/View;

    iget-boolean v1, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;->$open:Z

    iget v2, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;->$i:I

    iget-object v3, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v4, p0, Lexplorer/YearKt$PosterWeek$3$1$3$1$1$3;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v0, v1, v2, v3, v4}, Lexplorer/YearKt$PosterWeek$3;->access$invoke$lambda$37$toggle(Landroid/view/View;ZILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;)V

    return-void
.end method
