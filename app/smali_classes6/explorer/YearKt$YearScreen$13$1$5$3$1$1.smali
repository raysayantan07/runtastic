.class final synthetic Lexplorer/YearKt$YearScreen$13$1$5$3$1$1;
.super Lkotlin/jvm/internal/FunctionReferenceImpl;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$13$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1000
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/FunctionReferenceImpl;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/time/LocalDate;",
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
.field final synthetic $monday:Ljava/time/LocalDate;

.field final synthetic $previews:Lexplorer/PreviewState;

.field final synthetic $scope:Lkotlinx/coroutines/CoroutineScope;

.field final synthetic $sections:Landroidx/compose/foundation/pager/PagerState;

.field final synthetic $weekPager:Landroidx/compose/foundation/pager/PagerState;


# direct methods
.method constructor <init>(Lexplorer/PreviewState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;Landroidx/compose/foundation/pager/PagerState;)V
    .locals 6

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$13$1$5$3$1$1;->$previews:Lexplorer/PreviewState;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$1$5$3$1$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$13$1$5$3$1$1;->$weekPager:Landroidx/compose/foundation/pager/PagerState;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$13$1$5$3$1$1;->$monday:Ljava/time/LocalDate;

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$13$1$5$3$1$1;->$sections:Landroidx/compose/foundation/pager/PagerState;

    const-class v2, Lkotlin/jvm/internal/Intrinsics$Kotlin;

    const-string v4, "YearScreen$unfoldWeek(Lexplorer/PreviewState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;Landroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;)V"

    const/4 v5, 0x0

    const/4 v1, 0x1

    const-string v3, "unfoldWeek"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/FunctionReferenceImpl;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 515
    move-object v0, p1

    check-cast v0, Ljava/time/LocalDate;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$YearScreen$13$1$5$3$1$1;->invoke(Ljava/time/LocalDate;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Ljava/time/LocalDate;)V
    .locals 7
    .param p1, "p0"    # Ljava/time/LocalDate;

    const-string v0, "p0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 515
    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$1$5$3$1$1;->$previews:Lexplorer/PreviewState;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$13$1$5$3$1$1;->$scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$13$1$5$3$1$1;->$weekPager:Landroidx/compose/foundation/pager/PagerState;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$13$1$5$3$1$1;->$monday:Ljava/time/LocalDate;

    iget-object v5, p0, Lexplorer/YearKt$YearScreen$13$1$5$3$1$1;->$sections:Landroidx/compose/foundation/pager/PagerState;

    move-object v6, p1

    invoke-static/range {v1 .. v6}, Lexplorer/YearKt;->access$YearScreen$unfoldWeek(Lexplorer/PreviewState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;Landroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;)V

    return-void
.end method
