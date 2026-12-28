.class public final Lexplorer/RunnerKt;
.super Ljava/lang/Object;
.source "Runner.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0006\n\u0002\u0008\n\n\u0002\u0010$\n\u0002\u0010\u000e\n\u0002\u0008\u0004\u001a\u0010\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008H\u0002\u001a\u0010\u0010\t\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008H\u0002\u001a\u0010\u0010\n\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008H\u0002\u001a\u0018\u0010\u000b\u001a\u00020\u00062\u0006\u0010\u000c\u001a\u00020\u00012\u0006\u0010\r\u001a\u00020\u0006H\u0002\u001a \u0010\u000e\u001a\u00020\u00012\u0006\u0010\u000f\u001a\u00020\u00082\u0006\u0010\u0010\u001a\u00020\u00082\u0006\u0010\u0011\u001a\u00020\u0008H\u0002\u001a*\u0010\u0012\u001a\u000e\u0012\u0004\u0012\u00020\u0014\u0012\u0004\u0012\u00020\u00060\u00132\u0006\u0010\u0015\u001a\u00020\u00082\u0006\u0010\u0016\u001a\u00020\u00082\u0006\u0010\u0017\u001a\u00020\u0008\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0002\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0003\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\"\u000e\u0010\u0004\u001a\u00020\u0001X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "X",
        "Lexplorer/Vector3;",
        "Y",
        "Z",
        "zero",
        "yaw",
        "Lexplorer/Frame;",
        "a",
        "",
        "roll",
        "pitch",
        "pivot",
        "at",
        "r",
        "anchor",
        "x",
        "y",
        "z",
        "pose",
        "",
        "",
        "time",
        "angle",
        "tilt",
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
.field private static final X:Lexplorer/Vector3;

.field private static final Y:Lexplorer/Vector3;

.field private static final Z:Lexplorer/Vector3;

.field private static final zero:Lexplorer/Vector3;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 23
    new-instance v0, Lexplorer/Vector3;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    invoke-direct/range {v0 .. v6}, Lexplorer/Vector3;-><init>(DDD)V

    sput-object v0, Lexplorer/RunnerKt;->X:Lexplorer/Vector3;

    .line 24
    new-instance v1, Lexplorer/Vector3;

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    const-wide/16 v6, 0x0

    const-wide/16 v2, 0x0

    invoke-direct/range {v1 .. v7}, Lexplorer/Vector3;-><init>(DDD)V

    sput-object v1, Lexplorer/RunnerKt;->Y:Lexplorer/Vector3;

    .line 25
    new-instance v2, Lexplorer/Vector3;

    const-wide/16 v5, 0x0

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    const-wide/16 v3, 0x0

    invoke-direct/range {v2 .. v8}, Lexplorer/Vector3;-><init>(DDD)V

    sput-object v2, Lexplorer/RunnerKt;->Z:Lexplorer/Vector3;

    .line 26
    sget-object v0, Lexplorer/RunnerKt;->X:Lexplorer/Vector3;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v0

    sput-object v0, Lexplorer/RunnerKt;->zero:Lexplorer/Vector3;

    return-void
.end method

.method public static final synthetic access$getX$p()Lexplorer/Vector3;
    .locals 1

    .line 1
    sget-object v0, Lexplorer/RunnerKt;->X:Lexplorer/Vector3;

    return-object v0
.end method

.method public static final synthetic access$getY$p()Lexplorer/Vector3;
    .locals 1

    .line 1
    sget-object v0, Lexplorer/RunnerKt;->Y:Lexplorer/Vector3;

    return-object v0
.end method

.method public static final synthetic access$getZ$p()Lexplorer/Vector3;
    .locals 1

    .line 1
    sget-object v0, Lexplorer/RunnerKt;->Z:Lexplorer/Vector3;

    return-object v0
.end method

.method public static final synthetic access$getZero$p()Lexplorer/Vector3;
    .locals 1

    .line 1
    sget-object v0, Lexplorer/RunnerKt;->zero:Lexplorer/Vector3;

    return-object v0
.end method

.method private static final anchor(DDD)Lexplorer/Vector3;
    .locals 10
    .param p0, "x"    # D
    .param p2, "y"    # D
    .param p4, "z"    # D

    .line 72
    const-wide v0, -0x403a9fbe76c8b439L    # -0.167

    invoke-static {v0, v1}, Lexplorer/RunnerKt;->pitch(D)Lexplorer/Frame;

    move-result-object v0

    new-instance v1, Lexplorer/Vector3;

    const/16 v2, 0x271

    int-to-double v2, v2

    sub-double v2, p0, v2

    const/16 v4, 0x64

    int-to-double v4, v4

    div-double/2addr v2, v4

    const/16 v6, 0x1c8

    int-to-double v6, v6

    sub-double/2addr v6, p2

    div-double/2addr v6, v4

    const/16 v8, 0x36

    int-to-double v8, v8

    sub-double v8, p4, v8

    div-double/2addr v8, v4

    move-wide v4, v6

    move-wide v6, v8

    invoke-direct/range {v1 .. v7}, Lexplorer/Vector3;-><init>(DDD)V

    invoke-virtual {v0, v1}, Lexplorer/Frame;->at(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v0

    return-object v0
.end method

.method private static final pitch(D)Lexplorer/Frame;
    .locals 7
    .param p0, "a"    # D

    .line 65
    new-instance v0, Lexplorer/Frame;

    sget-object v1, Lexplorer/RunnerKt;->X:Lexplorer/Vector3;

    sget-object v2, Lexplorer/RunnerKt;->Y:Lexplorer/Vector3;

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v2

    sget-object v3, Lexplorer/RunnerKt;->Z:Lexplorer/Vector3;

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v3

    invoke-virtual {v2, v3}, Lexplorer/Vector3;->plus(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v2

    sget-object v3, Lexplorer/RunnerKt;->Z:Lexplorer/Vector3;

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v3

    sget-object v4, Lexplorer/RunnerKt;->Y:Lexplorer/Vector3;

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v4

    invoke-virtual {v3, v4}, Lexplorer/Vector3;->minus(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v3

    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lexplorer/Frame;-><init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method private static final pivot(Lexplorer/Vector3;Lexplorer/Frame;)Lexplorer/Frame;
    .locals 12
    .param p0, "at"    # Lexplorer/Vector3;
    .param p1, "r"    # Lexplorer/Frame;

    .line 67
    new-instance v0, Lexplorer/Frame;

    const/4 v5, 0x7

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v4, p0

    .end local p0    # "at":Lexplorer/Vector3;
    .local v4, "at":Lexplorer/Vector3;
    invoke-direct/range {v0 .. v6}, Lexplorer/Frame;-><init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, p1}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object p0

    new-instance v5, Lexplorer/Frame;

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    invoke-virtual {v4, v0, v1}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v9

    const/4 v10, 0x7

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v11}, Lexplorer/Frame;-><init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {p0, v5}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object p0

    return-object p0
.end method

.method public static final pose(DDD)Ljava/util/Map;
    .locals 21
    .param p0, "time"    # D
    .param p2, "angle"    # D
    .param p4, "tilt"    # D
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(DDD)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lexplorer/Frame;",
            ">;"
        }
    .end annotation

    .line 75
    invoke-static/range {p4 .. p5}, Lexplorer/RunnerKt;->pitch(D)Lexplorer/Frame;

    move-result-object v0

    invoke-static/range {p2 .. p3}, Lexplorer/RunnerKt;->yaw(D)Lexplorer/Frame;

    move-result-object v1

    invoke-virtual {v0, v1}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v0

    .line 76
    .local v0, "island":Lexplorer/Frame;
    const-wide v1, 0x4004666666666666L    # 2.55

    mul-double v1, v1, p0

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    .line 77
    .local v1, "wave":D
    new-instance v3, Lexplorer/Frame;

    sget-object v4, Lexplorer/RunnerKt;->Y:Lexplorer/Vector3;

    const-wide v10, 0x3fa5810624dd2f1bL    # 0.042

    mul-double v5, v1, v10

    invoke-virtual {v4, v5, v6}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v7

    const/4 v8, 0x7

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-direct/range {v3 .. v9}, Lexplorer/Frame;-><init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v0, v3}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v3

    .line 78
    .local v3, "runner":Lexplorer/Frame;
    const-wide v6, 0x4077300000000000L    # 371.0

    const-wide/16 v8, 0x0

    const-wide v4, 0x4083d80000000000L    # 635.0

    invoke-static/range {v4 .. v9}, Lexplorer/RunnerKt;->anchor(DDD)Lexplorer/Vector3;

    move-result-object v4

    const-wide v5, 0x3ff4666666666666L    # 1.275

    mul-double v5, v5, p0

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    const-wide v7, 0x3f826e978d4fdf3bL    # 0.009

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Lexplorer/RunnerKt;->roll(D)Lexplorer/Frame;

    move-result-object v5

    invoke-static {v4, v5}, Lexplorer/RunnerKt;->pivot(Lexplorer/Vector3;Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v4

    invoke-virtual {v3, v4}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v4

    .line 79
    .local v4, "lean":Lexplorer/Frame;
    const-wide/high16 v14, 0x406d000000000000L    # 232.0

    const-wide/high16 v16, 0x4018000000000000L    # 6.0

    const-wide v12, 0x4085400000000000L    # 680.0

    invoke-static/range {v12 .. v17}, Lexplorer/RunnerKt;->anchor(DDD)Lexplorer/Vector3;

    move-result-object v5

    const-wide v6, 0x3ff851eb851eb852L    # 1.52

    mul-double v6, v6, p0

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    const-wide v8, 0x3fa47ae147ae147bL    # 0.04

    mul-double/2addr v6, v8

    invoke-static {v6, v7}, Lexplorer/RunnerKt;->yaw(D)Lexplorer/Frame;

    move-result-object v6

    const-wide v7, 0x3f8cac083126e979L    # 0.014

    mul-double/2addr v7, v1

    invoke-static {v7, v8}, Lexplorer/RunnerKt;->roll(D)Lexplorer/Frame;

    move-result-object v7

    invoke-virtual {v6, v7}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    invoke-static {v5, v6}, Lexplorer/RunnerKt;->pivot(Lexplorer/Vector3;Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v5

    invoke-virtual {v4, v5}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v5

    .line 80
    .local v5, "face":Lexplorer/Frame;
    const/4 v6, 0x1

    int-to-double v7, v6

    const-wide v12, 0x4013666666666666L    # 4.85

    rem-double v12, p0, v12

    const-wide v14, 0x400af5c28f5c28f6L    # 3.37

    sub-double/2addr v12, v14

    invoke-static {v12, v13}, Ljava/lang/Math;->abs(D)D

    move-result-wide v12

    const-wide/high16 v14, 0x3fc0000000000000L    # 0.125

    div-double/2addr v12, v14

    sub-double v14, v7, v12

    const-wide/16 v16, 0x0

    const-wide/high16 v18, 0x3ff0000000000000L    # 1.0

    invoke-static/range {v14 .. v19}, Lkotlin/ranges/RangesKt;->coerceIn(DDD)D

    move-result-wide v12

    .line 82
    .local v12, "blink":D
    const/16 v9, 0x9

    new-array v9, v9, [Lkotlin/Pair;

    const-string v14, "base"

    invoke-static {v14, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    const/4 v15, 0x0

    aput-object v14, v9, v15

    .line 83
    const-string v14, "body"

    invoke-static {v14, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v14

    aput-object v14, v9, v6

    .line 82
    nop

    .line 84
    const-string v6, "head"

    invoke-static {v6, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/4 v14, 0x2

    aput-object v6, v9, v14

    .line 82
    nop

    .line 85
    const-wide v17, 0x4062c00000000000L    # 150.0

    const-wide/high16 v19, 0x404a000000000000L    # 52.0

    const-wide v15, 0x4085c00000000000L    # 696.0

    invoke-static/range {v15 .. v20}, Lexplorer/RunnerKt;->anchor(DDD)Lexplorer/Vector3;

    move-result-object v6

    new-instance v14, Lexplorer/Frame;

    sget-object v15, Lexplorer/RunnerKt;->Y:Lexplorer/Vector3;

    const-wide v16, 0x3fee147ae147ae14L    # 0.94

    mul-double v16, v16, v12

    sub-double v7, v7, v16

    invoke-virtual {v15, v7, v8}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v16

    const/16 v19, 0xd

    const/16 v20, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-direct/range {v14 .. v20}, Lexplorer/Frame;-><init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v6, v14}, Lexplorer/RunnerKt;->pivot(Lexplorer/Vector3;Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    invoke-virtual {v5, v6}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    const-string v7, "eyes"

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/4 v7, 0x3

    aput-object v6, v9, v7

    .line 82
    nop

    .line 86
    const-wide/high16 v16, 0x4056000000000000L    # 88.0

    const-wide/high16 v18, -0x3fdc000000000000L    # -10.0

    const-wide v14, 0x4083600000000000L    # 620.0

    invoke-static/range {v14 .. v19}, Lexplorer/RunnerKt;->anchor(DDD)Lexplorer/Vector3;

    move-result-object v6

    const-wide v7, 0x400ccccccccccccdL    # 3.6

    mul-double v7, v7, p0

    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    const-wide v14, 0x3fb74bc6a7ef9db2L    # 0.091

    mul-double/2addr v7, v14

    invoke-static {v7, v8}, Lexplorer/RunnerKt;->roll(D)Lexplorer/Frame;

    move-result-object v7

    invoke-static {v6, v7}, Lexplorer/RunnerKt;->pivot(Lexplorer/Vector3;Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    invoke-virtual {v5, v6}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    const-string v7, "tail"

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/4 v7, 0x4

    aput-object v6, v9, v7

    .line 82
    nop

    .line 87
    const-wide v16, 0x406ee00000000000L    # 247.0

    const-wide/high16 v18, -0x3fd8000000000000L    # -12.0

    const-wide v14, 0x4082e80000000000L    # 605.0

    invoke-static/range {v14 .. v19}, Lexplorer/RunnerKt;->anchor(DDD)Lexplorer/Vector3;

    move-result-object v6

    const-wide v7, -0x405b851eb851eb85L    # -0.04

    mul-double/2addr v7, v1

    invoke-static {v7, v8}, Lexplorer/RunnerKt;->roll(D)Lexplorer/Frame;

    move-result-object v7

    invoke-static {v6, v7}, Lexplorer/RunnerKt;->pivot(Lexplorer/Vector3;Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    invoke-virtual {v4, v6}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    const-string v7, "left"

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/4 v7, 0x5

    aput-object v6, v9, v7

    .line 82
    nop

    .line 88
    const-wide v16, 0x4071700000000000L    # 279.0

    const-wide/high16 v18, -0x3fda000000000000L    # -11.0

    const-wide v14, 0x4086300000000000L    # 710.0

    invoke-static/range {v14 .. v19}, Lexplorer/RunnerKt;->anchor(DDD)Lexplorer/Vector3;

    move-result-object v6

    mul-double/2addr v10, v1

    invoke-static {v10, v11}, Lexplorer/RunnerKt;->roll(D)Lexplorer/Frame;

    move-result-object v7

    invoke-static {v6, v7}, Lexplorer/RunnerKt;->pivot(Lexplorer/Vector3;Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    invoke-virtual {v4, v6}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    const-string v7, "right"

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/4 v7, 0x6

    aput-object v6, v9, v7

    .line 82
    nop

    .line 89
    const-wide v16, 0x4079400000000000L    # 404.0

    const-wide/high16 v18, 0x4043000000000000L    # 38.0

    const-wide v14, 0x4082b00000000000L    # 598.0

    invoke-static/range {v14 .. v19}, Lexplorer/RunnerKt;->anchor(DDD)Lexplorer/Vector3;

    move-result-object v6

    const-wide v7, 0x3f9eb851eb851eb8L    # 0.03

    mul-double/2addr v7, v1

    invoke-static {v7, v8}, Lexplorer/RunnerKt;->roll(D)Lexplorer/Frame;

    move-result-object v7

    invoke-static {v6, v7}, Lexplorer/RunnerKt;->pivot(Lexplorer/Vector3;Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    invoke-virtual {v3, v6}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    const-string v7, "leg"

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/4 v7, 0x7

    aput-object v6, v9, v7

    .line 82
    nop

    .line 90
    const-wide v16, 0x4079100000000000L    # 401.0

    const-wide/high16 v18, -0x3fbd000000000000L    # -38.0

    const-wide v14, 0x4084b00000000000L    # 662.0

    invoke-static/range {v14 .. v19}, Lexplorer/RunnerKt;->anchor(DDD)Lexplorer/Vector3;

    move-result-object v6

    const-wide v7, -0x405353f7ced91687L    # -0.056

    mul-double/2addr v7, v1

    invoke-static {v7, v8}, Lexplorer/RunnerKt;->roll(D)Lexplorer/Frame;

    move-result-object v7

    invoke-static {v6, v7}, Lexplorer/RunnerKt;->pivot(Lexplorer/Vector3;Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    invoke-virtual {v3, v6}, Lexplorer/Frame;->times(Lexplorer/Frame;)Lexplorer/Frame;

    move-result-object v6

    const-string v7, "backleg"

    invoke-static {v7, v6}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v6

    const/16 v7, 0x8

    aput-object v6, v9, v7

    .line 82
    nop

    .line 81
    invoke-static {v9}, Lkotlin/collections/MapsKt;->mapOf([Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v6

    return-object v6
.end method

.method private static final roll(D)Lexplorer/Frame;
    .locals 7
    .param p0, "a"    # D

    .line 63
    new-instance v0, Lexplorer/Frame;

    sget-object v1, Lexplorer/RunnerKt;->X:Lexplorer/Vector3;

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v1

    sget-object v2, Lexplorer/RunnerKt;->Y:Lexplorer/Vector3;

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v2

    invoke-virtual {v1, v2}, Lexplorer/Vector3;->plus(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v1

    sget-object v2, Lexplorer/RunnerKt;->Y:Lexplorer/Vector3;

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v2

    sget-object v3, Lexplorer/RunnerKt;->X:Lexplorer/Vector3;

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v3

    invoke-virtual {v2, v3}, Lexplorer/Vector3;->minus(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v2

    const/16 v5, 0xc

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lexplorer/Frame;-><init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method

.method private static final yaw(D)Lexplorer/Frame;
    .locals 7
    .param p0, "a"    # D

    .line 61
    new-instance v0, Lexplorer/Frame;

    sget-object v1, Lexplorer/RunnerKt;->X:Lexplorer/Vector3;

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v1

    sget-object v2, Lexplorer/RunnerKt;->Z:Lexplorer/Vector3;

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v2

    invoke-virtual {v1, v2}, Lexplorer/Vector3;->minus(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v1

    sget-object v2, Lexplorer/RunnerKt;->Y:Lexplorer/Vector3;

    sget-object v3, Lexplorer/RunnerKt;->X:Lexplorer/Vector3;

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v3

    sget-object v4, Lexplorer/RunnerKt;->Z:Lexplorer/Vector3;

    invoke-static {p0, p1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lexplorer/Vector3;->times(D)Lexplorer/Vector3;

    move-result-object v4

    invoke-virtual {v3, v4}, Lexplorer/Vector3;->plus(Lexplorer/Vector3;)Lexplorer/Vector3;

    move-result-object v3

    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v6}, Lexplorer/Frame;-><init>(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method
