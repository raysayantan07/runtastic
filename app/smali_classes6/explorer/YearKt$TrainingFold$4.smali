.class final Lexplorer/YearKt$TrainingFold$4;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->TrainingFold-Z3Oy47U(FLexplorer/TrainingBounds;Landroidx/compose/animation/core/Animatable;Ljava/time/LocalDate;ILandroidx/compose/foundation/lazy/LazyListState;Ljava/util/Map;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/time/LocalDate;Landroidx/compose/runtime/Composer;I)V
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

.field final synthetic $bounds:Lexplorer/TrainingBounds;

.field final synthetic $first:Ljava/time/LocalDate;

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

.field final synthetic $height:F

.field final synthetic $last:Ljava/time/LocalDate;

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

.field final synthetic $row:I

.field final synthetic $shown:Ljava/time/LocalDate;

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $weeks:Landroidx/compose/foundation/lazy/LazyListState;


# direct methods
.method constructor <init>(FLexplorer/TrainingBounds;Landroidx/compose/animation/core/Animatable;Ljava/time/LocalDate;ILandroidx/compose/foundation/lazy/LazyListState;Ljava/util/Map;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/time/LocalDate;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Lexplorer/TrainingBounds;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Ljava/time/LocalDate;",
            "I",
            "Landroidx/compose/foundation/lazy/LazyListState;",
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "+",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "I)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$TrainingFold$4;->$height:F

    iput-object p2, p0, Lexplorer/YearKt$TrainingFold$4;->$bounds:Lexplorer/TrainingBounds;

    iput-object p3, p0, Lexplorer/YearKt$TrainingFold$4;->$fold:Landroidx/compose/animation/core/Animatable;

    iput-object p4, p0, Lexplorer/YearKt$TrainingFold$4;->$shown:Ljava/time/LocalDate;

    iput p5, p0, Lexplorer/YearKt$TrainingFold$4;->$row:I

    iput-object p6, p0, Lexplorer/YearKt$TrainingFold$4;->$weeks:Landroidx/compose/foundation/lazy/LazyListState;

    iput-object p7, p0, Lexplorer/YearKt$TrainingFold$4;->$loaded:Ljava/util/Map;

    iput-object p8, p0, Lexplorer/YearKt$TrainingFold$4;->$today:Ljava/time/LocalDate;

    iput-object p9, p0, Lexplorer/YearKt$TrainingFold$4;->$first:Ljava/time/LocalDate;

    iput-object p10, p0, Lexplorer/YearKt$TrainingFold$4;->$last:Ljava/time/LocalDate;

    iput p11, p0, Lexplorer/YearKt$TrainingFold$4;->$$changed:I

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

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$TrainingFold$4;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 12

    iget v0, p0, Lexplorer/YearKt$TrainingFold$4;->$height:F

    iget-object v1, p0, Lexplorer/YearKt$TrainingFold$4;->$bounds:Lexplorer/TrainingBounds;

    iget-object v2, p0, Lexplorer/YearKt$TrainingFold$4;->$fold:Landroidx/compose/animation/core/Animatable;

    iget-object v3, p0, Lexplorer/YearKt$TrainingFold$4;->$shown:Ljava/time/LocalDate;

    iget v4, p0, Lexplorer/YearKt$TrainingFold$4;->$row:I

    iget-object v5, p0, Lexplorer/YearKt$TrainingFold$4;->$weeks:Landroidx/compose/foundation/lazy/LazyListState;

    iget-object v6, p0, Lexplorer/YearKt$TrainingFold$4;->$loaded:Ljava/util/Map;

    iget-object v7, p0, Lexplorer/YearKt$TrainingFold$4;->$today:Ljava/time/LocalDate;

    iget-object v8, p0, Lexplorer/YearKt$TrainingFold$4;->$first:Ljava/time/LocalDate;

    iget-object v9, p0, Lexplorer/YearKt$TrainingFold$4;->$last:Ljava/time/LocalDate;

    iget v10, p0, Lexplorer/YearKt$TrainingFold$4;->$$changed:I

    or-int/lit8 v10, v10, 0x1

    invoke-static {v10}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v11

    move-object v10, p1

    invoke-static/range {v0 .. v11}, Lexplorer/YearKt;->access$TrainingFold-Z3Oy47U(FLexplorer/TrainingBounds;Landroidx/compose/animation/core/Animatable;Ljava/time/LocalDate;ILandroidx/compose/foundation/lazy/LazyListState;Ljava/util/Map;Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/time/LocalDate;Landroidx/compose/runtime/Composer;I)V

    return-void
.end method
