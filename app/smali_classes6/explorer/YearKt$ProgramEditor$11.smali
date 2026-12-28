.class final Lexplorer/YearKt$ProgramEditor$11;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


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
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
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
.field final synthetic $$changed:I

.field final synthetic $breaks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $close:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $export:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/Program;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $monday:Ljava/time/LocalDate;

.field final synthetic $old:Lexplorer/Program;

.field final synthetic $save:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/Program;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $undo:Ljava/lang/String;


# direct methods
.method constructor <init>(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Program;",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/Program;",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/Program;",
            "Lkotlin/Unit;",
            ">;I)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$ProgramEditor$11;->$old:Lexplorer/Program;

    iput-object p2, p0, Lexplorer/YearKt$ProgramEditor$11;->$monday:Ljava/time/LocalDate;

    iput-object p3, p0, Lexplorer/YearKt$ProgramEditor$11;->$breaks:Ljava/util/List;

    iput-object p4, p0, Lexplorer/YearKt$ProgramEditor$11;->$undo:Ljava/lang/String;

    iput-object p5, p0, Lexplorer/YearKt$ProgramEditor$11;->$export:Lkotlin/jvm/functions/Function1;

    iput-object p6, p0, Lexplorer/YearKt$ProgramEditor$11;->$close:Lkotlin/jvm/functions/Function0;

    iput-object p7, p0, Lexplorer/YearKt$ProgramEditor$11;->$save:Lkotlin/jvm/functions/Function1;

    iput p8, p0, Lexplorer/YearKt$ProgramEditor$11;->$$changed:I

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$ProgramEditor$11;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 9

    iget-object v0, p0, Lexplorer/YearKt$ProgramEditor$11;->$old:Lexplorer/Program;

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$11;->$monday:Ljava/time/LocalDate;

    iget-object v2, p0, Lexplorer/YearKt$ProgramEditor$11;->$breaks:Ljava/util/List;

    iget-object v3, p0, Lexplorer/YearKt$ProgramEditor$11;->$undo:Ljava/lang/String;

    iget-object v4, p0, Lexplorer/YearKt$ProgramEditor$11;->$export:Lkotlin/jvm/functions/Function1;

    iget-object v5, p0, Lexplorer/YearKt$ProgramEditor$11;->$close:Lkotlin/jvm/functions/Function0;

    iget-object v6, p0, Lexplorer/YearKt$ProgramEditor$11;->$save:Lkotlin/jvm/functions/Function1;

    iget v7, p0, Lexplorer/YearKt$ProgramEditor$11;->$$changed:I

    or-int/lit8 v7, v7, 0x1

    invoke-static {v7}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v8

    move-object v7, p1

    invoke-static/range {v0 .. v8}, Lexplorer/YearKt;->access$ProgramEditor(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    return-void
.end method
