.class final Lexplorer/YearKt$HeatGrid$1$1$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$HeatGrid$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/foundation/lazy/LazyListScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/foundation/lazy/LazyListScope;",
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
.field final synthetic $end:Ljava/time/LocalDate;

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

.field final synthetic $h:F

.field final synthetic $hidden:Z

.field final synthetic $lastMonday:Ljava/time/LocalDate;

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

.field final synthetic $rim:J

.field final synthetic $rows:I

.field final synthetic $scatter:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $side:F

.field final synthetic $start:Ljava/time/LocalDate;

.field final synthetic $targetRow:I

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $view:Landroid/view/View;

.field final synthetic $w:F


# direct methods
.method constructor <init>(ILjava/time/LocalDate;FLjava/time/LocalDate;Ljava/time/LocalDate;Ljava/time/LocalDate;ZLkotlin/jvm/functions/Function1;Landroidx/compose/animation/core/Animatable;Lkotlin/jvm/functions/Function0;Ljava/util/Map;Lexplorer/PreviewState;IFFJLandroid/view/View;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/time/LocalDate;",
            "F",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/time/LocalDate;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Float;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "+",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Lexplorer/DayRuns;",
            ">;>;",
            "Lexplorer/PreviewState;",
            "IFFJ",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    iput v1, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$rows:I

    move-object/from16 v2, p2

    iput-object v2, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$lastMonday:Ljava/time/LocalDate;

    move/from16 v3, p3

    iput v3, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$side:F

    move-object/from16 v4, p4

    iput-object v4, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$today:Ljava/time/LocalDate;

    move-object/from16 v5, p5

    iput-object v5, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$start:Ljava/time/LocalDate;

    move-object/from16 v6, p6

    iput-object v6, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$end:Ljava/time/LocalDate;

    move/from16 v7, p7

    iput-boolean v7, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$hidden:Z

    move-object/from16 v8, p8

    iput-object v8, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$openWeek:Lkotlin/jvm/functions/Function1;

    move-object/from16 v9, p9

    iput-object v9, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$fold:Landroidx/compose/animation/core/Animatable;

    move-object/from16 v10, p10

    iput-object v10, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$scatter:Lkotlin/jvm/functions/Function0;

    move-object/from16 v11, p11

    iput-object v11, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$loaded:Ljava/util/Map;

    move-object/from16 v12, p12

    iput-object v12, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$previews:Lexplorer/PreviewState;

    move/from16 v13, p13

    iput v13, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$targetRow:I

    move/from16 v14, p14

    iput v14, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$w:F

    move/from16 v15, p15

    iput v15, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$h:F

    move-wide/from16 v1, p16

    iput-wide v1, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$rim:J

    move-object/from16 v1, p18

    iput-object v1, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$view:Landroid/view/View;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 764
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$HeatGrid$1$1$2$1;->invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/lazy/LazyListScope;)V
    .locals 28
    .param p1, "$this$LazyColumn"    # Landroidx/compose/foundation/lazy/LazyListScope;

    move-object/from16 v0, p0

    const-string v1, "$this$LazyColumn"

    move-object/from16 v9, p1

    invoke-static {v9, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 765
    iget v3, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$rows:I

    new-instance v1, Lexplorer/YearKt$HeatGrid$1$1$2$1$1;

    move-object v10, v1

    iget-object v11, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$lastMonday:Ljava/time/LocalDate;

    iget v12, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$side:F

    iget-object v13, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$today:Ljava/time/LocalDate;

    iget-object v14, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$start:Ljava/time/LocalDate;

    iget-object v15, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$end:Ljava/time/LocalDate;

    iget-boolean v2, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$hidden:Z

    move/from16 v16, v2

    iget-object v2, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$openWeek:Lkotlin/jvm/functions/Function1;

    move-object/from16 v17, v2

    iget-object v2, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$fold:Landroidx/compose/animation/core/Animatable;

    move-object/from16 v18, v2

    iget-object v2, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$scatter:Lkotlin/jvm/functions/Function0;

    move-object/from16 v19, v2

    iget-object v2, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$loaded:Ljava/util/Map;

    move-object/from16 v20, v2

    iget-object v2, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$previews:Lexplorer/PreviewState;

    move-object/from16 v21, v2

    iget v2, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$targetRow:I

    move/from16 v22, v2

    iget v2, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$w:F

    move/from16 v23, v2

    iget v2, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$h:F

    move/from16 v24, v2

    iget-wide v4, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$rim:J

    move-wide/from16 v25, v4

    iget-object v2, v0, Lexplorer/YearKt$HeatGrid$1$1$2$1;->$view:Landroid/view/View;

    move-object/from16 v27, v2

    invoke-direct/range {v10 .. v27}, Lexplorer/YearKt$HeatGrid$1$1$2$1$1;-><init>(Ljava/time/LocalDate;FLjava/time/LocalDate;Ljava/time/LocalDate;Ljava/time/LocalDate;ZLkotlin/jvm/functions/Function1;Landroidx/compose/animation/core/Animatable;Lkotlin/jvm/functions/Function0;Ljava/util/Map;Lexplorer/PreviewState;IFFJLandroid/view/View;)V

    const v2, 0x1b104481

    const/4 v4, 0x1

    invoke-static {v2, v4, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function4;

    const/4 v7, 0x6

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v2 .. v8}, Landroidx/compose/foundation/lazy/LazyListScope;->items$default(Landroidx/compose/foundation/lazy/LazyListScope;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function4;ILjava/lang/Object;)V

    .line 830
    return-void
.end method
