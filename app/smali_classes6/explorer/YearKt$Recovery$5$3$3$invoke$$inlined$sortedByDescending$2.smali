.class public final Lexplorer/YearKt$Recovery$5$3$3$invoke$$inlined$sortedByDescending$2;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$Recovery$5$3$3;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1\n+ 2 Year.kt\nexplorer/YearKt$Recovery$5$3$3\n*L\n1#1,121:1\n3394#2:122\n*E\n"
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
.field final synthetic $selected$inlined:Lexplorer/BreakDays;


# direct methods
.method public constructor <init>(Lexplorer/BreakDays;)V
    .locals 0

    iput-object p1, p0, Lexplorer/YearKt$Recovery$5$3$3$invoke$$inlined$sortedByDescending$2;->$selected$inlined:Lexplorer/BreakDays;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 4
    .param p1, "a"    # Ljava/lang/Object;
    .param p2, "b"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 121
    move-object v0, p2

    check-cast v0, Lexplorer/BreakDays;

    .local v0, "it":Lexplorer/BreakDays;
    const/4 v1, 0x0

    .line 122
    .local v1, "$i$a$-sortedByDescending-YearKt$Recovery$5$3$3$4":I
    iget-object v2, p0, Lexplorer/YearKt$Recovery$5$3$3$invoke$$inlined$sortedByDescending$2;->$selected$inlined:Lexplorer/BreakDays;

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 121
    .end local v0    # "it":Lexplorer/BreakDays;
    .end local v1    # "$i$a$-sortedByDescending-YearKt$Recovery$5$3$3$4":I
    check-cast v0, Ljava/lang/Comparable;

    move-object v1, p1

    check-cast v1, Lexplorer/BreakDays;

    .local v1, "it":Lexplorer/BreakDays;
    const/4 v2, 0x0

    .line 122
    .local v2, "$i$a$-sortedByDescending-YearKt$Recovery$5$3$3$4":I
    iget-object v3, p0, Lexplorer/YearKt$Recovery$5$3$3$invoke$$inlined$sortedByDescending$2;->$selected$inlined:Lexplorer/BreakDays;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 121
    .end local v1    # "it":Lexplorer/BreakDays;
    .end local v2    # "$i$a$-sortedByDescending-YearKt$Recovery$5$3$3$4":I
    check-cast v1, Ljava/lang/Comparable;

    invoke-static {v0, v1}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    return v0
.end method
