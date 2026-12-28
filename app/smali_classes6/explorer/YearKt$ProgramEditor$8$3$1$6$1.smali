.class final Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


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
.field final synthetic $confirm$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $day$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $draft$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $errorText$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $monday:Ljava/time/LocalDate;

.field final synthetic $reviewing$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $undo:Ljava/lang/String;

.field final synthetic $week$delegate:Landroidx/compose/runtime/MutableIntState;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/time/LocalDate;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/time/LocalDate;",
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$undo:Ljava/lang/String;

    iput-object p2, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$monday:Ljava/time/LocalDate;

    iput-object p3, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$week$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p5, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$day$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p6, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$reviewing$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p7, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p8, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 2864
    invoke-virtual {p0}, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 4

    .line 2865
    iget-object v0, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$undo:Ljava/lang/String;

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$monday:Ljava/time/LocalDate;

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$parseProgram(Ljava/lang/String;Ljava/time/LocalDate;)Lexplorer/Program;

    move-result-object v0

    .line 2866
    .local v0, "restored":Lexplorer/Program;
    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, v0}, Lexplorer/YearKt;->access$ProgramEditor$lambda$364(Landroidx/compose/runtime/MutableState;Lexplorer/Program;)V

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$week$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$367(Landroidx/compose/runtime/MutableIntState;I)V

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$day$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v3, -0x1

    invoke-static {v1, v3}, Lexplorer/YearKt;->access$ProgramEditor$lambda$370(Landroidx/compose/runtime/MutableIntState;I)V

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$reviewing$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$361(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$confirm$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$376(Landroidx/compose/runtime/MutableState;Z)V

    .line 2867
    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$6$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    const-string v2, "Previous version loaded. Review and Save to restore."

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$373(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 2868
    return-void
.end method
