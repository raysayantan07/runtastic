.class final Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;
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
        "Ljava/lang/String;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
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
.field final synthetic $e:Lexplorer/Exercise;

.field final synthetic $g:Lexplorer/Circuit;

.field final synthetic $item:Lexplorer/WeekSession;

.field final synthetic $j:I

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
.method constructor <init>(Lexplorer/Exercise;Lexplorer/Circuit;ILkotlin/jvm/functions/Function1;Lexplorer/WeekSession;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Exercise;",
            "Lexplorer/Circuit;",
            "I",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/WeekSession;",
            "Lkotlin/Unit;",
            ">;",
            "Lexplorer/WeekSession;",
            "I)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->$e:Lexplorer/Exercise;

    iput-object p2, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->$g:Lexplorer/Circuit;

    iput p3, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->$j:I

    iput-object p4, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->$update:Lkotlin/jvm/functions/Function1;

    iput-object p5, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->$item:Lexplorer/WeekSession;

    iput p6, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->$n:I

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 3052
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->invoke(Ljava/lang/String;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 12
    .param p1, "it"    # Ljava/lang/String;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3052
    iget-object v1, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->$g:Lexplorer/Circuit;

    iget v2, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->$j:I

    iget-object v3, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->$update:Lkotlin/jvm/functions/Function1;

    iget-object v4, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->$item:Lexplorer/WeekSession;

    iget v5, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->$n:I

    iget-object v6, p0, Lexplorer/YearKt$WorkoutBlocks$4$1$3$2$1;->$e:Lexplorer/Exercise;

    const/16 v0, 0x20

    invoke-static {p1, v0}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x3

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v6 .. v11}, Lexplorer/Exercise;->copy$default(Lexplorer/Exercise;Ljava/lang/String;ILjava/lang/String;ILjava/lang/Object;)Lexplorer/Exercise;

    move-result-object v6

    invoke-static/range {v1 .. v6}, Lexplorer/YearKt;->access$WorkoutBlocks$lambda$461$lambda$460$lambda$457$move(Lexplorer/Circuit;ILkotlin/jvm/functions/Function1;Lexplorer/WeekSession;ILexplorer/Exercise;)V

    return-void
.end method
