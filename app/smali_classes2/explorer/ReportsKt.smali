.class public final Lexplorer/ReportsKt;
.super Ljava/lang/Object;
.source "Reports.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nReports.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Reports.kt\nexplorer/ReportsKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 Maps.kt\nkotlin/collections/MapsKt__MapsKt\n*L\n1#1,154:1\n1617#2,9:155\n1869#2:164\n1870#2:166\n1626#2:167\n1617#2,9:168\n1869#2:177\n1870#2:179\n1626#2:180\n1563#2:181\n1634#2,3:182\n1788#2,4:185\n1617#2,9:190\n1869#2:199\n1870#2:201\n1626#2:202\n1563#2:204\n1634#2,3:205\n1252#2,2:210\n827#2:212\n855#2,2:213\n1255#2:215\n1#3:165\n1#3:178\n1#3:189\n1#3:200\n1#3:203\n465#4:208\n415#4:209\n*S KotlinDebug\n*F\n+ 1 Reports.kt\nexplorer/ReportsKt\n*L\n66#1:155,9\n66#1:164\n66#1:166\n66#1:167\n67#1:168,9\n67#1:177\n67#1:179\n67#1:180\n69#1:181\n69#1:182,3\n76#1:185,4\n94#1:190,9\n94#1:199\n94#1:201\n94#1:202\n108#1:204\n108#1:205,3\n136#1:210,2\n138#1:212\n138#1:213,2\n136#1:215\n66#1:165\n67#1:178\n94#1:200\n136#1:208\n136#1:209\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\n\u0010\u0000\u001a\u00020\u0001*\u00020\u0002\u001a\u0012\u0010\u0003\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0004\u001a\u00020\u0005\u001a\u0010\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006*\u00020\u0008\u001a\n\u0010\t\u001a\u00020\n*\u00020\n\u001a\n\u0010\t\u001a\u00020\u000b*\u00020\u000b\u00a8\u0006\u000c"
    }
    d2 = {
        "report",
        "Lexplorer/Panel;",
        "Lexplorer/Run;",
        "gpsReport",
        "granted",
        "",
        "",
        "Lexplorer/Metric;",
        "Lexplorer/Sleep;",
        "redacted",
        "Lexplorer/Origin;",
        "Lexplorer/Snapshot;",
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


# direct methods
.method public static final gpsReport(Lexplorer/Run;Z)Lexplorer/Panel;
    .locals 19
    .param p0, "$this$gpsReport"    # Lexplorer/Run;
    .param p1, "granted"    # Z

    const-string v0, "<this>"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 63
    const-string v0, "Exercise location"

    if-nez p1, :cond_0

    .line 64
    new-instance v2, Lexplorer/Panel;

    new-instance v3, Lexplorer/Metric;

    const-string v4, "Permission denied"

    sget-object v5, Lexplorer/Status;->DENIED:Lexplorer/Status;

    invoke-direct {v3, v0, v4, v5}, Lexplorer/Metric;-><init>(Ljava/lang/String;Ljava/lang/String;Lexplorer/Status;)V

    invoke-static {v3}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const/16 v11, 0xfe

    const/4 v12, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v2 .. v12}, Lexplorer/Panel;-><init>(Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v2

    .line 65
    :cond_0
    invoke-virtual {v1}, Lexplorer/Run;->getRoute()Ljava/util/List;

    move-result-object v2

    if-nez v2, :cond_1

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v2

    .line 66
    .local v2, "fixes":Ljava/util/List;
    :cond_1
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 155
    .local v4, "$i$f$mapNotNull":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .local v5, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v3

    .local v6, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 163
    .local v7, "$i$f$mapNotNullTo":I
    move-object v8, v6

    .local v8, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v9, 0x0

    .line 164
    .local v9, "$i$f$forEach":I
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    .local v11, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v12, v11

    .local v12, "element$iv$iv":Ljava/lang/Object;
    const/4 v13, 0x0

    .line 163
    .local v13, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v14, v12

    check-cast v14, Lexplorer/Fix;

    .local v14, "it":Lexplorer/Fix;
    const/4 v15, 0x0

    .line 66
    .local v15, "$i$a$-mapNotNull-ReportsKt$gpsReport$a$1":I
    invoke-virtual {v14}, Lexplorer/Fix;->getAltitudeM()Ljava/lang/Double;

    move-result-object v14

    .line 163
    .end local v14    # "it":Lexplorer/Fix;
    .end local v15    # "$i$a$-mapNotNull-ReportsKt$gpsReport$a$1":I
    if-eqz v14, :cond_2

    .line 165
    .local v14, "it$iv$iv":Ljava/lang/Object;
    const/4 v15, 0x0

    .line 163
    .local v15, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v5, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 164
    .end local v12    # "element$iv$iv":Ljava/lang/Object;
    .end local v13    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v14    # "it$iv$iv":Ljava/lang/Object;
    .end local v15    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_2
    nop

    .end local v11    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_0

    .line 166
    :cond_3
    nop

    .line 167
    .end local v8    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v9    # "$i$f$forEach":I
    nop

    .end local v5    # "destination$iv$iv":Ljava/util/Collection;
    .end local v6    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapNotNullTo":I
    check-cast v5, Ljava/util/List;

    .line 155
    nop

    .line 66
    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNull":I
    nop

    .line 67
    .local v5, "a":Ljava/util/List;
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .restart local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 168
    .restart local v4    # "$i$f$mapNotNull":I
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    check-cast v6, Ljava/util/Collection;

    .local v6, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v3

    .local v7, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 176
    .local v8, "$i$f$mapNotNullTo":I
    move-object v9, v7

    .local v9, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 177
    .local v10, "$i$f$forEach":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_5

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    .local v12, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v13, v12

    .local v13, "element$iv$iv":Ljava/lang/Object;
    const/4 v14, 0x0

    .line 176
    .local v14, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move-object v15, v13

    check-cast v15, Lexplorer/Fix;

    .local v15, "it":Lexplorer/Fix;
    const/16 v16, 0x0

    .line 67
    .local v16, "$i$a$-mapNotNull-ReportsKt$gpsReport$acc$1":I
    invoke-virtual {v15}, Lexplorer/Fix;->getAccuracyM()Ljava/lang/Double;

    move-result-object v15

    .line 176
    .end local v15    # "it":Lexplorer/Fix;
    .end local v16    # "$i$a$-mapNotNull-ReportsKt$gpsReport$acc$1":I
    if-eqz v15, :cond_4

    .line 178
    .local v15, "it$iv$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 176
    .local v16, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v6, v15}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 177
    .end local v13    # "element$iv$iv":Ljava/lang/Object;
    .end local v14    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v15    # "it$iv$iv":Ljava/lang/Object;
    .end local v16    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_4
    nop

    .end local v12    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_1

    .line 179
    :cond_5
    nop

    .line 180
    .end local v9    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$forEach":I
    nop

    .end local v6    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapNotNullTo":I
    check-cast v6, Ljava/util/List;

    .line 168
    nop

    .line 67
    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapNotNull":I
    nop

    .line 68
    .local v6, "acc":Ljava/util/List;
    invoke-static {v2}, Lexplorer/ModelKt;->distance(Ljava/util/List;)Ljava/lang/Double;

    move-result-object v3

    .line 69
    .local v3, "d":Ljava/lang/Double;
    move-object v4, v2

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 181
    .local v7, "$i$f$map":I
    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v4, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v8, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v4

    .local v10, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 182
    .local v11, "$i$f$mapTo":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_6

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 183
    .local v13, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lexplorer/Fix;

    .local v14, "it":Lexplorer/Fix;
    const/4 v15, 0x0

    .line 69
    .local v15, "$i$a$-map-ReportsKt$gpsReport$stats$1":I
    invoke-virtual {v14}, Lexplorer/Fix;->getTime()Ljava/time/Instant;

    move-result-object v14

    .line 183
    .end local v14    # "it":Lexplorer/Fix;
    .end local v15    # "$i$a$-map-ReportsKt$gpsReport$stats$1":I
    invoke-interface {v8, v14}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 184
    .end local v13    # "item$iv$iv":Ljava/lang/Object;
    :cond_6
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapTo":I
    check-cast v8, Ljava/util/List;

    .line 181
    nop

    .line 69
    .end local v4    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$map":I
    invoke-static {v8}, Lexplorer/ModelKt;->stats(Ljava/util/List;)Lexplorer/Stats;

    move-result-object v4

    .line 70
    .local v4, "stats":Lexplorer/Stats;
    nop

    .line 72
    const/16 v7, 0xe

    new-array v7, v7, [Lexplorer/Metric;

    const-string v8, "Granted"

    invoke-static {v0, v8}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    const/4 v8, 0x0

    aput-object v0, v7, v8

    .line 73
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const-string v10, "Route"

    if-eqz v0, :cond_7

    new-instance v0, Lexplorer/Metric;

    const-string v11, "No GPS returned"

    sget-object v12, Lexplorer/Status;->EMPTY:Lexplorer/Status;

    invoke-direct {v0, v10, v11, v12}, Lexplorer/Metric;-><init>(Ljava/lang/String;Ljava/lang/String;Lexplorer/Status;)V

    goto :goto_3

    .line 74
    :cond_7
    const-string v0, "Recorded"

    invoke-static {v10, v0}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    :goto_3
    const/4 v10, 0x1

    aput-object v0, v7, v10

    .line 72
    nop

    .line 75
    invoke-virtual {v1}, Lexplorer/Run;->getRoute()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_4

    :cond_8
    const/4 v0, 0x0

    :goto_4
    const-string v12, "Coordinates"

    invoke-static {v12, v0}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    const/4 v12, 0x2

    aput-object v0, v7, v12

    .line 72
    nop

    .line 76
    invoke-virtual {v1}, Lexplorer/Run;->getRoute()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_c

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 185
    .local v12, "$i$f$count":I
    instance-of v13, v0, Ljava/util/Collection;

    if-eqz v13, :cond_9

    move-object v13, v0

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_9

    move v13, v8

    goto :goto_6

    .line 186
    :cond_9
    const/4 v13, 0x0

    .line 187
    .local v13, "count$iv":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :cond_a
    :goto_5
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_b

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    .local v15, "element$iv":Ljava/lang/Object;
    move-object/from16 v16, v15

    check-cast v16, Lexplorer/Fix;

    .local v16, "it":Lexplorer/Fix;
    const/16 v17, 0x0

    .line 76
    .local v17, "$i$a$-count-ReportsKt$gpsReport$1":I
    invoke-virtual/range {v16 .. v16}, Lexplorer/Fix;->valid()Z

    move-result v16

    .line 187
    .end local v16    # "it":Lexplorer/Fix;
    .end local v17    # "$i$a$-count-ReportsKt$gpsReport$1":I
    if-eqz v16, :cond_a

    add-int/lit8 v13, v13, 0x1

    if-gez v13, :cond_a

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    .end local v15    # "element$iv":Ljava/lang/Object;
    goto :goto_5

    .line 188
    :cond_b
    nop

    .end local v0    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$count":I
    .end local v13    # "count$iv":I
    :goto_6
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_7

    .line 76
    :cond_c
    const/4 v0, 0x0

    :goto_7
    const-string v12, "Valid coordinates"

    invoke-static {v12, v0}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    const/4 v12, 0x3

    aput-object v0, v7, v12

    .line 72
    nop

    .line 77
    invoke-virtual {v1}, Lexplorer/Run;->getRoute()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_d

    .line 189
    nop

    .local v0, "it":Ljava/util/List;
    const/4 v12, 0x0

    .line 77
    .local v12, "$i$a$-let-ReportsKt$gpsReport$2":I
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    .end local v0    # "it":Ljava/util/List;
    .end local v12    # "$i$a$-let-ReportsKt$gpsReport$2":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_8

    :cond_d
    const/4 v0, 0x0

    :goto_8
    const-string v12, "With altitude"

    invoke-static {v12, v0}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    const/4 v12, 0x4

    aput-object v0, v7, v12

    .line 72
    nop

    .line 78
    invoke-virtual {v1}, Lexplorer/Run;->getRoute()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 189
    nop

    .restart local v0    # "it":Ljava/util/List;
    const/4 v12, 0x0

    .line 78
    .local v12, "$i$a$-let-ReportsKt$gpsReport$3":I
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v0

    .end local v0    # "it":Ljava/util/List;
    .end local v12    # "$i$a$-let-ReportsKt$gpsReport$3":I
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_9

    :cond_e
    const/4 v0, 0x0

    :goto_9
    const-string v12, "With accuracy"

    invoke-static {v12, v0}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    const/4 v12, 0x5

    aput-object v0, v7, v12

    .line 72
    nop

    .line 79
    move-object v0, v5

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->minOrNull(Ljava/lang/Iterable;)Ljava/lang/Double;

    move-result-object v0

    const-string v12, "Minimum altitude (m)"

    invoke-static {v12, v0}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    const/4 v12, 0x6

    aput-object v0, v7, v12

    .line 72
    nop

    .line 80
    move-object v0, v5

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->maxOrNull(Ljava/lang/Iterable;)Ljava/lang/Double;

    move-result-object v0

    const-string v12, "Maximum altitude (m)"

    invoke-static {v12, v0}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    const/4 v12, 0x7

    aput-object v0, v7, v12

    .line 72
    nop

    .line 81
    nop

    .line 189
    move-object v0, v6

    .restart local v0    # "it":Ljava/util/List;
    const/4 v12, 0x0

    .line 81
    .local v12, "$i$a$-takeIf-ReportsKt$gpsReport$4":I
    move-object v13, v0

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    xor-int/2addr v13, v10

    .end local v0    # "it":Ljava/util/List;
    .end local v12    # "$i$a$-takeIf-ReportsKt$gpsReport$4":I
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_f

    move-object v0, v6

    goto :goto_a

    :cond_f
    const/4 v0, 0x0

    :goto_a
    if-eqz v0, :cond_10

    check-cast v0, Ljava/lang/Iterable;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->averageOfDouble(Ljava/lang/Iterable;)D

    move-result-wide v12

    invoke-static {v12, v13}, Lexplorer/ModelKt;->f(D)Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    :cond_10
    const/4 v0, 0x0

    :goto_b
    const-string v12, "Mean accuracy (m)"

    invoke-static {v12, v0}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    const/16 v12, 0x8

    aput-object v0, v7, v12

    .line 72
    nop

    .line 82
    if-eqz v3, :cond_11

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v12

    invoke-static {v12, v13}, Lexplorer/ModelKt;->f(D)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_11
    const/4 v0, 0x0

    :goto_c
    const-string v12, "Haversine (m)"

    invoke-static {v12, v0}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    const/16 v12, 0x9

    aput-object v0, v7, v12

    .line 72
    nop

    .line 83
    invoke-virtual {v4}, Lexplorer/Stats;->getFirst()Ljava/time/Instant;

    move-result-object v0

    const-wide v12, 0x408f400000000000L    # 1000.0

    if-eqz v0, :cond_12

    .line 189
    nop

    .local v0, "it":Ljava/time/Instant;
    const/4 v14, 0x0

    .line 83
    .local v14, "$i$a$-let-ReportsKt$gpsReport$5":I
    invoke-virtual {v1}, Lexplorer/Run;->getStart()Ljava/time/Instant;

    move-result-object v15

    check-cast v15, Ljava/time/temporal/Temporal;

    move-object v8, v0

    check-cast v8, Ljava/time/temporal/Temporal;

    invoke-static {v15, v8}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v8

    move v15, v9

    invoke-virtual {v8}, Ljava/time/Duration;->toMillis()J

    move-result-wide v9

    long-to-double v8, v9

    div-double/2addr v8, v12

    .end local v0    # "it":Ljava/time/Instant;
    .end local v14    # "$i$a$-let-ReportsKt$gpsReport$5":I
    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_d

    :cond_12
    move v15, v9

    const/4 v0, 0x0

    :goto_d
    const-string v8, "Start to first fix (s)"

    invoke-static {v8, v0}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    aput-object v0, v7, v15

    .line 72
    nop

    .line 84
    invoke-virtual {v4}, Lexplorer/Stats;->getLast()Ljava/time/Instant;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 189
    nop

    .restart local v0    # "it":Ljava/time/Instant;
    const/4 v8, 0x0

    .line 84
    .local v8, "$i$a$-let-ReportsKt$gpsReport$6":I
    move-object v9, v0

    check-cast v9, Ljava/time/temporal/Temporal;

    invoke-virtual {v1}, Lexplorer/Run;->getEnd()Ljava/time/Instant;

    move-result-object v10

    check-cast v10, Ljava/time/temporal/Temporal;

    invoke-static {v9, v10}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v9

    invoke-virtual {v9}, Ljava/time/Duration;->toMillis()J

    move-result-wide v9

    long-to-double v9, v9

    div-double/2addr v9, v12

    .end local v0    # "it":Ljava/time/Instant;
    .end local v8    # "$i$a$-let-ReportsKt$gpsReport$6":I
    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_e

    :cond_13
    const/4 v0, 0x0

    :goto_e
    const-string v8, "Last fix to finish (s)"

    invoke-static {v8, v0}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    const/16 v8, 0xb

    aput-object v0, v7, v8

    .line 72
    nop

    .line 85
    invoke-static {v1}, Lexplorer/TicketBridge;->detailMeters(Lexplorer/Run;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_17

    move-object v8, v0

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    .line 189
    nop

    .local v8, "it":D
    const/4 v10, 0x0

    .line 85
    .local v10, "$i$a$-takeIf-ReportsKt$gpsReport$7":I
    const-wide/16 v12, 0x0

    cmpl-double v12, v8, v12

    if-lez v12, :cond_14

    const/4 v8, 0x1

    goto :goto_f

    :cond_14
    const/4 v8, 0x0

    .end local v8    # "it":D
    .end local v10    # "$i$a$-takeIf-ReportsKt$gpsReport$7":I
    :goto_f
    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_15

    goto :goto_10

    :cond_15
    const/4 v0, 0x0

    :goto_10
    if-eqz v0, :cond_17

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v8

    .line 189
    nop

    .local v8, "m":D
    const/4 v0, 0x0

    .line 85
    .local v0, "$i$a$-let-ReportsKt$gpsReport$8":I
    if-eqz v3, :cond_16

    move-object v10, v3

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v12

    .line 189
    .local v12, "it":D
    const/4 v10, 0x0

    .line 85
    .local v10, "$i$a$-let-ReportsKt$gpsReport$8$1":I
    sub-double v14, v12, v8

    const/16 v11, 0x64

    move/from16 v17, v0

    .end local v0    # "$i$a$-let-ReportsKt$gpsReport$8":I
    .local v17, "$i$a$-let-ReportsKt$gpsReport$8":I
    int-to-double v0, v11

    mul-double/2addr v14, v0

    div-double/2addr v14, v8

    .end local v10    # "$i$a$-let-ReportsKt$gpsReport$8$1":I
    .end local v12    # "it":D
    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    goto :goto_11

    .end local v17    # "$i$a$-let-ReportsKt$gpsReport$8":I
    .restart local v0    # "$i$a$-let-ReportsKt$gpsReport$8":I
    :cond_16
    move/from16 v17, v0

    .end local v0    # "$i$a$-let-ReportsKt$gpsReport$8":I
    .restart local v17    # "$i$a$-let-ReportsKt$gpsReport$8":I
    const/4 v0, 0x0

    goto :goto_11

    .end local v8    # "m":D
    .end local v17    # "$i$a$-let-ReportsKt$gpsReport$8":I
    :cond_17
    const/4 v0, 0x0

    :goto_11
    const-string v1, "GPS \u2212 Samsung (%)"

    invoke-static {v1, v0}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    const/16 v1, 0xc

    aput-object v0, v7, v1

    .line 72
    nop

    .line 86
    invoke-static/range {p0 .. p0}, Lexplorer/TicketBridge;->detailMeters(Lexplorer/Run;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_19

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    .line 189
    nop

    .local v0, "it":D
    const/4 v8, 0x0

    .line 86
    .local v8, "$i$a$-let-ReportsKt$gpsReport$9":I
    if-eqz v3, :cond_18

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    sub-double/2addr v9, v0

    invoke-static {v9, v10}, Lexplorer/ModelKt;->f(D)Ljava/lang/String;

    move-result-object v9

    move-object v11, v9

    goto :goto_12

    :cond_18
    const/4 v11, 0x0

    goto :goto_12

    .end local v0    # "it":D
    .end local v8    # "$i$a$-let-ReportsKt$gpsReport$9":I
    :cond_19
    const/4 v11, 0x0

    :goto_12
    const-string v0, "GPS \u2212 Samsung (m)"

    invoke-static {v0, v11}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v0

    const/16 v1, 0xd

    aput-object v0, v7, v1

    .line 72
    nop

    .line 71
    invoke-static {v7}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    .line 87
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const-string v7, "GPS"

    if-eqz v1, :cond_1a

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v1

    goto :goto_13

    :cond_1a
    invoke-static {v4, v7}, Lexplorer/ModelKt;->rows(Lexplorer/Stats;Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    :goto_13
    check-cast v1, Ljava/lang/Iterable;

    .line 71
    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v9

    .line 70
    nop

    .line 88
    invoke-static {v7, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/MapsKt;->mapOf(Lkotlin/Pair;)Ljava/util/Map;

    move-result-object v13

    .line 70
    new-instance v8, Lexplorer/Panel;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0xee

    const/16 v18, 0x0

    invoke-direct/range {v8 .. v18}, Lexplorer/Panel;-><init>(Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v8
.end method

.method public static final redacted(Lexplorer/Origin;)Lexplorer/Origin;
    .locals 11
    .param p0, "$this$redacted"    # Lexplorer/Origin;

    const-string v0, "<this>"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 131
    const/16 v9, 0x5a

    const/4 v10, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v1, p0

    .end local p0    # "$this$redacted":Lexplorer/Origin;
    .local v1, "$this$redacted":Lexplorer/Origin;
    invoke-static/range {v1 .. v10}, Lexplorer/Origin;->copy$default(Lexplorer/Origin;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/time/Instant;Ljava/lang/String;Ljava/lang/Integer;ILjava/lang/Object;)Lexplorer/Origin;

    move-result-object p0

    return-object p0
.end method

.method public static final redacted(Lexplorer/Snapshot;)Lexplorer/Snapshot;
    .locals 65
    .param p0, "$this$redacted"    # Lexplorer/Snapshot;

    const-string v0, "<this>"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    nop

    .line 136
    invoke-virtual {v1}, Lexplorer/Snapshot;->getPanels()Ljava/util/Map;

    move-result-object v0

    .local v0, "$this$mapValues$iv":Ljava/util/Map;
    const/4 v2, 0x0

    .line 208
    .local v2, "$i$f$mapValues":I
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v4

    invoke-static {v4}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v3, Ljava/util/Map;

    .local v3, "destination$iv$iv":Ljava/util/Map;
    move-object v4, v0

    .local v4, "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    const/4 v5, 0x0

    .line 209
    .local v5, "$i$f$mapValuesTo":I
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$associateByTo$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 210
    .local v7, "$i$f$associateByTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 211
    .local v9, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Ljava/util/Map$Entry;

    .local v10, "it$iv$iv":Ljava/util/Map$Entry;
    const/4 v11, 0x0

    .line 209
    .local v11, "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1$iv$iv":I
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    .line 211
    .end local v10    # "it$iv$iv":Ljava/util/Map$Entry;
    .end local v11    # "$i$a$-associateByTo-MapsKt__MapsKt$mapValuesTo$1$iv$iv":I
    move-object v11, v9

    check-cast v11, Ljava/util/Map$Entry;

    const/4 v12, 0x0

    .local v12, "$i$a$-mapValues-ReportsKt$redacted$1":I
    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    move-object v13, v11

    check-cast v13, Lexplorer/Panel;

    .line 137
    .local v13, "p":Lexplorer/Panel;
    nop

    .line 138
    invoke-virtual {v13}, Lexplorer/Panel;->getRows()Ljava/util/List;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    .local v11, "$this$filterNot$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 212
    .local v14, "$i$f$filterNot":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/Collection;

    .local v15, "destination$iv$iv":Ljava/util/Collection;
    move-object/from16 v16, v11

    .local v16, "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 213
    .local v17, "$i$f$filterNotTo":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_1
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_1

    move-object/from16 v24, v0

    .end local v0    # "$this$mapValues$iv":Ljava/util/Map;
    .local v24, "$this$mapValues$iv":Ljava/util/Map;
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .local v0, "element$iv$iv":Ljava/lang/Object;
    move-object/from16 v19, v0

    check-cast v19, Lexplorer/Metric;

    .local v19, "it":Lexplorer/Metric;
    const/16 v20, 0x0

    .line 138
    .local v20, "$i$a$-filterNot-ReportsKt$redacted$1$1":I
    invoke-virtual {v13}, Lexplorer/Panel;->getPrivateLabels()Ljava/util/Set;

    move-result-object v1

    move/from16 v25, v2

    .end local v2    # "$i$f$mapValues":I
    .local v25, "$i$f$mapValues":I
    invoke-virtual/range {v19 .. v19}, Lexplorer/Metric;->getLabel()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    .line 213
    .end local v19    # "it":Lexplorer/Metric;
    .end local v20    # "$i$a$-filterNot-ReportsKt$redacted$1$1":I
    if-nez v1, :cond_0

    invoke-interface {v15, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_0
    move-object/from16 v1, p0

    move-object/from16 v0, v24

    move/from16 v2, v25

    goto :goto_1

    .line 214
    .end local v24    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v25    # "$i$f$mapValues":I
    .local v0, "$this$mapValues$iv":Ljava/util/Map;
    .restart local v2    # "$i$f$mapValues":I
    :cond_1
    move-object/from16 v24, v0

    move/from16 v25, v2

    .end local v0    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v2    # "$i$f$mapValues":I
    .end local v15    # "destination$iv$iv":Ljava/util/Collection;
    .end local v16    # "$this$filterNotTo$iv$iv":Ljava/lang/Iterable;
    .end local v17    # "$i$f$filterNotTo":I
    .restart local v24    # "$this$mapValues$iv":Ljava/util/Map;
    .restart local v25    # "$i$f$mapValues":I
    move-object v0, v15

    check-cast v0, Ljava/util/List;

    .line 212
    nop

    .line 140
    .end local v11    # "$this$filterNot$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$filterNot":I
    invoke-virtual {v13}, Lexplorer/Panel;->getRun()Lexplorer/Run;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    move-object/from16 v26, v1

    .local v26, "it":Lexplorer/Run;
    const/4 v1, 0x0

    .line 142
    .local v1, "$i$a$-let-ReportsKt$redacted$1$2":I
    invoke-virtual/range {v26 .. v26}, Lexplorer/Run;->getOrigin()Lexplorer/Origin;

    move-result-object v11

    invoke-static {v11}, Lexplorer/ReportsKt;->redacted(Lexplorer/Origin;)Lexplorer/Origin;

    move-result-object v27

    .line 141
    nop

    .line 142
    nop

    .line 141
    nop

    .line 143
    nop

    .line 144
    nop

    .line 141
    nop

    .line 146
    nop

    .line 141
    nop

    .line 145
    nop

    .line 141
    const/16 v63, 0x1

    const/16 v64, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const-wide/16 v35, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    const/16 v57, 0x0

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x0

    const v62, 0x7ffffff2

    invoke-static/range {v26 .. v64}, Lexplorer/Run;->copy$default(Lexplorer/Run;Lexplorer/Origin;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/lang/Double;DLjava/lang/Integer;Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/Double;Ljava/lang/String;Ljava/util/List;Ljava/util/List;IILjava/lang/Object;)Lexplorer/Run;

    move-result-object v11

    .line 147
    nop

    .line 140
    .end local v1    # "$i$a$-let-ReportsKt$redacted$1$2":I
    .end local v26    # "it":Lexplorer/Run;
    move-object v15, v11

    goto :goto_2

    :cond_2
    move-object v15, v2

    .line 149
    :goto_2
    invoke-virtual {v13}, Lexplorer/Panel;->getSleep()Lexplorer/Sleep;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 203
    move-object/from16 v26, v1

    .local v26, "it":Lexplorer/Sleep;
    const/4 v1, 0x0

    .line 149
    .local v1, "$i$a$-let-ReportsKt$redacted$1$3":I
    invoke-virtual/range {v26 .. v26}, Lexplorer/Sleep;->getOrigin()Lexplorer/Origin;

    move-result-object v11

    invoke-static {v11}, Lexplorer/ReportsKt;->redacted(Lexplorer/Origin;)Lexplorer/Origin;

    move-result-object v33

    const/16 v34, 0x3f

    const/16 v35, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-static/range {v26 .. v35}, Lexplorer/Sleep;->copy$default(Lexplorer/Sleep;Ljava/time/Instant;Ljava/time/Instant;Ljava/time/Duration;Ljava/util/List;Ljava/lang/Integer;Ljava/time/Duration;Lexplorer/Origin;ILjava/lang/Object;)Lexplorer/Sleep;

    move-result-object v1

    move-object/from16 v16, v1

    .end local v1    # "$i$a$-let-ReportsKt$redacted$1$3":I
    .end local v26    # "it":Lexplorer/Sleep;
    goto :goto_3

    :cond_3
    move-object/from16 v16, v2

    .line 150
    :goto_3
    invoke-virtual {v13}, Lexplorer/Panel;->getEnergy()Lexplorer/Energy;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 203
    move-object/from16 v17, v1

    .local v17, "it":Lexplorer/Energy;
    const/4 v1, 0x0

    .line 150
    .local v1, "$i$a$-let-ReportsKt$redacted$1$4":I
    invoke-virtual/range {v17 .. v17}, Lexplorer/Energy;->getOrigin()Lexplorer/Origin;

    move-result-object v2

    invoke-static {v2}, Lexplorer/ReportsKt;->redacted(Lexplorer/Origin;)Lexplorer/Origin;

    move-result-object v21

    const/16 v22, 0x7

    const/16 v23, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v17 .. v23}, Lexplorer/Energy;->copy$default(Lexplorer/Energy;Ljava/lang/Double;Ljava/time/Instant;Ljava/time/Instant;Lexplorer/Origin;ILjava/lang/Object;)Lexplorer/Energy;

    move-result-object v2

    move-object/from16 v17, v2

    .end local v1    # "$i$a$-let-ReportsKt$redacted$1$4":I
    .end local v17    # "it":Lexplorer/Energy;
    goto :goto_4

    :cond_4
    move-object/from16 v17, v2

    .line 137
    :goto_4
    const/16 v22, 0xf0

    const/16 v23, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object v14, v0

    invoke-static/range {v13 .. v23}, Lexplorer/Panel;->copy$default(Lexplorer/Panel;Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;ILjava/lang/Object;)Lexplorer/Panel;

    move-result-object v0

    .line 151
    nop

    .line 211
    .end local v12    # "$i$a$-mapValues-ReportsKt$redacted$1":I
    .end local v13    # "p":Lexplorer/Panel;
    invoke-interface {v3, v10, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v1, p0

    move-object/from16 v0, v24

    move/from16 v2, v25

    goto/16 :goto_0

    .line 215
    .end local v9    # "element$iv$iv$iv":Ljava/lang/Object;
    .end local v24    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v25    # "$i$f$mapValues":I
    .restart local v0    # "$this$mapValues$iv":Ljava/util/Map;
    .restart local v2    # "$i$f$mapValues":I
    :cond_5
    move-object/from16 v24, v0

    move/from16 v25, v2

    .line 209
    .end local v0    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v2    # "$i$f$mapValues":I
    .end local v6    # "$this$associateByTo$iv$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$associateByTo":I
    .restart local v24    # "$this$mapValues$iv":Ljava/util/Map;
    .restart local v25    # "$i$f$mapValues":I
    nop

    .line 208
    .end local v3    # "destination$iv$iv":Ljava/util/Map;
    .end local v4    # "$this$mapValuesTo$iv$iv":Ljava/util/Map;
    .end local v5    # "$i$f$mapValuesTo":I
    nop

    .line 134
    .end local v24    # "$this$mapValues$iv":Ljava/util/Map;
    .end local v25    # "$i$f$mapValues":I
    const/16 v10, 0xfd

    const/4 v11, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v1, p0

    .restart local v3    # "destination$iv$iv":Ljava/util/Map;
    invoke-static/range {v1 .. v11}, Lexplorer/Snapshot;->copy$default(Lexplorer/Snapshot;Lexplorer/Connection;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/time/Instant;ZZZILjava/lang/Object;)Lexplorer/Snapshot;

    move-result-object v0

    .line 153
    .end local v3    # "destination$iv$iv":Ljava/util/Map;
    return-object v0
.end method

.method public static final report(Lexplorer/Run;)Lexplorer/Panel;
    .locals 21
    .param p0, "$this$report"    # Lexplorer/Run;

    const-string v0, "<this>"

    move-object/from16 v3, p0

    invoke-static {v3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-virtual {v3}, Lexplorer/Run;->getStart()Ljava/time/Instant;

    move-result-object v0

    check-cast v0, Ljava/time/temporal/Temporal;

    invoke-virtual {v3}, Lexplorer/Run;->getEnd()Ljava/time/Instant;

    move-result-object v1

    check-cast v1, Ljava/time/temporal/Temporal;

    invoke-static {v0, v1}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v0

    .line 8
    .local v0, "elapsed":Ljava/time/Duration;
    invoke-virtual {v3}, Lexplorer/Run;->getCountType()Ljava/lang/String;

    move-result-object v1

    const-string v2, "STRIDE"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v3}, Lexplorer/Run;->getCount()Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v3}, Lexplorer/Run;->getCount()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-lez v1, :cond_0

    invoke-static {v3}, Lexplorer/TicketBridge;->detailMeters(Lexplorer/Run;)Ljava/lang/Double;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    invoke-virtual {v3}, Lexplorer/Run;->getCount()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-double v6, v1

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Lexplorer/ModelKt;->f(D)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    .line 7
    :goto_0
    move-object v12, v1

    .line 9
    .local v12, "length":Ljava/lang/String;
    new-instance v1, Lexplorer/Panel;

    .line 11
    const/16 v4, 0x29

    new-array v4, v4, [Lexplorer/Metric;

    invoke-virtual {v3}, Lexplorer/Run;->getOrigin()Lexplorer/Origin;

    move-result-object v5

    invoke-virtual {v5}, Lexplorer/Origin;->getUid()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Record ID"

    invoke-static {v6, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/4 v7, 0x0

    aput-object v5, v4, v7

    .line 12
    const-string v5, "Exercise"

    invoke-virtual {v3}, Lexplorer/Run;->getType()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/4 v8, 0x1

    aput-object v5, v4, v8

    .line 11
    nop

    .line 13
    invoke-virtual {v3}, Lexplorer/Run;->getTitle()Ljava/lang/String;

    move-result-object v5

    const-string v9, "Title"

    invoke-static {v9, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/4 v10, 0x2

    aput-object v5, v4, v10

    .line 11
    nop

    .line 14
    invoke-virtual {v3}, Lexplorer/Run;->getOrigin()Lexplorer/Origin;

    move-result-object v5

    invoke-virtual {v5}, Lexplorer/Origin;->getApp()Ljava/lang/String;

    move-result-object v5

    const-string v11, "Source app"

    invoke-static {v11, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/4 v11, 0x3

    aput-object v5, v4, v11

    .line 11
    nop

    .line 15
    invoke-virtual {v3}, Lexplorer/Run;->getOrigin()Lexplorer/Origin;

    move-result-object v5

    invoke-virtual {v5}, Lexplorer/Origin;->getDeviceId()Ljava/lang/String;

    move-result-object v5

    const-string v13, "Device ID"

    invoke-static {v13, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/4 v14, 0x4

    aput-object v5, v4, v14

    .line 11
    nop

    .line 16
    invoke-virtual {v3}, Lexplorer/Run;->getOrigin()Lexplorer/Origin;

    move-result-object v5

    invoke-virtual {v5}, Lexplorer/Origin;->getOffset()Ljava/lang/String;

    move-result-object v5

    const-string v15, "Source offset"

    invoke-static {v15, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/4 v15, 0x5

    aput-object v5, v4, v15

    .line 11
    nop

    .line 17
    invoke-virtual {v3}, Lexplorer/Run;->getStart()Ljava/time/Instant;

    move-result-object v5

    invoke-static {v5, v2, v8, v2}, Lexplorer/ModelKt;->local$default(Ljava/time/Instant;Ljava/time/ZoneId;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    move/from16 v16, v7

    const-string v7, "Start"

    invoke-static {v7, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/4 v7, 0x6

    aput-object v5, v4, v7

    .line 11
    nop

    .line 18
    invoke-virtual {v3}, Lexplorer/Run;->getEnd()Ljava/time/Instant;

    move-result-object v5

    invoke-static {v5, v2, v8, v2}, Lexplorer/ModelKt;->local$default(Ljava/time/Instant;Ljava/time/ZoneId;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "End"

    invoke-static {v7, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/4 v7, 0x7

    aput-object v5, v4, v7

    .line 11
    nop

    .line 19
    const-string v5, "Exercise duration"

    invoke-virtual {v3}, Lexplorer/Run;->getDuration()Ljava/time/Duration;

    move-result-object v7

    invoke-static {v5, v7}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/16 v7, 0x8

    aput-object v5, v4, v7

    .line 11
    nop

    .line 20
    const-string v5, "Elapsed"

    invoke-static {v5, v0}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/16 v7, 0x9

    aput-object v5, v4, v7

    .line 11
    nop

    .line 21
    invoke-virtual {v3}, Lexplorer/Run;->getDuration()Ljava/time/Duration;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/time/Duration;->minus(Ljava/time/Duration;)Ljava/time/Duration;

    move-result-object v5

    const-string v7, "Elapsed \u2212 exercise"

    invoke-static {v7, v5}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/16 v7, 0xa

    aput-object v5, v4, v7

    .line 11
    nop

    .line 22
    invoke-static {v3}, Lexplorer/TicketBridge;->detailMeters(Lexplorer/Run;)Ljava/lang/Double;

    move-result-object v5

    invoke-static {v5}, Lexplorer/ModelKt;->km(Ljava/lang/Double;)Ljava/lang/Double;

    move-result-object v5

    const-string v7, "Distance (km)"

    invoke-static {v7, v5}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/16 v7, 0xb

    aput-object v5, v4, v7

    .line 11
    nop

    .line 23
    invoke-virtual {v3}, Lexplorer/Run;->getKcal()D

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    const-string v7, "Energy (kcal)"

    invoke-static {v7, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/16 v7, 0xc

    aput-object v5, v4, v7

    .line 11
    nop

    .line 24
    const-string v5, "Count type"

    invoke-virtual {v3}, Lexplorer/Run;->getCountType()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/16 v7, 0xd

    aput-object v5, v4, v7

    .line 11
    nop

    .line 25
    const-string v5, "Movement count"

    invoke-virtual {v3}, Lexplorer/Run;->getCount()Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v5, v7}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/16 v7, 0xe

    aput-object v5, v4, v7

    .line 11
    nop

    .line 26
    const-string v5, "Explicit step count"

    invoke-static {v5}, Lexplorer/ModelKt;->unsupported(Ljava/lang/String;)Lexplorer/Metric;

    move-result-object v5

    const/16 v7, 0xf

    aput-object v5, v4, v7

    .line 11
    nop

    .line 27
    invoke-virtual {v3}, Lexplorer/Run;->getComment()Ljava/lang/String;

    move-result-object v5

    const-string v7, "Comments"

    invoke-static {v7, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v5

    const/16 v17, 0x10

    aput-object v5, v4, v17

    .line 11
    nop

    .line 28
    invoke-static {v3}, Lexplorer/TicketBridge;->detailMeanSpeed(Lexplorer/Run;)Ljava/lang/Double;

    move-result-object v5

    const-wide v17, 0x400ccccccccccccdL    # 3.6

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v19

    mul-double v19, v19, v17

    invoke-static/range {v19 .. v20}, Lexplorer/ModelKt;->f(D)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_1
    move-object v5, v2

    :goto_1
    const-string v2, "Mean speed (km/h)"

    invoke-static {v2, v5}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x11

    aput-object v2, v4, v5

    .line 11
    nop

    .line 29
    invoke-virtual {v3}, Lexplorer/Run;->getMaxSpeed()Ljava/lang/Double;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v19

    mul-double v19, v19, v17

    invoke-static/range {v19 .. v20}, Lexplorer/ModelKt;->f(D)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    const-string v5, "Peak speed (km/h)"

    invoke-static {v5, v2}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x12

    aput-object v2, v4, v5

    .line 11
    nop

    .line 30
    invoke-static {v3}, Lexplorer/TicketBridge;->detailMeanSpeed(Lexplorer/Run;)Ljava/lang/Double;

    move-result-object v2

    invoke-static {v2}, Lexplorer/ModelKt;->paceLabel(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "Mean pace (min/km)"

    invoke-static {v5, v2}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x13

    aput-object v2, v4, v5

    .line 11
    nop

    .line 31
    invoke-virtual {v3}, Lexplorer/Run;->getMaxSpeed()Ljava/lang/Double;

    move-result-object v2

    invoke-static {v2}, Lexplorer/ModelKt;->paceLabel(Ljava/lang/Double;)Ljava/lang/String;

    move-result-object v2

    const-string v5, "Peak speed pace (min/km)"

    invoke-static {v5, v2}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x14

    aput-object v2, v4, v5

    .line 11
    nop

    .line 32
    const-string v2, "Mean HR (bpm)"

    invoke-virtual {v3}, Lexplorer/Run;->getMeanHr()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x15

    aput-object v2, v4, v5

    .line 11
    nop

    .line 33
    const-string v2, "Min HR (bpm)"

    invoke-virtual {v3}, Lexplorer/Run;->getMinHr()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x16

    aput-object v2, v4, v5

    .line 11
    nop

    .line 34
    const-string v2, "Peak HR (bpm)"

    invoke-virtual {v3}, Lexplorer/Run;->getMaxHr()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x17

    aput-object v2, v4, v5

    .line 11
    nop

    .line 35
    const-string v2, "Mean cadence (/min)"

    invoke-virtual {v3}, Lexplorer/Run;->getMeanCadence()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x18

    aput-object v2, v4, v5

    .line 11
    nop

    .line 36
    const-string v2, "Peak cadence (/min)"

    invoke-virtual {v3}, Lexplorer/Run;->getMaxCadence()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x19

    aput-object v2, v4, v5

    .line 11
    nop

    .line 37
    const-string v2, "Mean power (W)"

    invoke-virtual {v3}, Lexplorer/Run;->getMeanPower()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x1a

    aput-object v2, v4, v5

    .line 11
    nop

    .line 38
    const-string v2, "Peak power (W)"

    invoke-virtual {v3}, Lexplorer/Run;->getMaxPower()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x1b

    aput-object v2, v4, v5

    .line 11
    nop

    .line 39
    new-instance v2, Lexplorer/Metric;

    .line 40
    nop

    .line 41
    nop

    .line 42
    if-nez v12, :cond_3

    sget-object v5, Lexplorer/Status;->EMPTY:Lexplorer/Status;

    goto :goto_3

    :cond_3
    sget-object v5, Lexplorer/Status;->ESTIMATED:Lexplorer/Status;

    .line 39
    :goto_3
    move/from16 v17, v8

    const-string v8, "Estimated m/step if STRIDE counts steps"

    invoke-direct {v2, v8, v12, v5}, Lexplorer/Metric;-><init>(Ljava/lang/String;Ljava/lang/String;Lexplorer/Status;)V

    const/16 v5, 0x1c

    aput-object v2, v4, v5

    .line 11
    nop

    .line 44
    const-string v2, "Min altitude (m)"

    invoke-virtual {v3}, Lexplorer/Run;->getMinAltitude()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x1d

    aput-object v2, v4, v5

    .line 11
    nop

    .line 45
    const-string v2, "Max altitude (m)"

    invoke-virtual {v3}, Lexplorer/Run;->getMaxAltitude()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x1e

    aput-object v2, v4, v5

    .line 11
    nop

    .line 46
    const-string v2, "Gain (m)"

    invoke-virtual {v3}, Lexplorer/Run;->getGain()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x1f

    aput-object v2, v4, v5

    .line 11
    nop

    .line 47
    const-string v2, "Loss (m)"

    invoke-virtual {v3}, Lexplorer/Run;->getLoss()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x20

    aput-object v2, v4, v5

    .line 11
    nop

    .line 48
    const-string v2, "Incline (m)"

    invoke-virtual {v3}, Lexplorer/Run;->getIncline()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x21

    aput-object v2, v4, v5

    .line 11
    nop

    .line 49
    const-string v2, "Decline (m)"

    invoke-virtual {v3}, Lexplorer/Run;->getDecline()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x22

    aput-object v2, v4, v5

    .line 11
    nop

    .line 50
    const-string v2, "VO\u2082 max"

    invoke-virtual {v3}, Lexplorer/Run;->getVo2Max()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x23

    aput-object v2, v4, v5

    .line 11
    nop

    .line 51
    const-string v2, "Mean RPM"

    invoke-virtual {v3}, Lexplorer/Run;->getMeanRpm()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x24

    aput-object v2, v4, v5

    .line 11
    nop

    .line 52
    const-string v2, "Peak RPM"

    invoke-virtual {v3}, Lexplorer/Run;->getMaxRpm()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x25

    aput-object v2, v4, v5

    .line 11
    nop

    .line 53
    const-string v2, "Mean calorie burn rate"

    invoke-virtual {v3}, Lexplorer/Run;->getMeanCalorieBurnRate()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x26

    aput-object v2, v4, v5

    .line 11
    nop

    .line 54
    const-string v2, "Peak calorie burn rate"

    invoke-virtual {v3}, Lexplorer/Run;->getMaxCalorieBurnRate()Ljava/lang/Double;

    move-result-object v5

    invoke-static {v2, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v5, 0x27

    aput-object v2, v4, v5

    .line 11
    nop

    .line 55
    invoke-virtual {v3}, Lexplorer/Run;->getSwimmingLog()Ljava/lang/String;

    move-result-object v2

    const-string v5, "Swimming log"

    invoke-static {v5, v2}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v2

    const/16 v8, 0x28

    aput-object v2, v4, v8

    .line 11
    nop

    .line 10
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 57
    nop

    .line 9
    nop

    .line 58
    new-array v4, v15, [Ljava/lang/String;

    aput-object v6, v4, v16

    aput-object v9, v4, v17

    aput-object v13, v4, v10

    aput-object v7, v4, v11

    aput-object v5, v4, v14

    invoke-static {v4}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v9

    .line 9
    const/16 v10, 0x7c

    const/4 v11, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v1 .. v11}, Lexplorer/Panel;-><init>(Ljava/util/List;Lexplorer/Run;Lexplorer/Sleep;Lexplorer/Energy;Ljava/util/Map;Ljava/util/Map;ZLjava/util/Set;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v1
.end method

.method public static final report(Lexplorer/Sleep;)Ljava/util/List;
    .locals 20
    .param p0, "$this$report"    # Lexplorer/Sleep;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Sleep;",
            ")",
            "Ljava/util/List<",
            "Lexplorer/Metric;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    const-string v1, "<this>"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 93
    const/4 v1, 0x3

    new-array v2, v1, [Ljava/lang/String;

    const-string v3, "LIGHT"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "DEEP"

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "REM"

    const/4 v6, 0x2

    aput-object v3, v2, v6

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 94
    .local v2, "phases":Ljava/util/List;
    move-object v3, v2

    check-cast v3, Ljava/lang/Iterable;

    .local v3, "$this$mapNotNull$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 190
    .local v7, "$i$f$mapNotNull":I
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v3

    .local v9, "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    const/4 v10, 0x0

    .line 198
    .local v10, "$i$f$mapNotNullTo":I
    move-object v11, v9

    .local v11, "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 199
    .local v12, "$i$f$forEach":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .local v14, "element$iv$iv$iv":Ljava/lang/Object;
    move-object v15, v14

    .local v15, "element$iv$iv":Ljava/lang/Object;
    const/16 v16, 0x0

    .line 198
    .local v16, "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    move/from16 v17, v1

    move-object v1, v15

    check-cast v1, Ljava/lang/String;

    .local v1, "it":Ljava/lang/String;
    const/16 v18, 0x0

    .line 94
    .local v18, "$i$a$-mapNotNull-ReportsKt$report$asleep$1":I
    invoke-static {v0, v1}, Lexplorer/ModelKt;->minutes(Lexplorer/Sleep;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v1

    .line 198
    .end local v1    # "it":Ljava/lang/String;
    .end local v18    # "$i$a$-mapNotNull-ReportsKt$report$asleep$1":I
    if-eqz v1, :cond_0

    .line 200
    .local v1, "it$iv$iv":Ljava/lang/Object;
    const/16 v18, 0x0

    .line 198
    .local v18, "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    invoke-interface {v8, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 199
    .end local v1    # "it$iv$iv":Ljava/lang/Object;
    .end local v15    # "element$iv$iv":Ljava/lang/Object;
    .end local v16    # "$i$a$-forEach-CollectionsKt___CollectionsKt$mapNotNullTo$1$iv$iv":I
    .end local v18    # "$i$a$-let-CollectionsKt___CollectionsKt$mapNotNullTo$1$1$iv$iv":I
    :cond_0
    move/from16 v1, v17

    .end local v14    # "element$iv$iv$iv":Ljava/lang/Object;
    goto :goto_0

    .line 201
    :cond_1
    move/from16 v17, v1

    .line 202
    .end local v11    # "$this$forEach$iv$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$forEach":I
    nop

    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapNotNullTo$iv$iv":Ljava/lang/Iterable;
    .end local v10    # "$i$f$mapNotNullTo":I
    move-object v1, v8

    check-cast v1, Ljava/util/List;

    .line 190
    nop

    .line 94
    .end local v3    # "$this$mapNotNull$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapNotNull":I
    move-object v3, v1

    .line 203
    .local v3, "it":Ljava/util/List;
    const/4 v7, 0x0

    .line 94
    .local v7, "$i$a$-takeIf-ReportsKt$report$asleep$2":I
    move-object v8, v3

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    .end local v3    # "it":Ljava/util/List;
    .end local v7    # "$i$a$-takeIf-ReportsKt$report$asleep$2":I
    const/4 v3, 0x0

    if-nez v8, :cond_2

    goto :goto_1

    :cond_2
    move-object v1, v3

    :goto_1
    if-eqz v1, :cond_3

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->sumOfDouble(Ljava/lang/Iterable;)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    goto :goto_2

    :cond_3
    move-object v1, v3

    .line 95
    .local v1, "asleep":Ljava/lang/Double;
    :goto_2
    invoke-virtual {v0}, Lexplorer/Sleep;->getStart()Ljava/time/Instant;

    move-result-object v7

    check-cast v7, Ljava/time/temporal/Temporal;

    invoke-virtual {v0}, Lexplorer/Sleep;->getEnd()Ljava/time/Instant;

    move-result-object v8

    check-cast v8, Ljava/time/temporal/Temporal;

    invoke-static {v7, v8}, Ljava/time/Duration;->between(Ljava/time/temporal/Temporal;Ljava/time/temporal/Temporal;)Ljava/time/Duration;

    move-result-object v7

    invoke-virtual {v7}, Ljava/time/Duration;->toMillis()J

    move-result-wide v7

    .line 97
    .local v7, "elapsed":J
    const/16 v9, 0x8

    new-array v9, v9, [Lexplorer/Metric;

    invoke-virtual {v0}, Lexplorer/Sleep;->getStart()Ljava/time/Instant;

    move-result-object v10

    invoke-static {v10, v3, v5, v3}, Lexplorer/ModelKt;->local$default(Ljava/time/Instant;Ljava/time/ZoneId;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "Sleep start"

    invoke-static {v11, v10}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v10

    aput-object v10, v9, v4

    .line 98
    invoke-virtual {v0}, Lexplorer/Sleep;->getEnd()Ljava/time/Instant;

    move-result-object v4

    invoke-static {v4, v3, v5, v3}, Lexplorer/ModelKt;->local$default(Ljava/time/Instant;Ljava/time/ZoneId;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v10, "Wake"

    invoke-static {v10, v4}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v4

    aput-object v4, v9, v5

    .line 97
    nop

    .line 99
    const-string v4, "Session duration"

    invoke-virtual {v0}, Lexplorer/Sleep;->getDuration()Ljava/time/Duration;

    move-result-object v5

    invoke-static {v4, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v4

    aput-object v4, v9, v6

    .line 97
    nop

    .line 100
    const-string v4, "Record duration"

    invoke-virtual {v0}, Lexplorer/Sleep;->getRecordDuration()Ljava/time/Duration;

    move-result-object v5

    invoke-static {v4, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v4

    aput-object v4, v9, v17

    .line 97
    nop

    .line 101
    const-string v4, "Sleep score \u00b7 record"

    invoke-virtual {v0}, Lexplorer/Sleep;->getScore()Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v4, v5}, Lexplorer/ModelKt;->direct(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v4

    const/4 v5, 0x4

    aput-object v4, v9, v5

    .line 97
    nop

    .line 102
    invoke-virtual {v0}, Lexplorer/Sleep;->getStages()Ljava/util/List;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_3

    :cond_4
    move-object v4, v3

    :goto_3
    const-string v5, "Stage records"

    invoke-static {v5, v4}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v4

    const/4 v5, 0x5

    aput-object v4, v9, v5

    .line 97
    nop

    .line 103
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    invoke-static {v4, v5}, Lexplorer/ModelKt;->f(D)Ljava/lang/String;

    move-result-object v4

    goto :goto_4

    :cond_5
    move-object v4, v3

    :goto_4
    const-string v5, "Staged sleep (min)"

    invoke-static {v5, v4}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v4

    const/4 v5, 0x6

    aput-object v4, v9, v5

    .line 97
    nop

    .line 105
    nop

    .line 106
    const-wide/16 v4, 0x0

    cmp-long v4, v7, v4

    if-lez v4, :cond_6

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    const-wide v10, 0x4156e36000000000L    # 6000000.0

    long-to-double v12, v7

    div-double/2addr v10, v12

    mul-double/2addr v4, v10

    invoke-static {v4, v5}, Lexplorer/ModelKt;->f(D)Ljava/lang/String;

    move-result-object v4

    goto :goto_5

    :cond_6
    move-object v4, v3

    .line 104
    :goto_5
    const-string v5, "Staged sleep efficiency (%)"

    invoke-static {v5, v4}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v4

    const/4 v5, 0x7

    aput-object v4, v9, v5

    .line 97
    nop

    .line 96
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/util/Collection;

    .line 108
    move-object v5, v2

    check-cast v5, Ljava/util/Collection;

    const-string v6, "AWAKE"

    invoke-static {v5, v6}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 204
    .local v6, "$i$f$map":I
    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v5, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v9, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v5

    .local v10, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 205
    .local v11, "$i$f$mapTo":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_6
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_8

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .line 206
    .local v13, "item$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Ljava/lang/String;

    .local v14, "it":Ljava/lang/String;
    const/4 v15, 0x0

    .line 108
    .local v15, "$i$a$-map-ReportsKt$report$1":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v17, v1

    .end local v1    # "asleep":Ljava/lang/Double;
    .local v17, "asleep":Ljava/lang/Double;
    const-string v1, " (min)"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v14}, Lexplorer/ModelKt;->minutes(Lexplorer/Sleep;Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v3

    if-eqz v3, :cond_7

    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Lexplorer/ModelKt;->f(D)Ljava/lang/String;

    move-result-object v3

    goto :goto_7

    :cond_7
    const/4 v3, 0x0

    :goto_7
    invoke-static {v1, v3}, Lexplorer/ModelKt;->calc(Ljava/lang/String;Ljava/lang/Object;)Lexplorer/Metric;

    move-result-object v1

    .line 206
    .end local v14    # "it":Ljava/lang/String;
    .end local v15    # "$i$a$-map-ReportsKt$report$1":I
    invoke-interface {v9, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, v17

    const/4 v3, 0x0

    goto :goto_6

    .line 207
    .end local v13    # "item$iv$iv":Ljava/lang/Object;
    .end local v17    # "asleep":Ljava/lang/Double;
    .restart local v1    # "asleep":Ljava/lang/Double;
    :cond_8
    move-object/from16 v17, v1

    .end local v1    # "asleep":Ljava/lang/Double;
    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapTo":I
    .restart local v17    # "asleep":Ljava/lang/Double;
    move-object v1, v9

    check-cast v1, Ljava/util/List;

    .line 204
    nop

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    check-cast v1, Ljava/lang/Iterable;

    .line 96
    invoke-static {v4, v1}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/util/Collection;

    .line 108
    const-string v3, "HRV"

    invoke-static {v3}, Lexplorer/ModelKt;->unsupported(Ljava/lang/String;)Lexplorer/Metric;

    move-result-object v3

    .line 96
    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->plus(Ljava/util/Collection;Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    return-object v1
.end method
