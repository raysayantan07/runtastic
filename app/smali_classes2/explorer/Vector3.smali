.class public final Lexplorer/Vector3;
.super Ljava/lang/Object;
.source "Runner.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\u0018\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\u0011\u0010\u000c\u001a\u00020\u00002\u0006\u0010\r\u001a\u00020\u0000H\u0086\u0002J\u0011\u0010\u000e\u001a\u00020\u00002\u0006\u0010\r\u001a\u00020\u0000H\u0086\u0002J\u0011\u0010\u000f\u001a\u00020\u00002\u0006\u0010\u0010\u001a\u00020\u0003H\u0086\u0002J\u000e\u0010\u0011\u001a\u00020\u00032\u0006\u0010\r\u001a\u00020\u0000J\u000e\u0010\u0012\u001a\u00020\u00002\u0006\u0010\r\u001a\u00020\u0000J\u0006\u0010\u0013\u001a\u00020\u0003J\u0006\u0010\u0014\u001a\u00020\u0000J\u0016\u0010\u0015\u001a\u00020\u00002\u0006\u0010\r\u001a\u00020\u00002\u0006\u0010\u0016\u001a\u00020\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\'\u0010\u001a\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\u001fH\u00d6\u0001J\t\u0010 \u001a\u00020!H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\tR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\t\u00a8\u0006\""
    }
    d2 = {
        "Lexplorer/Vector3;",
        "",
        "x",
        "",
        "y",
        "z",
        "<init>",
        "(DDD)V",
        "getX",
        "()D",
        "getY",
        "getZ",
        "plus",
        "b",
        "minus",
        "times",
        "k",
        "dot",
        "cross",
        "length",
        "unit",
        "mix",
        "t",
        "component1",
        "component2",
        "component3",
        "copy",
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
.field private final x:D

.field private final y:D

.field private final z:D


# direct methods
.method public constructor <init>(DDD)V
    .locals 0
    .param p1, "x"    # D
    .param p3, "y"    # D
    .param p5, "z"    # D

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lexplorer/Vector3;->x:D

    iput-wide p3, p0, Lexplorer/Vector3;->y:D

    iput-wide p5, p0, Lexplorer/Vector3;->z:D

    return-void
.end method

.method public static synthetic copy$default(Lexplorer/Vector3;DDDILjava/lang/Object;)Lexplorer/Vector3;
    .locals 7

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-wide p1, p0, Lexplorer/Vector3;->x:D

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p7, 0x2

    if-eqz p1, :cond_1

    iget-wide p3, p0, Lexplorer/Vector3;->y:D

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p7, 0x4

    if-eqz p1, :cond_2

    iget-wide p5, p0, Lexplorer/Vector3;->z:D

    :cond_2
    move-object v0, p0

    move-wide v5, p5

    invoke-virtual/range {v0 .. v6}, Lexplorer/Vector3;->copy(DDD)Lexplorer/Vector3;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()D
    .locals 2

    iget-wide v0, p0, Lexplorer/Vector3;->x:D

    return-wide v0
.end method

.method public final component2()D
    .locals 2

    iget-wide v0, p0, Lexplorer/Vector3;->y:D

    return-wide v0
.end method

.method public final component3()D
    .locals 2

    iget-wide v0, p0, Lexplorer/Vector3;->z:D

    return-wide v0
.end method

.method public final copy(DDD)Lexplorer/Vector3;
    .locals 7

    new-instance v0, Lexplorer/Vector3;

    move-wide v1, p1

    move-wide v3, p3

    move-wide v5, p5

    invoke-direct/range {v0 .. v6}, Lexplorer/Vector3;-><init>(DDD)V

    return-object v0
.end method

.method public final cross(Lexplorer/Vector3;)Lexplorer/Vector3;
    .locals 12
    .param p1, "b"    # Lexplorer/Vector3;

    const-string v0, "b"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    new-instance v1, Lexplorer/Vector3;

    iget-wide v2, p0, Lexplorer/Vector3;->y:D

    iget-wide v4, p1, Lexplorer/Vector3;->z:D

    mul-double/2addr v2, v4

    iget-wide v4, p0, Lexplorer/Vector3;->z:D

    iget-wide v6, p1, Lexplorer/Vector3;->y:D

    mul-double/2addr v4, v6

    sub-double/2addr v2, v4

    iget-wide v4, p0, Lexplorer/Vector3;->z:D

    iget-wide v6, p1, Lexplorer/Vector3;->x:D

    mul-double/2addr v4, v6

    iget-wide v6, p0, Lexplorer/Vector3;->x:D

    iget-wide v8, p1, Lexplorer/Vector3;->z:D

    mul-double/2addr v6, v8

    sub-double/2addr v4, v6

    iget-wide v6, p0, Lexplorer/Vector3;->x:D

    iget-wide v8, p1, Lexplorer/Vector3;->y:D

    mul-double/2addr v6, v8

    iget-wide v8, p0, Lexplorer/Vector3;->y:D

    iget-wide v10, p1, Lexplorer/Vector3;->x:D

    mul-double/2addr v8, v10

    sub-double/2addr v6, v8

    invoke-direct/range {v1 .. v7}, Lexplorer/Vector3;-><init>(DDD)V

    return-object v1
.end method

.method public final dot(Lexplorer/Vector3;)D
    .locals 6
    .param p1, "b"    # Lexplorer/Vector3;

    const-string v0, "b"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    iget-wide v0, p0, Lexplorer/Vector3;->x:D

    iget-wide v2, p1, Lexplorer/Vector3;->x:D

    mul-double/2addr v0, v2

    iget-wide v2, p0, Lexplorer/Vector3;->y:D

    iget-wide v4, p1, Lexplorer/Vector3;->y:D

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    iget-wide v2, p0, Lexplorer/Vector3;->z:D

    iget-wide v4, p1, Lexplorer/Vector3;->z:D

    mul-double/2addr v2, v4

    add-double/2addr v0, v2

    return-wide v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lexplorer/Vector3;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lexplorer/Vector3;

    iget-wide v3, p0, Lexplorer/Vector3;->x:D

    iget-wide v5, v1, Lexplorer/Vector3;->x:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lexplorer/Vector3;->y:D

    iget-wide v5, v1, Lexplorer/Vector3;->y:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v3

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lexplorer/Vector3;->z:D

    iget-wide v5, v1, Lexplorer/Vector3;->z:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getX()D
    .locals 2

    .line 5
    iget-wide v0, p0, Lexplorer/Vector3;->x:D

    return-wide v0
.end method

.method public final getY()D
    .locals 2

    .line 5
    iget-wide v0, p0, Lexplorer/Vector3;->y:D

    return-wide v0
.end method

.method public final getZ()D
    .locals 2

    .line 5
    iget-wide v0, p0, Lexplorer/Vector3;->z:D

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lexplorer/Vector3;->x:D

    invoke-static {v0, v1}, Ljava/lang/Double;->hashCode(D)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lexplorer/Vector3;->y:D

    invoke-static {v2, v3}, Ljava/lang/Double;->hashCode(D)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lexplorer/Vector3;->z:D

    invoke-static {v2, v3}, Ljava/lang/Double;->hashCode(D)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public final length()D
    .locals 2

    .line 16
    invoke-virtual {p0, p0}, Lexplorer/Vector3;->dot(Lexplorer/Vector3;)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public final minus(Lexplorer/Vector3;)Lexplorer/Vector3;
    .locals 10
    .param p1, "b"    # Lexplorer/Vector3;

    const-string v0, "b"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    new-instance v1, Lexplorer/Vector3;

    iget-wide v2, p0, Lexplorer/Vector3;->x:D

    iget-wide v4, p1, Lexplorer/Vector3;->x:D

    sub-double/2addr v2, v4

    iget-wide v4, p0, Lexplorer/Vector3;->y:D

    iget-wide v6, p1, Lexplorer/Vector3;->y:D

    sub-double/2addr v4, v6

    iget-wide v6, p0, Lexplorer/Vector3;->z:D

    iget-wide v8, p1, Lexplorer/Vector3;->z:D

    sub-double/2addr v6, v8

    invoke-direct/range {v1 .. v7}, Lexplorer/Vector3;-><init>(DDD)V

    return-object v1
.end method

.method public final mix(Lexplorer/Vector3;D)Lexplorer/Vector3;
    .locals 1
    .param p1, "b"    # Lexplorer/Vector3;
    .param p2, "t"    # D

    const-string v0, "b"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    invoke-virtual {p1, p0}, Lexplorer/Vector3;->minus(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v0

    invoke-virtual {p0, v0}, Lexplorer/Vector3;->plus(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v0

    return-object v0
.end method

.method public final plus(Lexplorer/Vector3;)Lexplorer/Vector3;
    .locals 10
    .param p1, "b"    # Lexplorer/Vector3;

    const-string v0, "b"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    new-instance v1, Lexplorer/Vector3;

    iget-wide v2, p0, Lexplorer/Vector3;->x:D

    iget-wide v4, p1, Lexplorer/Vector3;->x:D

    add-double/2addr v2, v4

    iget-wide v4, p0, Lexplorer/Vector3;->y:D

    iget-wide v6, p1, Lexplorer/Vector3;->y:D

    add-double/2addr v4, v6

    iget-wide v6, p0, Lexplorer/Vector3;->z:D

    iget-wide v8, p1, Lexplorer/Vector3;->z:D

    add-double/2addr v6, v8

    invoke-direct/range {v1 .. v7}, Lexplorer/Vector3;-><init>(DDD)V

    return-object v1
.end method

.method public final times(D)Lexplorer/Vector3;
    .locals 7
    .param p1, "k"    # D

    .line 10
    new-instance v0, Lexplorer/Vector3;

    iget-wide v1, p0, Lexplorer/Vector3;->x:D

    mul-double/2addr v1, p1

    iget-wide v3, p0, Lexplorer/Vector3;->y:D

    mul-double/2addr v3, p1

    iget-wide v5, p0, Lexplorer/Vector3;->z:D

    mul-double/2addr v5, p1

    invoke-direct/range {v0 .. v6}, Lexplorer/Vector3;-><init>(DDD)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-wide v0, p0, Lexplorer/Vector3;->x:D

    iget-wide v2, p0, Lexplorer/Vector3;->y:D

    iget-wide v4, p0, Lexplorer/Vector3;->z:D

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Vector3(x="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", z="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final unit()Lexplorer/Vector3;
    .locals 6

    .line 18
    const/4 v0, 0x1

    int-to-double v0, v0

    invoke-virtual {p0}, Lexplorer/Vector3;->length()D

    move-result-wide v2

    const-wide v4, 0x3e112e0be826d695L    # 1.0E-9

    invoke-static {v2, v3, v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(DD)D

    move-result-wide v2

    div-double/2addr v0, v2

    invoke-virtual {p0, v0, v1}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v0

    return-object v0
.end method
