.class public final Lexplorer/CalendarWindow;
.super Ljava/lang/Object;
.source "CalendarRun.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nCalendarRun.kt\nKotlin\n*S Kotlin\n*F\n+ 1 CalendarRun.kt\nexplorer/CalendarWindow\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,23:1\n774#2:24\n865#2,2:25\n1068#2:27\n1491#2:28\n1516#2,3:29\n1519#2,3:39\n384#3,7:32\n*S KotlinDebug\n*F\n+ 1 CalendarRun.kt\nexplorer/CalendarWindow\n*L\n20#1:24\n20#1:25,2\n21#1:27\n21#1:28\n21#1:29,3\n21#1:39,3\n21#1:32,7\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000H\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0010 \n\u0000\n\u0002\u0010\u001e\n\u0000\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ+\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00172\n\u0008\u0002\u0010\u0018\u001a\u0004\u0018\u00010\u00152\n\u0008\u0002\u0010\u0019\u001a\u0004\u0018\u00010\u001a\u00a2\u0006\u0002\u0010\u001bJ.\u0010\u001c\u001a\u001c\u0012\u000c\u0012\n \u000f*\u0004\u0018\u00010\u001e0\u001e\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00170\u001f0\u001d2\u000c\u0010 \u001a\u0008\u0012\u0004\u0012\u00020\u00170!R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0019\u0010\u000e\u001a\n \u000f*\u0004\u0018\u00010\u00070\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0019\u0010\u0012\u001a\n \u000f*\u0004\u0018\u00010\u00070\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0011\u00a8\u0006\""
    }
    d2 = {
        "Lexplorer/CalendarWindow;",
        "",
        "month",
        "Ljava/time/YearMonth;",
        "zone",
        "Ljava/time/ZoneId;",
        "now",
        "Ljava/time/Instant;",
        "<init>",
        "(Ljava/time/YearMonth;Ljava/time/ZoneId;Ljava/time/Instant;)V",
        "getMonth",
        "()Ljava/time/YearMonth;",
        "getZone",
        "()Ljava/time/ZoneId;",
        "start",
        "kotlin.jvm.PlatformType",
        "getStart",
        "()Ljava/time/Instant;",
        "end",
        "getEnd",
        "includes",
        "",
        "ref",
        "Lexplorer/SessionRef;",
        "autoDetected",
        "title",
        "",
        "(Lexplorer/SessionRef;Ljava/lang/Boolean;Ljava/lang/String;)Z",
        "days",
        "",
        "Ljava/time/LocalDate;",
        "",
        "refs",
        "",
        "core"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final end:Ljava/time/Instant;

.field private final month:Ljava/time/YearMonth;

.field private final start:Ljava/time/Instant;

.field private final zone:Ljava/time/ZoneId;


# direct methods
.method public constructor <init>(Ljava/time/YearMonth;Ljava/time/ZoneId;Ljava/time/Instant;)V
    .locals 5
    .param p1, "month"    # Ljava/time/YearMonth;
    .param p2, "zone"    # Ljava/time/ZoneId;
    .param p3, "now"    # Ljava/time/Instant;

    const-string v0, "month"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "zone"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "now"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/CalendarWindow;->month:Ljava/time/YearMonth;

    iput-object p2, p0, Lexplorer/CalendarWindow;->zone:Ljava/time/ZoneId;

    .line 16
    iget-object v0, p0, Lexplorer/CalendarWindow;->month:Ljava/time/YearMonth;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/time/YearMonth;->atDay(I)Ljava/time/LocalDate;

    move-result-object v0

    iget-object v2, p0, Lexplorer/CalendarWindow;->zone:Ljava/time/ZoneId;

    invoke-virtual {v0, v2}, Ljava/time/LocalDate;->atStartOfDay(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/ZonedDateTime;->toInstant()Ljava/time/Instant;

    move-result-object v0

    iput-object v0, p0, Lexplorer/CalendarWindow;->start:Ljava/time/Instant;

    .line 17
    move-object v0, p3

    check-cast v0, Ljava/lang/Comparable;

    iget-object v2, p0, Lexplorer/CalendarWindow;->month:Ljava/time/YearMonth;

    const-wide/16 v3, 0x1

    invoke-virtual {v2, v3, v4}, Ljava/time/YearMonth;->plusMonths(J)Ljava/time/YearMonth;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/time/YearMonth;->atDay(I)Ljava/time/LocalDate;

    move-result-object v1

    iget-object v2, p0, Lexplorer/CalendarWindow;->zone:Ljava/time/ZoneId;

    invoke-virtual {v1, v2}, Ljava/time/LocalDate;->atStartOfDay(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/ZonedDateTime;->toInstant()Ljava/time/Instant;

    move-result-object v1

    const-string v2, "toInstant(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Ljava/lang/Comparable;

    invoke-static {v0, v1}, Lkotlin/comparisons/ComparisonsKt;->minOf(Ljava/lang/Comparable;Ljava/lang/Comparable;)Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/time/Instant;

    iput-object v0, p0, Lexplorer/CalendarWindow;->end:Ljava/time/Instant;

    .line 15
    return-void
.end method

.method public static synthetic includes$default(Lexplorer/CalendarWindow;Lexplorer/SessionRef;Ljava/lang/Boolean;Ljava/lang/String;ILjava/lang/Object;)Z
    .locals 1

    .line 18
    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x0

    if-eqz p5, :cond_0

    move-object p2, v0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    move-object p3, v0

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lexplorer/CalendarWindow;->includes(Lexplorer/SessionRef;Ljava/lang/Boolean;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final days(Ljava/util/Collection;)Ljava/util/Map;
    .locals 14
    .param p1, "refs"    # Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lexplorer/SessionRef;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;"
        }
    .end annotation

    const-string v0, "refs"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 24
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 25
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v8, v6

    check-cast v8, Lexplorer/SessionRef;

    .local v8, "p0":Lexplorer/SessionRef;
    const/4 v13, 0x0

    .line 20
    .local v13, "$i$a$-filter-CalendarWindow$days$1":I
    const/4 v11, 0x6

    const/4 v12, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v7, p0

    invoke-static/range {v7 .. v12}, Lexplorer/CalendarWindow;->includes$default(Lexplorer/CalendarWindow;Lexplorer/SessionRef;Ljava/lang/Boolean;Ljava/lang/String;ILjava/lang/Object;)Z

    move-result v8

    .line 25
    .end local v8    # "p0":Lexplorer/SessionRef;
    .end local v13    # "$i$a$-filter-CalendarWindow$days$1":I
    if-eqz v8, :cond_0

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 26
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    move-object v7, p0

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 24
    nop

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    check-cast v2, Ljava/lang/Iterable;

    .line 20
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->distinct(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 21
    nop

    .local v0, "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 27
    .local v1, "$i$f$sortedByDescending":I
    new-instance v2, Lexplorer/CalendarWindow$days$$inlined$sortedByDescending$1;

    invoke-direct {v2}, Lexplorer/CalendarWindow$days$$inlined$sortedByDescending$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .end local v0    # "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$sortedByDescending":I
    check-cast v0, Ljava/lang/Iterable;

    .line 21
    nop

    .local v0, "$this$groupBy$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 28
    .local v1, "$i$f$groupBy":I
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    check-cast v2, Ljava/util/Map;

    .local v2, "destination$iv$iv":Ljava/util/Map;
    move-object v3, v0

    .local v3, "$this$groupByTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 29
    .local v4, "$i$f$groupByTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 30
    .restart local v6    # "element$iv$iv":Ljava/lang/Object;
    move-object v8, v6

    check-cast v8, Lexplorer/SessionRef;

    .local v8, "it":Lexplorer/SessionRef;
    const/4 v9, 0x0

    .line 21
    .local v9, "$i$a$-groupBy-CalendarWindow$days$3":I
    invoke-virtual {v8}, Lexplorer/SessionRef;->getStart()Ljava/time/Instant;

    move-result-object v10

    iget-object v11, v7, Lexplorer/CalendarWindow;->zone:Ljava/time/ZoneId;

    invoke-virtual {v10, v11}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v10

    invoke-virtual {v10}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v8

    .line 30
    .end local v8    # "it":Lexplorer/SessionRef;
    .end local v9    # "$i$a$-groupBy-CalendarWindow$days$3":I
    nop

    .line 31
    .local v8, "key$iv$iv":Ljava/lang/Object;
    move-object v9, v2

    .local v9, "$this$getOrPut$iv$iv$iv":Ljava/util/Map;
    const/4 v10, 0x0

    .line 32
    .local v10, "$i$f$getOrPut":I
    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    .line 33
    .local v11, "value$iv$iv$iv":Ljava/lang/Object;
    if-nez v11, :cond_2

    .line 34
    const/4 v12, 0x0

    .line 31
    .local v12, "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$1$iv$iv":I
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    check-cast v13, Ljava/util/List;

    .line 34
    .end local v12    # "$i$a$-getOrPut-CollectionsKt___CollectionsKt$groupByTo$list$1$iv$iv":I
    nop

    .line 35
    .local v13, "answer$iv$iv$iv":Ljava/lang/Object;
    invoke-interface {v9, v8, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    nop

    .end local v13    # "answer$iv$iv$iv":Ljava/lang/Object;
    goto :goto_2

    .line 38
    :cond_2
    move-object v13, v11

    .line 33
    :goto_2
    nop

    .line 31
    .end local v9    # "$this$getOrPut$iv$iv$iv":Ljava/util/Map;
    .end local v10    # "$i$f$getOrPut":I
    .end local v11    # "value$iv$iv$iv":Ljava/lang/Object;
    move-object v9, v13

    check-cast v9, Ljava/util/List;

    .line 39
    .local v9, "list$iv$iv":Ljava/util/List;
    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .end local v8    # "key$iv$iv":Ljava/lang/Object;
    .end local v9    # "list$iv$iv":Ljava/util/List;
    goto :goto_1

    .line 41
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .line 28
    .end local v2    # "destination$iv$iv":Ljava/util/Map;
    .end local v3    # "$this$groupByTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$groupByTo":I
    nop

    .line 21
    .end local v0    # "$this$groupBy$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$groupBy":I
    return-object v2
.end method

.method public final getEnd()Ljava/time/Instant;
    .locals 1

    .line 17
    iget-object v0, p0, Lexplorer/CalendarWindow;->end:Ljava/time/Instant;

    return-object v0
.end method

.method public final getMonth()Ljava/time/YearMonth;
    .locals 1

    .line 15
    iget-object v0, p0, Lexplorer/CalendarWindow;->month:Ljava/time/YearMonth;

    return-object v0
.end method

.method public final getStart()Ljava/time/Instant;
    .locals 1

    .line 16
    iget-object v0, p0, Lexplorer/CalendarWindow;->start:Ljava/time/Instant;

    return-object v0
.end method

.method public final getZone()Ljava/time/ZoneId;
    .locals 1

    .line 15
    iget-object v0, p0, Lexplorer/CalendarWindow;->zone:Ljava/time/ZoneId;

    return-object v0
.end method

.method public final includes(Lexplorer/SessionRef;Ljava/lang/Boolean;Ljava/lang/String;)Z
    .locals 4
    .param p1, "ref"    # Lexplorer/SessionRef;
    .param p2, "autoDetected"    # Ljava/lang/Boolean;
    .param p3, "title"    # Ljava/lang/String;

    const-string v0, "ref"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    invoke-virtual {p1}, Lexplorer/SessionRef;->getStart()Ljava/time/Instant;

    move-result-object v0

    iget-object v1, p0, Lexplorer/CalendarWindow;->start:Ljava/time/Instant;

    invoke-virtual {v0, v1}, Ljava/time/Instant;->compareTo(Ljava/time/Instant;)I

    move-result v0

    const/4 v1, 0x0

    if-ltz v0, :cond_2

    invoke-virtual {p1}, Lexplorer/SessionRef;->getStart()Ljava/time/Instant;

    move-result-object v0

    iget-object v2, p0, Lexplorer/CalendarWindow;->end:Ljava/time/Instant;

    invoke-virtual {v0, v2}, Ljava/time/Instant;->compareTo(Ljava/time/Instant;)I

    move-result v0

    if-gez v0, :cond_2

    .line 19
    invoke-virtual {p1}, Lexplorer/SessionRef;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lexplorer/ModelKt;->isRun(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lexplorer/SessionRef;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v3, "OTHER"

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p3, :cond_0

    move-object v0, p3

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v3, "Other workout (auto)"

    invoke-static {v0, v3, v2}, Lkotlin/text/StringsKt;->equals(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    move v1, v2

    goto :goto_1

    :cond_2
    nop

    :goto_1
    return v1
.end method
