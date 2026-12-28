.class final Lexplorer/YearKt$Metrics$2;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->Metrics-DQFIw2A(Lexplorer/Consistency;Lkotlin/jvm/functions/Function0;Ljava/util/List;Ljava/util/List;Ljava/util/Set;IZFZZFLandroidx/compose/runtime/Composer;II)V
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

.field final synthetic $arriving:Z

.field final synthetic $count:I

.field final synthetic $exiting:Z

.field final synthetic $fallHeight:F

.field final synthetic $loaded:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/time/YearMonth;",
            ">;"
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

.field final synthetic $partial:Z

.field final synthetic $runs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/Effort;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $show:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $stats:Lexplorer/Consistency;

.field final synthetic $width:F


# direct methods
.method constructor <init>(Lexplorer/Consistency;Lkotlin/jvm/functions/Function0;Ljava/util/List;Ljava/util/List;Ljava/util/Set;IZFZZFII)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Consistency;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/util/List<",
            "Lexplorer/Effort;",
            ">;",
            "Ljava/util/List<",
            "Ljava/time/YearMonth;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/time/YearMonth;",
            ">;IZFZZFII)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$Metrics$2;->$stats:Lexplorer/Consistency;

    iput-object p2, p0, Lexplorer/YearKt$Metrics$2;->$show:Lkotlin/jvm/functions/Function0;

    iput-object p3, p0, Lexplorer/YearKt$Metrics$2;->$runs:Ljava/util/List;

    iput-object p4, p0, Lexplorer/YearKt$Metrics$2;->$months:Ljava/util/List;

    iput-object p5, p0, Lexplorer/YearKt$Metrics$2;->$loaded:Ljava/util/Set;

    iput p6, p0, Lexplorer/YearKt$Metrics$2;->$count:I

    iput-boolean p7, p0, Lexplorer/YearKt$Metrics$2;->$partial:Z

    iput p8, p0, Lexplorer/YearKt$Metrics$2;->$width:F

    iput-boolean p9, p0, Lexplorer/YearKt$Metrics$2;->$exiting:Z

    iput-boolean p10, p0, Lexplorer/YearKt$Metrics$2;->$arriving:Z

    iput p11, p0, Lexplorer/YearKt$Metrics$2;->$fallHeight:F

    iput p12, p0, Lexplorer/YearKt$Metrics$2;->$$changed:I

    iput p13, p0, Lexplorer/YearKt$Metrics$2;->$$changed1:I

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

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$Metrics$2;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 15

    move-object v0, p0

    iget-object v1, v0, Lexplorer/YearKt$Metrics$2;->$stats:Lexplorer/Consistency;

    iget-object v2, v0, Lexplorer/YearKt$Metrics$2;->$show:Lkotlin/jvm/functions/Function0;

    iget-object v3, v0, Lexplorer/YearKt$Metrics$2;->$runs:Ljava/util/List;

    iget-object v4, v0, Lexplorer/YearKt$Metrics$2;->$months:Ljava/util/List;

    iget-object v5, v0, Lexplorer/YearKt$Metrics$2;->$loaded:Ljava/util/Set;

    iget v6, v0, Lexplorer/YearKt$Metrics$2;->$count:I

    iget-boolean v7, v0, Lexplorer/YearKt$Metrics$2;->$partial:Z

    iget v8, v0, Lexplorer/YearKt$Metrics$2;->$width:F

    iget-boolean v9, v0, Lexplorer/YearKt$Metrics$2;->$exiting:Z

    iget-boolean v10, v0, Lexplorer/YearKt$Metrics$2;->$arriving:Z

    iget v11, v0, Lexplorer/YearKt$Metrics$2;->$fallHeight:F

    iget v12, v0, Lexplorer/YearKt$Metrics$2;->$$changed:I

    or-int/lit8 v12, v12, 0x1

    invoke-static {v12}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v13

    iget v12, v0, Lexplorer/YearKt$Metrics$2;->$$changed1:I

    invoke-static {v12}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v14

    move-object/from16 v12, p1

    invoke-static/range {v1 .. v14}, Lexplorer/YearKt;->access$Metrics-DQFIw2A(Lexplorer/Consistency;Lkotlin/jvm/functions/Function0;Ljava/util/List;Ljava/util/List;Ljava/util/Set;IZFZZFLandroidx/compose/runtime/Composer;II)V

    return-void
.end method
