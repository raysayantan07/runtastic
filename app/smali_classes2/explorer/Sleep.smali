.class public final Lexplorer/Sleep;
.super Ljava/lang/Object;
.source "Model.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0019\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0086\u0008\u0018\u00002\u00020\u0001BK\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u000e\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008\u0012\u0008\u0010\n\u001a\u0004\u0018\u00010\u000b\u0012\u0008\u0010\u000c\u001a\u0004\u0018\u00010\u0006\u0012\u0006\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0004\u0008\u000f\u0010\u0010J\t\u0010\u001e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010 \u001a\u00020\u0006H\u00c6\u0003J\u0011\u0010!\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008H\u00c6\u0003J\u0010\u0010\"\u001a\u0004\u0018\u00010\u000bH\u00c6\u0003\u00a2\u0006\u0002\u0010\u0019J\u000b\u0010#\u001a\u0004\u0018\u00010\u0006H\u00c6\u0003J\t\u0010$\u001a\u00020\u000eH\u00c6\u0003J`\u0010%\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0010\u0008\u0002\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u00082\n\u0008\u0002\u0010\n\u001a\u0004\u0018\u00010\u000b2\n\u0008\u0002\u0010\u000c\u001a\u0004\u0018\u00010\u00062\u0008\u0008\u0002\u0010\r\u001a\u00020\u000eH\u00c6\u0001\u00a2\u0006\u0002\u0010&J\u0013\u0010\'\u001a\u00020(2\u0008\u0010)\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010*\u001a\u00020\u000bH\u00d6\u0001J\t\u0010+\u001a\u00020,H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0012R\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015R\u0019\u0010\u0007\u001a\n\u0012\u0004\u0012\u00020\t\u0018\u00010\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0015\u0010\n\u001a\u0004\u0018\u00010\u000b\u00a2\u0006\n\n\u0002\u0010\u001a\u001a\u0004\u0008\u0018\u0010\u0019R\u0013\u0010\u000c\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0015R\u0011\u0010\r\u001a\u00020\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001c\u0010\u001d\u00a8\u0006-"
    }
    d2 = {
        "Lexplorer/Sleep;",
        "",
        "start",
        "Ljava/time/Instant;",
        "end",
        "duration",
        "Ljava/time/Duration;",
        "stages",
        "",
        "Lexplorer/Stage;",
        "score",
        "",
        "recordDuration",
        "origin",
        "Lexplorer/Origin;",
        "<init>",
        "(Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/util/List;Ljava/lang/Integer;Ljava/time/Duration;Lexplorer/Origin;)V",
        "getStart",
        "()Ljava/time/Instant;",
        "getEnd",
        "getDuration",
        "()Ljava/time/Duration;",
        "getStages",
        "()Ljava/util/List;",
        "getScore",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getRecordDuration",
        "getOrigin",
        "()Lexplorer/Origin;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "copy",
        "(Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/util/List;Ljava/lang/Integer;Ljava/time/Duration;Lexplorer/Origin;)Lexplorer/Sleep;",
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
.field private final duration:Ljava/time/Duration;

.field private final end:Ljava/time/Instant;

.field private final origin:Lexplorer/Origin;

.field private final recordDuration:Ljava/time/Duration;

.field private final score:Ljava/lang/Integer;

.field private final stages:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/Stage;",
            ">;"
        }
    .end annotation
.end field

.field private final start:Ljava/time/Instant;


# direct methods
.method public constructor <init>(Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/util/List;Ljava/lang/Integer;Ljava/time/Duration;Lexplorer/Origin;)V
    .locals 1
    .param p1, "start"    # Ljava/time/Instant;
    .param p2, "end"    # Ljava/time/Instant;
    .param p3, "duration"    # Ljava/time/Duration;
    .param p4, "stages"    # Ljava/util/List;
    .param p5, "score"    # Ljava/lang/Integer;
    .param p6, "recordDuration"    # Ljava/time/Duration;
    .param p7, "origin"    # Lexplorer/Origin;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/Instant;",
            "Ljava/time/Instant;",
            "Ljava/time/Duration;",
            "Ljava/util/List<",
            "Lexplorer/Stage;",
            ">;",
            "Ljava/lang/Integer;",
            "Ljava/time/Duration;",
            "Lexplorer/Origin;",
            ")V"
        }
    .end annotation

    const-string v0, "start"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "end"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "duration"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "origin"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    iput-object p1, p0, Lexplorer/Sleep;->start:Ljava/time/Instant;

    .line 125
    iput-object p2, p0, Lexplorer/Sleep;->end:Ljava/time/Instant;

    .line 126
    iput-object p3, p0, Lexplorer/Sleep;->duration:Ljava/time/Duration;

    .line 127
    iput-object p4, p0, Lexplorer/Sleep;->stages:Ljava/util/List;

    .line 128
    iput-object p5, p0, Lexplorer/Sleep;->score:Ljava/lang/Integer;

    .line 129
    iput-object p6, p0, Lexplorer/Sleep;->recordDuration:Ljava/time/Duration;

    .line 130
    iput-object p7, p0, Lexplorer/Sleep;->origin:Lexplorer/Origin;

    .line 123
    return-void
.end method

.method public static synthetic copy$default(Lexplorer/Sleep;Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/util/List;Ljava/lang/Integer;Ljava/time/Duration;Lexplorer/Origin;ILjava/lang/Object;)Lexplorer/Sleep;
    .locals 0

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lexplorer/Sleep;->start:Ljava/time/Instant;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lexplorer/Sleep;->end:Ljava/time/Instant;

    :cond_1
    and-int/lit8 p9, p8, 0x4

    if-eqz p9, :cond_2

    iget-object p3, p0, Lexplorer/Sleep;->duration:Ljava/time/Duration;

    :cond_2
    and-int/lit8 p9, p8, 0x8

    if-eqz p9, :cond_3

    iget-object p4, p0, Lexplorer/Sleep;->stages:Ljava/util/List;

    :cond_3
    and-int/lit8 p9, p8, 0x10

    if-eqz p9, :cond_4

    iget-object p5, p0, Lexplorer/Sleep;->score:Ljava/lang/Integer;

    :cond_4
    and-int/lit8 p9, p8, 0x20

    if-eqz p9, :cond_5

    iget-object p6, p0, Lexplorer/Sleep;->recordDuration:Ljava/time/Duration;

    :cond_5
    and-int/lit8 p8, p8, 0x40

    if-eqz p8, :cond_6

    iget-object p7, p0, Lexplorer/Sleep;->origin:Lexplorer/Origin;

    :cond_6
    move-object p8, p6

    move-object p9, p7

    move-object p6, p4

    move-object p7, p5

    move-object p4, p2

    move-object p5, p3

    move-object p2, p0

    move-object p3, p1

    invoke-virtual/range {p2 .. p9}, Lexplorer/Sleep;->copy(Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/util/List;Ljava/lang/Integer;Ljava/time/Duration;Lexplorer/Origin;)Lexplorer/Sleep;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/time/Instant;
    .locals 1

    iget-object v0, p0, Lexplorer/Sleep;->start:Ljava/time/Instant;

    return-object v0
.end method

.method public final component2()Ljava/time/Instant;
    .locals 1

    iget-object v0, p0, Lexplorer/Sleep;->end:Ljava/time/Instant;

    return-object v0
.end method

.method public final component3()Ljava/time/Duration;
    .locals 1

    iget-object v0, p0, Lexplorer/Sleep;->duration:Ljava/time/Duration;

    return-object v0
.end method

.method public final component4()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lexplorer/Stage;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lexplorer/Sleep;->stages:Ljava/util/List;

    return-object v0
.end method

.method public final component5()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lexplorer/Sleep;->score:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component6()Ljava/time/Duration;
    .locals 1

    iget-object v0, p0, Lexplorer/Sleep;->recordDuration:Ljava/time/Duration;

    return-object v0
.end method

.method public final component7()Lexplorer/Origin;
    .locals 1

    iget-object v0, p0, Lexplorer/Sleep;->origin:Lexplorer/Origin;

    return-object v0
.end method

.method public final copy(Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/util/List;Ljava/lang/Integer;Ljava/time/Duration;Lexplorer/Origin;)Lexplorer/Sleep;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/Instant;",
            "Ljava/time/Instant;",
            "Ljava/time/Duration;",
            "Ljava/util/List<",
            "Lexplorer/Stage;",
            ">;",
            "Ljava/lang/Integer;",
            "Ljava/time/Duration;",
            "Lexplorer/Origin;",
            ")",
            "Lexplorer/Sleep;"
        }
    .end annotation

    const-string v0, "start"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "end"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "duration"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "origin"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lexplorer/Sleep;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v8}, Lexplorer/Sleep;-><init>(Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/util/List;Ljava/lang/Integer;Ljava/time/Duration;Lexplorer/Origin;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lexplorer/Sleep;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lexplorer/Sleep;

    iget-object v3, p0, Lexplorer/Sleep;->start:Ljava/time/Instant;

    iget-object v4, v1, Lexplorer/Sleep;->start:Ljava/time/Instant;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lexplorer/Sleep;->end:Ljava/time/Instant;

    iget-object v4, v1, Lexplorer/Sleep;->end:Ljava/time/Instant;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lexplorer/Sleep;->duration:Ljava/time/Duration;

    iget-object v4, v1, Lexplorer/Sleep;->duration:Ljava/time/Duration;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lexplorer/Sleep;->stages:Ljava/util/List;

    iget-object v4, v1, Lexplorer/Sleep;->stages:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lexplorer/Sleep;->score:Ljava/lang/Integer;

    iget-object v4, v1, Lexplorer/Sleep;->score:Ljava/lang/Integer;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v2

    :cond_6
    iget-object v3, p0, Lexplorer/Sleep;->recordDuration:Ljava/time/Duration;

    iget-object v4, v1, Lexplorer/Sleep;->recordDuration:Ljava/time/Duration;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    return v2

    :cond_7
    iget-object v3, p0, Lexplorer/Sleep;->origin:Lexplorer/Origin;

    iget-object v1, v1, Lexplorer/Sleep;->origin:Lexplorer/Origin;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    return v0
.end method

.method public final getDuration()Ljava/time/Duration;
    .locals 1

    .line 126
    iget-object v0, p0, Lexplorer/Sleep;->duration:Ljava/time/Duration;

    return-object v0
.end method

.method public final getEnd()Ljava/time/Instant;
    .locals 1

    .line 125
    iget-object v0, p0, Lexplorer/Sleep;->end:Ljava/time/Instant;

    return-object v0
.end method

.method public final getOrigin()Lexplorer/Origin;
    .locals 1

    .line 130
    iget-object v0, p0, Lexplorer/Sleep;->origin:Lexplorer/Origin;

    return-object v0
.end method

.method public final getRecordDuration()Ljava/time/Duration;
    .locals 1

    .line 129
    iget-object v0, p0, Lexplorer/Sleep;->recordDuration:Ljava/time/Duration;

    return-object v0
.end method

.method public final getScore()Ljava/lang/Integer;
    .locals 1

    .line 128
    iget-object v0, p0, Lexplorer/Sleep;->score:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getStages()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lexplorer/Stage;",
            ">;"
        }
    .end annotation

    .line 127
    iget-object v0, p0, Lexplorer/Sleep;->stages:Ljava/util/List;

    return-object v0
.end method

.method public final getStart()Ljava/time/Instant;
    .locals 1

    .line 124
    iget-object v0, p0, Lexplorer/Sleep;->start:Ljava/time/Instant;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lexplorer/Sleep;->start:Ljava/time/Instant;

    invoke-virtual {v0}, Ljava/time/Instant;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/Sleep;->end:Ljava/time/Instant;

    invoke-virtual {v2}, Ljava/time/Instant;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lexplorer/Sleep;->duration:Ljava/time/Duration;

    invoke-virtual {v2}, Ljava/time/Duration;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/Sleep;->stages:Ljava/util/List;

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lexplorer/Sleep;->stages:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lexplorer/Sleep;->score:Ljava/lang/Integer;

    if-nez v2, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lexplorer/Sleep;->score:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/Sleep;->recordDuration:Ljava/time/Duration;

    if-nez v2, :cond_2

    goto :goto_2

    :cond_2
    iget-object v2, p0, Lexplorer/Sleep;->recordDuration:Ljava/time/Duration;

    invoke-virtual {v2}, Ljava/time/Duration;->hashCode()I

    move-result v3

    :goto_2
    add-int/2addr v1, v3

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lexplorer/Sleep;->origin:Lexplorer/Origin;

    invoke-virtual {v2}, Lexplorer/Origin;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lexplorer/Sleep;->start:Ljava/time/Instant;

    iget-object v1, p0, Lexplorer/Sleep;->end:Ljava/time/Instant;

    iget-object v2, p0, Lexplorer/Sleep;->duration:Ljava/time/Duration;

    iget-object v3, p0, Lexplorer/Sleep;->stages:Ljava/util/List;

    iget-object v4, p0, Lexplorer/Sleep;->score:Ljava/lang/Integer;

    iget-object v5, p0, Lexplorer/Sleep;->recordDuration:Ljava/time/Duration;

    iget-object v6, p0, Lexplorer/Sleep;->origin:Lexplorer/Origin;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Sleep(start="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", end="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", duration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", stages="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", score="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", recordDuration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", origin="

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
