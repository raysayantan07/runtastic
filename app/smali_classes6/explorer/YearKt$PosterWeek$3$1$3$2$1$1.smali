.class final Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->invoke(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0004\u0008\u0002\u0010\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke",
        "()Ljava/lang/Boolean;"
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

    iput-object p1, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;->$view:Landroid/view/View;

    iput-boolean p2, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;->$open:Z

    iput p3, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;->$i:I

    iput-object p4, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p5, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Boolean;
    .locals 5

    .line 5289
    iget-object v0, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;->$view:Landroid/view/View;

    iget-boolean v1, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;->$open:Z

    iget v2, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;->$i:I

    iget-object v3, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v4, p0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v0, v1, v2, v3, v4}, Lexplorer/YearKt$PosterWeek$3;->access$invoke$lambda$37$toggle(Landroid/view/View;ZILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;)V

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 5289
    invoke-virtual {p0}, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;->invoke()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
