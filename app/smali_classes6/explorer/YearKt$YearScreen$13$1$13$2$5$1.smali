.class final Lexplorer/YearKt$YearScreen$13$1$13$2$5$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$13$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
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
        "dx",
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
.field final synthetic $cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $pageWidth:F

.field final synthetic $today$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(FLandroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroid/view/View;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;",
            "Landroid/view/View;",
            ")V"
        }
    .end annotation

    iput p1, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$5$1;->$pageWidth:F

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$5$1;->$cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$5$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$5$1;->$view:Landroid/view/View;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 619
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {p0, v0}, Lexplorer/YearKt$YearScreen$13$1$13$2$5$1;->invoke(F)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(F)V
    .locals 5
    .param p1, "dx"    # F

    .line 619
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$5$1;->$view:Landroid/view/View;

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$5$1;->$cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$5$1;->$cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v2}, Lexplorer/YearKt$YearScreen$13$1;->access$invoke$lambda$25(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v2

    iget v3, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$5$1;->$pageWidth:F

    div-float v3, p1, v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$13$1$13$2$5$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$YearScreen$lambda$6(Landroidx/compose/runtime/MutableState;)Ljava/time/LocalDate;

    move-result-object v3

    invoke-static {}, Lexplorer/YearPicker;->count()I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3df5c28f    # 0.12f

    add-float/2addr v3, v4

    const v4, -0x420a3d71    # -0.12f

    invoke-static {v2, v4, v3}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v2

    invoke-static {v0, v1, v2}, Lexplorer/YearKt$YearScreen$13$1;->access$invoke$lambda$115$trackPeriod(Landroid/view/View;Landroidx/compose/runtime/MutableFloatState;F)V

    return-void
.end method
