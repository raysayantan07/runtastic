.class public final Lexplorer/Fix;
.super Ljava/lang/Object;
.source "Model.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u000f\n\u0002\u0010\u000b\n\u0002\u0008\n\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0008\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0004\u0008\t\u0010\nJ\u0006\u0010\u0014\u001a\u00020\u0015J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0005H\u00c6\u0003J\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0011J\u0010\u0010\u001a\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0011JD\u0010\u001b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0008\u001a\u0004\u0018\u00010\u0005H\u00c6\u0001\u00a2\u0006\u0002\u0010\u001cJ\u0013\u0010\u001d\u001a\u00020\u00152\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001f\u001a\u00020 H\u00d6\u0001J\t\u0010!\u001a\u00020\"H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\u0012\u001a\u0004\u0008\u0010\u0010\u0011R\u0015\u0010\u0008\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\n\n\u0002\u0010\u0012\u001a\u0004\u0008\u0013\u0010\u0011\u00a8\u0006#"
    }
    d2 = {
        "Lexplorer/Fix;",
        "",
        "time",
        "Ljava/time/Instant;",
        "lat",
        "",
        "lon",
        "altitudeM",
        "accuracyM",
        "<init>",
        "(Ljava/time/Instant;DDLjava/lang/Double;Ljava/lang/Double;)V",
        "getTime",
        "()Ljava/time/Instant;",
        "getLat",
        "()D",
        "getLon",
        "getAltitudeM",
        "()Ljava/lang/Double;",
        "Ljava/lang/Double;",
        "getAccuracyM",
        "valid",
        "",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "(Ljava/time/Instant;DDLjava/lang/Double;Ljava/lang/Double;)Lexplorer/Fix;",
        "equals",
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
.field private final accuracyM:Ljava/lang/Double;

.field private final altitudeM:Ljava/lang/Double;

.field private final lat:D

.field private final lon:D

.field private final time:Ljava/time/Instant;


# direct methods
.method public constructor <init>(Ljava/time/Instant;DDLjava/lang/Double;Ljava/lang/Double;)V
    .locals 1
    .param p1, "time"    # Ljava/time/Instant;
    .param p2, "lat"    # D
    .param p4, "lon"    # D
    .param p6, "altitudeM"    # Ljava/lang/Double;
    .param p7, "accuracyM"    # Ljava/lang/Double;

    const-string v0, "time"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput-object p1, p0, Lexplorer/Fix;->time:Ljava/time/Instant;

    .line 60
    iput-wide p2, p0, Lexplorer/Fix;->lat:D

    .line 61
    iput-wide p4, p0, Lexplorer/Fix;->lon:D

    .line 62
    iput-object p6, p0, Lexplorer/Fix;->altitudeM:Ljava/lang/Double;

    .line 63
    iput-object p7, p0, Lexplorer/Fix;->accuracyM:Ljava/lang/Double;

    .line 58
    return-void
.end method

.method public static synthetic copy$default(Lexplorer/Fix;Ljava/time/Instant;DDLjava/lang/Double;Ljava/lang/Double;ILjava/lang/Object;)Lexplorer/Fix;
    .locals 0

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lexplorer/Fix;->time:Ljava/time/Instant;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-wide p2, p0, Lexplorer/Fix;->lat:D

    :cond_1
    and-int/lit8 p9, p8, 0x4

    if-eqz p9, :cond_2

    iget-wide p4, p0, Lexplorer/Fix;->lon:D

    :cond_2
    and-int/lit8 p9, p8, 0x8

    if-eqz p9, :cond_3

    iget-object p6, p0, Lexplorer/Fix;->altitudeM:Ljava/lang/Double;

    :cond_3
    and-int/lit8 p8, p8, 0x10

    if-eqz p8, :cond_4

    iget-object p7, p0, Lexplorer/Fix;->accuracyM:Ljava/lang/Double;

    :cond_4
    move-object p8, p6

    move-object p9, p7

    move-wide p6, p4

    move-wide p4, p2

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p9}, Lexplorer/Fix;->copy(Ljava/time/Instant;DDLjava/lang/Double;Ljava/lang/Double;)Lexplorer/Fix;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/time/Instant;
    .locals 1

    iget-object v0, p0, Lexplorer/Fix;->time:Ljava/time/Instant;

    return-object v0
.end method

.method public final component2()D
    .locals 2

    iget-wide v0, p0, Lexplorer/Fix;->lat:D

    return-wide v0
.end method

.method public final component3()D
    .locals 2

    iget-wide v0, p0, Lexplorer/Fix;->lon:D

    return-wide v0
.end method

.method public final component4()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lexplorer/Fix;->altitudeM:Ljava/lang/Double;

    return-object v0
.end method

.method public final component5()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lexplorer/Fix;->accuracyM:Ljava/lang/Double;

    return-object v0
.end method

.method public final copy(Ljava/time/Instant;DDLjava/lang/Double;Ljava/lang/Double;)Lexplorer/Fix;
    .locals 9

    const-string v0, "time"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lexplorer/Fix;

    move-object v2, p1

    move-wide v3, p2

    move-wide v5, p4

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lexplorer/Fix;-><init>(Ljava/time/Instant;DDLjava/lang/Double;Ljava/lang/Double;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lexplorer/Fix;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lexplorer/Fix;

    iget-object v3, p0, Lexplorer/Fix;->time:Ljava/time/Instant;

    iget-object v4, v1, Lexplorer/Fix;->time:Ljava/time/Instant;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lexplorer/Fix;->lat:D

    iget-wide v5, v1, Lexplorer/Fix;->lat:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lexplorer/Fix;->lon:D

    iget-wide v5, v1, Lexplorer/Fix;->lon:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lexplorer/Fix;->altitudeM:Ljava/lang/Double;

    iget-object v4, v1, Lexplorer/Fix;->altitudeM:Ljava/lang/Double;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lexplorer/Fix;->accuracyM:Ljava/lang/Double;

    iget-object v1, v1, Lexplorer/Fix;->accuracyM:Ljava/lang/Double;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getAccuracyM()Ljava/lang/Double;
    .locals 1

    .line 63
    iget-object v0, p0, Lexplorer/Fix;->accuracyM:Ljava/lang/Double;

    return-object v0
.end method

.method public final getAltitudeM()Ljava/lang/Double;
    .locals 1

    .line 62
    iget-object v0, p0, Lexplorer/Fix;->altitudeM:Ljava/lang/Double;

    return-object v0
.end method

.method public final getLat()D
    .locals 2

    .line 60
    iget-wide v0, p0, Lexplorer/Fix;->lat:D

    return-wide v0
.end method

.method public final getLon()D
    .locals 2

    .line 61
    iget-wide v0, p0, Lexplorer/Fix;->lon:D

    return-wide v0
.end method

.method public final getTime()Ljava/time/Instant;
    .locals 1

    .line 59
    iget-object v0, p0, Lexplorer/Fix;->time:Ljava/time/Instant;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lexplorer/Fix;->time:Ljava/time/Instant;

    invoke-virtual {v0}, Ljava/time/Instant;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lexplorer/Fix;->lat:D

    invoke-static {v2, v3}, Ljava/lang/Double;->hashCode(D)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lexplorer/Fix;->lon:D

    invoke-static {v2, v3}, Ljava/lang/Double;->hashCode(D)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/Fix;->altitudeM:Ljava/lang/Double;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lexplorer/Fix;->altitudeM:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lexplorer/Fix;->accuracyM:Ljava/lang/Double;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lexplorer/Fix;->accuracyM:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_1
    add-int/2addr v0, v3

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lexplorer/Fix;->time:Ljava/time/Instant;

    iget-wide v1, p0, Lexplorer/Fix;->lat:D

    iget-wide v3, p0, Lexplorer/Fix;->lon:D

    iget-object v5, p0, Lexplorer/Fix;->altitudeM:Ljava/lang/Double;

    iget-object v6, p0, Lexplorer/Fix;->accuracyM:Ljava/lang/Double;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Fix(time="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", lat="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", lon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", altitudeM="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", accuracyM="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final valid()Z
    .locals 7

    .line 65
    iget-wide v0, p0, Lexplorer/Fix;->lat:D

    const-wide v2, -0x3fa9800000000000L    # -90.0

    cmpg-double v2, v2, v0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gtz v2, :cond_0

    const-wide v5, 0x4056800000000000L    # 90.0

    cmpg-double v0, v0, v5

    if-gtz v0, :cond_0

    move v0, v3

    goto :goto_0

    :cond_0
    move v0, v4

    :goto_0
    if-eqz v0, :cond_2

    iget-wide v0, p0, Lexplorer/Fix;->lon:D

    const-wide v5, -0x3f99800000000000L    # -180.0

    cmpg-double v2, v5, v0

    if-gtz v2, :cond_1

    const-wide v5, 0x4066800000000000L    # 180.0

    cmpg-double v0, v0, v5

    if-gtz v0, :cond_1

    move v0, v3

    goto :goto_1

    :cond_1
    move v0, v4

    :goto_1
    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    move v3, v4

    :goto_2
    return v3
.end method
