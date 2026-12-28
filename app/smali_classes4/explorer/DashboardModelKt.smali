.class public final Lexplorer/DashboardModelKt;
.super Ljava/lang/Object;
.source "DashboardModel.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nDashboardModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 DashboardModel.kt\nexplorer/DashboardModelKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 4 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,132:1\n1#2:133\n216#3,2:134\n216#3,2:136\n216#3:138\n217#3:144\n774#4:139\n865#4,2:140\n1869#4,2:142\n1869#4,2:145\n*S KotlinDebug\n*F\n+ 1 DashboardModel.kt\nexplorer/DashboardModelKt\n*L\n20#1:134,2\n21#1:136,2\n24#1:138\n24#1:144\n26#1:139\n26#1:140,2\n27#1:142,2\n29#1:145,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u000e\n\u0002\u0018\u0002\n\u0000\u001a\n\u0010\u0000\u001a\u00020\u0001*\u00020\u0002\u00a8\u0006\u0003"
    }
    d2 = {
        "diagnostics",
        "",
        "Lexplorer/Snapshot;",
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


# direct methods
.method public static final diagnostics(Lexplorer/Snapshot;)Ljava/lang/String;
    .locals 25
    .param p0, "$this$diagnostics"    # Lexplorer/Snapshot;

    const-string v0, "<this>"

    move-object/from16 v1, p0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object v2, v0

    .local v2, "$this$diagnostics_u24lambda_u247\\1":Ljava/lang/StringBuilder;
    const/4 v3, 0x0

    .line 13
    .local v3, "$i$a$-buildString-DashboardModelKt$diagnostics$1\\1\\12\\0":I
    invoke-virtual {v1}, Lexplorer/Snapshot;->getConnection()Lexplorer/Connection;

    move-result-object v4

    invoke-virtual {v4}, Lexplorer/Connection;->getHealth()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lexplorer/Snapshot;->getConnection()Lexplorer/Connection;

    move-result-object v5

    invoke-virtual {v5}, Lexplorer/Connection;->getSdk()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Lexplorer/Snapshot;->getConnection()Lexplorer/Connection;

    move-result-object v6

    invoke-virtual {v6}, Lexplorer/Connection;->getStatus()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Samsung Health "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " \u00b7 SDK "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0xa

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 14
    invoke-virtual {v1}, Lexplorer/Snapshot;->getConnection()Lexplorer/Connection;

    move-result-object v4

    invoke-virtual {v4}, Lexplorer/Connection;->getError()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 133
    .local v4, "it\\2":Ljava/lang/String;
    const/4 v7, 0x0

    .line 14
    .local v7, "$i$a$-let-DashboardModelKt$diagnostics$1$1\\2\\14\\1":I
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 15
    .end local v4    # "it\\2":Ljava/lang/String;
    .end local v7    # "$i$a$-let-DashboardModelKt$diagnostics$1$1\\2\\14\\1":I
    :cond_0
    invoke-virtual {v1}, Lexplorer/Snapshot;->getZone()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lexplorer/Snapshot;->getLastRefresh()Ljava/time/Instant;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Zone "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, " \u00b7 last successful read "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 16
    const-string v4, "Samsung Health sync time unavailable"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 17
    nop

    .line 18
    const-string v4, "SDK types \u00b7 EXERCISE, EXERCISE_LOCATION, HEART_RATE, SLEEP, SLEEP_GOAL, STEPS, STEPS_GOAL, ENERGY_SCORE, BLOOD_OXYGEN, BODY_COMPOSITION, SKIN_TEMPERATURE, ACTIVITY_SUMMARY, FLOORS_CLIMBED"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 20
    invoke-virtual {v1}, Lexplorer/Snapshot;->getConnection()Lexplorer/Connection;

    move-result-object v4

    invoke-virtual {v4}, Lexplorer/Connection;->getCheckErrors()Ljava/util/Map;

    move-result-object v4

    .local v4, "$this$forEach\\3":Ljava/util/Map;
    const/4 v7, 0x0

    .line 134
    .local v7, "$i$f$forEach\\3\\20":I
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .local v9, "element\\3":Ljava/util/Map$Entry;
    const/4 v10, 0x0

    .local v10, "$i$a$-forEach-DashboardModelKt$diagnostics$1$2\\4\\134\\1":I
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .local v11, "name\\4":Ljava/lang/String;
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 20
    .local v12, "detail\\4":Ljava/lang/String;
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "Check "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 134
    .end local v10    # "$i$a$-forEach-DashboardModelKt$diagnostics$1$2\\4\\134\\1":I
    .end local v11    # "name\\4":Ljava/lang/String;
    .end local v12    # "detail\\4":Ljava/lang/String;
    nop

    .end local v9    # "element\\3":Ljava/util/Map$Entry;
    goto :goto_0

    .line 135
    :cond_1
    nop

    .line 21
    .end local v4    # "$this$forEach\\3":Ljava/util/Map;
    .end local v7    # "$i$f$forEach\\3\\20":I
    invoke-virtual {v1}, Lexplorer/Snapshot;->getConnection()Lexplorer/Connection;

    move-result-object v4

    invoke-virtual {v4}, Lexplorer/Connection;->getPermissions()Ljava/util/Map;

    move-result-object v4

    .local v4, "$this$forEach\\5":Ljava/util/Map;
    const/4 v7, 0x0

    .line 136
    .local v7, "$i$f$forEach\\5\\21":I
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .local v9, "element\\5":Ljava/util/Map$Entry;
    const/4 v10, 0x0

    .local v10, "$i$a$-forEach-DashboardModelKt$diagnostics$1$3\\6\\136\\1":I
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .local v11, "key\\6":Ljava/lang/String;
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    .line 22
    .local v12, "value\\6":Z
    if-eqz v12, :cond_2

    const-string v13, "Granted"

    goto :goto_2

    :cond_2
    const-string v13, "Denied / not granted"

    :goto_2
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    const-string v15, " READ \u00b7 "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 23
    nop

    .line 136
    .end local v10    # "$i$a$-forEach-DashboardModelKt$diagnostics$1$3\\6\\136\\1":I
    .end local v11    # "key\\6":Ljava/lang/String;
    .end local v12    # "value\\6":Z
    nop

    .end local v9    # "element\\5":Ljava/util/Map$Entry;
    goto :goto_1

    .line 137
    :cond_3
    nop

    .line 24
    .end local v4    # "$this$forEach\\5":Ljava/util/Map;
    .end local v7    # "$i$f$forEach\\5\\21":I
    invoke-virtual {v1}, Lexplorer/Snapshot;->getPanels()Ljava/util/Map;

    move-result-object v4

    .local v4, "$this$forEach\\7":Ljava/util/Map;
    const/4 v7, 0x0

    .line 138
    .local v7, "$i$f$forEach\\7\\24":I
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    .local v9, "element\\7":Ljava/util/Map$Entry;
    const/4 v10, 0x0

    .local v10, "$i$a$-forEach-DashboardModelKt$diagnostics$1$4\\8\\138\\1":I
    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .local v11, "key\\8":Ljava/lang/String;
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lexplorer/Panel;

    .line 25
    .local v12, "p\\8":Lexplorer/Panel;
    invoke-virtual {v12}, Lexplorer/Panel;->getRows()Ljava/util/List;

    move-result-object v13

    check-cast v13, Ljava/lang/Iterable;

    .line 26
    nop

    .local v13, "$this$filter\\9":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 139
    .local v14, "$i$f$filter\\9\\26":I
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    check-cast v15, Ljava/util/Collection;

    .local v15, "destination\\10":Ljava/util/Collection;
    move-object/from16 v16, v13

    .local v16, "$this$filterTo\\10":Ljava/lang/Iterable;
    const/16 v17, 0x0

    .line 140
    .local v17, "$i$f$filterTo\\10\\139":I
    invoke-interface/range {v16 .. v16}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_4
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_5

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element\\10":Ljava/lang/Object;
    move-object/from16 v20, v6

    check-cast v20, Lexplorer/Metric;

    .local v20, "it\\11":Lexplorer/Metric;
    const/16 v21, 0x0

    .line 26
    .local v21, "$i$a$-filter-DashboardModelKt$diagnostics$1$4$1\\11\\140\\8":I
    move-object/from16 v22, v0

    const/4 v0, 0x2

    new-array v0, v0, [Lexplorer/Status;

    const/16 v23, 0x0

    sget-object v24, Lexplorer/Status;->ERROR:Lexplorer/Status;

    aput-object v24, v0, v23

    const/16 v23, 0x1

    sget-object v24, Lexplorer/Status;->UNSUPPORTED:Lexplorer/Status;

    aput-object v24, v0, v23

    invoke-static {v0}, Lkotlin/collections/SetsKt;->setOf([Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-virtual/range {v20 .. v20}, Lexplorer/Metric;->getStatus()Lexplorer/Status;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    .line 140
    .end local v20    # "it\\11":Lexplorer/Metric;
    .end local v21    # "$i$a$-filter-DashboardModelKt$diagnostics$1$4$1\\11\\140\\8":I
    if-eqz v0, :cond_4

    invoke-interface {v15, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_4
    const/16 v6, 0xa

    move-object/from16 v1, p0

    move-object/from16 v0, v22

    goto :goto_4

    .line 141
    .end local v6    # "element\\10":Ljava/lang/Object;
    :cond_5
    move-object/from16 v22, v0

    .end local v15    # "destination\\10":Ljava/util/Collection;
    .end local v16    # "$this$filterTo\\10":Ljava/lang/Iterable;
    .end local v17    # "$i$f$filterTo\\10\\139":I
    move-object v0, v15

    check-cast v0, Ljava/util/List;

    .line 139
    nop

    .end local v13    # "$this$filter\\9":Ljava/lang/Iterable;
    .end local v14    # "$i$f$filter\\9\\26":I
    check-cast v0, Ljava/lang/Iterable;

    .line 27
    nop

    .local v0, "$this$forEach\\12":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 142
    .local v1, "$i$f$forEach\\12\\27":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element\\12":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lexplorer/Metric;

    .local v14, "it\\13":Lexplorer/Metric;
    const/4 v15, 0x0

    .line 27
    .local v15, "$i$a$-forEach-DashboardModelKt$diagnostics$1$4$2\\13\\142\\8":I
    move-object/from16 v16, v0

    .end local v0    # "$this$forEach\\12":Ljava/lang/Iterable;
    .local v16, "$this$forEach\\12":Ljava/lang/Iterable;
    invoke-virtual {v14}, Lexplorer/Metric;->getLabel()Ljava/lang/String;

    move-result-object v0

    move/from16 v17, v1

    .end local v1    # "$i$f$forEach\\12\\27":I
    .local v17, "$i$f$forEach\\12\\27":I
    invoke-virtual {v14}, Lexplorer/Metric;->getValue()Ljava/lang/String;

    move-result-object v1

    move/from16 v18, v3

    .end local v3    # "$i$a$-buildString-DashboardModelKt$diagnostics$1\\1\\12\\0":I
    .local v18, "$i$a$-buildString-DashboardModelKt$diagnostics$1\\1\\12\\0":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 142
    .end local v14    # "it\\13":Lexplorer/Metric;
    .end local v15    # "$i$a$-forEach-DashboardModelKt$diagnostics$1$4$2\\13\\142\\8":I
    move-object/from16 v0, v16

    move/from16 v1, v17

    move/from16 v3, v18

    .end local v13    # "element\\12":Ljava/lang/Object;
    goto :goto_5

    .line 143
    .end local v16    # "$this$forEach\\12":Ljava/lang/Iterable;
    .end local v17    # "$i$f$forEach\\12\\27":I
    .end local v18    # "$i$a$-buildString-DashboardModelKt$diagnostics$1\\1\\12\\0":I
    .restart local v0    # "$this$forEach\\12":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$forEach\\12\\27":I
    .restart local v3    # "$i$a$-buildString-DashboardModelKt$diagnostics$1\\1\\12\\0":I
    :cond_6
    move-object/from16 v16, v0

    move/from16 v17, v1

    move/from16 v18, v3

    .line 28
    .end local v0    # "$this$forEach\\12":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach\\12\\27":I
    .end local v3    # "$i$a$-buildString-DashboardModelKt$diagnostics$1\\1\\12\\0":I
    .restart local v18    # "$i$a$-buildString-DashboardModelKt$diagnostics$1\\1\\12\\0":I
    nop

    .line 138
    .end local v10    # "$i$a$-forEach-DashboardModelKt$diagnostics$1$4\\8\\138\\1":I
    .end local v11    # "key\\8":Ljava/lang/String;
    .end local v12    # "p\\8":Lexplorer/Panel;
    move-object/from16 v1, p0

    move-object/from16 v0, v22

    const/16 v6, 0xa

    .end local v9    # "element\\7":Ljava/util/Map$Entry;
    goto/16 :goto_3

    .line 144
    .end local v18    # "$i$a$-buildString-DashboardModelKt$diagnostics$1\\1\\12\\0":I
    .restart local v3    # "$i$a$-buildString-DashboardModelKt$diagnostics$1\\1\\12\\0":I
    :cond_7
    move-object/from16 v22, v0

    move/from16 v18, v3

    .line 29
    .end local v3    # "$i$a$-buildString-DashboardModelKt$diagnostics$1\\1\\12\\0":I
    .end local v4    # "$this$forEach\\7":Ljava/util/Map;
    .end local v7    # "$i$f$forEach\\7\\24":I
    .restart local v18    # "$i$a$-buildString-DashboardModelKt$diagnostics$1\\1\\12\\0":I
    invoke-virtual/range {p0 .. p0}, Lexplorer/Snapshot;->getQueries()Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEach\\14":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 145
    .local v1, "$i$f$forEach\\14\\29":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element\\14":Ljava/lang/Object;
    move-object v6, v4

    check-cast v6, Lexplorer/Query;

    .local v6, "it\\15":Lexplorer/Query;
    const/4 v7, 0x0

    .line 30
    .local v7, "$i$a$-forEach-DashboardModelKt$diagnostics$1$5\\15\\145\\1":I
    nop

    .line 31
    invoke-virtual {v6}, Lexplorer/Query;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6}, Lexplorer/Query;->getRange()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6}, Lexplorer/Query;->getMs()J

    move-result-wide v10

    invoke-virtual {v6}, Lexplorer/Query;->getRecords()Ljava/lang/Integer;

    move-result-object v12

    if-nez v12, :cond_8

    const-string v12, "\u2014"

    :cond_8
    invoke-virtual {v6}, Lexplorer/Query;->getError()Ljava/lang/String;

    move-result-object v13

    if-nez v13, :cond_9

    const-string v13, ""

    :cond_9
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v14, " "

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " ms \u00b7 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " records "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 30
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const/16 v9, 0xa

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 33
    nop

    .line 145
    .end local v6    # "it\\15":Lexplorer/Query;
    .end local v7    # "$i$a$-forEach-DashboardModelKt$diagnostics$1$5\\15\\145\\1":I
    nop

    .end local v4    # "element\\14":Ljava/lang/Object;
    goto :goto_6

    .line 146
    :cond_a
    nop

    .line 34
    .end local v0    # "$this$forEach\\14":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEach\\14\\29":I
    nop

    .line 12
    .end local v2    # "$this$diagnostics_u24lambda_u247\\1":Ljava/lang/StringBuilder;
    .end local v18    # "$i$a$-buildString-DashboardModelKt$diagnostics$1\\1\\12\\0":I
    invoke-virtual/range {v22 .. v22}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 34
    return-object v0
.end method
