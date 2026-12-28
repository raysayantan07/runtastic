.class final Lexplorer/YearKt$Recovery$6;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->Recovery(Ljava/time/LocalDate;Ljava/time/LocalDate;ZLjava/util/List;Lexplorer/Consistency;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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

.field final synthetic $focusBreak:Z

.field final synthetic $initial:Ljava/time/LocalDate;

.field final synthetic $log:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/LogDay;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $stats:Lexplorer/Consistency;

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $update:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/time/LocalDate;Ljava/time/LocalDate;ZLjava/util/List;Lexplorer/Consistency;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Z",
            "Ljava/util/List<",
            "Lexplorer/LogDay;",
            ">;",
            "Lexplorer/Consistency;",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;I)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$Recovery$6;->$today:Ljava/time/LocalDate;

    iput-object p2, p0, Lexplorer/YearKt$Recovery$6;->$initial:Ljava/time/LocalDate;

    iput-boolean p3, p0, Lexplorer/YearKt$Recovery$6;->$focusBreak:Z

    iput-object p4, p0, Lexplorer/YearKt$Recovery$6;->$log:Ljava/util/List;

    iput-object p5, p0, Lexplorer/YearKt$Recovery$6;->$stats:Lexplorer/Consistency;

    iput-object p6, p0, Lexplorer/YearKt$Recovery$6;->$breaks:Ljava/util/List;

    iput-object p7, p0, Lexplorer/YearKt$Recovery$6;->$update:Lkotlin/jvm/functions/Function1;

    iput-object p8, p0, Lexplorer/YearKt$Recovery$6;->$close:Lkotlin/jvm/functions/Function0;

    iput p9, p0, Lexplorer/YearKt$Recovery$6;->$$changed:I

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

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$Recovery$6;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 10

    iget-object v0, p0, Lexplorer/YearKt$Recovery$6;->$today:Ljava/time/LocalDate;

    iget-object v1, p0, Lexplorer/YearKt$Recovery$6;->$initial:Ljava/time/LocalDate;

    iget-boolean v2, p0, Lexplorer/YearKt$Recovery$6;->$focusBreak:Z

    iget-object v3, p0, Lexplorer/YearKt$Recovery$6;->$log:Ljava/util/List;

    iget-object v4, p0, Lexplorer/YearKt$Recovery$6;->$stats:Lexplorer/Consistency;

    iget-object v5, p0, Lexplorer/YearKt$Recovery$6;->$breaks:Ljava/util/List;

    iget-object v6, p0, Lexplorer/YearKt$Recovery$6;->$update:Lkotlin/jvm/functions/Function1;

    iget-object v7, p0, Lexplorer/YearKt$Recovery$6;->$close:Lkotlin/jvm/functions/Function0;

    iget v8, p0, Lexplorer/YearKt$Recovery$6;->$$changed:I

    or-int/lit8 v8, v8, 0x1

    invoke-static {v8}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v9

    move-object v8, p1

    invoke-static/range {v0 .. v9}, Lexplorer/YearKt;->access$Recovery(Ljava/time/LocalDate;Ljava/time/LocalDate;ZLjava/util/List;Lexplorer/Consistency;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    return-void
.end method
