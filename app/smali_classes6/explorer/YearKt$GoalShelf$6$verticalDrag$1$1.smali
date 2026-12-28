.class final Lexplorer/YearKt$GoalShelf$6$verticalDrag$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$GoalShelf$6;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Float;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "dy",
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
.field final synthetic $pull$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $px:F


# direct methods
.method constructor <init>(FLandroidx/compose/runtime/MutableFloatState;)V
    .locals 1

    iput p1, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$1$1;->$px:F

    iput-object p2, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$1$1;->$pull$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 1164
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {p0, v0}, Lexplorer/YearKt$GoalShelf$6$verticalDrag$1$1;->invoke(F)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(F)V
    .locals 4
    .param p1, "dy"    # F

    .line 1165
    iget-object v0, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$1$1;->$pull$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v1, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$1$1;->$pull$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$194(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v1

    const v2, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, p1

    add-float/2addr v1, v2

    iget v2, p0, Lexplorer/YearKt$GoalShelf$6$verticalDrag$1$1;->$px:F

    const v3, 0x3e947ae1    # 0.29f

    mul-float/2addr v2, v3

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$GoalShelf_942rkJo$lambda$195(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 1166
    return-void
.end method
