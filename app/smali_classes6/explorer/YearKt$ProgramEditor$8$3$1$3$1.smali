.class final Lexplorer/YearKt$ProgramEditor$8$3$1$3$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->ProgramEditor(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
        "j",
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
.field final synthetic $confirm$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $draft$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $week$delegate:Landroidx/compose/runtime/MutableIntState;


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$3$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$3$1;->$week$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p3, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$3$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2838
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lexplorer/YearKt$ProgramEditor$8$3$1$3$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 9
    .param p1, "j"    # I

    .line 2839
    iget-object v0, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$3$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$3$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v2

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$3$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v1

    invoke-virtual {v1}, Lexplorer/Program;->getStart()Ljava/time/LocalDate;

    move-result-object v1

    int-to-long v3, p1

    const-wide/16 v5, 0x1

    sub-long/2addr v3, v5

    invoke-virtual {v1, v3, v4}, Ljava/time/LocalDate;->plusWeeks(J)Ljava/time/LocalDate;

    move-result-object v4

    const-string v1, "plusWeeks(...)"

    invoke-static {v4, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v7, 0xd

    const/4 v8, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v2 .. v8}, Lexplorer/Program;->copy$default(Lexplorer/Program;Ljava/lang/String;Ljava/time/LocalDate;ILjava/util/Map;ILjava/lang/Object;)Lexplorer/Program;

    move-result-object v1

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$364(Landroidx/compose/runtime/MutableState;Lexplorer/Program;)V

    iget-object v0, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$3$1;->$week$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$3$1;->$week$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$366(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    iget-object v2, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$3$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$363(Landroidx/compose/runtime/MutableState;)Lexplorer/Program;

    move-result-object v2

    invoke-virtual {v2}, Lexplorer/Program;->getLength()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    div-int/lit8 v2, v2, 0x7

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$367(Landroidx/compose/runtime/MutableIntState;I)V

    iget-object v0, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$3$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$376(Landroidx/compose/runtime/MutableState;Z)V

    .line 2840
    return-void
.end method
