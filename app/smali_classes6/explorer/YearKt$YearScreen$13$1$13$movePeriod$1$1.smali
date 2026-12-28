.class final Lexplorer/YearKt$YearScreen$13$1$13$movePeriod$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$13$1$13$movePeriod$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Ljava/lang/Float;",
        "Ljava/lang/Float;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0005"
    }
    d2 = {
        "<anonymous>",
        "",
        "v",
        "",
        "<unused var>",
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

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;Landroidx/compose/runtime/MutableFloatState;)V
    .locals 1

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$13$1$13$movePeriod$1$1;->$view:Landroid/view/View;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$1$13$movePeriod$1$1;->$cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 595
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$YearScreen$13$1$13$movePeriod$1$1;->invoke(FF)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(FF)V
    .locals 1
    .param p1, "v"    # F

    .line 595
    iget-object p2, p0, Lexplorer/YearKt$YearScreen$13$1$13$movePeriod$1$1;->$view:Landroid/view/View;

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$1$13$movePeriod$1$1;->$cursor$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {p2, v0, p1}, Lexplorer/YearKt$YearScreen$13$1;->access$invoke$lambda$115$trackPeriod(Landroid/view/View;Landroidx/compose/runtime/MutableFloatState;F)V

    return-void
.end method
