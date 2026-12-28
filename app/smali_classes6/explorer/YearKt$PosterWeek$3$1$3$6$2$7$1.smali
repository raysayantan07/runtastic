.class final Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$PosterWeek$3;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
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
.field final synthetic $completion:Landroid/content/SharedPreferences;

.field final synthetic $manual$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $marked:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $stamp:Ljava/lang/String;

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroid/view/View;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/SharedPreferences;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroid/view/View;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->$completion:Landroid/content/SharedPreferences;

    iput-object p2, p0, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->$stamp:Ljava/lang/String;

    iput-object p3, p0, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->$marked:Lkotlin/jvm/functions/Function0;

    iput-object p4, p0, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->$view:Landroid/view/View;

    iput-object p5, p0, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->$manual$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 5346
    invoke-virtual {p0}, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 3

    .line 5347
    iget-object v0, p0, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->$manual$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v1, p0, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->$manual$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt$PosterWeek$3;->access$invoke$lambda$37$lambda$2(Landroidx/compose/runtime/MutableState;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lexplorer/YearKt$PosterWeek$3;->access$invoke$lambda$37$lambda$3(Landroidx/compose/runtime/MutableState;Z)V

    .line 5348
    iget-object v0, p0, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->$completion:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->$stamp:Ljava/lang/String;

    iget-object v2, p0, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->$manual$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt$PosterWeek$3;->access$invoke$lambda$37$lambda$2(Landroidx/compose/runtime/MutableState;)Z

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 5349
    iget-object v0, p0, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->$marked:Lkotlin/jvm/functions/Function0;

    invoke-interface {v0}, Lkotlin/jvm/functions/Function0;->invoke()Ljava/lang/Object;

    iget-object v0, p0, Lexplorer/YearKt$PosterWeek$3$1$3$6$2$7$1;->$view:Landroid/view/View;

    invoke-static {v0}, Lexplorer/YearKt;->access$actionTap(Landroid/view/View;)V

    .line 5350
    return-void
.end method
