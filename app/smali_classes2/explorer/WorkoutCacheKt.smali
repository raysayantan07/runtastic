.class public final Lexplorer/WorkoutCacheKt;
.super Ljava/lang/Object;
.source "WorkoutCache.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWorkoutCache.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WorkoutCache.kt\nexplorer/WorkoutCacheKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,77:1\n774#2:78\n865#2,2:79\n*S KotlinDebug\n*F\n+ 1 WorkoutCache.kt\nexplorer/WorkoutCacheKt\n*L\n11#1:78\n11#1:79,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0004\u001a$\u0010\u0000\u001a\u0010\u0012\u000c\u0012\n \u0003*\u0004\u0018\u00010\u00020\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u0002\u00a8\u0006\u0006"
    }
    d2 = {
        "prefetchMonths",
        "",
        "Ljava/time/YearMonth;",
        "kotlin.jvm.PlatformType",
        "visible",
        "current",
        "core"
    }
    k = 0x2
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final prefetchMonths(Ljava/time/YearMonth;Ljava/time/YearMonth;)Ljava/util/List;
    .locals 12
    .param p0, "visible"    # Ljava/time/YearMonth;
    .param p1, "current"    # Ljava/time/YearMonth;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/YearMonth;",
            "Ljava/time/YearMonth;",
            ")",
            "Ljava/util/List<",
            "Ljava/time/YearMonth;",
            ">;"
        }
    .end annotation

    const-string v0, "visible"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "current"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/time/YearMonth;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-wide/16 v2, 0x1

    invoke-virtual {p0, v2, v3}, Ljava/time/YearMonth;->minusMonths(J)Ljava/time/YearMonth;

    move-result-object v2

    const/4 v3, 0x1

    aput-object v2, v0, v3

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 78
    .local v2, "$i$f$filter":I
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v0

    .local v5, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 79
    .local v6, "$i$f$filterTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .local v8, "element$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Ljava/time/YearMonth;

    .local v9, "it":Ljava/time/YearMonth;
    const/4 v10, 0x0

    .line 11
    .local v10, "$i$a$-filter-WorkoutCacheKt$prefetchMonths$1":I
    invoke-virtual {v9, p1}, Ljava/time/YearMonth;->compareTo(Ljava/time/YearMonth;)I

    move-result v11

    if-gtz v11, :cond_1

    move v9, v3

    goto :goto_1

    :cond_1
    move v9, v1

    .line 79
    .end local v9    # "it":Ljava/time/YearMonth;
    .end local v10    # "$i$a$-filter-WorkoutCacheKt$prefetchMonths$1":I
    :goto_1
    if-eqz v9, :cond_0

    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 80
    .end local v8    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$filterTo":I
    move-object v1, v4

    check-cast v1, Ljava/util/List;

    .line 78
    nop

    .line 11
    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filter":I
    return-object v1
.end method
