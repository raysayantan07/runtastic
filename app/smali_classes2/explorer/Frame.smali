.class public final Lexplorer/Frame;
.super Ljava/lang/Object;
.source "Runner.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0010\n\u0002\u0010\u0014\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001B/\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\u0010\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0003H\u0002J\u000e\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0003J\u0011\u0010\u0011\u001a\u00020\u00002\u0006\u0010\u0012\u001a\u00020\u0000H\u0086\u0002J\u0006\u0010\u0013\u001a\u00020\u0014J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J1\u0010\u0019\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\u0008\u0010\u001c\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001d\u001a\u00020\u001eH\u00d6\u0001J\t\u0010\u001f\u001a\u00020 H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\n\u00a8\u0006!"
    }
    d2 = {
        "Lexplorer/Frame;",
        "",
        "x",
        "Lexplorer/Vector3;",
        "y",
        "z",
        "p",
        "<init>",
        "(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;)V",
        "getX",
        "()Lexplorer/Vector3;",
        "getY",
        "getZ",
        "getP",
        "dir",
        "v",
        "at",
        "times",
        "b",
        "matrix",
        "",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final p:Lexplorer/Vector3;

.field private final x:Lexplorer/Vector3;

.field private final y:Lexplorer/Vector3;

.field private final z:Lexplorer/Vector3;


# direct methods
.method public constructor <init>()V
    .locals 7

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lexplorer/Frame;-><init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;)V
    .locals 1
    .param p1, "x"    # Lexplorer/Vector3;
    .param p2, "y"    # Lexplorer/Vector3;
    .param p3, "z"    # Lexplorer/Vector3;
    .param p4, "p"    # Lexplorer/Vector3;

    const-string v0, "x"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "y"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "z"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "p"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p1, p0, Lexplorer/Frame;->x:Lexplorer/Vector3;

    .line 30
    iput-object p2, p0, Lexplorer/Frame;->y:Lexplorer/Vector3;

    .line 31
    iput-object p3, p0, Lexplorer/Frame;->z:Lexplorer/Vector3;

    .line 32
    iput-object p4, p0, Lexplorer/Frame;->p:Lexplorer/Vector3;

    .line 28
    return-void
.end method

.method public synthetic constructor <init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    .line 28
    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    .line 29
    invoke-static {}, Lexplorer/RunnerKt;->access$getX$p()Lexplorer/Vector3;

    move-result-object p1

    .line 28
    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    .line 30
    invoke-static {}, Lexplorer/RunnerKt;->access$getY$p()Lexplorer/Vector3;

    move-result-object p2

    .line 28
    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    .line 31
    invoke-static {}, Lexplorer/RunnerKt;->access$getZ$p()Lexplorer/Vector3;

    move-result-object p3

    .line 28
    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    .line 32
    invoke-static {}, Lexplorer/RunnerKt;->access$getZero$p()Lexplorer/Vector3;

    move-result-object p4

    .line 28
    :cond_3
    invoke-direct {p0, p1, p2, p3, p4}, Lexplorer/Frame;-><init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;)V

    .line 33
    return-void
.end method

.method public static synthetic copy$default(Lexplorer/Frame;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;ILjava/lang/Object;)Lexplorer/Frame;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lexplorer/Frame;->x:Lexplorer/Vector3;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-object p2, p0, Lexplorer/Frame;->y:Lexplorer/Vector3;

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lexplorer/Frame;->z:Lexplorer/Vector3;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lexplorer/Frame;->p:Lexplorer/Vector3;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lexplorer/Frame;->copy(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;)Lexplorer/Frame;

    move-result-object p0

    return-object p0
.end method

.method private final dir(Lexplorer/Vector3;)Lexplorer/Vector3;
    .locals 4
    .param p1, "v"    # Lexplorer/Vector3;

    .line 34
    iget-object v0, p0, Lexplorer/Frame;->x:Lexplorer/Vector3;

    invoke-virtual {p1}, Lexplorer/Vector3;->getX()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v0

    iget-object v1, p0, Lexplorer/Frame;->y:Lexplorer/Vector3;

    invoke-virtual {p1}, Lexplorer/Vector3;->getY()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v1

    invoke-virtual {v0, v1}, Lexplorer/Vector3;->plus(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v0

    iget-object v1, p0, Lexplorer/Frame;->z:Lexplorer/Vector3;

    invoke-virtual {p1}, Lexplorer/Vector3;->getZ()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v1

    invoke-virtual {v0, v1}, Lexplorer/Vector3;->plus(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final at(Lexplorer/Vector3;)Lexplorer/Vector3;
    .locals 2
    .param p1, "v"    # Lexplorer/Vector3;

    const-string v0, "v"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 36
    invoke-direct {p0, p1}, Lexplorer/Frame;->dir(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v0

    iget-object v1, p0, Lexplorer/Frame;->p:Lexplorer/Vector3;

    invoke-virtual {v0, v1}, Lexplorer/Vector3;->plus(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v0

    return-object v0
.end method

.method public final component1()Lexplorer/Vector3;
    .locals 1

    iget-object v0, p0, Lexplorer/Frame;->x:Lexplorer/Vector3;

    return-object v0
.end method

.method public final component2()Lexplorer/Vector3;
    .locals 1

    iget-object v0, p0, Lexplorer/Frame;->y:Lexplorer/Vector3;

    return-object v0
.end method

.method public final component3()Lexplorer/Vector3;
    .locals 1

    iget-object v0, p0, Lexplorer/Frame;->z:Lexplorer/Vector3;

    return-object v0
.end method

.method public final component4()Lexplorer/Vector3;
    .locals 1

    iget-object v0, p0, Lexplorer/Frame;->p:Lexplorer/Vector3;

    return-object v0
.end method

.method public final copy(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;)Lexplorer/Frame;
    .locals 1

    const-string v0, "x"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "y"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "z"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "p"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lexplorer/Frame;

    invoke-direct {v0, p1, p2, p3, p4}, Lexplorer/Frame;-><init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lexplorer/Frame;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lexplorer/Frame;

    iget-object v3, p0, Lexplorer/Frame;->x:Lexplorer/Vector3;

    iget-object v4, v1, Lexplorer/Frame;->x:Lexplorer/Vector3;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lexplorer/Frame;->y:Lexplorer/Vector3;

    iget-object v4, v1, Lexplorer/Frame;->y:Lexplorer/Vector3;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lexplorer/Frame;->z:Lexplorer/Vector3;

    iget-object v4, v1, Lexplorer/Frame;->z:Lexplorer/Vector3;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lexplorer/Frame;->p:Lexplorer/Vector3;

    iget-object v1, v1, Lexplorer/Frame;->p:Lexplorer/Vector3;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getP()Lexplorer/Vector3;
    .locals 1

    .line 32
    iget-object v0, p0, Lexplorer/Frame;->p:Lexplorer/Vector3;

    return-object v0
.end method

.method public final getX()Lexplorer/Vector3;
    .locals 1

    .line 29
    iget-object v0, p0, Lexplorer/Frame;->x:Lexplorer/Vector3;

    return-object v0
.end method

.method public final getY()Lexplorer/Vector3;
    .locals 1

    .line 30
    iget-object v0, p0, Lexplorer/Frame;->y:Lexplorer/Vector3;

    return-object v0
.end method

.method public final getZ()Lexplorer/Vector3;
    .locals 1

    .line 31
    iget-object v0, p0, Lexplorer/Frame;->z:Lexplorer/Vector3;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lexplorer/Frame;->x:Lexplorer/Vector3;

    invoke-virtual {v0}, Lexplorer/Vector3;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/Frame;->y:Lexplorer/Vector3;

    invoke-virtual {v2}, Lexplorer/Vector3;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lexplorer/Frame;->z:Lexplorer/Vector3;

    invoke-virtual {v2}, Lexplorer/Vector3;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/Frame;->p:Lexplorer/Vector3;

    invoke-virtual {v2}, Lexplorer/Vector3;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public final matrix()[F
    .locals 14

    .line 42
    iget-object v0, p0, Lexplorer/Frame;->x:Lexplorer/Vector3;

    invoke-virtual {v0}, Lexplorer/Vector3;->getX()D

    move-result-wide v0

    double-to-float v0, v0

    .line 43
    iget-object v1, p0, Lexplorer/Frame;->x:Lexplorer/Vector3;

    invoke-virtual {v1}, Lexplorer/Vector3;->getY()D

    move-result-wide v1

    double-to-float v1, v1

    .line 42
    nop

    .line 44
    iget-object v2, p0, Lexplorer/Frame;->x:Lexplorer/Vector3;

    invoke-virtual {v2}, Lexplorer/Vector3;->getZ()D

    move-result-wide v2

    double-to-float v2, v2

    .line 42
    nop

    .line 45
    nop

    .line 42
    nop

    .line 46
    iget-object v3, p0, Lexplorer/Frame;->y:Lexplorer/Vector3;

    invoke-virtual {v3}, Lexplorer/Vector3;->getX()D

    move-result-wide v3

    double-to-float v3, v3

    .line 42
    nop

    .line 47
    iget-object v4, p0, Lexplorer/Frame;->y:Lexplorer/Vector3;

    invoke-virtual {v4}, Lexplorer/Vector3;->getY()D

    move-result-wide v4

    double-to-float v4, v4

    .line 42
    nop

    .line 48
    iget-object v5, p0, Lexplorer/Frame;->y:Lexplorer/Vector3;

    invoke-virtual {v5}, Lexplorer/Vector3;->getZ()D

    move-result-wide v5

    double-to-float v5, v5

    .line 42
    nop

    .line 49
    nop

    .line 42
    nop

    .line 50
    iget-object v6, p0, Lexplorer/Frame;->z:Lexplorer/Vector3;

    invoke-virtual {v6}, Lexplorer/Vector3;->getX()D

    move-result-wide v6

    double-to-float v6, v6

    .line 42
    nop

    .line 51
    iget-object v7, p0, Lexplorer/Frame;->z:Lexplorer/Vector3;

    invoke-virtual {v7}, Lexplorer/Vector3;->getY()D

    move-result-wide v7

    double-to-float v7, v7

    .line 42
    nop

    .line 52
    iget-object v8, p0, Lexplorer/Frame;->z:Lexplorer/Vector3;

    invoke-virtual {v8}, Lexplorer/Vector3;->getZ()D

    move-result-wide v8

    double-to-float v8, v8

    .line 42
    nop

    .line 53
    nop

    .line 42
    nop

    .line 54
    iget-object v9, p0, Lexplorer/Frame;->p:Lexplorer/Vector3;

    invoke-virtual {v9}, Lexplorer/Vector3;->getX()D

    move-result-wide v9

    double-to-float v9, v9

    .line 42
    nop

    .line 55
    iget-object v10, p0, Lexplorer/Frame;->p:Lexplorer/Vector3;

    invoke-virtual {v10}, Lexplorer/Vector3;->getY()D

    move-result-wide v10

    double-to-float v10, v10

    .line 42
    nop

    .line 56
    iget-object v11, p0, Lexplorer/Frame;->p:Lexplorer/Vector3;

    invoke-virtual {v11}, Lexplorer/Vector3;->getZ()D

    move-result-wide v11

    double-to-float v11, v11

    .line 42
    nop

    .line 57
    const/16 v12, 0x10

    new-array v12, v12, [F

    const/4 v13, 0x0

    aput v0, v12, v13

    const/4 v0, 0x1

    aput v1, v12, v0

    const/4 v0, 0x2

    aput v2, v12, v0

    const/4 v0, 0x3

    const/4 v1, 0x0

    aput v1, v12, v0

    const/4 v0, 0x4

    aput v3, v12, v0

    const/4 v0, 0x5

    aput v4, v12, v0

    const/4 v0, 0x6

    aput v5, v12, v0

    const/4 v0, 0x7

    aput v1, v12, v0

    const/16 v0, 0x8

    aput v6, v12, v0

    const/16 v0, 0x9

    aput v7, v12, v0

    const/16 v0, 0xa

    aput v8, v12, v0

    const/16 v0, 0xb

    aput v1, v12, v0

    const/16 v0, 0xc

    aput v9, v12, v0

    const/16 v0, 0xd

    aput v10, v12, v0

    const/16 v0, 0xe

    aput v11, v12, v0

    const/high16 v0, 0x3f800000    # 1.0f

    const/16 v1, 0xf

    aput v0, v12, v1

    .line 42
    nop

    .line 58
    return-object v12
.end method

.method public final times(Lexplorer/Frame;)Lexplorer/Frame;
    .locals 5
    .param p1, "b"    # Lexplorer/Frame;

    const-string v0, "b"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 38
    new-instance v0, Lexplorer/Frame;

    iget-object v1, p1, Lexplorer/Frame;->x:Lexplorer/Vector3;

    invoke-direct {p0, v1}, Lexplorer/Frame;->dir(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v1

    iget-object v2, p1, Lexplorer/Frame;->y:Lexplorer/Vector3;

    invoke-direct {p0, v2}, Lexplorer/Frame;->dir(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v2

    iget-object v3, p1, Lexplorer/Frame;->z:Lexplorer/Vector3;

    invoke-direct {p0, v3}, Lexplorer/Frame;->dir(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v3

    iget-object v4, p1, Lexplorer/Frame;->p:Lexplorer/Vector3;

    invoke-virtual {p0, v4}, Lexplorer/Frame;->at(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v4

    invoke-direct {v0, v1, v2, v3, v4}, Lexplorer/Frame;-><init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lexplorer/Frame;->x:Lexplorer/Vector3;

    iget-object v1, p0, Lexplorer/Frame;->y:Lexplorer/Vector3;

    iget-object v2, p0, Lexplorer/Frame;->z:Lexplorer/Vector3;

    iget-object v3, p0, Lexplorer/Frame;->p:Lexplorer/Vector3;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Frame(x="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", y="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", z="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", p="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
