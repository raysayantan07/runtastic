.class final Lexplorer/YearKt$WorkoutBlocks$4$1$4$1;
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
.method constructor <init>(Lexplorer/Circuit;Lkotlin/jvm/functions/Function1;Lexplorer/WeekSession;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Circuit;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/WeekSession;",
            "Lkotlin/Unit;",
            ">;",
            "Lexplorer/WeekSession;",
            "I)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$4$1;->$g:Lexplorer/Circuit;

    iput-object p2, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$4$1;->$update:Lkotlin/jvm/functions/Function1;

    iput-object p3, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$4$1;->$item:Lexplorer/WeekSession;

    iput p4, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$4$1;->$n:I

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 3055
    invoke-virtual {p0}, Lexplorer/YearKt$WorkoutBlocks$4$1$4$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 9

    .line 3055
    iget-object v0, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$4$1;->$update:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$4$1;->$item:Lexplorer/WeekSession;

    iget v2, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$4$1;->$n:I

    iget-object v3, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$4$1;->$g:Lexplorer/Circuit;

    iget-object v4, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$4$1;->$g:Lexplorer/Circuit;

    invoke-virtual {v4}, Lexplorer/Circuit;->getMoves()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    new-instance v5, Lexplorer/Exercise;

    const/4 v6, 0x1

    const-string v7, "10"

    const-string v8, ""

    invoke-direct {v5, v8, v6, v7}, Lexplorer/Exercise;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    invoke-static {v4, v5}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lexplorer/Circuit;->copy$default(Lexplorer/Circuit;IILjava/util/List;ILjava/lang/Object;)Lexplorer/Circuit;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lexplorer/YearKt;->access$WorkoutBlocks$lambda$461$replace$450(Lkotlin/jvm/functions/Function1;Lexplorer/WeekSession;ILexplorer/Circuit;)V

    return-void
.end method
