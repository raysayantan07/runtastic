.class final Lexplorer/YearKt$RaceSummary$5$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceSummary(Lexplorer/RaceBook;Landroidx/compose/runtime/Composer;I)V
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


# direct methods
.method constructor <init>(Lexplorer/RaceBook;)V
    .locals 1

    iput-object p1, p0, Lexplorer/YearKt$RaceSummary$5$1$1$1;->$book:Lexplorer/RaceBook;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 4952
    invoke-virtual {p0}, Lexplorer/YearKt$RaceSummary$5$1$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 2

    .line 4952
    invoke-static {p0}, Lexplorer/FooterDrag;->closeSummary(Lkotlin/jvm/functions/Function0;)Z
    move-result v0
    if-eqz v0, :dismiss
    return-void

    :dismiss
    iget-object v0, p0, Lexplorer/YearKt$RaceSummary$5$1$1$1;->$book:Lexplorer/RaceBook;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lexplorer/RaceBook;->setSummary(Z)V

    return-void
.end method
