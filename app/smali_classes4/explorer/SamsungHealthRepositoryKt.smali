.class public final Lexplorer/SamsungHealthRepositoryKt;
.super Ljava/lang/Object;
.source "SamsungHealthRepository.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nSamsungHealthRepository.kt\nKotlin\n*S Kotlin\n*F\n+ 1 SamsungHealthRepository.kt\nexplorer/SamsungHealthRepositoryKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,663:1\n1563#2:664\n1634#2,3:665\n1563#2:668\n1634#2,3:669\n*S KotlinDebug\n*F\n+ 1 SamsungHealthRepository.kt\nexplorer/SamsungHealthRepositoryKt\n*L\n62#1:664\n62#1:665,3\n73#1:668\n73#1:669,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000<\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010 \n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\n\u0010\u0000\u001a\u00020\u0001*\u00020\u0002\u001a\u001c\u0010\u0003\u001a\u00020\u0004*\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00022\u0006\u0010\u0007\u001a\u00020\u0008H\u0002\u001a\u000e\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000b\u001a\u001a\u0010\u0011\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000b2\n\u0010\u0012\u001a\u00060\u0013j\u0002`\u0014\"\u0017\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0015"
    }
    d2 = {
        "origin",
        "Lexplorer/Origin;",
        "Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;",
        "runDto",
        "Lexplorer/Run;",
        "Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;",
        "p",
        "location",
        "",
        "sections",
        "",
        "",
        "getSections",
        "()Ljava/util/List;",
        "missing",
        "Lexplorer/Metric;",
        "label",
        "errorRow",
        "e",
        "Ljava/lang/Exception;",
        "Lkotlin/Exception;",
        "app_debug"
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
.field private static final sections:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 86
    nop

    .line 87
    const/16 v0, 0xa

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Today"

    aput-object v2, v0, v1

    .line 88
    const-string v1, "Run"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    .line 87
    nop

    .line 89
    const-string v1, "Exercise log"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    .line 87
    nop

    .line 90
    const-string v1, "GPS"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    .line 87
    nop

    .line 91
    const-string v1, "Graphs"

    const/4 v2, 0x4

    aput-object v1, v0, v2

    .line 87
    nop

    .line 92
    const-string v1, "Sleep"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    .line 87
    nop

    .line 93
    const-string v1, "Energy Score"

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 87
    nop

    .line 94
    const-string v1, "Recovery"

    const/4 v2, 0x7

    aput-object v1, v0, v2

    .line 87
    nop

    .line 95
    const-string v1, "Advanced"

    const/16 v2, 0x8

    aput-object v1, v0, v2

    .line 87
    nop

    .line 96
    const-string v1, "History"

    const/16 v2, 0x9

    aput-object v1, v0, v2

    .line 87
    nop

    .line 86
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lexplorer/SamsungHealthRepositoryKt;->sections:Ljava/util/List;

    return-void
.end method

.method public static final synthetic access$runDto(Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;Z)Lexplorer/Run;
    .locals 1
    .param p0, "$receiver"    # Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;
    .param p1, "p"    # Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;
    .param p2, "location"    # Z

    .line 1
    invoke-static {p0, p1, p2}, Lexplorer/SamsungHealthRepositoryKt;->runDto(Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;Z)Lexplorer/Run;

    move-result-object v0

    return-object v0
.end method

.method public static final errorRow(Ljava/lang/String;Ljava/lang/Exception;)Lexplorer/Metric;
    .locals 3
    .param p0, "label"    # Ljava/lang/String;
    .param p1, "e"    # Ljava/lang/Exception;

    const-string v0, "label"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    new-instance v0, Lexplorer/Metric;

    invoke-static {p1}, Lexplorer/SamsungHealthManagerKt;->failure(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lexplorer/Status;->ERROR:Lexplorer/Status;

    invoke-direct {v0, p0, v1, v2}, Lexplorer/Metric;-><init>(Ljava/lang/String;Ljava/lang/String;Lexplorer/Status;)V

    return-object v0
.end method

.method public static final getSections()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 85
    sget-object v0, Lexplorer/SamsungHealthRepositoryKt;->sections:Ljava/util/List;

    return-object v0
.end method

.method public static final missing(Ljava/lang/String;)Lexplorer/Metric;
    .locals 3
    .param p0, "label"    # Ljava/lang/String;

    const-string v0, "label"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 101
    new-instance v0, Lexplorer/Metric;

    const-string v1, "Permission missing"

    sget-object v2, Lexplorer/Status;->DENIED:Lexplorer/Status;

    invoke-direct {v0, p0, v1, v2}, Lexplorer/Metric;-><init>(Ljava/lang/String;Ljava/lang/String;Lexplorer/Status;)V

    return-object v0
.end method

.method public static final origin(Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;)Lexplorer/Origin;
    .locals 9
    .param p0, "$this$origin"    # Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    new-instance v1, Lexplorer/Origin;

    .line 19
    invoke-virtual {p0}, Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;->getUid()Ljava/lang/String;

    move-result-object v2

    .line 20
    invoke-virtual {p0}, Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;->getDataSource()Lcom/samsung/android/sdk/health/data/data/DataSource;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/android/sdk/health/data/data/DataSource;->getAppId()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    .line 21
    :goto_0
    invoke-virtual {p0}, Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;->getDataSource()Lcom/samsung/android/sdk/health/data/data/DataSource;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lcom/samsung/android/sdk/health/data/data/DataSource;->getDeviceId()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_1
    move-object v4, v3

    .line 22
    :goto_1
    invoke-virtual {p0}, Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;->getZoneOffset()Ljava/time/ZoneOffset;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/time/ZoneOffset;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_2
    move-object v5, v3

    .line 23
    invoke-virtual {p0}, Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;->getUpdateTime()Ljava/time/Instant;

    move-result-object v6

    .line 24
    invoke-virtual {p0}, Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;->getClientDataId()Ljava/lang/String;

    move-result-object v7

    .line 25
    invoke-virtual {p0}, Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;->getClientVersion()Ljava/lang/Integer;

    move-result-object v8

    .line 18
    move-object v3, v0

    invoke-direct/range {v1 .. v8}, Lexplorer/Origin;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/time/Instant;Ljava/lang/String;Ljava/lang/Integer;)V

    .line 26
    return-object v1
.end method

.method private static final runDto(Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;Z)Lexplorer/Run;
    .locals 56
    .param p0, "$this$runDto"    # Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;
    .param p1, "p"    # Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;
    .param p2, "location"    # Z

    .line 29
    nop

    .line 30
    invoke-static/range {p1 .. p1}, Lexplorer/SamsungHealthRepositoryKt;->origin(Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;)Lexplorer/Origin;

    move-result-object v1

    .line 31
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getExerciseType()Lcom/samsung/android/sdk/health/data/request/DataType$ExerciseType$PredefinedExerciseType;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/sdk/health/data/request/DataType$ExerciseType$PredefinedExerciseType;->name()Ljava/lang/String;

    move-result-object v2

    .line 32
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getCustomTitle()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/samsung/android/sdk/health/data/request/DataType$ExerciseType;->CUSTOM_TITLE:Lcom/samsung/android/sdk/health/data/data/Field;

    move-object/from16 v3, p1

    invoke-virtual {v3, v0}, Lcom/samsung/android/sdk/health/data/data/HealthDataPoint;->getValue(Lcom/samsung/android/sdk/health/data/data/Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object/from16 v3, p1

    .line 33
    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getComment()Ljava/lang/String;

    move-result-object v4

    .line 34
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getStartTime()Ljava/time/Instant;

    move-result-object v5

    .line 35
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getEndTime()Ljava/time/Instant;

    move-result-object v6

    .line 36
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getDuration()Ljava/time/Duration;

    move-result-object v7

    .line 37
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getDistance()Ljava/lang/Float;

    move-result-object v8

    const/4 v9, 0x0

    if-eqz v8, :cond_1

    invoke-virtual {v8}, Ljava/lang/Float;->floatValue()F

    move-result v8

    float-to-double v10, v8

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    goto :goto_1

    :cond_1
    move-object v8, v9

    .line 38
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getCalories()F

    move-result v10

    float-to-double v10, v10

    .line 39
    move-object v12, v9

    move-wide v9, v10

    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getCount()Ljava/lang/Integer;

    move-result-object v11

    .line 40
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getCountType()Lcom/samsung/android/sdk/health/data/request/DataType$ExerciseType$CountType;

    move-result-object v13

    invoke-virtual {v13}, Lcom/samsung/android/sdk/health/data/request/DataType$ExerciseType$CountType;->name()Ljava/lang/String;

    move-result-object v13

    .line 41
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMeanSpeed()Ljava/lang/Float;

    move-result-object v14

    if-eqz v14, :cond_2

    invoke-virtual {v14}, Ljava/lang/Float;->floatValue()F

    move-result v14

    float-to-double v14, v14

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    goto :goto_2

    :cond_2
    move-object v14, v12

    .line 42
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMaxSpeed()Ljava/lang/Float;

    move-result-object v15

    if-eqz v15, :cond_3

    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v15

    move-object/from16 v17, v13

    float-to-double v12, v15

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    goto :goto_3

    :cond_3
    move-object/from16 v17, v13

    const/4 v12, 0x0

    .line 43
    :goto_3
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMeanHeartRate()Ljava/lang/Float;

    move-result-object v13

    if-eqz v13, :cond_4

    invoke-virtual {v13}, Ljava/lang/Float;->floatValue()F

    move-result v13

    move-object/from16 v18, v0

    move-object v15, v1

    float-to-double v0, v13

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_4

    :cond_4
    move-object/from16 v18, v0

    move-object v15, v1

    const/4 v0, 0x0

    .line 44
    :goto_4
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMinHeartRate()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object v13, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_5

    :cond_5
    move-object v13, v0

    const/4 v0, 0x0

    .line 45
    :goto_5
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMaxHeartRate()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v19, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_6

    :cond_6
    move-object/from16 v19, v0

    const/4 v0, 0x0

    .line 46
    :goto_6
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMeanCadence()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v20, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_7

    :cond_7
    move-object/from16 v20, v0

    const/4 v0, 0x0

    .line 47
    :goto_7
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMaxCadence()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_8

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v21, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_8

    :cond_8
    move-object/from16 v21, v0

    const/4 v0, 0x0

    .line 48
    :goto_8
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMeanPower()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v22, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_9

    :cond_9
    move-object/from16 v22, v0

    const/4 v0, 0x0

    .line 49
    :goto_9
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMaxPower()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v23, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_a

    :cond_a
    move-object/from16 v23, v0

    const/4 v0, 0x0

    .line 50
    :goto_a
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMinAltitude()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v24, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_b

    :cond_b
    move-object/from16 v24, v0

    const/4 v0, 0x0

    .line 51
    :goto_b
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMaxAltitude()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v25, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_c

    :cond_c
    move-object/from16 v25, v0

    const/4 v0, 0x0

    .line 52
    :goto_c
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getAltitudeGain()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_d

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v26, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_d

    :cond_d
    move-object/from16 v26, v0

    const/4 v0, 0x0

    .line 53
    :goto_d
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getAltitudeLoss()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v27, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_e

    :cond_e
    move-object/from16 v27, v0

    const/4 v0, 0x0

    .line 54
    :goto_e
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getInclineDistance()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v28, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_f

    :cond_f
    move-object/from16 v28, v0

    const/4 v0, 0x0

    .line 55
    :goto_f
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getDeclineDistance()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_10

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v29, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_10

    :cond_10
    move-object/from16 v29, v0

    const/4 v0, 0x0

    .line 56
    :goto_10
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getVo2Max()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v30, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_11

    :cond_11
    move-object/from16 v30, v0

    const/4 v0, 0x0

    .line 57
    :goto_11
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMeanRpm()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v31, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_12

    :cond_12
    move-object/from16 v31, v0

    const/4 v0, 0x0

    .line 58
    :goto_12
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMaxRpm()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_13

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v32, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_13

    :cond_13
    move-object/from16 v32, v0

    const/4 v0, 0x0

    .line 59
    :goto_13
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMeanCalorieBurnRate()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_14

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v33, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_14

    :cond_14
    move-object/from16 v33, v0

    const/4 v0, 0x0

    .line 60
    :goto_14
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getMaxCalorieBurnRate()Ljava/lang/Float;

    move-result-object v1

    if-eqz v1, :cond_15

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    move-object/from16 v34, v0

    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_15

    :cond_15
    move-object/from16 v34, v0

    const/4 v0, 0x0

    .line 61
    :goto_15
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getSwimmingLog()Lcom/samsung/android/sdk/health/data/data/entries/SwimmingLog;

    move-result-object v1

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Lcom/samsung/android/sdk/health/data/data/entries/SwimmingLog;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_16

    :cond_16
    const/4 v1, 0x0

    .line 62
    :goto_16
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getLog()Ljava/util/List;

    move-result-object v35

    move-object/from16 v36, v0

    if-eqz v35, :cond_1c

    move-object/from16 v0, v35

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map\\1":Ljava/lang/Iterable;
    const/16 v35, 0x0

    .line 664
    .local v35, "$i$f$map\\1\\62":I
    move-object/from16 v38, v1

    new-instance v1, Ljava/util/ArrayList;

    move-object/from16 v39, v2

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v1, Ljava/util/Collection;

    .local v1, "destination\\2":Ljava/util/Collection;
    move-object v2, v0

    .local v2, "$this$mapTo\\2":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 665
    .local v3, "$i$f$mapTo\\2\\664":I
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v40

    :goto_17
    invoke-interface/range {v40 .. v40}, Ljava/util/Iterator;->hasNext()Z

    move-result v41

    if-eqz v41, :cond_1b

    invoke-interface/range {v40 .. v40}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v41

    .line 666
    .local v41, "item\\2":Ljava/lang/Object;
    move-object/from16 v42, v41

    check-cast v42, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLog;

    .local v42, "it\\3":Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLog;
    const/16 v43, 0x0

    .line 63
    .local v43, "$i$a$-map-SamsungHealthRepositoryKt$runDto$1\\3\\666\\0":I
    new-instance v44, Lexplorer/Sample;

    .line 64
    invoke-virtual/range {v42 .. v42}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLog;->getTimestamp()Ljava/time/Instant;

    move-result-object v45

    .line 65
    invoke-virtual/range {v42 .. v42}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLog;->getHeartRate()Ljava/lang/Float;

    move-result-object v46

    if-eqz v46, :cond_17

    move-object/from16 v51, v0

    .end local v0    # "$this$map\\1":Ljava/lang/Iterable;
    .local v51, "$this$map\\1":Ljava/lang/Iterable;
    invoke-virtual/range {v46 .. v46}, Ljava/lang/Float;->floatValue()F

    move-result v0

    move-object/from16 v52, v2

    move/from16 v53, v3

    .end local v2    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .end local v3    # "$i$f$mapTo\\2\\664":I
    .local v52, "$this$mapTo\\2":Ljava/lang/Iterable;
    .local v53, "$i$f$mapTo\\2\\664":I
    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    move-object/from16 v46, v0

    goto :goto_18

    .end local v51    # "$this$map\\1":Ljava/lang/Iterable;
    .end local v52    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .end local v53    # "$i$f$mapTo\\2\\664":I
    .restart local v0    # "$this$map\\1":Ljava/lang/Iterable;
    .restart local v2    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .restart local v3    # "$i$f$mapTo\\2\\664":I
    :cond_17
    move-object/from16 v51, v0

    move-object/from16 v52, v2

    move/from16 v53, v3

    .end local v0    # "$this$map\\1":Ljava/lang/Iterable;
    .end local v2    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .end local v3    # "$i$f$mapTo\\2\\664":I
    .restart local v51    # "$this$map\\1":Ljava/lang/Iterable;
    .restart local v52    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .restart local v53    # "$i$f$mapTo\\2\\664":I
    const/16 v46, 0x0

    .line 66
    :goto_18
    invoke-virtual/range {v42 .. v42}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLog;->getCadence()Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    move-object/from16 v47, v0

    goto :goto_19

    :cond_18
    const/16 v47, 0x0

    .line 67
    :goto_19
    invoke-virtual/range {v42 .. v42}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLog;->getSpeed()Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    move-object/from16 v48, v0

    goto :goto_1a

    :cond_19
    const/16 v48, 0x0

    .line 68
    :goto_1a
    invoke-virtual/range {v42 .. v42}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLog;->getPower()Ljava/lang/Float;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    float-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    move-object/from16 v49, v0

    goto :goto_1b

    :cond_1a
    const/16 v49, 0x0

    .line 69
    :goto_1b
    invoke-virtual/range {v42 .. v42}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLog;->getCount()Ljava/lang/Integer;

    move-result-object v50

    .line 63
    invoke-direct/range {v44 .. v50}, Lexplorer/Sample;-><init>(Ljava/time/Instant;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Integer;)V

    .line 70
    move-object/from16 v0, v44

    .line 666
    .end local v42    # "it\\3":Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLog;
    .end local v43    # "$i$a$-map-SamsungHealthRepositoryKt$runDto$1\\3\\666\\0":I
    invoke-interface {v1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v51

    move-object/from16 v2, v52

    move/from16 v3, v53

    goto/16 :goto_17

    .line 667
    .end local v41    # "item\\2":Ljava/lang/Object;
    .end local v51    # "$this$map\\1":Ljava/lang/Iterable;
    .end local v52    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .end local v53    # "$i$f$mapTo\\2\\664":I
    .restart local v0    # "$this$map\\1":Ljava/lang/Iterable;
    .restart local v2    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .restart local v3    # "$i$f$mapTo\\2\\664":I
    :cond_1b
    move-object/from16 v51, v0

    move-object/from16 v52, v2

    move/from16 v53, v3

    .end local v0    # "$this$map\\1":Ljava/lang/Iterable;
    .end local v1    # "destination\\2":Ljava/util/Collection;
    .end local v2    # "$this$mapTo\\2":Ljava/lang/Iterable;
    .end local v3    # "$i$f$mapTo\\2\\664":I
    .restart local v51    # "$this$map\\1":Ljava/lang/Iterable;
    move-object v0, v1

    check-cast v0, Ljava/util/List;

    .line 664
    nop

    .end local v35    # "$i$f$map\\1\\62":I
    .end local v51    # "$this$map\\1":Ljava/lang/Iterable;
    goto :goto_1c

    .line 62
    :cond_1c
    move-object/from16 v38, v1

    move-object/from16 v39, v2

    const/4 v0, 0x0

    .line 72
    :goto_1c
    if-eqz p2, :cond_21

    .line 73
    invoke-virtual/range {p0 .. p0}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseSession;->getRoute()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_20

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map\\4":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 668
    .local v2, "$i$f$map\\4\\73":I
    new-instance v3, Ljava/util/ArrayList;

    move-object/from16 v35, v0

    const/16 v0, 0xa

    invoke-static {v1, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(I)V

    move-object v0, v3

    check-cast v0, Ljava/util/Collection;

    .local v0, "destination\\5":Ljava/util/Collection;
    move-object v3, v1

    .local v3, "$this$mapTo\\5":Ljava/lang/Iterable;
    const/16 v37, 0x0

    .line 669
    .local v37, "$i$f$mapTo\\5\\668":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v40

    :goto_1d
    invoke-interface/range {v40 .. v40}, Ljava/util/Iterator;->hasNext()Z

    move-result v41

    if-eqz v41, :cond_1f

    invoke-interface/range {v40 .. v40}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v41

    .line 670
    .local v41, "item\\5":Ljava/lang/Object;
    move-object/from16 v42, v41

    check-cast v42, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLocation;

    .local v42, "it\\6":Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLocation;
    const/16 v43, 0x0

    .line 74
    .local v43, "$i$a$-map-SamsungHealthRepositoryKt$runDto$2\\6\\670\\0":I
    new-instance v44, Lexplorer/Fix;

    .line 75
    invoke-virtual/range {v42 .. v42}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLocation;->getTimestamp()Ljava/time/Instant;

    move-result-object v45

    .line 76
    move-object/from16 v52, v1

    .end local v1    # "$this$map\\4":Ljava/lang/Iterable;
    .local v52, "$this$map\\4":Ljava/lang/Iterable;
    invoke-virtual/range {v42 .. v42}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLocation;->getLatitude()F

    move-result v1

    move/from16 v53, v2

    .end local v2    # "$i$f$map\\4\\73":I
    .local v53, "$i$f$map\\4\\73":I
    float-to-double v1, v1

    .line 77
    move-wide/from16 v46, v1

    invoke-virtual/range {v42 .. v42}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLocation;->getLongitude()F

    move-result v1

    float-to-double v1, v1

    .line 78
    invoke-virtual/range {v42 .. v42}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLocation;->getAltitude()Ljava/lang/Float;

    move-result-object v48

    if-eqz v48, :cond_1d

    move-wide/from16 v49, v1

    invoke-virtual/range {v48 .. v48}, Ljava/lang/Float;->floatValue()F

    move-result v1

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    goto :goto_1e

    :cond_1d
    move-wide/from16 v49, v1

    const/4 v1, 0x0

    .line 79
    :goto_1e
    invoke-virtual/range {v42 .. v42}, Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLocation;->getAccuracy()Ljava/lang/Float;

    move-result-object v2

    if-eqz v2, :cond_1e

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    move-object/from16 v48, v1

    float-to-double v1, v2

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    move-object/from16 v51, v1

    goto :goto_1f

    :cond_1e
    move-object/from16 v48, v1

    const/16 v51, 0x0

    .line 74
    :goto_1f
    move-wide/from16 v54, v49

    move-object/from16 v50, v48

    move-wide/from16 v48, v54

    invoke-direct/range {v44 .. v51}, Lexplorer/Fix;-><init>(Ljava/time/Instant;DDLjava/lang/Double;Ljava/lang/Double;)V

    .line 80
    move-object/from16 v1, v44

    .line 670
    .end local v42    # "it\\6":Lcom/samsung/android/sdk/health/data/data/entries/ExerciseLocation;
    .end local v43    # "$i$a$-map-SamsungHealthRepositoryKt$runDto$2\\6\\670\\0":I
    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v52

    move/from16 v2, v53

    goto :goto_1d

    .line 671
    .end local v41    # "item\\5":Ljava/lang/Object;
    .end local v52    # "$this$map\\4":Ljava/lang/Iterable;
    .end local v53    # "$i$f$map\\4\\73":I
    .restart local v1    # "$this$map\\4":Ljava/lang/Iterable;
    .restart local v2    # "$i$f$map\\4\\73":I
    :cond_1f
    move-object/from16 v52, v1

    move/from16 v53, v2

    .end local v0    # "destination\\5":Ljava/util/Collection;
    .end local v1    # "$this$map\\4":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map\\4\\73":I
    .end local v3    # "$this$mapTo\\5":Ljava/lang/Iterable;
    .end local v37    # "$i$f$mapTo\\5\\668":I
    .restart local v52    # "$this$map\\4":Ljava/lang/Iterable;
    .restart local v53    # "$i$f$map\\4\\73":I
    check-cast v0, Ljava/util/List;

    .line 668
    move-object/from16 v16, v0

    .end local v52    # "$this$map\\4":Ljava/lang/Iterable;
    .end local v53    # "$i$f$map\\4\\73":I
    goto :goto_20

    .line 73
    :cond_20
    move-object/from16 v35, v0

    const/16 v16, 0x0

    goto :goto_20

    .line 82
    :cond_21
    move-object/from16 v35, v0

    const/16 v16, 0x0

    .line 29
    :goto_20
    new-instance v0, Lexplorer/Run;

    move-object/from16 v1, v35

    move-object/from16 v35, v16

    move-object/from16 v16, v19

    move-object/from16 v19, v22

    move-object/from16 v22, v25

    move-object/from16 v25, v28

    move-object/from16 v28, v31

    move-object/from16 v31, v34

    move-object/from16 v34, v1

    move-object v1, v15

    move-object/from16 v3, v18

    move-object/from16 v18, v21

    move-object/from16 v21, v24

    move-object/from16 v24, v27

    move-object/from16 v27, v30

    move-object/from16 v30, v33

    move-object/from16 v33, v38

    move-object/from16 v2, v39

    move-object v15, v13

    move-object v13, v14

    move-object v14, v12

    move-object/from16 v12, v17

    move-object/from16 v17, v20

    move-object/from16 v20, v23

    move-object/from16 v23, v26

    move-object/from16 v26, v29

    move-object/from16 v29, v32

    move-object/from16 v32, v36

    invoke-direct/range {v0 .. v35}, Lexplorer/Run;-><init>(Lexplorer/Origin;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/lang/Double;DLjava/lang/Integer;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    .line 83
    return-object v0
.end method
