.class final Lexplorer/YearKt$WeeklyPlan$5;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->WeeklyPlan(Lexplorer/Consistency;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/util/List;Lexplorer/Program;ZZLexplorer/TrainingBounds;Landroidx/compose/animation/core/Animatable;Ljava/util/List;ZZLandroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;Lexplorer/Program;ILjava/util/List;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;III)V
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

.field final synthetic $$changed1:I

.field final synthetic $$changed2:I

.field final synthetic $anchor:Ljava/time/LocalDate;

.field final synthetic $bounds:Lexplorer/TrainingBounds;

.field final synthetic $breaks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $detail:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/DayEdit;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $edit:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $editing:Z

.field final synthetic $fold:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $marked:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $mirrorWeek:Z

.field final synthetic $monday:Ljava/time/LocalDate;

.field final synthetic $openRecord:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/WeeklyRecord;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pager:Landroidx/compose/foundation/pager/PagerState;

.field final synthetic $posterMode:Z

.field final synthetic $program:Lexplorer/Program;

.field final synthetic $readWeek:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $recordings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;>;"
        }
    .end annotation
.end field

.field final synthetic $recover:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/time/LocalDate;",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $revision:I

.field final synthetic $running:Lexplorer/Program;

.field final synthetic $save:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $saved:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $stats:Lexplorer/Consistency;

.field final synthetic $tickets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $visible:Z


# direct methods
.method constructor <init>(Lexplorer/Consistency;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/util/List;Lexplorer/Program;ZZLexplorer/TrainingBounds;Landroidx/compose/animation/core/Animatable;Ljava/util/List;ZZLandroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;Lexplorer/Program;ILjava/util/List;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;III)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Consistency;",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Lexplorer/Program;",
            "ZZ",
            "Lexplorer/TrainingBounds;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Ljava/util/List<",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;>;ZZ",
            "Landroidx/compose/foundation/pager/PagerState;",
            "Ljava/time/LocalDate;",
            "Lexplorer/Program;",
            "I",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/time/LocalDate;",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "+",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "+",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;>;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/WeeklyRecord;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/time/LocalDate;",
            "+",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;>;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/DayEdit;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/util/List<",
            "Lexplorer/WeekSession;",
            ">;",
            "Lkotlin/Unit;",
            ">;III)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$stats:Lexplorer/Consistency;

    move-object/from16 v2, p2

    iput-object v2, v0, Lexplorer/YearKt$WeeklyPlan$5;->$today:Ljava/time/LocalDate;

    move-object/from16 v3, p3

    iput-object v3, v0, Lexplorer/YearKt$WeeklyPlan$5;->$monday:Ljava/time/LocalDate;

    move-object/from16 v4, p4

    iput-object v4, v0, Lexplorer/YearKt$WeeklyPlan$5;->$saved:Ljava/util/List;

    move-object/from16 v5, p5

    iput-object v5, v0, Lexplorer/YearKt$WeeklyPlan$5;->$program:Lexplorer/Program;

    move/from16 v6, p6

    iput-boolean v6, v0, Lexplorer/YearKt$WeeklyPlan$5;->$editing:Z

    move/from16 v7, p7

    iput-boolean v7, v0, Lexplorer/YearKt$WeeklyPlan$5;->$visible:Z

    move-object/from16 v8, p8

    iput-object v8, v0, Lexplorer/YearKt$WeeklyPlan$5;->$bounds:Lexplorer/TrainingBounds;

    move-object/from16 v9, p9

    iput-object v9, v0, Lexplorer/YearKt$WeeklyPlan$5;->$fold:Landroidx/compose/animation/core/Animatable;

    move-object/from16 v10, p10

    iput-object v10, v0, Lexplorer/YearKt$WeeklyPlan$5;->$tickets:Ljava/util/List;

    move/from16 v11, p11

    iput-boolean v11, v0, Lexplorer/YearKt$WeeklyPlan$5;->$mirrorWeek:Z

    move/from16 v12, p12

    iput-boolean v12, v0, Lexplorer/YearKt$WeeklyPlan$5;->$posterMode:Z

    move-object/from16 v13, p13

    iput-object v13, v0, Lexplorer/YearKt$WeeklyPlan$5;->$pager:Landroidx/compose/foundation/pager/PagerState;

    move-object/from16 v14, p14

    iput-object v14, v0, Lexplorer/YearKt$WeeklyPlan$5;->$anchor:Ljava/time/LocalDate;

    move-object/from16 v15, p15

    iput-object v15, v0, Lexplorer/YearKt$WeeklyPlan$5;->$running:Lexplorer/Program;

    move/from16 v1, p16

    iput v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$revision:I

    move-object/from16 v1, p17

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$breaks:Ljava/util/List;

    move-object/from16 v1, p18

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$recover:Lkotlin/jvm/functions/Function2;

    move-object/from16 v1, p19

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$marked:Lkotlin/jvm/functions/Function0;

    move-object/from16 v1, p20

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$recordings:Ljava/util/Map;

    move-object/from16 v1, p21

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$openRecord:Lkotlin/jvm/functions/Function1;

    move-object/from16 v1, p22

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$readWeek:Lkotlin/jvm/functions/Function1;

    move-object/from16 v1, p23

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$edit:Lkotlin/jvm/functions/Function1;

    move-object/from16 v1, p24

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$detail:Lkotlin/jvm/functions/Function1;

    move-object/from16 v1, p25

    iput-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$save:Lkotlin/jvm/functions/Function1;

    move/from16 v1, p26

    iput v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$$changed:I

    move/from16 v1, p27

    iput v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$$changed1:I

    move/from16 v1, p28

    iput v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$$changed2:I

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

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

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$WeeklyPlan$5;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 31

    move-object/from16 v0, p0

    move-object/from16 v26, p1

    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$stats:Lexplorer/Consistency;

    iget-object v2, v0, Lexplorer/YearKt$WeeklyPlan$5;->$today:Ljava/time/LocalDate;

    iget-object v3, v0, Lexplorer/YearKt$WeeklyPlan$5;->$monday:Ljava/time/LocalDate;

    iget-object v4, v0, Lexplorer/YearKt$WeeklyPlan$5;->$saved:Ljava/util/List;

    iget-object v5, v0, Lexplorer/YearKt$WeeklyPlan$5;->$program:Lexplorer/Program;

    iget-boolean v6, v0, Lexplorer/YearKt$WeeklyPlan$5;->$editing:Z

    iget-boolean v7, v0, Lexplorer/YearKt$WeeklyPlan$5;->$visible:Z

    iget-object v8, v0, Lexplorer/YearKt$WeeklyPlan$5;->$bounds:Lexplorer/TrainingBounds;

    iget-object v9, v0, Lexplorer/YearKt$WeeklyPlan$5;->$fold:Landroidx/compose/animation/core/Animatable;

    iget-object v10, v0, Lexplorer/YearKt$WeeklyPlan$5;->$tickets:Ljava/util/List;

    iget-boolean v11, v0, Lexplorer/YearKt$WeeklyPlan$5;->$mirrorWeek:Z

    iget-boolean v12, v0, Lexplorer/YearKt$WeeklyPlan$5;->$posterMode:Z

    iget-object v13, v0, Lexplorer/YearKt$WeeklyPlan$5;->$pager:Landroidx/compose/foundation/pager/PagerState;

    iget-object v14, v0, Lexplorer/YearKt$WeeklyPlan$5;->$anchor:Ljava/time/LocalDate;

    iget-object v15, v0, Lexplorer/YearKt$WeeklyPlan$5;->$running:Lexplorer/Program;

    move-object/from16 v30, v1

    iget v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$revision:I

    move/from16 v16, v1

    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$breaks:Ljava/util/List;

    move-object/from16 v17, v1

    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$recover:Lkotlin/jvm/functions/Function2;

    move-object/from16 v18, v1

    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$marked:Lkotlin/jvm/functions/Function0;

    move-object/from16 v19, v1

    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$recordings:Ljava/util/Map;

    move-object/from16 v20, v1

    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$openRecord:Lkotlin/jvm/functions/Function1;

    move-object/from16 v21, v1

    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$readWeek:Lkotlin/jvm/functions/Function1;

    move-object/from16 v22, v1

    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$edit:Lkotlin/jvm/functions/Function1;

    move-object/from16 v23, v1

    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$detail:Lkotlin/jvm/functions/Function1;

    move-object/from16 v24, v1

    iget-object v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$save:Lkotlin/jvm/functions/Function1;

    move-object/from16 v25, v1

    iget v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$$changed:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v27

    iget v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$$changed1:I

    invoke-static {v1}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v28

    iget v1, v0, Lexplorer/YearKt$WeeklyPlan$5;->$$changed2:I

    invoke-static {v1}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v29

    move-object/from16 v1, v30

    invoke-static/range {v1 .. v29}, Lexplorer/YearKt;->access$WeeklyPlan(Lexplorer/Consistency;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/util/List;Lexplorer/Program;ZZLexplorer/TrainingBounds;Landroidx/compose/animation/core/Animatable;Ljava/util/List;ZZLandroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;Lexplorer/Program;ILjava/util/List;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Ljava/util/Map;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;III)V

    return-void
.end method
