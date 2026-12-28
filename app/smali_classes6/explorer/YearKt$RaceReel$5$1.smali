.class final Lexplorer/YearKt$RaceReel$5$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceReel(Lexplorer/RaceBook;Ljava/util/List;Lkotlin/jvm/functions/Function0;Landroidx/compose/animation/core/Animatable;ZLjava/util/Map;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $addFace:Lkotlin/Lazy;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/Lazy<",
            "Lexplorer/RaceGlass;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $adding$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $changing:Z

.field final synthetic $end:I

.field final synthetic $job$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $pos$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $reach:F

.field final synthetic $screen$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $speed$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $stride:F

.field final synthetic $view:Landroid/view/View;

.field final synthetic $w:F


# direct methods
.method constructor <init>(Lexplorer/RaceBook;FIFLandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;ZFLkotlin/Lazy;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/RaceBook;",
            "FIF",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroid/view/View;",
            "ZF",
            "Lkotlin/Lazy<",
            "Lexplorer/RaceGlass;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lkotlinx/coroutines/Job;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Landroidx/compose/ui/geometry/Rect;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceReel$5$1;->$book:Lexplorer/RaceBook;

    iput p2, p0, Lexplorer/YearKt$RaceReel$5$1;->$stride:F

    iput p3, p0, Lexplorer/YearKt$RaceReel$5$1;->$end:I

    iput p4, p0, Lexplorer/YearKt$RaceReel$5$1;->$reach:F

    iput-object p5, p0, Lexplorer/YearKt$RaceReel$5$1;->$adding$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p6, p0, Lexplorer/YearKt$RaceReel$5$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p7, p0, Lexplorer/YearKt$RaceReel$5$1;->$speed$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p8, p0, Lexplorer/YearKt$RaceReel$5$1;->$view:Landroid/view/View;

    iput-boolean p9, p0, Lexplorer/YearKt$RaceReel$5$1;->$changing:Z

    iput p10, p0, Lexplorer/YearKt$RaceReel$5$1;->$w:F

    iput-object p11, p0, Lexplorer/YearKt$RaceReel$5$1;->$addFace:Lkotlin/Lazy;

    iput-object p12, p0, Lexplorer/YearKt$RaceReel$5$1;->$job$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p13, p0, Lexplorer/YearKt$RaceReel$5$1;->$screen$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 4085
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    invoke-virtual {p0, v0}, Lexplorer/YearKt$RaceReel$5$1;->invoke(F)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(F)V
    .locals 14
    .param p1, "dx"    # F

    .line 4086
    iget-object v0, p0, Lexplorer/YearKt$RaceReel$5$1;->$adding$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lexplorer/YearKt;->access$RaceReel$lambda$679(Landroidx/compose/runtime/MutableState;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lexplorer/YearKt$RaceReel$5$1;->$book:Lexplorer/RaceBook;

    invoke-virtual {v0}, Lexplorer/RaceBook;->getOpen()Z

    move-result v0

    if-nez v0, :cond_1

    .line 4087
    neg-float v0, p1

    iget v1, p0, Lexplorer/YearKt$RaceReel$5$1;->$stride:F

    div-float/2addr v0, v1

    .line 4088
    .local v0, "d":F
    iget-object v1, p0, Lexplorer/YearKt$RaceReel$5$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v1}, Lexplorer/YearKt;->access$RaceReel$lambda$660(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v1

    iget v2, p0, Lexplorer/YearKt$RaceReel$5$1;->$end:I

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_0

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_0

    const v1, 0x3e8f5c29    # 0.28f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x3f800000    # 1.0f

    .line 4089
    .local v1, "resistance":F
    :goto_0
    iget v2, p0, Lexplorer/YearKt$RaceReel$5$1;->$end:I

    iget-object v3, p0, Lexplorer/YearKt$RaceReel$5$1;->$view:Landroid/view/View;

    iget-object v4, p0, Lexplorer/YearKt$RaceReel$5$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v5, p0, Lexplorer/YearKt$RaceReel$5$1;->$speed$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v6, p0, Lexplorer/YearKt$RaceReel$5$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v6}, Lexplorer/YearKt;->access$RaceReel$lambda$660(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v6

    mul-float v7, v0, v1

    add-float/2addr v6, v7

    iget v7, p0, Lexplorer/YearKt$RaceReel$5$1;->$reach:F

    neg-float v7, v7

    iget v8, p0, Lexplorer/YearKt$RaceReel$5$1;->$end:I

    int-to-float v8, v8

    const v9, 0x3ed70a3d    # 0.42f

    add-float/2addr v8, v9

    invoke-static {v6, v7, v8}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v6

    iget-object v7, p0, Lexplorer/YearKt$RaceReel$5$1;->$speed$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v7}, Lexplorer/YearKt;->access$RaceReel$lambda$663(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v7

    const v8, 0x3f266666    # 0.65f

    mul-float/2addr v7, v8

    const/high16 v8, 0x41a00000    # 20.0f

    mul-float/2addr v8, v0

    add-float/2addr v7, v8

    invoke-static/range {v2 .. v7}, Lexplorer/YearKt;->access$RaceReel$move$668(ILandroid/view/View;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;FF)V

    .line 4090
    iget-object v2, p0, Lexplorer/YearKt$RaceReel$5$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v2}, Lexplorer/YearKt;->access$RaceReel$lambda$660(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v2

    iget v3, p0, Lexplorer/YearKt$RaceReel$5$1;->$reach:F

    neg-float v3, v3

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_1

    iget-object v3, p0, Lexplorer/YearKt$RaceReel$5$1;->$book:Lexplorer/RaceBook;

    iget-boolean v4, p0, Lexplorer/YearKt$RaceReel$5$1;->$changing:Z

    iget v5, p0, Lexplorer/YearKt$RaceReel$5$1;->$w:F

    iget-object v6, p0, Lexplorer/YearKt$RaceReel$5$1;->$view:Landroid/view/View;

    iget v7, p0, Lexplorer/YearKt$RaceReel$5$1;->$reach:F

    iget-object v8, p0, Lexplorer/YearKt$RaceReel$5$1;->$addFace:Lkotlin/Lazy;

    iget-object v9, p0, Lexplorer/YearKt$RaceReel$5$1;->$adding$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, p0, Lexplorer/YearKt$RaceReel$5$1;->$job$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v11, p0, Lexplorer/YearKt$RaceReel$5$1;->$pos$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v12, p0, Lexplorer/YearKt$RaceReel$5$1;->$speed$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v13, p0, Lexplorer/YearKt$RaceReel$5$1;->$screen$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static/range {v3 .. v13}, Lexplorer/YearKt;->access$RaceReel$openAdd(Lexplorer/RaceBook;ZFLandroid/view/View;FLkotlin/Lazy;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;)V

    .line 4092
    .end local v0    # "d":F
    .end local v1    # "resistance":F
    :cond_1
    return-void
.end method
