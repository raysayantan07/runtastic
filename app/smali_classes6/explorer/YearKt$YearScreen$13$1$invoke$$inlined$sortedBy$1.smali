.class public final Lexplorer/YearKt$YearScreen$13$1$invoke$$inlined$sortedBy$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$13$1;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareBy$2\n+ 2 Year.kt\nexplorer/YearKt$YearScreen$13$1\n*L\n1#1,102:1\n475#2:103\n*E\n"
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


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 5
    .param p1, "a"    # Ljava/lang/Object;
    .param p2, "b"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 102
    move-object v0, p1

    check-cast v0, Ljava/time/YearMonth;

    .local v0, "it":Ljava/time/YearMonth;
    const/4 v1, 0x0

    .line 103
    .local v1, "$i$a$-sortedBy-YearKt$YearScreen$13$1$allMonths$2":I
    invoke-virtual {v0}, Ljava/time/YearMonth;->getYear()I

    move-result v2

    neg-int v2, v2

    mul-int/lit8 v2, v2, 0xc

    invoke-virtual {v0}, Ljava/time/YearMonth;->getMonthValue()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 102
    .end local v0    # "it":Ljava/time/YearMonth;
    .end local v1    # "$i$a$-sortedBy-YearKt$YearScreen$13$1$allMonths$2":I
    check-cast v0, Ljava/lang/Comparable;

    move-object v1, p2

    check-cast v1, Ljava/time/YearMonth;

    .local v1, "it":Ljava/time/YearMonth;
    const/4 v2, 0x0

    .line 103
    .local v2, "$i$a$-sortedBy-YearKt$YearScreen$13$1$allMonths$2":I
    invoke-virtual {v1}, Ljava/time/YearMonth;->getYear()I

    move-result v3

    neg-int v3, v3

    mul-int/lit8 v3, v3, 0xc

    invoke-virtual {v1}, Ljava/time/YearMonth;->getMonthValue()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 102
    .end local v1    # "it":Ljava/time/YearMonth;
    .end local v2    # "$i$a$-sortedBy-YearKt$YearScreen$13$1$allMonths$2":I
    check-cast v1, Ljava/lang/Comparable;

    invoke-static {v0, v1}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    return v0
.end method
