.class public final Lexplorer/Reading;
.super Ljava/lang/Object;
.source "Model.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0015\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B=\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\u0010\u0010\u0014\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000eJ\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000eJ\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000eJ\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003JH\u0010\u0018\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0019J\u0013\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001d\u001a\u00020\u001eH\u00d6\u0001J\t\u0010\u001f\u001a\u00020 H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\u000f\u001a\u0004\u0008\r\u0010\u000eR\u0015\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\u000f\u001a\u0004\u0008\u0010\u0010\u000eR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\u000f\u001a\u0004\u0008\u0011\u0010\u000eR\u0013\u0010\u0008\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u000c\u00a8\u0006!"
    }
    d2 = {
        "Lexplorer/Reading;",
        "",
        "time",
        "Ljava/time/Instant;",
        "value",
        "",
        "low",
        "high",
        "end",
        "<init>",
        "(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/time/Instant;)V",
        "getTime",
        "()Ljava/time/Instant;",
        "getValue",
        "()Ljava/lang/Double;",
        "Ljava/lang/Double;",
        "getLow",
        "getHigh",
        "getEnd",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/time/Instant;)Lexplorer/Reading;",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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

.field private final high:Ljava/lang/Double;

.field private final low:Ljava/lang/Double;

.field private final time:Ljava/time/Instant;

.field private final value:Ljava/lang/Double;


# direct methods
.method public constructor <init>(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/time/Instant;)V
    .locals 1
    .param p1, "time"    # Ljava/time/Instant;
    .param p2, "value"    # Ljava/lang/Double;
    .param p3, "low"    # Ljava/lang/Double;
    .param p4, "high"    # Ljava/lang/Double;
    .param p5, "end"    # Ljava/time/Instant;

    const-string v0, "time"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    iput-object p1, p0, Lexplorer/Reading;->time:Ljava/time/Instant;

    .line 142
    iput-object p2, p0, Lexplorer/Reading;->value:Ljava/lang/Double;

    .line 143
    iput-object p3, p0, Lexplorer/Reading;->low:Ljava/lang/Double;

    .line 144
    iput-object p4, p0, Lexplorer/Reading;->high:Ljava/lang/Double;

    .line 145
    iput-object p5, p0, Lexplorer/Reading;->end:Ljava/time/Instant;

    .line 140
    return-void
.end method

.method public synthetic constructor <init>(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/time/Instant;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 1

    .line 140
    and-int/lit8 p7, p6, 0x4

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    .line 143
    move-object p3, v0

    .line 140
    :cond_0
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_1

    .line 144
    move-object p4, v0

    .line 140
    :cond_1
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_2

    .line 145
    move-object p6, v0

    goto :goto_0

    .line 140
    :cond_2
    move-object p6, p5

    :goto_0
    move-object p5, p4

    move-object p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    invoke-direct/range {p1 .. p6}, Lexplorer/Reading;-><init>(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/time/Instant;)V

    .line 146
    return-void
.end method

.method public static synthetic copy$default(Lexplorer/Reading;Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/time/Instant;ILjava/lang/Object;)Lexplorer/Reading;
    .locals 0

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lexplorer/Reading;->time:Ljava/time/Instant;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lexplorer/Reading;->value:Ljava/lang/Double;

    :cond_1
    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_2

    iget-object p3, p0, Lexplorer/Reading;->low:Ljava/lang/Double;

    :cond_2
    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_3

    iget-object p4, p0, Lexplorer/Reading;->high:Ljava/lang/Double;

    :cond_3
    and-int/lit8 p6, p6, 0x10

    if-eqz p6, :cond_4

    iget-object p5, p0, Lexplorer/Reading;->end:Ljava/time/Instant;

    :cond_4
    move-object p6, p4

    move-object p7, p5

    move-object p4, p2

    move-object p5, p3

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p7}, Lexplorer/Reading;->copy(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/time/Instant;)Lexplorer/Reading;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/time/Instant;
    .locals 1

    iget-object v0, p0, Lexplorer/Reading;->time:Ljava/time/Instant;

    return-object v0
.end method

.method public final component2()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lexplorer/Reading;->value:Ljava/lang/Double;

    return-object v0
.end method

.method public final component3()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lexplorer/Reading;->low:Ljava/lang/Double;

    return-object v0
.end method

.method public final component4()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lexplorer/Reading;->high:Ljava/lang/Double;

    return-object v0
.end method

.method public final component5()Ljava/time/Instant;
    .locals 1

    iget-object v0, p0, Lexplorer/Reading;->end:Ljava/time/Instant;

    return-object v0
.end method

.method public final copy(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/time/Instant;)Lexplorer/Reading;
    .locals 7

    const-string v0, "time"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lexplorer/Reading;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lexplorer/Reading;-><init>(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/time/Instant;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lexplorer/Reading;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lexplorer/Reading;

    iget-object v3, p0, Lexplorer/Reading;->time:Ljava/time/Instant;

    iget-object v4, v1, Lexplorer/Reading;->time:Ljava/time/Instant;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lexplorer/Reading;->value:Ljava/lang/Double;

    iget-object v4, v1, Lexplorer/Reading;->value:Ljava/lang/Double;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lexplorer/Reading;->low:Ljava/lang/Double;

    iget-object v4, v1, Lexplorer/Reading;->low:Ljava/lang/Double;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lexplorer/Reading;->high:Ljava/lang/Double;

    iget-object v4, v1, Lexplorer/Reading;->high:Ljava/lang/Double;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lexplorer/Reading;->end:Ljava/time/Instant;

    iget-object v1, v1, Lexplorer/Reading;->end:Ljava/time/Instant;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getEnd()Ljava/time/Instant;
    .locals 1

    .line 145
    iget-object v0, p0, Lexplorer/Reading;->end:Ljava/time/Instant;

    return-object v0
.end method

.method public final getHigh()Ljava/lang/Double;
    .locals 1

    .line 144
    iget-object v0, p0, Lexplorer/Reading;->high:Ljava/lang/Double;

    return-object v0
.end method

.method public final getLow()Ljava/lang/Double;
    .locals 1

    .line 143
    iget-object v0, p0, Lexplorer/Reading;->low:Ljava/lang/Double;

    return-object v0
.end method

.method public final getTime()Ljava/time/Instant;
    .locals 1

    .line 141
    iget-object v0, p0, Lexplorer/Reading;->time:Ljava/time/Instant;

    return-object v0
.end method

.method public final getValue()Ljava/lang/Double;
    .locals 1

    .line 142
    iget-object v0, p0, Lexplorer/Reading;->value:Ljava/lang/Double;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lexplorer/Reading;->time:Ljava/time/Instant;

    invoke-virtual {v0}, Ljava/time/Instant;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/Reading;->value:Ljava/lang/Double;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lexplorer/Reading;->value:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lexplorer/Reading;->low:Ljava/lang/Double;

    if-nez v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lexplorer/Reading;->low:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/Reading;->high:Ljava/lang/Double;

    if-nez v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lexplorer/Reading;->high:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lexplorer/Reading;->end:Ljava/time/Instant;

    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    iget-object v2, p0, Lexplorer/Reading;->end:Ljava/time/Instant;

    invoke-virtual {v2}, Ljava/time/Instant;->hashCode()I

    move-result v3

    :goto_3
    add-int/2addr v0, v3

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget-object v0, p0, Lexplorer/Reading;->time:Ljava/time/Instant;

    iget-object v1, p0, Lexplorer/Reading;->value:Ljava/lang/Double;

    iget-object v2, p0, Lexplorer/Reading;->low:Ljava/lang/Double;

    iget-object v3, p0, Lexplorer/Reading;->high:Ljava/lang/Double;

    iget-object v4, p0, Lexplorer/Reading;->end:Ljava/time/Instant;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Reading(time="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", value="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", low="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", high="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", end="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
