.class public final Lexplorer/WorkoutKt;
.super Ljava/lang/Object;
.source "Workout.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWorkout.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Workout.kt\nexplorer/WorkoutKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,58:1\n1761#2,3:59\n1761#2,3:62\n1761#2,3:65\n1#3:68\n*S KotlinDebug\n*F\n+ 1 Workout.kt\nexplorer/WorkoutKt\n*L\n29#1:59,3\n34#1:62,3\n35#1:65,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\r\u001a.\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0003\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u0001\u001a\u000e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n\u001a\u0016\u0010\u000b\u001a\u00020\u00012\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000c\u001a\u00020\r\u001a2\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u00082\u0006\u0010\u0011\u001a\u00020\u00082\u000e\u0010\u0012\u001a\n\u0012\u0004\u0012\u00020\u0014\u0018\u00010\u00132\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u000f\u001a\u0016\u0010\u0016\u001a\u00020\r2\u0006\u0010\u0017\u001a\u00020\u00082\u0006\u0010\u0018\u001a\u00020\u0008\u001a&\u0010\u001f\u001a\u00020\u000f2\u0006\u0010 \u001a\u00020\u001a2\u0006\u0010!\u001a\u00020\u001a2\u0006\u0010\"\u001a\u00020\u001a2\u0006\u0010#\u001a\u00020\r\u001a\u001a\u0010$\u001a\u00020\u000f*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u00082\u0006\u0010\u0011\u001a\u00020\u0008\u001a\u0010\u0010%\u001a\u00020\u001a2\u0008\u0010&\u001a\u0004\u0018\u00010\u001a\"\u0017\u0010\u0019\u001a\u0008\u0012\u0004\u0012\u00020\u001a0\u0013\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u001c\"\u0017\u0010\u001d\u001a\u0008\u0012\u0004\u0012\u00020\u001a0\u0013\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u001c\u00a8\u0006\'"
    }
    d2 = {
        "planCellSize",
        "",
        "width",
        "height",
        "rows",
        "gap",
        "labels",
        "planStart",
        "Ljava/time/LocalDate;",
        "month",
        "Ljava/time/YearMonth;",
        "planRows",
        "inner",
        "",
        "calendarMark",
        "Lexplorer/Mark;",
        "day",
        "today",
        "sessions",
        "",
        "Lexplorer/SessionRef;",
        "manual",
        "sameWeek",
        "a",
        "b",
        "runOptions",
        "",
        "getRunOptions",
        "()Ljava/util/List;",
        "strengthOptions",
        "getStrengthOptions",
        "workoutPlan",
        "option",
        "km",
        "note",
        "filled",
        "forDay",
        "initialKm",
        "plan",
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


# static fields
.field private static final runOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final strengthOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 42
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Easy"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "Long"

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "Tempo"

    const/4 v4, 0x2

    aput-object v1, v0, v4

    const/4 v1, 0x3

    const-string v5, "Intervals"

    aput-object v5, v0, v1

    const/4 v1, 0x4

    const-string v5, "PB"

    aput-object v5, v0, v1

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lexplorer/WorkoutKt;->runOptions:Ljava/util/List;

    .line 43
    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "Upper"

    aput-object v1, v0, v2

    const-string v1, "Lower"

    aput-object v1, v0, v3

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lexplorer/WorkoutKt;->strengthOptions:Ljava/util/List;

    return-void
.end method

.method public static final calendarMark(Ljava/time/LocalDate;Ljava/time/LocalDate;Ljava/util/List;Lexplorer/Mark;)Lexplorer/Mark;
    .locals 10
    .param p0, "day"    # Ljava/time/LocalDate;
    .param p1, "today"    # Ljava/time/LocalDate;
    .param p2, "sessions"    # Ljava/util/List;
    .param p3, "manual"    # Lexplorer/Mark;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/LocalDate;",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;",
            "Lexplorer/Mark;",
            ")",
            "Lexplorer/Mark;"
        }
    .end annotation

    const-string v0, "day"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "today"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 27
    if-eqz p3, :cond_0

    invoke-static {p3, p0, p1}, Lexplorer/WorkoutKt;->forDay(Lexplorer/Mark;Ljava/time/LocalDate;Ljava/time/LocalDate;)Lexplorer/Mark;

    move-result-object v0

    return-object v0

    .line 28
    :cond_0
    const/16 v0, 0xc

    const/16 v1, 0x15

    const/16 v2, 0x7ea

    invoke-static {v2, v0, v1}, Ljava/time/LocalDate;->of(III)Ljava/time/LocalDate;

    move-result-object v0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    .line 29
    sget-object v4, Lexplorer/ActivityKind;->Run:Lexplorer/ActivityKind;

    move-object v0, p1

    check-cast v0, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {p0, v0}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v0

    if-gtz v0, :cond_5

    if-nez p2, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, p2

    :goto_0
    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 59
    .local v3, "$i$f$any":I
    instance-of v5, v0, Ljava/util/Collection;

    if-eqz v5, :cond_2

    move-object v5, v0

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    move v0, v2

    goto :goto_1

    .line 60
    :cond_2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lexplorer/SessionRef;

    .local v7, "it":Lexplorer/SessionRef;
    const/4 v8, 0x0

    .line 29
    .local v8, "$i$a$-any-WorkoutKt$calendarMark$1":I
    invoke-virtual {v7}, Lexplorer/SessionRef;->getType()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v2}, Lexplorer/ModelKt;->isRun(Ljava/lang/String;Z)Z

    move-result v7

    .line 60
    .end local v7    # "it":Lexplorer/SessionRef;
    .end local v8    # "$i$a$-any-WorkoutKt$calendarMark$1":I
    if-eqz v7, :cond_3

    move v0, v1

    goto :goto_1

    .line 61
    .end local v6    # "element$iv":Ljava/lang/Object;
    :cond_4
    move v0, v2

    .line 29
    .end local v0    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$any":I
    :goto_1
    if-eqz v0, :cond_5

    move v5, v1

    goto :goto_2

    :cond_5
    move v5, v2

    :goto_2
    new-instance v3, Lexplorer/Mark;

    const-string v6, "5K Easy"

    const/4 v7, 0x0

    const/16 v8, 0x8

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v9}, Lexplorer/Mark;-><init>(Lexplorer/ActivityKind;ZLjava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 30
    :cond_6
    move-object v0, p1

    check-cast v0, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {p0, v0}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v0

    if-lez v0, :cond_7

    .line 31
    new-instance v3, Lexplorer/Mark;

    sget-object v4, Lexplorer/ActivityKind;->Rest:Lexplorer/ActivityKind;

    const/16 v8, 0xc

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v3 .. v9}, Lexplorer/Mark;-><init>(Lexplorer/ActivityKind;ZLjava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v3

    .line 32
    :cond_7
    if-nez p2, :cond_8

    const/4 v0, 0x0

    return-object v0

    .line 33
    :cond_8
    nop

    .line 34
    move-object v0, p2

    check-cast v0, Ljava/lang/Iterable;

    .restart local v0    # "$this$any$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 62
    .restart local v3    # "$i$f$any":I
    instance-of v4, v0, Ljava/util/Collection;

    if-eqz v4, :cond_9

    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_9

    move v0, v2

    goto :goto_3

    .line 63
    :cond_9
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .local v5, "element$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lexplorer/SessionRef;

    .local v6, "it":Lexplorer/SessionRef;
    const/4 v7, 0x0

    .line 34
    .local v7, "$i$a$-any-WorkoutKt$calendarMark$2":I
    invoke-virtual {v6}, Lexplorer/SessionRef;->getType()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v2}, Lexplorer/ModelKt;->isRun(Ljava/lang/String;Z)Z

    move-result v6

    .line 63
    .end local v6    # "it":Lexplorer/SessionRef;
    .end local v7    # "$i$a$-any-WorkoutKt$calendarMark$2":I
    if-eqz v6, :cond_a

    move v0, v1

    goto :goto_3

    .line 64
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_b
    move v0, v2

    .line 34
    .end local v0    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$any":I
    :goto_3
    if-eqz v0, :cond_c

    sget-object v0, Lexplorer/ActivityKind;->Run:Lexplorer/ActivityKind;

    move-object v2, v0

    goto :goto_5

    .line 35
    :cond_c
    move-object v0, p2

    check-cast v0, Ljava/lang/Iterable;

    .restart local v0    # "$this$any$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 65
    .restart local v3    # "$i$f$any":I
    instance-of v4, v0, Ljava/util/Collection;

    if-eqz v4, :cond_d

    move-object v4, v0

    check-cast v4, Ljava/util/Collection;

    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_d

    move v1, v2

    goto :goto_4

    .line 66
    :cond_d
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .restart local v5    # "element$iv":Ljava/lang/Object;
    move-object v6, v5

    check-cast v6, Lexplorer/SessionRef;

    .restart local v6    # "it":Lexplorer/SessionRef;
    const/4 v7, 0x0

    .line 35
    .local v7, "$i$a$-any-WorkoutKt$calendarMark$3":I
    invoke-virtual {v6}, Lexplorer/SessionRef;->getType()Ljava/lang/String;

    move-result-object v8

    const-string v9, "OTHER"

    invoke-static {v8, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    .line 66
    .end local v6    # "it":Lexplorer/SessionRef;
    .end local v7    # "$i$a$-any-WorkoutKt$calendarMark$3":I
    if-eqz v6, :cond_e

    goto :goto_4

    .line 67
    .end local v5    # "element$iv":Ljava/lang/Object;
    :cond_f
    move v1, v2

    .line 35
    .end local v0    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$any":I
    :goto_4
    if-eqz v1, :cond_10

    sget-object v0, Lexplorer/ActivityKind;->Strength:Lexplorer/ActivityKind;

    move-object v2, v0

    goto :goto_5

    .line 36
    :cond_10
    sget-object v0, Lexplorer/ActivityKind;->Rest:Lexplorer/ActivityKind;

    move-object v2, v0

    .line 37
    :goto_5
    nop

    .line 33
    new-instance v1, Lexplorer/Mark;

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    invoke-direct/range {v1 .. v7}, Lexplorer/Mark;-><init>(Lexplorer/ActivityKind;ZLjava/lang/String;Ljava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method

.method public static final forDay(Lexplorer/Mark;Ljava/time/LocalDate;Ljava/time/LocalDate;)Lexplorer/Mark;
    .locals 8
    .param p0, "$this$forDay"    # Lexplorer/Mark;
    .param p1, "day"    # Ljava/time/LocalDate;
    .param p2, "today"    # Ljava/time/LocalDate;

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "day"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "today"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 53
    move-object v0, p2

    check-cast v0, Ljava/time/chrono/ChronoLocalDate;

    invoke-virtual {p1, v0}, Ljava/time/LocalDate;->compareTo(Ljava/time/chrono/ChronoLocalDate;)I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lexplorer/Mark;->getFilled()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v6, 0xd

    const/4 v7, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    .end local p0    # "$this$forDay":Lexplorer/Mark;
    .local v1, "$this$forDay":Lexplorer/Mark;
    invoke-static/range {v1 .. v7}, Lexplorer/Mark;->copy$default(Lexplorer/Mark;Lexplorer/ActivityKind;ZLjava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lexplorer/Mark;

    move-result-object p0

    goto :goto_0

    .end local v1    # "$this$forDay":Lexplorer/Mark;
    .restart local p0    # "$this$forDay":Lexplorer/Mark;
    :cond_0
    move-object v1, p0

    .end local p0    # "$this$forDay":Lexplorer/Mark;
    .restart local v1    # "$this$forDay":Lexplorer/Mark;
    move-object p0, v1

    :goto_0
    return-object p0
.end method

.method public static final getRunOptions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 42
    sget-object v0, Lexplorer/WorkoutKt;->runOptions:Ljava/util/List;

    return-object v0
.end method

.method public static final getStrengthOptions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 43
    sget-object v0, Lexplorer/WorkoutKt;->strengthOptions:Ljava/util/List;

    return-object v0
.end method

.method public static final initialKm(Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    .param p0, "plan"    # Ljava/lang/String;

    .line 55
    if-eqz p0, :cond_4

    const-string v0, "K "

    const-string v1, ""

    invoke-static {p0, v0, v1}, Lkotlin/text/StringsKt;->substringBefore(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    move-object v1, v0

    .local v1, "it":Ljava/lang/String;
    const/4 v2, 0x0

    .line 56
    .local v2, "$i$a$-takeIf-WorkoutKt$initialKm$1":I
    invoke-static {v1}, Lkotlin/text/StringsKt;->toDoubleOrNull(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    .line 68
    .local v5, "value":D
    const/4 v3, 0x0

    .line 56
    .local v3, "$i$a$-let-WorkoutKt$initialKm$1$1":I
    invoke-static {v5, v6}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    const-wide v9, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpg-double v7, v7, v9

    const/4 v8, 0x1

    if-gtz v7, :cond_0

    move v7, v8

    goto :goto_0

    :cond_0
    move v7, v4

    :goto_0
    if-eqz v7, :cond_1

    const-wide/16 v9, 0x0

    cmpl-double v7, v5, v9

    if-lez v7, :cond_1

    move v3, v8

    goto :goto_1

    :cond_1
    move v3, v4

    .end local v3    # "$i$a$-let-WorkoutKt$initialKm$1$1":I
    .end local v5    # "value":D
    :goto_1
    if-ne v3, v8, :cond_2

    move v4, v8

    .line 55
    .end local v1    # "it":Ljava/lang/String;
    .end local v2    # "$i$a$-takeIf-WorkoutKt$initialKm$1":I
    :cond_2
    if-eqz v4, :cond_3

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    if-nez v0, :cond_5

    .line 57
    :cond_4
    const-string v0, "5"

    :cond_5
    return-object v0
.end method

.method public static final planCellSize(IIIII)I
    .locals 3
    .param p0, "width"    # I
    .param p1, "height"    # I
    .param p2, "rows"    # I
    .param p3, "gap"    # I
    .param p4, "labels"    # I

    .line 7
    mul-int/lit8 v0, p3, 0x6

    sub-int v0, p0, v0

    div-int/lit8 v0, v0, 0x7

    sub-int v1, p1, p4

    add-int/lit8 v2, p2, -0x1

    mul-int/2addr v2, p3

    sub-int/2addr v1, v2

    div-int/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    return v0
.end method

.method public static final planRows(Ljava/time/YearMonth;Z)I
    .locals 2
    .param p0, "month"    # Ljava/time/YearMonth;
    .param p1, "inner"    # Z

    const-string v0, "month"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    if-eqz p1, :cond_0

    const/4 v0, 0x5

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/time/YearMonth;->atDay(I)Ljava/time/LocalDate;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;

    move-result-object v1

    invoke-virtual {v1}, Ljava/time/DayOfWeek;->getValue()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-virtual {p0}, Ljava/time/YearMonth;->lengthOfMonth()I

    move-result v0

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x6

    div-int/lit8 v0, v1, 0x7

    :goto_0
    return v0
.end method

.method public static final planStart(Ljava/time/YearMonth;)Ljava/time/LocalDate;
    .locals 6
    .param p0, "month"    # Ljava/time/YearMonth;

    const-string v0, "month"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/time/YearMonth;->atDay(I)Ljava/time/LocalDate;

    move-result-object v1

    invoke-virtual {p0, v0}, Ljava/time/YearMonth;->atDay(I)Ljava/time/LocalDate;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/DayOfWeek;->getValue()I

    move-result v0

    int-to-long v2, v0

    const-wide/16 v4, 0x1

    sub-long/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/time/LocalDate;->minusDays(J)Ljava/time/LocalDate;

    move-result-object v0

    const-string v1, "minusDays(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public static final sameWeek(Ljava/time/LocalDate;Ljava/time/LocalDate;)Z
    .locals 6
    .param p0, "a"    # Ljava/time/LocalDate;
    .param p1, "b"    # Ljava/time/LocalDate;

    const-string v0, "a"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "b"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    invoke-virtual {p0}, Ljava/time/LocalDate;->toEpochDay()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/DayOfWeek;->getValue()I

    move-result v2

    int-to-long v2, v2

    sub-long/2addr v0, v2

    invoke-virtual {p1}, Ljava/time/LocalDate;->toEpochDay()J

    move-result-wide v2

    invoke-virtual {p1}, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;

    move-result-object v4

    invoke-virtual {v4}, Ljava/time/DayOfWeek;->getValue()I

    move-result v4

    int-to-long v4, v4

    sub-long/2addr v2, v4

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static final workoutPlan(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Lexplorer/Mark;
    .locals 10
    .param p0, "option"    # Ljava/lang/String;
    .param p1, "km"    # Ljava/lang/String;
    .param p2, "note"    # Ljava/lang/String;
    .param p3, "filled"    # Z

    const-string v0, "option"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "km"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "note"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    sget-object v0, Lexplorer/WorkoutKt;->strengthOptions:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lexplorer/Mark;

    sget-object v1, Lexplorer/ActivityKind;->Strength:Lexplorer/ActivityKind;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " body"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v3, p2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, p3, v2, v3}, Lexplorer/Mark;-><init>(Lexplorer/ActivityKind;ZLjava/lang/String;Ljava/lang/String;)V

    return-object v0

    .line 47
    :cond_0
    sget-object v0, Lexplorer/WorkoutKt;->runOptions:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "Failed requirement."

    if-eqz v0, :cond_6

    .line 48
    move-object v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/16 v3, 0x2c

    const/16 v4, 0x2e

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 49
    .local v0, "distance":Ljava/lang/String;
    move-object v2, v0

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "[0-9]+([.][0-9]+)?"

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Lkotlin/text/Regex;->matches(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    .line 68
    .local v4, "it":D
    const/4 v2, 0x0

    .line 49
    .local v2, "$i$a$-let-WorkoutKt$workoutPlan$1":I
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    const-wide v8, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpg-double v6, v6, v8

    const/4 v7, 0x1

    if-gtz v6, :cond_1

    move v6, v7

    goto :goto_0

    :cond_1
    move v6, v3

    :goto_0
    if-eqz v6, :cond_2

    const-wide/16 v8, 0x0

    cmpl-double v6, v4, v8

    if-lez v6, :cond_2

    move v2, v7

    goto :goto_1

    :cond_2
    move v2, v3

    .end local v2    # "$i$a$-let-WorkoutKt$workoutPlan$1":I
    .end local v4    # "it":D
    :goto_1
    if-eqz v2, :cond_3

    move v3, v7

    :cond_3
    if-eqz v3, :cond_5

    .line 50
    new-instance v1, Lexplorer/Mark;

    const-string v2, "PB"

    invoke-static {p0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v2, Lexplorer/ActivityKind;->PB:Lexplorer/ActivityKind;

    goto :goto_2

    :cond_4
    sget-object v2, Lexplorer/ActivityKind;->Run:Lexplorer/ActivityKind;

    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "K "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v4, p2

    check-cast v4, Ljava/lang/CharSequence;

    invoke-static {v4}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, p3, v3, v4}, Lexplorer/Mark;-><init>(Lexplorer/ActivityKind;ZLjava/lang/String;Ljava/lang/String;)V

    return-object v1

    .line 49
    :cond_5
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 47
    .end local v0    # "distance":Ljava/lang/String;
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
