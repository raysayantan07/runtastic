.class final Lexplorer/YearKt$PosterNotes$3;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->PosterNotes(ILjava/time/LocalDate;Ljava/lang/String;ZZZLandroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;FLandroidx/compose/runtime/Composer;I)V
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

.field final synthetic $clock:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $current:Z

.field final synthetic $date:Ljava/time/LocalDate;

.field final synthetic $expanded:F

.field final synthetic $i:I

.field final synthetic $label:Ljava/lang/String;

.field final synthetic $live:Z

.field final synthetic $rest:Z

.field final synthetic $tick:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(ILjava/time/LocalDate;Ljava/lang/String;ZZZLandroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;FI)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/time/LocalDate;",
            "Ljava/lang/String;",
            "ZZZ",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "Landroidx/compose/animation/core/AnimationVector1D;",
            ">;FI)V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$PosterNotes$3;->$i:I

    iput-object p2, p0, Lexplorer/YearKt$PosterNotes$3;->$date:Ljava/time/LocalDate;

    iput-object p3, p0, Lexplorer/YearKt$PosterNotes$3;->$label:Ljava/lang/String;

    iput-boolean p4, p0, Lexplorer/YearKt$PosterNotes$3;->$rest:Z

    iput-boolean p5, p0, Lexplorer/YearKt$PosterNotes$3;->$current:Z

    iput-boolean p6, p0, Lexplorer/YearKt$PosterNotes$3;->$live:Z

    iput-object p7, p0, Lexplorer/YearKt$PosterNotes$3;->$tick:Landroidx/compose/animation/core/Animatable;

    iput-object p8, p0, Lexplorer/YearKt$PosterNotes$3;->$clock:Landroidx/compose/animation/core/Animatable;

    iput p9, p0, Lexplorer/YearKt$PosterNotes$3;->$expanded:F

    iput p10, p0, Lexplorer/YearKt$PosterNotes$3;->$$changed:I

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

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$PosterNotes$3;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 11

    iget v0, p0, Lexplorer/YearKt$PosterNotes$3;->$i:I

    iget-object v1, p0, Lexplorer/YearKt$PosterNotes$3;->$date:Ljava/time/LocalDate;

    iget-object v2, p0, Lexplorer/YearKt$PosterNotes$3;->$label:Ljava/lang/String;

    iget-boolean v3, p0, Lexplorer/YearKt$PosterNotes$3;->$rest:Z

    iget-boolean v4, p0, Lexplorer/YearKt$PosterNotes$3;->$current:Z

    iget-boolean v5, p0, Lexplorer/YearKt$PosterNotes$3;->$live:Z

    iget-object v6, p0, Lexplorer/YearKt$PosterNotes$3;->$tick:Landroidx/compose/animation/core/Animatable;

    iget-object v7, p0, Lexplorer/YearKt$PosterNotes$3;->$clock:Landroidx/compose/animation/core/Animatable;

    iget v8, p0, Lexplorer/YearKt$PosterNotes$3;->$expanded:F

    iget v9, p0, Lexplorer/YearKt$PosterNotes$3;->$$changed:I

    or-int/lit8 v9, v9, 0x1

    invoke-static {v9}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v10

    move-object v9, p1

    invoke-static/range {v0 .. v10}, Lexplorer/YearKt;->access$PosterNotes(ILjava/time/LocalDate;Ljava/lang/String;ZZZLandroidx/compose/animation/core/Animatable;Landroidx/compose/animation/core/Animatable;FLandroidx/compose/runtime/Composer;I)V

    return-void
.end method
