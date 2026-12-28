.class final Lexplorer/YearKt$ProgramEditor$8$3$2$1$1;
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
.field final synthetic $day$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $last:I

.field final synthetic $week$delegate:Landroidx/compose/runtime/MutableIntState;


# direct methods
.method constructor <init>(ILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;)V
    .locals 1

    iput p1, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$1$1;->$last:I

    iput-object p2, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$1$1;->$week$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p3, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$1$1;->$day$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2877
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lexplorer/YearKt$ProgramEditor$8$3$2$1$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 4
    .param p1, "j"    # I

    .line 2877
    iget-object v0, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$1$1;->$week$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$1$1;->$week$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$366(Landroidx/compose/runtime/MutableIntState;)I

    move-result v1

    add-int/2addr v1, p1

    add-int/lit8 v1, v1, -0x1

    const/4 v2, 0x0

    iget v3, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$1$1;->$last:I

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$367(Landroidx/compose/runtime/MutableIntState;I)V

    iget-object v0, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$1$1;->$day$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$ProgramEditor$lambda$370(Landroidx/compose/runtime/MutableIntState;I)V

    return-void
.end method
