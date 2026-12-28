.class public final Lexplorer/YearKt$RaceReel$10$1$invoke$$inlined$sortedByDescending$1;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RaceReel$10$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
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
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$compareByDescending$1\n+ 2 Year.kt\nexplorer/YearKt$RaceReel$10$1\n*L\n1#1,121:1\n4117#2:122\n*E\n"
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
.field final synthetic $pos$delegate$inlined:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $travel$inlined:F


# direct methods
.method public constructor <init>(FLandroidx/compose/runtime/MutableFloatState;)V
    .locals 0

    iput p1, p0, Lexplorer/YearKt$RaceReel$10$1$invoke$$inlined$sortedByDescending$1;->$travel$inlined:F

    iput-object p2, p0, Lexplorer/YearKt$RaceReel$10$1$invoke$$inlined$sortedByDescending$1;->$pos$delegate$inlined:Landroidx/compose/runtime/MutableFloatState;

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

    .line 121
    move-object v0, p2

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .local v0, "it":I
    const/4 v1, 0x0

    .line 122
    .local v1, "$i$a$-sortedByDescending-YearKt$RaceReel$10$1$1":I
    int-to-float v2, v0

    iget-object v3, p0, Lexplorer/YearKt$RaceReel$10$1$invoke$$inlined$sortedByDescending$1;->$pos$delegate$inlined:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v3}, Lexplorer/YearKt;->access$RaceReel$lambda$660(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v3

    sub-float/2addr v2, v3

    iget v3, p0, Lexplorer/YearKt$RaceReel$10$1$invoke$$inlined$sortedByDescending$1;->$travel$inlined:F

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    .line 121
    .end local v0    # "it":I
    .end local v1    # "$i$a$-sortedByDescending-YearKt$RaceReel$10$1$1":I
    check-cast v2, Ljava/lang/Comparable;

    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .restart local v0    # "it":I
    const/4 v1, 0x0

    .line 122
    .restart local v1    # "$i$a$-sortedByDescending-YearKt$RaceReel$10$1$1":I
    int-to-float v3, v0

    iget-object v4, p0, Lexplorer/YearKt$RaceReel$10$1$invoke$$inlined$sortedByDescending$1;->$pos$delegate$inlined:Landroidx/compose/runtime/MutableFloatState;

    invoke-static {v4}, Lexplorer/YearKt;->access$RaceReel$lambda$660(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v4

    sub-float/2addr v3, v4

    iget v4, p0, Lexplorer/YearKt$RaceReel$10$1$invoke$$inlined$sortedByDescending$1;->$travel$inlined:F

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    .line 121
    .end local v0    # "it":I
    .end local v1    # "$i$a$-sortedByDescending-YearKt$RaceReel$10$1$1":I
    check-cast v3, Ljava/lang/Comparable;

    invoke-static {v2, v3}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v0

    return v0
.end method
