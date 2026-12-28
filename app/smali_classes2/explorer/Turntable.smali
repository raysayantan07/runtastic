.class public final Lexplorer/Turntable;
.super Ljava/lang/Object;
.source "Runner.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001c\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0006\n\u0002\u0008\u000e\n\u0002\u0010\u0002\n\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0005R\u001a\u0010\u0004\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007\"\u0004\u0008\u0008\u0010\tR\u001a\u0010\n\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000b\u0010\u0007\"\u0004\u0008\u000c\u0010\tR\u001a\u0010\r\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u000e\u0010\u0007\"\u0004\u0008\u000f\u0010\tR\u001a\u0010\u0010\u001a\u00020\u0005X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0011\u0010\u0007\"\u0004\u0008\u0012\u0010\t\u00a8\u0006\u0016"
    }
    d2 = {
        "Lexplorer/Turntable;",
        "",
        "<init>",
        "()V",
        "angle",
        "",
        "getAngle",
        "()D",
        "setAngle",
        "(D)V",
        "tilt",
        "getTilt",
        "setTilt",
        "velocity",
        "getVelocity",
        "setVelocity",
        "pitchSpeed",
        "getPitchSpeed",
        "setPitchSpeed",
        "step",
        "",
        "dt",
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
.field private angle:D

.field private pitchSpeed:D

.field private tilt:D

.field private velocity:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    const-wide v0, 0x3fc5604189374bc7L    # 0.167

    iput-wide v0, p0, Lexplorer/Turntable;->tilt:D

    .line 96
    return-void
.end method


# virtual methods
.method public final getAngle()D
    .locals 2

    .line 97
    iget-wide v0, p0, Lexplorer/Turntable;->angle:D

    return-wide v0
.end method

.method public final getPitchSpeed()D
    .locals 2

    .line 100
    iget-wide v0, p0, Lexplorer/Turntable;->pitchSpeed:D

    return-wide v0
.end method

.method public final getTilt()D
    .locals 2

    .line 98
    iget-wide v0, p0, Lexplorer/Turntable;->tilt:D

    return-wide v0
.end method

.method public final getVelocity()D
    .locals 2

    .line 99
    iget-wide v0, p0, Lexplorer/Turntable;->velocity:D

    return-wide v0
.end method

.method public final setAngle(D)V
    .locals 0
    .param p1, "<set-?>"    # D

    .line 97
    iput-wide p1, p0, Lexplorer/Turntable;->angle:D

    return-void
.end method

.method public final setPitchSpeed(D)V
    .locals 0
    .param p1, "<set-?>"    # D

    .line 100
    iput-wide p1, p0, Lexplorer/Turntable;->pitchSpeed:D

    return-void
.end method

.method public final setTilt(D)V
    .locals 0
    .param p1, "<set-?>"    # D

    .line 98
    iput-wide p1, p0, Lexplorer/Turntable;->tilt:D

    return-void
.end method

.method public final setVelocity(D)V
    .locals 0
    .param p1, "<set-?>"    # D

    .line 99
    iput-wide p1, p0, Lexplorer/Turntable;->velocity:D

    return-void
.end method

.method public final step(D)V
    .locals 21
    .param p1, "dt"    # D

    .line 103
    move-object/from16 v0, p0

    const-wide v1, -0x3ff199999999999aL    # -3.8

    mul-double v1, v1, p1

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    .line 104
    .local v1, "drag":D
    iget-wide v3, v0, Lexplorer/Turntable;->angle:D

    iget-wide v5, v0, Lexplorer/Turntable;->velocity:D

    const/4 v7, 0x1

    int-to-double v7, v7

    sub-double/2addr v7, v1

    mul-double/2addr v5, v7

    const-wide v7, 0x400e666666666666L    # 3.8

    div-double/2addr v5, v7

    add-double/2addr v3, v5

    iput-wide v3, v0, Lexplorer/Turntable;->angle:D

    .line 105
    iget-wide v3, v0, Lexplorer/Turntable;->velocity:D

    mul-double/2addr v3, v1

    iput-wide v3, v0, Lexplorer/Turntable;->velocity:D

    .line 106
    iget-wide v3, v0, Lexplorer/Turntable;->tilt:D

    const-wide v5, 0x3fc5604189374bc7L    # 0.167

    sub-double/2addr v3, v5

    .line 107
    .local v3, "x":D
    iget-wide v7, v0, Lexplorer/Turntable;->pitchSpeed:D

    const/16 v9, 0xa

    int-to-double v9, v9

    mul-double v11, v9, v3

    add-double/2addr v7, v11

    .line 108
    .local v7, "k":D
    const/16 v11, -0xa

    int-to-double v11, v11

    mul-double v11, v11, p1

    invoke-static {v11, v12}, Ljava/lang/Math;->exp(D)D

    move-result-wide v11

    .line 109
    .local v11, "damp":D
    mul-double v13, v7, p1

    add-double/2addr v13, v3

    mul-double/2addr v13, v11

    add-double v15, v13, v5

    const-wide v17, 0x3fa999999999999aL    # 0.05

    const-wide v19, 0x3feae147ae147ae1L    # 0.84

    invoke-static/range {v15 .. v20}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v5

    iput-wide v5, v0, Lexplorer/Turntable;->tilt:D

    .line 110
    iget-wide v5, v0, Lexplorer/Turntable;->pitchSpeed:D

    mul-double/2addr v9, v7

    mul-double v9, v9, p1

    sub-double/2addr v5, v9

    mul-double/2addr v5, v11

    iput-wide v5, v0, Lexplorer/Turntable;->pitchSpeed:D

    .line 111
    return-void
.end method
