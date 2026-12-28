.class final synthetic Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$2$1;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->ProgramEditor(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1000
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function1<",
        "Lexplorer/WeekSession;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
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


# direct methods
.method constructor <init>(ILandroidx/compose/runtime/MutableState;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$2$1;->$d:I

    iput-object p2, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    const-class v2, Lkotlin/jvm/internal/Intrinsics$Kotlin;

    const-string v4, "ProgramEditor$lambda$423$lambda$422$lambda$421$lambda$420$update(ILandroidx/compose/runtime/MutableState;Lexplorer/WeekSession;)V"

    const/4 v5, 0x0

    const/4 v1, 0x1

    const-string v3, "update"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2900
    move-object v0, p1

    check-cast v0, Lexplorer/WeekSession;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$2$1;->invoke(Lexplorer/WeekSession;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Lexplorer/WeekSession;)V
    .locals 2
    .param p1, "p0"    # Lexplorer/WeekSession;

    const-string v0, "p0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2900
    iget v0, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$2$1;->$d:I

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$2$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v1, p1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$423$lambda$422$lambda$421$lambda$420$update(ILandroidx/compose/runtime/MutableState;Lexplorer/WeekSession;)V

    return-void
.end method
