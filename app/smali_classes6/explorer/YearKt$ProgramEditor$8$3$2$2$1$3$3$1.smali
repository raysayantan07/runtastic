.class final Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$3$1;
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
.field final synthetic $d:I

.field final synthetic $draft$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $item:Lexplorer/WeekSession;


# direct methods
.method constructor <init>(Lexplorer/WeekSession;ILandroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/WeekSession;",
            "I",
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$3$1;->$item:Lexplorer/WeekSession;

    iput p2, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$3$1;->$d:I

    iput-object p3, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$3$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2901
    move-object v0, p1

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$3$1;->invoke(Ljava/lang/String;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Ljava/lang/String;)V
    .locals 14
    .param p1, "it"    # Ljava/lang/String;

    const-string v0, "it"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2901
    iget v0, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$3$1;->$d:I

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$3$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$3$1;->$item:Lexplorer/WeekSession;

    const/16 v12, 0xfb

    const/4 v13, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v6, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v5, p1

    invoke-static/range {v2 .. v13}, Lexplorer/WeekSession;->copy$default(Lexplorer/WeekSession;IILjava/lang/String;DLjava/util/List;ZLjava/util/List;Ljava/util/List;ILjava/lang/Object;)Lexplorer/WeekSession;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$423$lambda$422$lambda$421$lambda$420$update(ILandroidx/compose/runtime/MutableState;Lexplorer/WeekSession;)V

    return-void
.end method
