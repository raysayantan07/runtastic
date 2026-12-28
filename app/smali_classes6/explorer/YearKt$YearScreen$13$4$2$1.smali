.class final Lexplorer/YearKt$YearScreen$13$4$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->YearScreen(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "value",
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
.field final synthetic $request:Lexplorer/DayEdit;

.field final synthetic $singleDay$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/DayEdit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lexplorer/DayEdit;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/DayEdit;",
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/DayEdit;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$13$4$2$1;->$request:Lexplorer/DayEdit;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$4$2$1;->$singleDay$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 717
    move-object v0, p1

    check-cast v0, Lexplorer/WeekSession;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$YearScreen$13$4$2$1;->invoke(Lexplorer/WeekSession;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Lexplorer/WeekSession;)V
    .locals 2
    .param p1, "value"    # Lexplorer/WeekSession;

    const-string v0, "value"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 718
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$4$2$1;->$request:Lexplorer/DayEdit;

    invoke-virtual {v0}, Lexplorer/DayEdit;->getAccept()Lkotlin/jvm/functions/Function1;

    move-result-object v0

    invoke-interface {v0, p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 719
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$4$2$1;->$singleDay$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$YearScreen$lambda$17(Landroidx/compose/runtime/MutableState;Lexplorer/DayEdit;)V

    .line 720
    return-void
.end method
