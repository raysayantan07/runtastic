.class final Lexplorer/YearKt$HeatGrid$2;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->HeatGrid-XdJUo5Q(Ljava/time/LocalDate;JLjava/util/List;Ljava/util/Map;Lexplorer/PreviewState;Landroidx/compose/foundation/lazy/LazyListState;Ljava/lang/String;ZZLkotlin/jvm/functions/Function0;Landroidx/compose/animation/core/Animatable;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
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

.field final synthetic $busy:Z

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

.field final synthetic $hidden:Z

.field final synthetic $loaded:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $months:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/time/YearMonth;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $openWeek:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/time/LocalDate;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $previews:Lexplorer/PreviewState;

.field final synthetic $retry:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $rim:J

.field final synthetic $scatter:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $status:Ljava/lang/String;

.field final synthetic $targetRow:I

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $weeks:Landroidx/compose/foundation/lazy/LazyListState;


# direct methods
.method constructor <init>(Ljava/time/LocalDate;JLjava/util/List;Ljava/util/Map;Lexplorer/PreviewState;Landroidx/compose/foundation/lazy/LazyListState;Ljava/lang/String;ZZLkotlin/jvm/functions/Function0;Landroidx/compose/animation/core/Animatable;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;II)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/LocalDate;",
            "J",
            "Ljava/util/List<",
            "Ljava/time/YearMonth;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "+",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;",
            "Lexplorer/PreviewState;",
            "Landroidx/compose/foundation/lazy/LazyListState;",
            "Ljava/lang/String;",
            "ZZ",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;I",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/time/LocalDate;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;II)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lexplorer/YearKt$HeatGrid$2;->$today:Ljava/time/LocalDate;

    move-wide/from16 v2, p2

    iput-wide v2, v0, Lexplorer/YearKt$HeatGrid$2;->$rim:J

    move-object/from16 v4, p4

    iput-object v4, v0, Lexplorer/YearKt$HeatGrid$2;->$months:Ljava/util/List;

    move-object/from16 v5, p5

    iput-object v5, v0, Lexplorer/YearKt$HeatGrid$2;->$loaded:Ljava/util/Map;

    move-object/from16 v6, p6

    iput-object v6, v0, Lexplorer/YearKt$HeatGrid$2;->$previews:Lexplorer/PreviewState;

    move-object/from16 v7, p7

    iput-object v7, v0, Lexplorer/YearKt$HeatGrid$2;->$weeks:Landroidx/compose/foundation/lazy/LazyListState;

    move-object/from16 v8, p8

    iput-object v8, v0, Lexplorer/YearKt$HeatGrid$2;->$status:Ljava/lang/String;

    move/from16 v9, p9

    iput-boolean v9, v0, Lexplorer/YearKt$HeatGrid$2;->$busy:Z

    move/from16 v10, p10

    iput-boolean v10, v0, Lexplorer/YearKt$HeatGrid$2;->$hidden:Z

    move-object/from16 v11, p11

    iput-object v11, v0, Lexplorer/YearKt$HeatGrid$2;->$scatter:Lkotlin/jvm/functions/Function0;

    move-object/from16 v12, p12

    iput-object v12, v0, Lexplorer/YearKt$HeatGrid$2;->$fold:Landroidx/compose/animation/core/Animatable;

    move/from16 v13, p13

    iput v13, v0, Lexplorer/YearKt$HeatGrid$2;->$targetRow:I

    move-object/from16 v14, p14

    iput-object v14, v0, Lexplorer/YearKt$HeatGrid$2;->$openWeek:Lkotlin/jvm/functions/Function1;

    move-object/from16 v15, p15

    iput-object v15, v0, Lexplorer/YearKt$HeatGrid$2;->$retry:Lkotlin/jvm/functions/Function0;

    move/from16 v1, p16

    iput v1, v0, Lexplorer/YearKt$HeatGrid$2;->$$changed:I

    move/from16 v1, p17

    iput v1, v0, Lexplorer/YearKt$HeatGrid$2;->$$changed1:I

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

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$HeatGrid$2;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v16, p1

    iget-object v1, v0, Lexplorer/YearKt$HeatGrid$2;->$today:Ljava/time/LocalDate;

    iget-wide v2, v0, Lexplorer/YearKt$HeatGrid$2;->$rim:J

    iget-object v4, v0, Lexplorer/YearKt$HeatGrid$2;->$months:Ljava/util/List;

    iget-object v5, v0, Lexplorer/YearKt$HeatGrid$2;->$loaded:Ljava/util/Map;

    iget-object v6, v0, Lexplorer/YearKt$HeatGrid$2;->$previews:Lexplorer/PreviewState;

    iget-object v7, v0, Lexplorer/YearKt$HeatGrid$2;->$weeks:Landroidx/compose/foundation/lazy/LazyListState;

    iget-object v8, v0, Lexplorer/YearKt$HeatGrid$2;->$status:Ljava/lang/String;

    iget-boolean v9, v0, Lexplorer/YearKt$HeatGrid$2;->$busy:Z

    iget-boolean v10, v0, Lexplorer/YearKt$HeatGrid$2;->$hidden:Z

    iget-object v11, v0, Lexplorer/YearKt$HeatGrid$2;->$scatter:Lkotlin/jvm/functions/Function0;

    iget-object v12, v0, Lexplorer/YearKt$HeatGrid$2;->$fold:Landroidx/compose/animation/core/Animatable;

    iget v13, v0, Lexplorer/YearKt$HeatGrid$2;->$targetRow:I

    iget-object v14, v0, Lexplorer/YearKt$HeatGrid$2;->$openWeek:Lkotlin/jvm/functions/Function1;

    iget-object v15, v0, Lexplorer/YearKt$HeatGrid$2;->$retry:Lkotlin/jvm/functions/Function0;

    move-object/from16 v19, v1

    iget v1, v0, Lexplorer/YearKt$HeatGrid$2;->$$changed:I

    or-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v17

    iget v1, v0, Lexplorer/YearKt$HeatGrid$2;->$$changed1:I

    invoke-static {v1}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v18

    move-object/from16 v1, v19

    invoke-static/range {v1 .. v18}, Lexplorer/YearKt;->access$HeatGrid-XdJUo5Q(Ljava/time/LocalDate;JLjava/util/List;Ljava/util/Map;Lexplorer/PreviewState;Landroidx/compose/foundation/lazy/LazyListState;Ljava/lang/String;ZZLkotlin/jvm/functions/Function0;Landroidx/compose/animation/core/Animatable;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V

    return-void
.end method
