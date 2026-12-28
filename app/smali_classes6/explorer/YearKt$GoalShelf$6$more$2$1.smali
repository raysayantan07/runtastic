.class final Lexplorer/YearKt$GoalShelf$6$more$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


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
        "Lkotlin/jvm/functions/Function0<",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0004\u0008\u0002\u0010\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke",
        "()Ljava/lang/Boolean;"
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
.field final synthetic $lastRow:I

.field final synthetic $pitchPx:F

.field final synthetic $scroll:Landroidx/compose/foundation/ScrollState;


# direct methods
.method constructor <init>(ILandroidx/compose/foundation/ScrollState;F)V
    .locals 1

    iput p1, p0, Lexplorer/YearKt$GoalShelf$6$more$2$1;->$lastRow:I

    iput-object p2, p0, Lexplorer/YearKt$GoalShelf$6$more$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    iput p3, p0, Lexplorer/YearKt$GoalShelf$6$more$2$1;->$pitchPx:F

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Boolean;
    .locals 3

    .line 1202
    iget v0, p0, Lexplorer/YearKt$GoalShelf$6$more$2$1;->$lastRow:I

    if-lez v0, :cond_0

    iget-object v0, p0, Lexplorer/YearKt$GoalShelf$6$more$2$1;->$scroll:Landroidx/compose/foundation/ScrollState;

    invoke-virtual {v0}, Landroidx/compose/foundation/ScrollState;->getValue()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lexplorer/YearKt$GoalShelf$6$more$2$1;->$lastRow:I

    int-to-float v1, v1

    iget v2, p0, Lexplorer/YearKt$GoalShelf$6$more$2$1;->$pitchPx:F

    mul-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    sub-float/2addr v1, v2

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 1201
    invoke-virtual {p0}, Lexplorer/YearKt$GoalShelf$6$more$2$1;->invoke()Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method
