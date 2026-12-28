.class final Lexplorer/YearKt$WorkoutBlocks$4$1$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "it",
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

    iput-object p1, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$2$1;->$g:Lexplorer/Circuit;

    iput-object p2, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$2$1;->$update:Lkotlin/jvm/functions/Function1;

    iput-object p3, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$2$1;->$item:Lexplorer/WeekSession;

    iput p4, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$2$1;->$n:I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 3047
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lexplorer/YearKt$WorkoutBlocks$4$1$2$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 9
    .param p1, "it"    # I

    .line 3047
    iget-object v0, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$2$1;->$update:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$2$1;->$item:Lexplorer/WeekSession;

    iget v2, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$2$1;->$n:I

    iget-object v3, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$2$1;->$g:Lexplorer/Circuit;

    iget-object v4, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$2$1;->$g:Lexplorer/Circuit;

    invoke-virtual {v4}, Lexplorer/Circuit;->getRestSeconds()I

    move-result v4

    mul-int/lit8 v5, p1, 0x5

    add-int/2addr v4, v5

    const/4 v5, 0x0

    const/16 v6, 0xe10

    invoke-static {v4, v5, v6}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v5

    const/4 v7, 0x5

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lexplorer/Circuit;->copy$default(Lexplorer/Circuit;IILjava/util/List;ILjava/lang/Object;)Lexplorer/Circuit;

    move-result-object v3

    invoke-static {v0, v1, v2, v3}, Lexplorer/YearKt;->access$WorkoutBlocks$lambda$461$replace$450(Lkotlin/jvm/functions/Function1;Lexplorer/WeekSession;ILexplorer/Circuit;)V

    return-void
.end method
