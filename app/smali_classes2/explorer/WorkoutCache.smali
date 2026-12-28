.class public final Lexplorer/WorkoutCache;
.super Ljava/lang/Object;
.source "WorkoutCache.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lexplorer/WorkoutCache$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWorkoutCache.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WorkoutCache.kt\nexplorer/WorkoutCache\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,77:1\n1#2:78\n2746#3,3:79\n*S KotlinDebug\n*F\n+ 1 WorkoutCache.kt\nexplorer/WorkoutCache\n*L\n25#1:79,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \u001b2\u00020\u0001:\u0001\u001bB\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0010\u0010\u0008\u001a\u00020\u00032\u0006\u0010\t\u001a\u00020\nH\u0002J\u000c\u0010\u000b\u001a\u00020\u000c*\u00020\rH\u0002J\u0010\u0010\u000e\u001a\u0004\u0018\u00010\u000c2\u0006\u0010\t\u001a\u00020\nJ\u000e\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0012JT\u0010\u0013\u001a\u00020\u000c2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0014\u001a\u00020\u001524\u0010\u0016\u001a0\u0008\u0001\u0012\u0016\u0012\u0014\u0012\u0004\u0012\u00020\u0012\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00180\u0017\u0012\n\u0012\u0008\u0012\u0004\u0012\u00020\u00180\u0019\u0012\u0006\u0012\u0004\u0018\u00010\u00010\u0017H\u0086@\u00a2\u0006\u0002\u0010\u001aR\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001c"
    }
    d2 = {
        "Lexplorer/WorkoutCache;",
        "",
        "directory",
        "Ljava/io/File;",
        "zone",
        "Ljava/time/ZoneId;",
        "<init>",
        "(Ljava/io/File;Ljava/time/ZoneId;)V",
        "file",
        "month",
        "Ljava/time/YearMonth;",
        "index",
        "Lexplorer/MonthIndex;",
        "Ljava/util/zip/ZipFile;",
        "load",
        "detail",
        "Lexplorer/CalendarRead;",
        "ref",
        "Lexplorer/SessionRef;",
        "replace",
        "today",
        "Ljava/time/LocalDate;",
        "fetch",
        "Lkotlin/Function2;",
        "",
        "Lkotlin/coroutines/Continuation;",
        "(Ljava/time/YearMonth;Ljava/time/LocalDate;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "Companion",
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


# static fields
.field public static final Companion:Lexplorer/WorkoutCache$Companion;

.field private static final json:Lcom/google/gson/Gson;


# instance fields
.field private final directory:Ljava/io/File;

.field private final zone:Ljava/time/ZoneId;


# direct methods
.method public static synthetic $r8$lambda$VTrvcU3bSzTTlxVzbdgbfgWoc90(Ljava/time/Instant;Ljava/lang/reflect/Type;Lcom/google/gson/JsonSerializationContext;)Lcom/google/gson/JsonElement;
    .locals 0

    invoke-static {p0, p1, p2}, Lexplorer/WorkoutCache;->json$lambda$9(Ljava/time/Instant;Ljava/lang/reflect/Type;Lcom/google/gson/JsonSerializationContext;)Lcom/google/gson/JsonElement;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VaRrtFqUxKgqiyqYh2-31osLrC4(Ljava/time/Duration;Ljava/lang/reflect/Type;Lcom/google/gson/JsonSerializationContext;)Lcom/google/gson/JsonElement;
    .locals 0

    invoke-static {p0, p1, p2}, Lexplorer/WorkoutCache;->json$lambda$11(Ljava/time/Duration;Ljava/lang/reflect/Type;Lcom/google/gson/JsonSerializationContext;)Lcom/google/gson/JsonElement;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$lN4xnqo-94MLiaUGH0RYCrC8iJQ(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;Lcom/google/gson/JsonDeserializationContext;)Ljava/time/Instant;
    .locals 0

    invoke-static {p0, p1, p2}, Lexplorer/WorkoutCache;->json$lambda$10(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;Lcom/google/gson/JsonDeserializationContext;)Ljava/time/Instant;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$n4YqTW94TIVbw8GjvV7Qn_uQbJQ(Ljava/util/LinkedHashSet;Ljava/util/zip/ZipOutputStream;Lexplorer/SessionRef;Lexplorer/CalendarRead;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lexplorer/WorkoutCache;->replace$lambda$8$lambda$6(Ljava/util/LinkedHashSet;Ljava/util/zip/ZipOutputStream;Lexplorer/SessionRef;Lexplorer/CalendarRead;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$nMmOzy3Flmug1Rl9-qhgZnA5tVI(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;Lcom/google/gson/JsonDeserializationContext;)Ljava/time/Duration;
    .locals 0

    invoke-static {p0, p1, p2}, Lexplorer/WorkoutCache;->json$lambda$12(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;Lcom/google/gson/JsonDeserializationContext;)Ljava/time/Duration;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lexplorer/WorkoutCache$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lexplorer/WorkoutCache$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lexplorer/WorkoutCache;->Companion:Lexplorer/WorkoutCache$Companion;

    .line 74
    nop

    .line 69
    new-instance v0, Lcom/google/gson/GsonBuilder;

    invoke-direct {v0}, Lcom/google/gson/GsonBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->serializeNulls()Lcom/google/gson/GsonBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->serializeSpecialFloatingPointValues()Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 70
    const-class v1, Ljava/time/Instant;

    check-cast v1, Ljava/lang/reflect/Type;

    new-instance v2, Lexplorer/WorkoutCache$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lexplorer/WorkoutCache$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 71
    const-class v1, Ljava/time/Instant;

    check-cast v1, Ljava/lang/reflect/Type;

    new-instance v2, Lexplorer/WorkoutCache$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Lexplorer/WorkoutCache$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 72
    const-class v1, Ljava/time/Duration;

    check-cast v1, Ljava/lang/reflect/Type;

    new-instance v2, Lexplorer/WorkoutCache$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lexplorer/WorkoutCache$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 73
    const-class v1, Ljava/time/Duration;

    check-cast v1, Ljava/lang/reflect/Type;

    new-instance v2, Lexplorer/WorkoutCache$$ExternalSyntheticLambda4;

    invoke-direct {v2}, Lexplorer/WorkoutCache$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 74
    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    sput-object v0, Lexplorer/WorkoutCache;->json:Lcom/google/gson/Gson;

    return-void
.end method

.method public constructor <init>(Ljava/io/File;Ljava/time/ZoneId;)V
    .locals 1
    .param p1, "directory"    # Ljava/io/File;
    .param p2, "zone"    # Ljava/time/ZoneId;

    const-string v0, "directory"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "zone"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/WorkoutCache;->directory:Ljava/io/File;

    iput-object p2, p0, Lexplorer/WorkoutCache;->zone:Ljava/time/ZoneId;

    return-void
.end method

.method private final file(Ljava/time/YearMonth;)Ljava/io/File;
    .locals 4
    .param p1, "month"    # Ljava/time/YearMonth;

    .line 22
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lexplorer/WorkoutCache;->directory:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".zip"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private final index(Ljava/util/zip/ZipFile;)Lexplorer/MonthIndex;
    .locals 16
    .param p1, "$this$index"    # Ljava/util/zip/ZipFile;

    .line 24
    move-object/from16 v1, p1

    const-string v0, "index"

    invoke-virtual {v1, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    const-string v2, "getInputStream(...)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v0, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v3, Ljava/io/Reader;

    instance-of v0, v3, Ljava/io/BufferedReader;

    if-eqz v0, :cond_0

    check-cast v3, Ljava/io/BufferedReader;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedReader;

    const/16 v2, 0x2000

    invoke-direct {v0, v3, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v3, v0

    :goto_0
    check-cast v3, Ljava/io/Closeable;

    :try_start_0
    move-object v0, v3

    check-cast v0, Ljava/io/BufferedReader;

    .local v0, "it":Ljava/io/BufferedReader;
    const/4 v2, 0x0

    .line 25
    .local v2, "$i$a$-use-WorkoutCache$index$1":I
    sget-object v4, Lexplorer/WorkoutCache;->json:Lcom/google/gson/Gson;

    move-object v5, v0

    check-cast v5, Ljava/io/Reader;

    const-class v6, Lexplorer/MonthIndex;

    invoke-virtual {v4, v5, v6}, Lcom/google/gson/Gson;->fromJson(Ljava/io/Reader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lexplorer/MonthIndex;

    .line 78
    .local v5, "index":Lexplorer/MonthIndex;
    const/4 v6, 0x0

    .line 25
    .local v6, "$i$a$-also-WorkoutCache$index$1$1":I
    invoke-virtual {v5}, Lexplorer/MonthIndex;->getZone()Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v8, p0

    :try_start_1
    iget-object v9, v8, Lexplorer/WorkoutCache;->zone:Ljava/time/ZoneId;

    invoke-virtual {v9}, Ljava/time/ZoneId;->getId()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {v5}, Lexplorer/MonthIndex;->getFilteredAuto()Z

    move-result v7

    if-nez v7, :cond_4

    invoke-virtual {v5}, Lexplorer/MonthIndex;->getSessions()Ljava/util/List;

    move-result-object v7

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$none$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 79
    .local v11, "$i$f$none":I
    instance-of v12, v7, Ljava/util/Collection;

    if-eqz v12, :cond_1

    move-object v12, v7

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_1

    const/4 v10, 0x1

    goto :goto_1

    .line 80
    :cond_1
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_3

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lexplorer/SessionRef;

    .local v14, "it":Lexplorer/SessionRef;
    const/4 v15, 0x0

    .line 25
    .local v15, "$i$a$-none-WorkoutCache$index$1$1$1":I
    invoke-virtual {v14}, Lexplorer/SessionRef;->getType()Ljava/lang/String;

    move-result-object v9

    const-string v10, "OTHER"

    invoke-static {v9, v10}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    .line 80
    .end local v14    # "it":Lexplorer/SessionRef;
    .end local v15    # "$i$a$-none-WorkoutCache$index$1$1$1":I
    if-eqz v9, :cond_2

    const/4 v10, 0x0

    goto :goto_1

    .line 81
    .end local v13    # "element$iv":Ljava/lang/Object;
    :cond_3
    const/4 v10, 0x1

    .line 25
    .end local v7    # "$this$none$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$none":I
    :goto_1
    if-eqz v10, :cond_5

    :cond_4
    const/4 v9, 0x1

    goto :goto_2

    :cond_5
    const/4 v9, 0x0

    :goto_2
    if-eqz v9, :cond_6

    .end local v5    # "index":Lexplorer/MonthIndex;
    .end local v6    # "$i$a$-also-WorkoutCache$index$1$1":I
    check-cast v4, Lexplorer/MonthIndex;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 24
    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v2    # "$i$a$-use-WorkoutCache$index$1":I
    const/4 v0, 0x0

    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    const-string v0, "use(...)"

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 26
    return-object v4

    .line 25
    .restart local v0    # "it":Ljava/io/BufferedReader;
    .restart local v2    # "$i$a$-use-WorkoutCache$index$1":I
    .restart local v5    # "index":Lexplorer/MonthIndex;
    .restart local v6    # "$i$a$-also-WorkoutCache$index$1$1":I
    :cond_6
    :try_start_2
    const-string v4, "Failed requirement."

    new-instance v7, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v7, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lexplorer/WorkoutCache;
    .end local p1    # "$this$index":Ljava/util/zip/ZipFile;
    throw v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 24
    .end local v0    # "it":Ljava/io/BufferedReader;
    .end local v2    # "$i$a$-use-WorkoutCache$index$1":I
    .end local v5    # "index":Lexplorer/MonthIndex;
    .end local v6    # "$i$a$-also-WorkoutCache$index$1$1":I
    .restart local p0    # "this":Lexplorer/WorkoutCache;
    .restart local p1    # "$this$index":Ljava/util/zip/ZipFile;
    :catchall_0
    move-exception v0

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object/from16 v8, p0

    :goto_3
    move-object v2, v0

    .end local p0    # "this":Lexplorer/WorkoutCache;
    .end local p1    # "$this$index":Ljava/util/zip/ZipFile;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .restart local p0    # "this":Lexplorer/WorkoutCache;
    .restart local p1    # "$this$index":Ljava/util/zip/ZipFile;
    :catchall_2
    move-exception v0

    invoke-static {v3, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

.method private static final json$lambda$10(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;Lcom/google/gson/JsonDeserializationContext;)Ljava/time/Instant;
    .locals 0
    .param p0, "v"    # Lcom/google/gson/JsonElement;

    .line 71
    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    move-result-object p1

    return-object p1
.end method

.method private static final json$lambda$11(Ljava/time/Duration;Ljava/lang/reflect/Type;Lcom/google/gson/JsonSerializationContext;)Lcom/google/gson/JsonElement;
    .locals 0
    .param p0, "v"    # Ljava/time/Duration;

    .line 72
    new-instance p1, Lcom/google/gson/JsonPrimitive;

    invoke-virtual {p0}, Ljava/time/Duration;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/String;)V

    check-cast p1, Lcom/google/gson/JsonElement;

    return-object p1
.end method

.method private static final json$lambda$12(Lcom/google/gson/JsonElement;Ljava/lang/reflect/Type;Lcom/google/gson/JsonDeserializationContext;)Ljava/time/Duration;
    .locals 0
    .param p0, "v"    # Lcom/google/gson/JsonElement;

    .line 73
    invoke-virtual {p0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    invoke-static {p1}, Ljava/time/Duration;->parse(Ljava/lang/CharSequence;)Ljava/time/Duration;

    move-result-object p1

    return-object p1
.end method

.method private static final json$lambda$9(Ljava/time/Instant;Ljava/lang/reflect/Type;Lcom/google/gson/JsonSerializationContext;)Lcom/google/gson/JsonElement;
    .locals 0
    .param p0, "v"    # Ljava/time/Instant;

    .line 70
    new-instance p1, Lcom/google/gson/JsonPrimitive;

    invoke-virtual {p0}, Ljava/time/Instant;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/String;)V

    check-cast p1, Lcom/google/gson/JsonElement;

    return-object p1
.end method

.method private static final replace$lambda$8$lambda$6(Ljava/util/LinkedHashSet;Ljava/util/zip/ZipOutputStream;Lexplorer/SessionRef;Lexplorer/CalendarRead;)Lkotlin/Unit;
    .locals 1
    .param p0, "$refs"    # Ljava/util/LinkedHashSet;
    .param p1, "$out"    # Ljava/util/zip/ZipOutputStream;
    .param p2, "ref"    # Lexplorer/SessionRef;
    .param p3, "data"    # Lexplorer/CalendarRead;

    const-string v0, "ref"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "data"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    invoke-virtual {p0, p2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, p3}, Lexplorer/WorkoutCache;->replace$lambda$8$write(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/Object;)V

    .line 60
    :cond_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method private static final replace$lambda$8$write(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 3
    .param p0, "$out"    # Ljava/util/zip/ZipOutputStream;
    .param p1, "key"    # Ljava/lang/String;
    .param p2, "value"    # Ljava/lang/Object;

    .line 52
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 53
    move-object v0, p0

    check-cast v0, Ljava/io/OutputStream;

    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v2, Ljava/io/OutputStreamWriter;

    invoke-direct {v2, v0, v1}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;Ljava/nio/charset/Charset;)V

    check-cast v2, Ljava/io/Writer;

    instance-of v0, v2, Ljava/io/BufferedWriter;

    if-eqz v0, :cond_0

    check-cast v2, Ljava/io/BufferedWriter;

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/BufferedWriter;

    const/16 v1, 0x2000

    invoke-direct {v0, v2, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V

    move-object v2, v0

    .line 54
    .local v2, "writer":Ljava/io/BufferedWriter;
    :goto_0
    sget-object v0, Lexplorer/WorkoutCache;->json:Lcom/google/gson/Gson;

    move-object v1, v2

    check-cast v1, Ljava/lang/Appendable;

    invoke-virtual {v0, p2, v1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;Ljava/lang/Appendable;)V

    .line 55
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->flush()V

    .line 56
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 57
    return-void
.end method


# virtual methods
.method public final detail(Lexplorer/SessionRef;)Lexplorer/CalendarRead;
    .locals 11
    .param p1, "ref"    # Lexplorer/SessionRef;

    const-string v0, "ref"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-virtual {p1}, Lexplorer/SessionRef;->getStart()Ljava/time/Instant;

    move-result-object v0

    iget-object v1, p0, Lexplorer/WorkoutCache;->zone:Ljava/time/ZoneId;

    invoke-virtual {v0, v1}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v0

    check-cast v0, Ljava/time/temporal/TemporalAccessor;

    invoke-static {v0}, Ljava/time/YearMonth;->from(Ljava/time/temporal/TemporalAccessor;)Ljava/time/YearMonth;

    move-result-object v0

    .line 34
    .local v0, "month":Ljava/time/YearMonth;
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, v0}, Lexplorer/WorkoutCache;->file(Ljava/time/YearMonth;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    check-cast v1, Ljava/io/Closeable;

    :try_start_0
    move-object v2, v1

    check-cast v2, Ljava/util/zip/ZipFile;

    .local v2, "zip":Ljava/util/zip/ZipFile;
    const/4 v3, 0x0

    .line 35
    .local v3, "$i$a$-use-WorkoutCache$detail$1":I
    invoke-direct {p0, v2}, Lexplorer/WorkoutCache;->index(Ljava/util/zip/ZipFile;)Lexplorer/MonthIndex;

    move-result-object v4

    invoke-virtual {v4}, Lexplorer/MonthIndex;->getSessions()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    .line 36
    .local v4, "id":I
    if-ltz v4, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    :goto_0
    if-eqz v5, :cond_2

    .line 37
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v5

    const-string v6, "getInputStream(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v6, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    new-instance v7, Ljava/io/InputStreamReader;

    invoke-direct {v7, v5, v6}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    check-cast v7, Ljava/io/Reader;

    instance-of v5, v7, Ljava/io/BufferedReader;

    if-eqz v5, :cond_1

    check-cast v7, Ljava/io/BufferedReader;

    goto :goto_1

    :cond_1
    new-instance v5, Ljava/io/BufferedReader;

    const/16 v6, 0x2000

    invoke-direct {v5, v7, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    move-object v7, v5

    :goto_1
    check-cast v7, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    move-object v5, v7

    check-cast v5, Ljava/io/BufferedReader;

    .local v5, "it":Ljava/io/BufferedReader;
    const/4 v6, 0x0

    .line 38
    .local v6, "$i$a$-use-WorkoutCache$detail$1$1":I
    sget-object v8, Lexplorer/WorkoutCache;->json:Lcom/google/gson/Gson;

    move-object v9, v5

    check-cast v9, Ljava/io/Reader;

    const-class v10, Lexplorer/CalendarRead;

    invoke-virtual {v8, v9, v10}, Lcom/google/gson/Gson;->fromJson(Ljava/io/Reader;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lexplorer/CalendarRead;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 37
    .end local v5    # "it":Ljava/io/BufferedReader;
    .end local v6    # "$i$a$-use-WorkoutCache$detail$1$1":I
    const/4 v5, 0x0

    :try_start_2
    invoke-static {v7, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 39
    nop

    .line 34
    .end local v2    # "zip":Ljava/util/zip/ZipFile;
    .end local v3    # "$i$a$-use-WorkoutCache$detail$1":I
    .end local v4    # "id":I
    invoke-static {v1, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    const-string v1, "use(...)"

    invoke-static {v8, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v8

    .line 37
    .restart local v2    # "zip":Ljava/util/zip/ZipFile;
    .restart local v3    # "$i$a$-use-WorkoutCache$detail$1":I
    .restart local v4    # "id":I
    :catchall_0
    move-exception v5

    .end local v0    # "month":Ljava/time/YearMonth;
    .end local v2    # "zip":Ljava/util/zip/ZipFile;
    .end local v3    # "$i$a$-use-WorkoutCache$detail$1":I
    .end local v4    # "id":I
    .end local p0    # "this":Lexplorer/WorkoutCache;
    .end local p1    # "ref":Lexplorer/SessionRef;
    :try_start_3
    throw v5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local v0    # "month":Ljava/time/YearMonth;
    .restart local v2    # "zip":Ljava/util/zip/ZipFile;
    .restart local v3    # "$i$a$-use-WorkoutCache$detail$1":I
    .restart local v4    # "id":I
    .restart local p0    # "this":Lexplorer/WorkoutCache;
    .restart local p1    # "ref":Lexplorer/SessionRef;
    :catchall_1
    move-exception v6

    :try_start_4
    invoke-static {v7, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "month":Ljava/time/YearMonth;
    .end local p0    # "this":Lexplorer/WorkoutCache;
    .end local p1    # "ref":Lexplorer/SessionRef;
    throw v6

    .line 36
    .restart local v0    # "month":Ljava/time/YearMonth;
    .restart local p0    # "this":Lexplorer/WorkoutCache;
    .restart local p1    # "ref":Lexplorer/SessionRef;
    :cond_2
    const-string v5, "Failed requirement."

    new-instance v6, Ljava/lang/IllegalArgumentException;

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "month":Ljava/time/YearMonth;
    .end local p0    # "this":Lexplorer/WorkoutCache;
    .end local p1    # "ref":Lexplorer/SessionRef;
    throw v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 34
    .end local v2    # "zip":Ljava/util/zip/ZipFile;
    .end local v3    # "$i$a$-use-WorkoutCache$detail$1":I
    .end local v4    # "id":I
    .restart local v0    # "month":Ljava/time/YearMonth;
    .restart local p0    # "this":Lexplorer/WorkoutCache;
    .restart local p1    # "ref":Lexplorer/SessionRef;
    :catchall_2
    move-exception v2

    .end local v0    # "month":Ljava/time/YearMonth;
    .end local p0    # "this":Lexplorer/WorkoutCache;
    .end local p1    # "ref":Lexplorer/SessionRef;
    :try_start_5
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .restart local v0    # "month":Ljava/time/YearMonth;
    .restart local p0    # "this":Lexplorer/WorkoutCache;
    .restart local p1    # "ref":Lexplorer/SessionRef;
    :catchall_3
    move-exception v3

    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v3
.end method

.method public final load(Ljava/time/YearMonth;)Lexplorer/MonthIndex;
    .locals 5
    .param p1, "month"    # Ljava/time/YearMonth;

    const-string v0, "month"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    nop

    .line 29
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {p0, p1}, Lexplorer/WorkoutCache;->file(Ljava/time/YearMonth;)Ljava/io/File;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    check-cast v1, Ljava/io/Closeable;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    move-object v2, v1

    check-cast v2, Ljava/util/zip/ZipFile;

    .line 78
    .local v2, "it":Ljava/util/zip/ZipFile;
    const/4 v3, 0x0

    .line 29
    .local v3, "$i$a$-use-WorkoutCache$load$1":I
    invoke-direct {p0, v2}, Lexplorer/WorkoutCache;->index(Ljava/util/zip/ZipFile;)Lexplorer/MonthIndex;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .end local v2    # "it":Ljava/util/zip/ZipFile;
    .end local v3    # "$i$a$-use-WorkoutCache$load$1":I
    :try_start_2
    invoke-static {v1, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object v0, v4

    goto :goto_0

    :catchall_0
    move-exception v2

    .end local p0    # "this":Lexplorer/WorkoutCache;
    .end local p1    # "month":Ljava/time/YearMonth;
    :try_start_3
    throw v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .restart local p0    # "this":Lexplorer/WorkoutCache;
    .restart local p1    # "month":Ljava/time/YearMonth;
    :catchall_1
    move-exception v3

    :try_start_4
    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p0    # "this":Lexplorer/WorkoutCache;
    .end local p1    # "month":Ljava/time/YearMonth;
    throw v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 30
    .restart local p0    # "this":Lexplorer/WorkoutCache;
    .restart local p1    # "month":Ljava/time/YearMonth;
    :catch_0
    move-exception v1

    :goto_0
    return-object v0
.end method

.method public final replace(Ljava/time/YearMonth;Ljava/time/LocalDate;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19
    .param p4, "$completion"    # Lkotlin/coroutines/Continuation;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/YearMonth;",
            "Ljava/time/LocalDate;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lexplorer/SessionRef;",
            "-",
            "Lexplorer/CalendarRead;",
            "Lkotlin/Unit;",
            ">;-",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;+",
            "Ljava/lang/Object;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/MonthIndex;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    move-object/from16 v1, p4

    instance-of v0, v1, Lexplorer/WorkoutCache$replace$1;

    if-eqz v0, :cond_0

    move-object v0, v1

    check-cast v0, Lexplorer/WorkoutCache$replace$1;

    iget v2, v0, Lexplorer/WorkoutCache$replace$1;->label:I

    const/high16 v3, -0x80000000

    and-int/2addr v2, v3

    if-eqz v2, :cond_0

    iget v2, v0, Lexplorer/WorkoutCache$replace$1;->label:I

    sub-int/2addr v2, v3

    iput v2, v0, Lexplorer/WorkoutCache$replace$1;->label:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v0, Lexplorer/WorkoutCache$replace$1;

    move-object/from16 v2, p0

    invoke-direct {v0, v2, v1}, Lexplorer/WorkoutCache$replace$1;-><init>(Lexplorer/WorkoutCache;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v3, v0

    .local v3, "$continuation":Lkotlin/coroutines/Continuation;
    iget-object v4, v3, Lexplorer/WorkoutCache$replace$1;->result:Ljava/lang/Object;

    .local v4, "$result":Ljava/lang/Object;
    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 43
    iget v5, v3, Lexplorer/WorkoutCache$replace$1;->label:I

    const/4 v6, 0x1

    packed-switch v5, :pswitch_data_0

    .end local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v4    # "$result":Ljava/lang/Object;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .restart local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v4    # "$result":Ljava/lang/Object;
    :pswitch_0
    move-object/from16 v2, p0

    .local v2, "this":Lexplorer/WorkoutCache;
    const/4 v0, 0x0

    .local v0, "$i$a$-use-WorkoutCache$replace$result$1":I
    iget-object v5, v3, Lexplorer/WorkoutCache$replace$1;->L$5:Ljava/lang/Object;

    check-cast v5, Ljava/util/zip/ZipOutputStream;

    .local v5, "out":Ljava/util/zip/ZipOutputStream;
    iget-object v7, v3, Lexplorer/WorkoutCache$replace$1;->L$4:Ljava/lang/Object;

    check-cast v7, Ljava/io/Closeable;

    iget-object v8, v3, Lexplorer/WorkoutCache$replace$1;->L$3:Ljava/lang/Object;

    check-cast v8, Ljava/util/LinkedHashSet;

    .local v8, "refs":Ljava/util/LinkedHashSet;
    iget-object v9, v3, Lexplorer/WorkoutCache$replace$1;->L$2:Ljava/lang/Object;

    check-cast v9, Ljava/io/File;

    .local v9, "temp":Ljava/io/File;
    iget-object v10, v3, Lexplorer/WorkoutCache$replace$1;->L$1:Ljava/lang/Object;

    check-cast v10, Ljava/time/LocalDate;

    .local v10, "today":Ljava/time/LocalDate;
    iget-object v11, v3, Lexplorer/WorkoutCache$replace$1;->L$0:Ljava/lang/Object;

    check-cast v11, Ljava/time/YearMonth;

    .local v11, "month":Ljava/time/YearMonth;
    :try_start_0
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto/16 :goto_2

    .line 49
    .end local v0    # "$i$a$-use-WorkoutCache$replace$result$1":I
    .end local v2    # "this":Lexplorer/WorkoutCache;
    .end local v5    # "out":Ljava/util/zip/ZipOutputStream;
    .end local v8    # "refs":Ljava/util/LinkedHashSet;
    .end local v10    # "today":Ljava/time/LocalDate;
    .end local v11    # "month":Ljava/time/YearMonth;
    :catchall_0
    move-exception v0

    move-object v2, v0

    goto/16 :goto_3

    .line 43
    .end local v9    # "temp":Ljava/io/File;
    :pswitch_1
    invoke-static {v4}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move-object/from16 v2, p0

    .restart local v2    # "this":Lexplorer/WorkoutCache;
    move-object/from16 v10, p2

    .restart local v10    # "today":Ljava/time/LocalDate;
    move-object/from16 v11, p1

    .restart local v11    # "month":Ljava/time/YearMonth;
    move-object/from16 v5, p3

    .line 45
    .local v5, "fetch":Lkotlin/jvm/functions/Function2;
    iget-object v7, v2, Lexplorer/WorkoutCache;->directory:Ljava/io/File;

    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    .line 46
    const-string v7, ".tmp"

    iget-object v8, v2, Lexplorer/WorkoutCache;->directory:Ljava/io/File;

    const-string v9, "month"

    invoke-static {v9, v7, v8}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v9

    .line 47
    .restart local v9    # "temp":Ljava/io/File;
    new-instance v7, Ljava/util/LinkedHashSet;

    invoke-direct {v7}, Ljava/util/LinkedHashSet;-><init>()V

    move-object v8, v7

    .line 48
    .restart local v8    # "refs":Ljava/util/LinkedHashSet;
    nop

    .line 49
    :try_start_1
    new-instance v7, Ljava/util/zip/ZipOutputStream;

    new-instance v12, Ljava/io/FileOutputStream;

    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v12, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v12, Ljava/io/OutputStream;

    instance-of v13, v12, Ljava/io/BufferedOutputStream;

    if-eqz v13, :cond_1

    check-cast v12, Ljava/io/BufferedOutputStream;

    goto :goto_1

    :cond_1
    new-instance v13, Ljava/io/BufferedOutputStream;

    const/16 v14, 0x2000

    invoke-direct {v13, v12, v14}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    move-object v12, v13

    :goto_1
    check-cast v12, Ljava/io/OutputStream;

    invoke-direct {v7, v12}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    check-cast v7, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    move-object v12, v7

    check-cast v12, Ljava/util/zip/ZipOutputStream;

    .local v12, "out":Ljava/util/zip/ZipOutputStream;
    const/4 v13, 0x0

    .line 50
    .local v13, "$i$a$-use-WorkoutCache$replace$result$1":I
    invoke-virtual {v12, v6}, Ljava/util/zip/ZipOutputStream;->setLevel(I)V

    .line 58
    new-instance v14, Lexplorer/WorkoutCache$$ExternalSyntheticLambda0;

    invoke-direct {v14, v8, v12}, Lexplorer/WorkoutCache$$ExternalSyntheticLambda0;-><init>(Ljava/util/LinkedHashSet;Ljava/util/zip/ZipOutputStream;)V

    iput-object v11, v3, Lexplorer/WorkoutCache$replace$1;->L$0:Ljava/lang/Object;

    iput-object v10, v3, Lexplorer/WorkoutCache$replace$1;->L$1:Ljava/lang/Object;

    iput-object v9, v3, Lexplorer/WorkoutCache$replace$1;->L$2:Ljava/lang/Object;

    iput-object v8, v3, Lexplorer/WorkoutCache$replace$1;->L$3:Ljava/lang/Object;

    iput-object v7, v3, Lexplorer/WorkoutCache$replace$1;->L$4:Ljava/lang/Object;

    iput-object v12, v3, Lexplorer/WorkoutCache$replace$1;->L$5:Ljava/lang/Object;

    iput v6, v3, Lexplorer/WorkoutCache$replace$1;->label:I

    invoke-interface {v5, v14, v3}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    .end local v5    # "fetch":Lkotlin/jvm/functions/Function2;
    if-ne v14, v0, :cond_2

    .line 43
    .end local v2    # "this":Lexplorer/WorkoutCache;
    return-object v0

    .line 58
    .restart local v2    # "this":Lexplorer/WorkoutCache;
    :cond_2
    move-object v5, v12

    move v0, v13

    .end local v12    # "out":Ljava/util/zip/ZipOutputStream;
    .end local v13    # "$i$a$-use-WorkoutCache$replace$result$1":I
    .restart local v0    # "$i$a$-use-WorkoutCache$replace$result$1":I
    .local v5, "out":Ljava/util/zip/ZipOutputStream;
    :goto_2
    nop

    .line 61
    new-instance v12, Lexplorer/MonthIndex;

    iget-object v13, v2, Lexplorer/WorkoutCache;->zone:Ljava/time/ZoneId;

    invoke-virtual {v13}, Ljava/time/ZoneId;->getId()Ljava/lang/String;

    move-result-object v13

    const-string v14, "getId(...)"

    invoke-static {v13, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object v14

    .end local v10    # "today":Ljava/time/LocalDate;
    const-string v10, "toString(...)"

    invoke-static {v14, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v10, v8

    check-cast v10, Ljava/lang/Iterable;

    invoke-static {v10}, Lkotlin/collections/CollectionsKt;->toList(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v15

    const/16 v17, 0x8

    const/16 v18, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v12 .. v18}, Lexplorer/MonthIndex;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;ZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .end local v8    # "refs":Ljava/util/LinkedHashSet;
    move-object v8, v12

    .line 78
    .local v8, "it":Lexplorer/MonthIndex;
    const/4 v10, 0x0

    .line 61
    .local v10, "$i$a$-also-WorkoutCache$replace$result$1$2":I
    const-string v13, "index"

    invoke-static {v5, v13, v8}, Lexplorer/WorkoutCache;->replace$lambda$8$write(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 49
    .end local v0    # "$i$a$-use-WorkoutCache$replace$result$1":I
    .end local v5    # "out":Ljava/util/zip/ZipOutputStream;
    .end local v8    # "it":Lexplorer/MonthIndex;
    .end local v10    # "$i$a$-also-WorkoutCache$replace$result$1$2":I
    const/4 v0, 0x0

    :try_start_3
    invoke-static {v7, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 63
    .local v12, "result":Lexplorer/MonthIndex;
    invoke-virtual {v9}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-direct {v2, v11}, Lexplorer/WorkoutCache;->file(Ljava/time/YearMonth;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v5

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/nio/file/CopyOption;

    .end local v2    # "this":Lexplorer/WorkoutCache;
    .end local v11    # "month":Ljava/time/YearMonth;
    sget-object v2, Ljava/nio/file/StandardCopyOption;->ATOMIC_MOVE:Ljava/nio/file/StandardCopyOption;

    const/4 v8, 0x0

    aput-object v2, v7, v8

    sget-object v2, Ljava/nio/file/StandardCopyOption;->REPLACE_EXISTING:Ljava/nio/file/StandardCopyOption;

    aput-object v2, v7, v6

    invoke-static {v0, v5, v7}, Ljava/nio/file/Files;->move(Ljava/nio/file/Path;Ljava/nio/file/Path;[Ljava/nio/file/CopyOption;)Ljava/nio/file/Path;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 64
    nop

    .line 65
    .end local v12    # "result":Lexplorer/MonthIndex;
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    .line 64
    .end local v9    # "temp":Ljava/io/File;
    return-object v12

    .line 49
    .end local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v4    # "$result":Ljava/lang/Object;
    .end local p4    # "$completion":Lkotlin/coroutines/Continuation;
    :goto_3
    :try_start_4
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .restart local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v4    # "$result":Ljava/lang/Object;
    .restart local v9    # "temp":Ljava/io/File;
    .restart local p4    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_1
    move-exception v0

    :try_start_5
    invoke-static {v7, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .end local v4    # "$result":Ljava/lang/Object;
    .end local v9    # "temp":Ljava/io/File;
    .end local p4    # "$completion":Lkotlin/coroutines/Continuation;
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 64
    .restart local v3    # "$continuation":Lkotlin/coroutines/Continuation;
    .restart local v4    # "$result":Ljava/lang/Object;
    .restart local v9    # "temp":Ljava/io/File;
    .restart local p4    # "$completion":Lkotlin/coroutines/Continuation;
    :catchall_2
    move-exception v0

    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
