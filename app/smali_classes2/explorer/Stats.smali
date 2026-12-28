.class public final Lexplorer/Stats;
.super Ljava/lang/Object;
.source "Model.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0006\n\u0002\u0008#\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001Be\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u0012\u0008\u0010\t\u001a\u0004\u0018\u00010\u0008\u0012\u0008\u0010\n\u001a\u0004\u0018\u00010\u0008\u0012\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0008\u0012\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0008\u0012\u0006\u0010\r\u001a\u00020\u0003\u0012\u0006\u0010\u000e\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u000f\u0010\u0010J\t\u0010\u001f\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u000b\u0010!\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\u0010\u0010\"\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0017J\u0010\u0010#\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0017J\u0010\u0010$\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0017J\u0010\u0010%\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0017J\u0010\u0010&\u001a\u0004\u0018\u00010\u0008H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0017J\t\u0010\'\u001a\u00020\u0003H\u00c6\u0003J\t\u0010(\u001a\u00020\u0003H\u00c6\u0003J\u0080\u0001\u0010)\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00052\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u00082\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\u00082\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u00082\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u00082\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\u00082\u0008\u0008\u0002\u0010\r\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u000e\u001a\u00020\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010*J\u0013\u0010+\u001a\u00020,2\u0008\u0010-\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010.\u001a\u00020\u0003H\u00d6\u0001J\t\u0010/\u001a\u000200H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0014R\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\n\n\u0002\u0010\u0018\u001a\u0004\u0008\u0016\u0010\u0017R\u0015\u0010\t\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\n\n\u0002\u0010\u0018\u001a\u0004\u0008\u0019\u0010\u0017R\u0015\u0010\n\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\n\n\u0002\u0010\u0018\u001a\u0004\u0008\u001a\u0010\u0017R\u0015\u0010\u000b\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\n\n\u0002\u0010\u0018\u001a\u0004\u0008\u001b\u0010\u0017R\u0015\u0010\u000c\u001a\u0004\u0018\u00010\u0008\u00a2\u0006\n\n\u0002\u0010\u0018\u001a\u0004\u0008\u001c\u0010\u0017R\u0011\u0010\r\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001d\u0010\u0012R\u0011\u0010\u000e\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001e\u0010\u0012\u00a8\u00061"
    }
    d2 = {
        "Lexplorer/Stats;",
        "",
        "count",
        "",
        "first",
        "Ljava/time/Instant;",
        "last",
        "spanSec",
        "",
        "minSec",
        "maxSec",
        "averageSec",
        "medianSec",
        "gapsOver5s",
        "duplicates",
        "<init>",
        "(ILjava/time/Instant;Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;II)V",
        "getCount",
        "()I",
        "getFirst",
        "()Ljava/time/Instant;",
        "getLast",
        "getSpanSec",
        "()Ljava/lang/Double;",
        "Ljava/lang/Double;",
        "getMinSec",
        "getMaxSec",
        "getAverageSec",
        "getMedianSec",
        "getGapsOver5s",
        "getDuplicates",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "component10",
        "copy",
        "(ILjava/time/Instant;Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;II)Lexplorer/Stats;",
        "equals",
        "",
        "other",
        "hashCode",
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
.field private final averageSec:Ljava/lang/Double;

.field private final count:I

.field private final duplicates:I

.field private final first:Ljava/time/Instant;

.field private final gapsOver5s:I

.field private final last:Ljava/time/Instant;

.field private final maxSec:Ljava/lang/Double;

.field private final medianSec:Ljava/lang/Double;

.field private final minSec:Ljava/lang/Double;

.field private final spanSec:Ljava/lang/Double;


# direct methods
.method public constructor <init>(ILjava/time/Instant;Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;II)V
    .locals 0
    .param p1, "count"    # I
    .param p2, "first"    # Ljava/time/Instant;
    .param p3, "last"    # Ljava/time/Instant;
    .param p4, "spanSec"    # Ljava/lang/Double;
    .param p5, "minSec"    # Ljava/lang/Double;
    .param p6, "maxSec"    # Ljava/lang/Double;
    .param p7, "averageSec"    # Ljava/lang/Double;
    .param p8, "medianSec"    # Ljava/lang/Double;
    .param p9, "gapsOver5s"    # I
    .param p10, "duplicates"    # I

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 159
    iput p1, p0, Lexplorer/Stats;->count:I

    .line 160
    iput-object p2, p0, Lexplorer/Stats;->first:Ljava/time/Instant;

    .line 161
    iput-object p3, p0, Lexplorer/Stats;->last:Ljava/time/Instant;

    .line 162
    iput-object p4, p0, Lexplorer/Stats;->spanSec:Ljava/lang/Double;

    .line 163
    iput-object p5, p0, Lexplorer/Stats;->minSec:Ljava/lang/Double;

    .line 164
    iput-object p6, p0, Lexplorer/Stats;->maxSec:Ljava/lang/Double;

    .line 165
    iput-object p7, p0, Lexplorer/Stats;->averageSec:Ljava/lang/Double;

    .line 166
    iput-object p8, p0, Lexplorer/Stats;->medianSec:Ljava/lang/Double;

    .line 167
    iput p9, p0, Lexplorer/Stats;->gapsOver5s:I

    .line 168
    iput p10, p0, Lexplorer/Stats;->duplicates:I

    .line 158
    return-void
.end method

.method public static synthetic copy$default(Lexplorer/Stats;ILjava/time/Instant;Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;IIILjava/lang/Object;)Lexplorer/Stats;
    .locals 0

    and-int/lit8 p12, p11, 0x1

    if-eqz p12, :cond_0

    iget p1, p0, Lexplorer/Stats;->count:I

    :cond_0
    and-int/lit8 p12, p11, 0x2

    if-eqz p12, :cond_1

    iget-object p2, p0, Lexplorer/Stats;->first:Ljava/time/Instant;

    :cond_1
    and-int/lit8 p12, p11, 0x4

    if-eqz p12, :cond_2

    iget-object p3, p0, Lexplorer/Stats;->last:Ljava/time/Instant;

    :cond_2
    and-int/lit8 p12, p11, 0x8

    if-eqz p12, :cond_3

    iget-object p4, p0, Lexplorer/Stats;->spanSec:Ljava/lang/Double;

    :cond_3
    and-int/lit8 p12, p11, 0x10

    if-eqz p12, :cond_4

    iget-object p5, p0, Lexplorer/Stats;->minSec:Ljava/lang/Double;

    :cond_4
    and-int/lit8 p12, p11, 0x20

    if-eqz p12, :cond_5

    iget-object p6, p0, Lexplorer/Stats;->maxSec:Ljava/lang/Double;

    :cond_5
    and-int/lit8 p12, p11, 0x40

    if-eqz p12, :cond_6

    iget-object p7, p0, Lexplorer/Stats;->averageSec:Ljava/lang/Double;

    :cond_6
    and-int/lit16 p12, p11, 0x80

    if-eqz p12, :cond_7

    iget-object p8, p0, Lexplorer/Stats;->medianSec:Ljava/lang/Double;

    :cond_7
    and-int/lit16 p12, p11, 0x100

    if-eqz p12, :cond_8

    iget p9, p0, Lexplorer/Stats;->gapsOver5s:I

    :cond_8
    and-int/lit16 p11, p11, 0x200

    if-eqz p11, :cond_9

    iget p10, p0, Lexplorer/Stats;->duplicates:I

    :cond_9
    move p11, p9

    move p12, p10

    move-object p9, p7

    move-object p10, p8

    move-object p7, p5

    move-object p8, p6

    move-object p5, p3

    move-object p6, p4

    move p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p12}, Lexplorer/Stats;->copy(ILjava/time/Instant;Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;II)Lexplorer/Stats;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lexplorer/Stats;->count:I

    return v0
.end method

.method public final component10()I
    .locals 1

    iget v0, p0, Lexplorer/Stats;->duplicates:I

    return v0
.end method

.method public final component2()Ljava/time/Instant;
    .locals 1

    iget-object v0, p0, Lexplorer/Stats;->first:Ljava/time/Instant;

    return-object v0
.end method

.method public final component3()Ljava/time/Instant;
    .locals 1

    iget-object v0, p0, Lexplorer/Stats;->last:Ljava/time/Instant;

    return-object v0
.end method

.method public final component4()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lexplorer/Stats;->spanSec:Ljava/lang/Double;

    return-object v0
.end method

.method public final component5()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lexplorer/Stats;->minSec:Ljava/lang/Double;

    return-object v0
.end method

.method public final component6()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lexplorer/Stats;->maxSec:Ljava/lang/Double;

    return-object v0
.end method

.method public final component7()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lexplorer/Stats;->averageSec:Ljava/lang/Double;

    return-object v0
.end method

.method public final component8()Ljava/lang/Double;
    .locals 1

    iget-object v0, p0, Lexplorer/Stats;->medianSec:Ljava/lang/Double;

    return-object v0
.end method

.method public final component9()I
    .locals 1

    iget v0, p0, Lexplorer/Stats;->gapsOver5s:I

    return v0
.end method

.method public final copy(ILjava/time/Instant;Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;II)Lexplorer/Stats;
    .locals 11

    new-instance v0, Lexplorer/Stats;

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v10}, Lexplorer/Stats;-><init>(ILjava/time/Instant;Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;II)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lexplorer/Stats;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lexplorer/Stats;

    iget v3, p0, Lexplorer/Stats;->count:I

    iget v4, v1, Lexplorer/Stats;->count:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lexplorer/Stats;->first:Ljava/time/Instant;

    iget-object v4, v1, Lexplorer/Stats;->first:Ljava/time/Instant;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lexplorer/Stats;->last:Ljava/time/Instant;

    iget-object v4, v1, Lexplorer/Stats;->last:Ljava/time/Instant;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lexplorer/Stats;->spanSec:Ljava/lang/Double;

    iget-object v4, v1, Lexplorer/Stats;->spanSec:Ljava/lang/Double;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lexplorer/Stats;->minSec:Ljava/lang/Double;

    iget-object v4, v1, Lexplorer/Stats;->minSec:Ljava/lang/Double;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v2

    :cond_6
    iget-object v3, p0, Lexplorer/Stats;->maxSec:Ljava/lang/Double;

    iget-object v4, v1, Lexplorer/Stats;->maxSec:Ljava/lang/Double;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v2

    :cond_7
    iget-object v3, p0, Lexplorer/Stats;->averageSec:Ljava/lang/Double;

    iget-object v4, v1, Lexplorer/Stats;->averageSec:Ljava/lang/Double;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    return v2

    :cond_8
    iget-object v3, p0, Lexplorer/Stats;->medianSec:Ljava/lang/Double;

    iget-object v4, v1, Lexplorer/Stats;->medianSec:Ljava/lang/Double;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    return v2

    :cond_9
    iget v3, p0, Lexplorer/Stats;->gapsOver5s:I

    iget v4, v1, Lexplorer/Stats;->gapsOver5s:I

    if-eq v3, v4, :cond_a

    return v2

    :cond_a
    iget v3, p0, Lexplorer/Stats;->duplicates:I

    iget v1, v1, Lexplorer/Stats;->duplicates:I

    if-eq v3, v1, :cond_b

    return v2

    :cond_b
    return v0
.end method

.method public final getAverageSec()Ljava/lang/Double;
    .locals 1

    .line 165
    iget-object v0, p0, Lexplorer/Stats;->averageSec:Ljava/lang/Double;

    return-object v0
.end method

.method public final getCount()I
    .locals 1

    .line 159
    iget v0, p0, Lexplorer/Stats;->count:I

    return v0
.end method

.method public final getDuplicates()I
    .locals 1

    .line 168
    iget v0, p0, Lexplorer/Stats;->duplicates:I

    return v0
.end method

.method public final getFirst()Ljava/time/Instant;
    .locals 1

    .line 160
    iget-object v0, p0, Lexplorer/Stats;->first:Ljava/time/Instant;

    return-object v0
.end method

.method public final getGapsOver5s()I
    .locals 1

    .line 167
    iget v0, p0, Lexplorer/Stats;->gapsOver5s:I

    return v0
.end method

.method public final getLast()Ljava/time/Instant;
    .locals 1

    .line 161
    iget-object v0, p0, Lexplorer/Stats;->last:Ljava/time/Instant;

    return-object v0
.end method

.method public final getMaxSec()Ljava/lang/Double;
    .locals 1

    .line 164
    iget-object v0, p0, Lexplorer/Stats;->maxSec:Ljava/lang/Double;

    return-object v0
.end method

.method public final getMedianSec()Ljava/lang/Double;
    .locals 1

    .line 166
    iget-object v0, p0, Lexplorer/Stats;->medianSec:Ljava/lang/Double;

    return-object v0
.end method

.method public final getMinSec()Ljava/lang/Double;
    .locals 1

    .line 163
    iget-object v0, p0, Lexplorer/Stats;->minSec:Ljava/lang/Double;

    return-object v0
.end method

.method public final getSpanSec()Ljava/lang/Double;
    .locals 1

    .line 162
    iget-object v0, p0, Lexplorer/Stats;->spanSec:Ljava/lang/Double;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget v0, p0, Lexplorer/Stats;->count:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/Stats;->first:Ljava/time/Instant;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lexplorer/Stats;->first:Ljava/time/Instant;

    invoke-virtual {v2}, Ljava/time/Instant;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lexplorer/Stats;->last:Ljava/time/Instant;

    if-nez v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lexplorer/Stats;->last:Ljava/time/Instant;

    invoke-virtual {v2}, Ljava/time/Instant;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/Stats;->spanSec:Ljava/lang/Double;

    if-nez v2, :cond_2

    move v2, v3

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lexplorer/Stats;->spanSec:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lexplorer/Stats;->minSec:Ljava/lang/Double;

    if-nez v2, :cond_3

    move v2, v3

    goto :goto_3

    :cond_3
    iget-object v2, p0, Lexplorer/Stats;->minSec:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_3
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/Stats;->maxSec:Ljava/lang/Double;

    if-nez v2, :cond_4

    move v2, v3

    goto :goto_4

    :cond_4
    iget-object v2, p0, Lexplorer/Stats;->maxSec:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_4
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lexplorer/Stats;->averageSec:Ljava/lang/Double;

    if-nez v2, :cond_5

    move v2, v3

    goto :goto_5

    :cond_5
    iget-object v2, p0, Lexplorer/Stats;->averageSec:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_5
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/Stats;->medianSec:Ljava/lang/Double;

    if-nez v2, :cond_6

    goto :goto_6

    :cond_6
    iget-object v2, p0, Lexplorer/Stats;->medianSec:Ljava/lang/Double;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v3

    :goto_6
    add-int/2addr v1, v3

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lexplorer/Stats;->gapsOver5s:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lexplorer/Stats;->duplicates:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 12

    iget v0, p0, Lexplorer/Stats;->count:I

    iget-object v1, p0, Lexplorer/Stats;->first:Ljava/time/Instant;

    iget-object v2, p0, Lexplorer/Stats;->last:Ljava/time/Instant;

    iget-object v3, p0, Lexplorer/Stats;->spanSec:Ljava/lang/Double;

    iget-object v4, p0, Lexplorer/Stats;->minSec:Ljava/lang/Double;

    iget-object v5, p0, Lexplorer/Stats;->maxSec:Ljava/lang/Double;

    iget-object v6, p0, Lexplorer/Stats;->averageSec:Ljava/lang/Double;

    iget-object v7, p0, Lexplorer/Stats;->medianSec:Ljava/lang/Double;

    iget v8, p0, Lexplorer/Stats;->gapsOver5s:I

    iget v9, p0, Lexplorer/Stats;->duplicates:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Stats(count="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, ", first="

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", last="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", spanSec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", minSec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", maxSec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", averageSec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", medianSec="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", gapsOver5s="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", duplicates="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
