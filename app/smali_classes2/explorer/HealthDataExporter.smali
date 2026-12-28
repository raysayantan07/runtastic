.class public final Lexplorer/HealthDataExporter;
.super Ljava/lang/Object;
.source "HealthDataExporter.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001e\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000eR\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000f"
    }
    d2 = {
        "Lexplorer/HealthDataExporter;",
        "",
        "<init>",
        "()V",
        "gson",
        "Lcom/google/gson/Gson;",
        "kotlin.jvm.PlatformType",
        "write",
        "",
        "data",
        "Lexplorer/Snapshot;",
        "full",
        "",
        "writer",
        "Ljava/io/Writer;",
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
.field public static final INSTANCE:Lexplorer/HealthDataExporter;

.field private static final gson:Lcom/google/gson/Gson;


# direct methods
.method public static synthetic $r8$lambda$RBYfVPAB-93hDLs4nCexyVF1ROQ(Ljava/time/Instant;Ljava/lang/reflect/Type;Lcom/google/gson/JsonSerializationContext;)Lcom/google/gson/JsonElement;
    .locals 0

    invoke-static {p0, p1, p2}, Lexplorer/HealthDataExporter;->gson$lambda$0(Ljava/time/Instant;Ljava/lang/reflect/Type;Lcom/google/gson/JsonSerializationContext;)Lcom/google/gson/JsonElement;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$fgUvZxdy57iB3USwdJZz_dECX2s(Ljava/time/Duration;Ljava/lang/reflect/Type;Lcom/google/gson/JsonSerializationContext;)Lcom/google/gson/JsonElement;
    .locals 0

    invoke-static {p0, p1, p2}, Lexplorer/HealthDataExporter;->gson$lambda$1(Ljava/time/Duration;Ljava/lang/reflect/Type;Lcom/google/gson/JsonSerializationContext;)Lcom/google/gson/JsonElement;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 3

    new-instance v0, Lexplorer/HealthDataExporter;

    invoke-direct {v0}, Lexplorer/HealthDataExporter;-><init>()V

    sput-object v0, Lexplorer/HealthDataExporter;->INSTANCE:Lexplorer/HealthDataExporter;

    .line 19
    nop

    .line 9
    new-instance v0, Lcom/google/gson/GsonBuilder;

    invoke-direct {v0}, Lcom/google/gson/GsonBuilder;-><init>()V

    .line 10
    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->serializeNulls()Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 12
    const-class v1, Ljava/time/Instant;

    check-cast v1, Ljava/lang/reflect/Type;

    .line 13
    new-instance v2, Lexplorer/HealthDataExporter$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lexplorer/HealthDataExporter$$ExternalSyntheticLambda0;-><init>()V

    .line 11
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 16
    const-class v1, Ljava/time/Duration;

    check-cast v1, Ljava/lang/reflect/Type;

    .line 17
    new-instance v2, Lexplorer/HealthDataExporter$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lexplorer/HealthDataExporter$$ExternalSyntheticLambda1;-><init>()V

    .line 15
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/GsonBuilder;->registerTypeAdapter(Ljava/lang/reflect/Type;Ljava/lang/Object;)Lcom/google/gson/GsonBuilder;

    move-result-object v0

    .line 19
    invoke-virtual {v0}, Lcom/google/gson/GsonBuilder;->create()Lcom/google/gson/Gson;

    move-result-object v0

    sput-object v0, Lexplorer/HealthDataExporter;->gson:Lcom/google/gson/Gson;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final gson$lambda$0(Ljava/time/Instant;Ljava/lang/reflect/Type;Lcom/google/gson/JsonSerializationContext;)Lcom/google/gson/JsonElement;
    .locals 0
    .param p0, "v"    # Ljava/time/Instant;

    .line 13
    new-instance p1, Lcom/google/gson/JsonPrimitive;

    invoke-virtual {p0}, Ljava/time/Instant;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/String;)V

    check-cast p1, Lcom/google/gson/JsonElement;

    return-object p1
.end method

.method private static final gson$lambda$1(Ljava/time/Duration;Ljava/lang/reflect/Type;Lcom/google/gson/JsonSerializationContext;)Lcom/google/gson/JsonElement;
    .locals 0
    .param p0, "v"    # Ljava/time/Duration;

    .line 17
    new-instance p1, Lcom/google/gson/JsonPrimitive;

    invoke-virtual {p0}, Ljava/time/Duration;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/google/gson/JsonPrimitive;-><init>(Ljava/lang/String;)V

    check-cast p1, Lcom/google/gson/JsonElement;

    return-object p1
.end method


# virtual methods
.method public final write(Lexplorer/Snapshot;ZLjava/io/Writer;)V
    .locals 3
    .param p1, "data"    # Lexplorer/Snapshot;
    .param p2, "full"    # Z
    .param p3, "writer"    # Ljava/io/Writer;

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "writer"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    sget-object v0, Lexplorer/HealthDataExporter;->gson:Lcom/google/gson/Gson;

    if-eqz p2, :cond_0

    move-object v1, p1

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lexplorer/ReportsKt;->redacted(Lexplorer/Snapshot;)Lexplorer/Snapshot;

    move-result-object v1

    :goto_0
    move-object v2, p3

    check-cast v2, Ljava/lang/Appendable;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;Ljava/lang/Appendable;)V

    .line 23
    return-void
.end method
