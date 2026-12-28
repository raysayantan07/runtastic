.class public final Lexplorer/BibKt;
.super Ljava/lang/Object;
.source "Bib.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBib.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Bib.kt\nexplorer/BibKt\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,105:1\n1788#2,4:106\n*S KotlinDebug\n*F\n+ 1 Bib.kt\nexplorer/BibKt\n*L\n60#1:106,4\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000*\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0007\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u0015\u001a\u001c\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u000c\u0010\u0003\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001H\u0000\u001a.\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u00012\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00062\u0006\u0010\u0008\u001a\u00020\u00062\u0006\u0010\t\u001a\u00020\u0006H\u0000\u001a\u0016\u0010\n\u001a\u00020\u000b2\u000c\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001H\u0000\u001a(\u0010\r\u001a\n\u0012\u0004\u0012\u00020\u0002\u0018\u00010\u00012\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u0011\u001a\u00020\u0012H\u0000"
    }
    d2 = {
        "bibHandles",
        "",
        "Lexplorer/BibPoint;",
        "corners",
        "bibBox",
        "l",
        "",
        "t",
        "r",
        "b",
        "validBib",
        "",
        "p",
        "detectBib",
        "w",
        "",
        "h",
        "pixels",
        ""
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
.method public static final bibBox(FFFF)Ljava/util/List;
    .locals 3
    .param p0, "l"    # F
    .param p1, "t"    # F
    .param p2, "r"    # F
    .param p3, "b"    # F
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFFF)",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;"
        }
    .end annotation

    .line 10
    const/4 v0, 0x4

    new-array v0, v0, [Lexplorer/BibPoint;

    new-instance v1, Lexplorer/BibPoint;

    invoke-direct {v1, p0, p1}, Lexplorer/BibPoint;-><init>(FF)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Lexplorer/BibPoint;

    invoke-direct {v1, p2, p1}, Lexplorer/BibPoint;-><init>(FF)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    new-instance v1, Lexplorer/BibPoint;

    invoke-direct {v1, p2, p3}, Lexplorer/BibPoint;-><init>(FF)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lexplorer/BibPoint;

    invoke-direct {v1, p0, p3}, Lexplorer/BibPoint;-><init>(FF)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lexplorer/BibKt;->bibHandles(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static final bibHandles(Ljava/util/List;)Ljava/util/List;
    .locals 12
    .param p0, "corners"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;)",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;"
        }
    .end annotation

    const-string v0, "corners"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x8

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    move v3, v2

    .local v3, "i":I
    const/4 v4, 0x0

    .line 7
    .local v4, "$i$a$-List-BibKt$bibHandles$1":I
    div-int/lit8 v5, v3, 0x2

    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lexplorer/BibPoint;

    .local v5, "p":Lexplorer/BibPoint;
    div-int/lit8 v6, v3, 0x2

    add-int/lit8 v6, v6, 0x1

    rem-int/lit8 v6, v6, 0x4

    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lexplorer/BibPoint;

    .line 8
    .local v6, "q":Lexplorer/BibPoint;
    rem-int/lit8 v7, v3, 0x2

    if-nez v7, :cond_0

    goto :goto_1

    :cond_0
    new-instance v7, Lexplorer/BibPoint;

    invoke-virtual {v5}, Lexplorer/BibPoint;->getX()F

    move-result v8

    invoke-virtual {v6}, Lexplorer/BibPoint;->getX()F

    move-result v9

    add-float/2addr v8, v9

    const/4 v9, 0x2

    int-to-float v9, v9

    div-float/2addr v8, v9

    invoke-virtual {v5}, Lexplorer/BibPoint;->getY()F

    move-result v10

    invoke-virtual {v6}, Lexplorer/BibPoint;->getY()F

    move-result v11

    add-float/2addr v10, v11

    div-float/2addr v10, v9

    invoke-direct {v7, v8, v10}, Lexplorer/BibPoint;-><init>(FF)V

    move-object v5, v7

    .line 6
    .end local v3    # "i":I
    .end local v4    # "$i$a$-List-BibKt$bibHandles$1":I
    .end local v5    # "p":Lexplorer/BibPoint;
    .end local v6    # "q":Lexplorer/BibPoint;
    :goto_1
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    check-cast v0, Ljava/util/List;

    .line 9
    return-object v0
.end method

.method public static final detectBib(II[I)Ljava/util/List;
    .locals 65
    .param p0, "w"    # I
    .param p1, "h"    # I
    .param p2, "pixels"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II[I)",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;"
        }
    .end annotation

    move/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "pixels"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    mul-int v3, v0, v1

    .line 30
    .local v3, "n":I
    const/16 v4, 0xc

    if-lt v0, v4, :cond_2e

    if-ge v1, v4, :cond_0

    move v6, v1

    move v0, v3

    goto/16 :goto_1f

    .line 31
    :cond_0
    new-array v5, v3, [I

    .line 32
    .local v5, "queue":[I
    new-array v6, v3, [I

    .line 33
    .local v6, "gray":[I
    const/4 v7, 0x5

    new-array v8, v7, [[Z

    const/4 v9, 0x0

    move v10, v9

    :goto_0
    if-ge v10, v7, :cond_1

    new-array v11, v3, [Z

    aput-object v11, v8, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    :cond_1
    move-object v7, v8

    .line 34
    .local v7, "channels":[[Z
    const/4 v8, 0x0

    .local v8, "i":I
    array-length v10, v2

    :goto_1
    const/4 v14, 0x1

    if-ge v8, v10, :cond_8

    .line 35
    aget v15, v2, v8

    .local v15, "c":I
    shr-int/lit8 v4, v15, 0x10

    and-int/lit16 v4, v4, 0xff

    .local v4, "r":I
    shr-int/lit8 v13, v15, 0x8

    and-int/lit16 v13, v13, 0xff

    .local v13, "g":I
    and-int/lit16 v12, v15, 0xff

    .line 36
    .local v12, "b":I
    mul-int/lit8 v17, v4, 0x3

    mul-int/lit8 v18, v13, 0x6

    add-int v17, v17, v18

    add-int v17, v17, v12

    div-int/lit8 v11, v17, 0xa

    .line 37
    .local v11, "y":I
    aput v11, v6, v8

    .line 38
    aget-object v17, v7, v9

    const/16 v9, 0xbe

    if-le v11, v9, :cond_2

    move v9, v14

    goto :goto_2

    :cond_2
    const/4 v9, 0x0

    :goto_2
    aput-boolean v9, v17, v8

    .line 39
    aget-object v9, v7, v14

    const/16 v14, 0x82

    if-le v11, v14, :cond_3

    invoke-static {v13, v12}, Ljava/lang/Math;->max(II)I

    move-result v14

    invoke-static {v4, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    invoke-static {v13, v12}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v4, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v14, v2

    const/16 v2, 0x40

    if-ge v14, v2, :cond_3

    const/4 v2, 0x1

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    :goto_3
    aput-boolean v2, v9, v8

    .line 40
    const/4 v2, 0x2

    aget-object v2, v7, v2

    const/16 v9, 0x55

    if-ge v11, v9, :cond_4

    const/4 v9, 0x1

    goto :goto_4

    :cond_4
    const/4 v9, 0x0

    :goto_4
    aput-boolean v9, v2, v8

    .line 41
    const/4 v2, 0x3

    aget-object v2, v7, v2

    sub-int v9, v4, v12

    const/16 v14, 0x42

    if-gt v9, v14, :cond_6

    sub-int v9, v13, v12

    if-le v9, v14, :cond_5

    goto :goto_5

    :cond_5
    const/4 v9, 0x0

    goto :goto_6

    :cond_6
    :goto_5
    const/4 v9, 0x1

    :goto_6
    aput-boolean v9, v2, v8

    .line 42
    const/4 v2, 0x4

    aget-object v2, v7, v2

    sub-int v9, v12, v4

    const/16 v14, 0x30

    if-le v9, v14, :cond_7

    const/4 v14, 0x1

    goto :goto_7

    :cond_7
    const/4 v14, 0x0

    :goto_7
    aput-boolean v14, v2, v8

    .line 34
    .end local v4    # "r":I
    .end local v11    # "y":I
    .end local v12    # "b":I
    .end local v13    # "g":I
    .end local v15    # "c":I
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v2, p2

    const/16 v4, 0xc

    const/4 v9, 0x0

    goto :goto_1

    .line 44
    .end local v8    # "i":I
    :cond_8
    const-wide/16 v8, 0x0

    .line 45
    .local v8, "high":D
    const/4 v2, 0x0

    .line 46
    .local v2, "result":Ljava/util/List;
    move-object v4, v7

    check-cast v4, [Ljava/lang/Object;

    array-length v4, v4

    const/4 v10, 0x0

    :goto_8
    if-ge v10, v4, :cond_2d

    aget-object v11, v7, v10

    .local v11, "mask":[Z
    const/4 v12, 0x0

    .local v12, "seed":I
    :goto_9
    if-ge v12, v3, :cond_2c

    .line 47
    aget-boolean v13, v11, v12

    if-eqz v13, :cond_2a

    .line 48
    const/4 v13, 0x0

    .local v13, "head":I
    const/4 v14, 0x0

    .local v14, "count":I
    const/4 v14, 0x1

    .line 49
    const/4 v15, 0x0

    aput-boolean v15, v11, v12

    aput v12, v5, v15

    .line 50
    move/from16 v15, p0

    .local v15, "left":I
    const/16 v20, 0x0

    .local v20, "right":I
    move/from16 v21, p1

    .local v21, "top":I
    const/16 v22, 0x0

    move/from16 v62, v20

    move-object/from16 v20, v2

    move/from16 v2, v62

    move/from16 v63, v21

    move/from16 v21, v4

    move/from16 v4, v63

    move/from16 v64, v22

    move-object/from16 v22, v7

    move/from16 v7, v64

    .line 51
    .end local v21    # "top":I
    .local v2, "right":I
    .local v4, "top":I
    .local v7, "bottom":I
    .local v20, "result":Ljava/util/List;
    .local v22, "channels":[[Z
    :goto_a
    if-ge v13, v14, :cond_d

    .line 52
    add-int/lit8 v23, v13, 0x1

    .end local v13    # "head":I
    .local v23, "head":I
    aget v13, v5, v13

    move/from16 v24, v10

    .local v13, "i":I
    rem-int v10, v13, v0

    move/from16 v25, v12

    .end local v12    # "seed":I
    .local v10, "x":I
    .local v25, "seed":I
    div-int v12, v13, v0

    .line 53
    .local v12, "y":I
    invoke-static {v15, v10}, Ljava/lang/Math;->min(II)I

    move-result v15

    invoke-static {v2, v10}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v4, v12}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v7, v12}, Ljava/lang/Math;->max(II)I

    move-result v7

    .line 54
    const/16 v26, 0x0

    move/from16 v62, v26

    move/from16 v26, v2

    move/from16 v2, v62

    .local v2, "k":I
    .local v26, "right":I
    :goto_b
    move/from16 v27, v4

    const/4 v4, 0x4

    .end local v4    # "top":I
    .local v27, "top":I
    if-ge v2, v4, :cond_c

    .line 55
    packed-switch v2, :pswitch_data_0

    add-int v4, v13, v0

    goto :goto_c

    :pswitch_0
    sub-int v4, v13, v0

    goto :goto_c

    :pswitch_1
    add-int/lit8 v4, v0, -0x1

    if-ge v10, v4, :cond_9

    add-int/lit8 v4, v13, 0x1

    goto :goto_c

    :pswitch_2
    if-lez v10, :cond_9

    add-int/lit8 v4, v13, -0x1

    goto :goto_c

    :cond_9
    move v4, v13

    .line 56
    .local v4, "j":I
    :goto_c
    if-ltz v4, :cond_a

    if-ge v4, v3, :cond_a

    const/16 v28, 0x1

    goto :goto_d

    :cond_a
    const/16 v28, 0x0

    :goto_d
    if-eqz v28, :cond_b

    aget-boolean v28, v11, v4

    if-eqz v28, :cond_b

    const/16 v19, 0x0

    aput-boolean v19, v11, v4

    add-int/lit8 v28, v14, 0x1

    .end local v14    # "count":I
    .local v28, "count":I
    aput v4, v5, v14

    move/from16 v14, v28

    .line 54
    .end local v4    # "j":I
    .end local v28    # "count":I
    .restart local v14    # "count":I
    :cond_b
    add-int/lit8 v2, v2, 0x1

    move/from16 v4, v27

    goto :goto_b

    :cond_c
    move/from16 v13, v23

    move/from16 v10, v24

    move/from16 v12, v25

    move/from16 v2, v26

    move/from16 v4, v27

    goto :goto_a

    .line 59
    .end local v10    # "x":I
    .end local v23    # "head":I
    .end local v25    # "seed":I
    .end local v26    # "right":I
    .end local v27    # "top":I
    .local v2, "right":I
    .local v4, "top":I
    .local v12, "seed":I
    .local v13, "head":I
    :cond_d
    move/from16 v24, v10

    move/from16 v25, v12

    .end local v12    # "seed":I
    .restart local v25    # "seed":I
    div-int/lit16 v10, v3, 0x82

    if-lt v14, v10, :cond_29

    sub-int v10, v2, v15

    const/16 v12, 0xc

    if-lt v10, v12, :cond_29

    sub-int v10, v7, v4

    const/16 v12, 0x9

    if-lt v10, v12, :cond_29

    move-object v12, v11

    .end local v11    # "mask":[Z
    .local v12, "mask":[Z
    int-to-double v10, v14

    move-object/from16 v26, v12

    move/from16 v23, v13

    .end local v12    # "mask":[Z
    .end local v13    # "head":I
    .restart local v23    # "head":I
    .local v26, "mask":[Z
    int-to-double v12, v3

    const-wide v27, 0x3fee147ae147ae14L    # 0.94

    mul-double v12, v12, v27

    cmpl-double v10, v10, v12

    if-lez v10, :cond_e

    move v0, v3

    move-object/from16 v58, v5

    move-object/from16 v57, v6

    move-wide/from16 v49, v8

    const/4 v3, 0x1

    const/4 v12, 0x4

    move v6, v1

    goto/16 :goto_1d

    .line 60
    :cond_e
    const/4 v10, 0x4

    new-array v11, v10, [Ljava/lang/Boolean;

    if-nez v15, :cond_f

    const/4 v10, 0x1

    goto :goto_e

    :cond_f
    const/4 v10, 0x0

    :goto_e
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    const/4 v12, 0x0

    aput-object v10, v11, v12

    add-int/lit8 v10, v0, -0x1

    if-ne v2, v10, :cond_10

    const/4 v10, 0x1

    goto :goto_f

    :cond_10
    const/4 v10, 0x0

    :goto_f
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    const/4 v12, 0x1

    aput-object v10, v11, v12

    if-nez v4, :cond_11

    const/4 v10, 0x1

    goto :goto_10

    :cond_11
    const/4 v10, 0x0

    :goto_10
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    const/4 v12, 0x2

    aput-object v10, v11, v12

    add-int/lit8 v10, v1, -0x1

    if-ne v7, v10, :cond_12

    const/4 v10, 0x1

    goto :goto_11

    :cond_12
    const/4 v10, 0x0

    :goto_11
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    const/4 v12, 0x3

    aput-object v10, v11, v12

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    .local v10, "$this$count$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 106
    .local v11, "$i$f$count":I
    instance-of v12, v10, Ljava/util/Collection;

    if-eqz v12, :cond_13

    move-object v12, v10

    check-cast v12, Ljava/util/Collection;

    invoke-interface {v12}, Ljava/util/Collection;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_13

    const/4 v12, 0x0

    goto :goto_13

    .line 107
    :cond_13
    const/4 v12, 0x0

    .line 108
    .local v12, "count$iv":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_14
    :goto_12
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v27

    if-eqz v27, :cond_15

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v27

    .local v27, "element$iv":Ljava/lang/Object;
    move-object/from16 v28, v27

    check-cast v28, Ljava/lang/Boolean;

    invoke-virtual/range {v28 .. v28}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v28

    .local v28, "it":Z
    const/16 v29, 0x0

    .line 60
    .local v29, "$i$a$-count-BibKt$detectBib$1":I
    nop

    .line 108
    .end local v28    # "it":Z
    .end local v29    # "$i$a$-count-BibKt$detectBib$1":I
    if-eqz v28, :cond_14

    add-int/lit8 v12, v12, 0x1

    if-gez v12, :cond_14

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwCountOverflow()V

    .end local v27    # "element$iv":Ljava/lang/Object;
    goto :goto_12

    .line 109
    :cond_15
    nop

    .line 60
    .end local v10    # "$this$count$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$count":I
    .end local v12    # "count$iv":I
    :goto_13
    const/4 v10, 0x3

    if-ge v12, v10, :cond_28

    .line 61
    const-wide v10, 0x7fefffffffffffffL    # Double.MAX_VALUE

    .local v10, "smallest":D
    const-wide/16 v12, 0x0

    .local v12, "angle":D
    const-wide/16 v27, 0x0

    .line 62
    .local v27, "ratio":D
    move/from16 v29, v2

    .end local v2    # "right":I
    .local v29, "right":I
    const/16 v2, -0x2c

    move/from16 v30, v4

    .end local v4    # "top":I
    .local v2, "deg":I
    .local v30, "top":I
    const/16 v4, -0x2c

    move/from16 v31, v7

    .end local v7    # "bottom":I
    .local v31, "bottom":I
    const/16 v7, 0x2c

    move-wide/from16 v32, v10

    const/4 v10, 0x4

    .end local v10    # "smallest":D
    .local v32, "smallest":D
    invoke-static {v4, v7, v10}, Lkotlin/internal/ProgressionUtilKt;->getProgressionLastElement(III)I

    move-result v4

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    if-gt v2, v4, :cond_1b

    .line 63
    :goto_14
    move-wide/from16 v34, v12

    .end local v12    # "angle":D
    .local v34, "angle":D
    int-to-double v12, v2

    mul-double/2addr v12, v10

    const/16 v7, 0xb4

    int-to-double v10, v7

    div-double/2addr v12, v10

    .local v12, "a":D
    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    .local v10, "cs":D
    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v38

    .line 64
    .local v38, "sn":D
    const-wide v40, 0x4197d78400000000L    # 1.0E8

    .local v40, "l":D
    const-wide v42, -0x3e68287c00000000L    # -1.0E8

    .local v42, "r":D
    move-wide/from16 v44, v40

    .local v44, "t":D
    move-wide/from16 v46, v42

    .line 65
    .local v46, "b":D
    const/4 v7, 0x0

    invoke-static {v7, v14}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v48

    move-object/from16 v7, v48

    check-cast v7, Lkotlin/ranges/IntProgression;

    move/from16 v48, v15

    .end local v15    # "left":I
    .local v48, "left":I
    div-int/lit16 v15, v14, 0xbb8

    move-wide/from16 v49, v8

    const/4 v8, 0x1

    .end local v8    # "high":D
    .local v49, "high":D
    invoke-static {v8, v15}, Ljava/lang/Math;->max(II)I

    move-result v9

    invoke-static {v7, v9}, Lkotlin/ranges/RangesKt;->step(Lkotlin/ranges/IntProgression;I)Lkotlin/ranges/IntProgression;

    move-result-object v7

    invoke-virtual {v7}, Lkotlin/ranges/IntProgression;->getFirst()I

    move-result v8

    .local v8, "k":I
    invoke-virtual {v7}, Lkotlin/ranges/IntProgression;->getLast()I

    move-result v9

    invoke-virtual {v7}, Lkotlin/ranges/IntProgression;->getStep()I

    move-result v7

    if-lez v7, :cond_16

    if-le v8, v9, :cond_17

    :cond_16
    if-gez v7, :cond_19

    if-gt v9, v8, :cond_19

    .line 66
    :cond_17
    move/from16 v52, v2

    move/from16 v53, v3

    move/from16 v54, v4

    move-wide/from16 v55, v12

    move/from16 v51, v14

    move-wide/from16 v14, v40

    move-wide/from16 v1, v42

    move-wide/from16 v3, v44

    move-wide/from16 v12, v46

    .end local v2    # "deg":I
    .end local v40    # "l":D
    .end local v42    # "r":D
    .end local v44    # "t":D
    .end local v46    # "b":D
    .local v1, "r":D
    .local v3, "t":D
    .local v12, "b":D
    .local v14, "l":D
    .local v51, "count":I
    .local v52, "deg":I
    .local v53, "n":I
    .local v55, "a":D
    :goto_15
    aget v40, v5, v8

    move-object/from16 v57, v6

    .end local v6    # "gray":[I
    .local v57, "gray":[I
    rem-int v6, v40, v0

    .local v6, "x":I
    aget v40, v5, v8

    move-object/from16 v58, v5

    .end local v5    # "queue":[I
    .local v58, "queue":[I
    div-int v5, v40, v0

    .line 67
    .local v5, "y":I
    move/from16 v59, v7

    move/from16 v40, v8

    .end local v8    # "k":I
    .local v40, "k":I
    int-to-double v7, v6

    mul-double/2addr v7, v10

    move-wide/from16 v41, v12

    .end local v12    # "b":D
    .local v41, "b":D
    int-to-double v12, v5

    mul-double v12, v12, v38

    add-double/2addr v7, v12

    .local v7, "u":D
    int-to-double v12, v5

    mul-double/2addr v12, v10

    move-wide/from16 v60, v10

    .end local v10    # "cs":D
    .local v60, "cs":D
    int-to-double v10, v6

    mul-double v10, v10, v38

    sub-double/2addr v12, v10

    .line 68
    .local v12, "v":D
    invoke-static {v14, v15, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v14

    invoke-static {v1, v2, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    invoke-static {v3, v4, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    move-wide/from16 v10, v41

    .end local v41    # "b":D
    .local v10, "b":D
    invoke-static {v10, v11, v12, v13}, Ljava/lang/Math;->max(DD)D

    move-result-wide v12

    .line 65
    .end local v5    # "y":I
    .end local v6    # "x":I
    .end local v7    # "u":D
    .end local v10    # "b":D
    .local v12, "b":D
    move/from16 v8, v40

    .end local v40    # "k":I
    .restart local v8    # "k":I
    if-eq v8, v9, :cond_18

    add-int v8, v8, v59

    move-object/from16 v6, v57

    move-object/from16 v5, v58

    move/from16 v7, v59

    move-wide/from16 v10, v60

    goto :goto_15

    :cond_18
    move-wide/from16 v42, v1

    move-wide/from16 v44, v3

    move-wide/from16 v46, v12

    move-wide/from16 v40, v14

    goto :goto_16

    .end local v1    # "r":D
    .end local v51    # "count":I
    .end local v52    # "deg":I
    .end local v53    # "n":I
    .end local v55    # "a":D
    .end local v57    # "gray":[I
    .end local v58    # "queue":[I
    .end local v60    # "cs":D
    .restart local v2    # "deg":I
    .local v3, "n":I
    .local v5, "queue":[I
    .local v6, "gray":[I
    .local v10, "cs":D
    .local v12, "a":D
    .local v14, "count":I
    .local v40, "l":D
    .restart local v42    # "r":D
    .restart local v44    # "t":D
    .restart local v46    # "b":D
    :cond_19
    move/from16 v52, v2

    move/from16 v53, v3

    move/from16 v54, v4

    move-object/from16 v58, v5

    move-object/from16 v57, v6

    move-wide/from16 v60, v10

    move-wide/from16 v55, v12

    move/from16 v51, v14

    .line 70
    .end local v2    # "deg":I
    .end local v3    # "n":I
    .end local v5    # "queue":[I
    .end local v6    # "gray":[I
    .end local v8    # "k":I
    .end local v10    # "cs":D
    .end local v12    # "a":D
    .end local v14    # "count":I
    .restart local v51    # "count":I
    .restart local v52    # "deg":I
    .restart local v53    # "n":I
    .restart local v55    # "a":D
    .restart local v57    # "gray":[I
    .restart local v58    # "queue":[I
    .restart local v60    # "cs":D
    :goto_16
    sub-double v1, v42, v40

    const/4 v3, 0x1

    int-to-double v4, v3

    add-double/2addr v1, v4

    sub-double v6, v46, v44

    add-double/2addr v6, v4

    mul-double/2addr v1, v6

    .line 71
    .local v1, "area":D
    cmpg-double v3, v1, v32

    if-gez v3, :cond_1a

    move-wide v6, v1

    .end local v32    # "smallest":D
    .local v6, "smallest":D
    move-wide/from16 v8, v55

    .end local v34    # "angle":D
    .local v8, "angle":D
    sub-double v10, v42, v40

    add-double/2addr v10, v4

    sub-double v12, v46, v44

    add-double/2addr v12, v4

    div-double/2addr v10, v12

    move-wide/from16 v32, v6

    move-wide v12, v8

    move-wide/from16 v27, v10

    .end local v27    # "ratio":D
    .local v10, "ratio":D
    goto :goto_17

    .end local v6    # "smallest":D
    .end local v8    # "angle":D
    .end local v10    # "ratio":D
    .restart local v27    # "ratio":D
    .restart local v32    # "smallest":D
    .restart local v34    # "angle":D
    :cond_1a
    move-wide/from16 v12, v34

    .line 62
    .end local v1    # "area":D
    .end local v34    # "angle":D
    .end local v38    # "sn":D
    .end local v40    # "l":D
    .end local v42    # "r":D
    .end local v44    # "t":D
    .end local v46    # "b":D
    .end local v55    # "a":D
    .end local v60    # "cs":D
    .local v12, "angle":D
    :goto_17
    move/from16 v2, v52

    move/from16 v1, v54

    .end local v52    # "deg":I
    .restart local v2    # "deg":I
    if-eq v2, v1, :cond_1c

    add-int/lit8 v2, v2, 0x4

    move v4, v1

    move/from16 v15, v48

    move-wide/from16 v8, v49

    move/from16 v14, v51

    move/from16 v3, v53

    move-object/from16 v6, v57

    move-object/from16 v5, v58

    const-wide v10, 0x400921fb54442d18L    # Math.PI

    move/from16 v1, p1

    goto/16 :goto_14

    .end local v48    # "left":I
    .end local v49    # "high":D
    .end local v51    # "count":I
    .end local v53    # "n":I
    .end local v57    # "gray":[I
    .end local v58    # "queue":[I
    .restart local v3    # "n":I
    .restart local v5    # "queue":[I
    .local v6, "gray":[I
    .local v8, "high":D
    .restart local v14    # "count":I
    .restart local v15    # "left":I
    :cond_1b
    move/from16 v53, v3

    move-object/from16 v58, v5

    move-object/from16 v57, v6

    move-wide/from16 v49, v8

    move/from16 v51, v14

    move/from16 v48, v15

    .end local v3    # "n":I
    .end local v5    # "queue":[I
    .end local v6    # "gray":[I
    .end local v8    # "high":D
    .end local v14    # "count":I
    .end local v15    # "left":I
    .restart local v48    # "left":I
    .restart local v49    # "high":D
    .restart local v51    # "count":I
    .restart local v53    # "n":I
    .restart local v57    # "gray":[I
    .restart local v58    # "queue":[I
    :cond_1c
    move-wide/from16 v10, v32

    .line 73
    .end local v2    # "deg":I
    .end local v32    # "smallest":D
    .local v10, "smallest":D
    move/from16 v14, v51

    .end local v51    # "count":I
    .restart local v14    # "count":I
    int-to-double v1, v14

    div-double/2addr v1, v10

    .line 74
    .local v1, "fill":D
    const-wide v3, 0x3fd70a3d70a3d70aL    # 0.36

    cmpg-double v3, v1, v3

    if-ltz v3, :cond_27

    const-wide v3, 0x3fe1eb851eb851ecL    # 0.56

    cmpg-double v3, v3, v27

    if-gtz v3, :cond_1d

    const-wide v3, 0x4008cccccccccccdL    # 3.1

    cmpg-double v3, v27, v3

    if-gtz v3, :cond_1d

    const/4 v3, 0x1

    goto :goto_18

    :cond_1d
    const/4 v3, 0x0

    :goto_18
    if-nez v3, :cond_1e

    move/from16 v6, p1

    move/from16 v0, v53

    const/4 v3, 0x1

    const/4 v12, 0x4

    goto/16 :goto_1d

    .line 75
    :cond_1e
    new-instance v3, Ljava/util/ArrayList;

    const/4 v4, 0x4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v15, 0x0

    :goto_19
    if-ge v15, v4, :cond_21

    move v4, v15

    .local v4, "j":I
    const/4 v5, 0x0

    .line 76
    .local v5, "$i$a$-List-BibKt$detectBib$corners$1":I
    int-to-double v6, v4

    const-wide/high16 v8, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v6, v8

    const-wide/high16 v8, 0x3ff4000000000000L    # 1.25

    add-double/2addr v6, v8

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v6, v8

    add-double/2addr v6, v12

    .line 77
    .local v6, "a":D
    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v32

    .local v32, "cs":D
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v34

    .line 78
    .local v34, "sn":D
    const-wide v36, -0x3e32329b00000000L    # -1.0E9

    .local v36, "best":D
    const/16 v38, 0x0

    .line 79
    .local v38, "idx":I
    const/16 v39, 0x0

    move/from16 v8, v39

    .local v8, "k":I
    :goto_1a
    if-ge v8, v14, :cond_20

    .line 80
    aget v9, v58, v8

    move/from16 v41, v4

    .end local v4    # "j":I
    .local v9, "i":I
    .local v41, "j":I
    rem-int v4, v9, v0

    move/from16 v42, v5

    .end local v5    # "$i$a$-List-BibKt$detectBib$corners$1":I
    .local v42, "$i$a$-List-BibKt$detectBib$corners$1":I
    int-to-double v4, v4

    mul-double v4, v4, v32

    move-wide/from16 v43, v6

    .end local v6    # "a":D
    .local v43, "a":D
    div-int v6, v9, v0

    int-to-double v6, v6

    mul-double v6, v6, v34

    add-double/2addr v4, v6

    .line 81
    .local v4, "v":D
    cmpl-double v6, v4, v36

    if-lez v6, :cond_1f

    move-wide v6, v4

    .end local v36    # "best":D
    .local v6, "best":D
    move/from16 v36, v9

    move/from16 v38, v36

    move-wide/from16 v36, v6

    .line 79
    .end local v4    # "v":D
    .end local v6    # "best":D
    .end local v9    # "i":I
    .restart local v36    # "best":D
    :cond_1f
    add-int/lit8 v8, v8, 0x1

    move/from16 v4, v41

    move/from16 v5, v42

    move-wide/from16 v6, v43

    goto :goto_1a

    .end local v41    # "j":I
    .end local v42    # "$i$a$-List-BibKt$detectBib$corners$1":I
    .end local v43    # "a":D
    .local v4, "j":I
    .restart local v5    # "$i$a$-List-BibKt$detectBib$corners$1":I
    .local v6, "a":D
    :cond_20
    move/from16 v41, v4

    move/from16 v42, v5

    move-wide/from16 v43, v6

    .line 83
    .end local v4    # "j":I
    .end local v5    # "$i$a$-List-BibKt$detectBib$corners$1":I
    .end local v6    # "a":D
    .end local v8    # "k":I
    .restart local v41    # "j":I
    .restart local v42    # "$i$a$-List-BibKt$detectBib$corners$1":I
    .restart local v43    # "a":D
    new-instance v4, Lexplorer/BibPoint;

    rem-int v5, v38, v0

    int-to-float v5, v5

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    int-to-float v7, v0

    div-float/2addr v5, v7

    div-int v7, v38, v0

    int-to-float v7, v7

    add-float/2addr v7, v6

    move/from16 v6, p1

    int-to-float v8, v6

    div-float/2addr v7, v8

    invoke-direct {v4, v5, v7}, Lexplorer/BibPoint;-><init>(FF)V

    .line 75
    .end local v32    # "cs":D
    .end local v34    # "sn":D
    .end local v36    # "best":D
    .end local v38    # "idx":I
    .end local v41    # "j":I
    .end local v42    # "$i$a$-List-BibKt$detectBib$corners$1":I
    .end local v43    # "a":D
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    const/4 v4, 0x4

    goto :goto_19

    :cond_21
    move/from16 v6, p1

    check-cast v3, Ljava/util/List;

    .line 85
    .local v3, "corners":Ljava/util/List;
    invoke-static {v3}, Lexplorer/BibKt;->bibHandles(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    .line 86
    .local v4, "p":Ljava/util/List;
    invoke-static {v4}, Lexplorer/BibKt;->validBib(Ljava/util/List;)Z

    move-result v5

    if-eqz v5, :cond_26

    .line 87
    const/4 v5, 0x0

    .line 88
    .local v5, "strokes":I
    const/4 v7, 0x3

    .local v7, "row":I
    :goto_1b
    const/16 v8, 0x8

    if-ge v7, v8, :cond_24

    .line 90
    const/4 v15, 0x0

    invoke-interface {v3, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lexplorer/BibPoint;

    const/4 v9, 0x3

    invoke-interface {v3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v9, v16

    check-cast v9, Lexplorer/BibPoint;

    invoke-static {v7, v8, v9}, Lexplorer/BibKt;->detectBib$along(ILexplorer/BibPoint;Lexplorer/BibPoint;)Lexplorer/BibPoint;

    move-result-object v8

    const/4 v9, 0x1

    .local v8, "a":Lexplorer/BibPoint;
    invoke-interface {v3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v9, v16

    check-cast v9, Lexplorer/BibPoint;

    const/4 v15, 0x2

    invoke-interface {v3, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v15, v18

    check-cast v15, Lexplorer/BibPoint;

    invoke-static {v7, v9, v15}, Lexplorer/BibKt;->detectBib$along(ILexplorer/BibPoint;Lexplorer/BibPoint;)Lexplorer/BibPoint;

    move-result-object v9

    .line 91
    .local v9, "b":Lexplorer/BibPoint;
    const/4 v15, -0x1

    .line 92
    .local v15, "last":I
    const/16 v18, 0x1

    move/from16 v62, v18

    move-object/from16 v18, v3

    move/from16 v3, v62

    .local v3, "k":I
    .local v18, "corners":Ljava/util/List;
    :goto_1c
    move-wide/from16 v33, v12

    .end local v12    # "angle":D
    .local v33, "angle":D
    const/16 v12, 0x50

    if-ge v3, v12, :cond_23

    .line 93
    invoke-virtual {v8}, Lexplorer/BibPoint;->getX()F

    move-result v13

    invoke-virtual {v9}, Lexplorer/BibPoint;->getX()F

    move-result v35

    invoke-virtual {v8}, Lexplorer/BibPoint;->getX()F

    move-result v36

    sub-float v35, v35, v36

    move/from16 v51, v14

    .end local v14    # "count":I
    .restart local v51    # "count":I
    int-to-float v14, v3

    mul-float v35, v35, v14

    int-to-float v12, v12

    div-float v35, v35, v12

    add-float v13, v13, v35

    int-to-float v14, v0

    mul-float/2addr v13, v14

    float-to-int v13, v13

    .line 94
    .local v13, "x":I
    invoke-virtual {v8}, Lexplorer/BibPoint;->getY()F

    move-result v14

    invoke-virtual {v9}, Lexplorer/BibPoint;->getY()F

    move-result v35

    invoke-virtual {v8}, Lexplorer/BibPoint;->getY()F

    move-result v36

    sub-float v35, v35, v36

    move-object/from16 v36, v8

    .end local v8    # "a":Lexplorer/BibPoint;
    .local v36, "a":Lexplorer/BibPoint;
    int-to-float v8, v3

    mul-float v35, v35, v8

    div-float v35, v35, v12

    add-float v14, v14, v35

    int-to-float v8, v6

    mul-float/2addr v14, v8

    float-to-int v8, v14

    .line 95
    .local v8, "y":I
    mul-int v12, v8, v0

    add-int/2addr v12, v13

    aget v12, v57, v12

    .line 96
    .local v12, "tone":I
    if-ltz v15, :cond_22

    sub-int v14, v12, v15

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    const/16 v0, 0x37

    if-le v14, v0, :cond_22

    add-int/lit8 v5, v5, 0x1

    .line 97
    :cond_22
    move v15, v12

    .line 92
    .end local v8    # "y":I
    .end local v12    # "tone":I
    .end local v13    # "x":I
    add-int/lit8 v3, v3, 0x1

    move/from16 v0, p0

    move-wide/from16 v12, v33

    move-object/from16 v8, v36

    move/from16 v14, v51

    goto :goto_1c

    .end local v36    # "a":Lexplorer/BibPoint;
    .end local v51    # "count":I
    .local v8, "a":Lexplorer/BibPoint;
    .restart local v14    # "count":I
    :cond_23
    move-object/from16 v36, v8

    move/from16 v51, v14

    .line 88
    .end local v3    # "k":I
    .end local v8    # "a":Lexplorer/BibPoint;
    .end local v9    # "b":Lexplorer/BibPoint;
    .end local v14    # "count":I
    .end local v15    # "last":I
    .restart local v51    # "count":I
    add-int/lit8 v7, v7, 0x1

    move/from16 v0, p0

    move-object/from16 v3, v18

    move-wide/from16 v12, v33

    goto/16 :goto_1b

    .end local v18    # "corners":Ljava/util/List;
    .end local v33    # "angle":D
    .end local v51    # "count":I
    .local v3, "corners":Ljava/util/List;
    .local v12, "angle":D
    .restart local v14    # "count":I
    :cond_24
    move-object/from16 v18, v3

    move-wide/from16 v33, v12

    move/from16 v51, v14

    .line 100
    .end local v3    # "corners":Ljava/util/List;
    .end local v7    # "row":I
    .end local v12    # "angle":D
    .end local v14    # "count":I
    .restart local v18    # "corners":Ljava/util/List;
    .restart local v33    # "angle":D
    .restart local v51    # "count":I
    move/from16 v0, v53

    .end local v53    # "n":I
    .local v0, "n":I
    int-to-double v7, v0

    div-double v7, v10, v7

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    mul-double/2addr v7, v1

    int-to-double v12, v5

    const-wide/high16 v14, 0x403e000000000000L    # 30.0

    div-double/2addr v12, v14

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->min(DD)D

    move-result-wide v12

    const-wide v14, 0x3fc0a3d70a3d70a4L    # 0.13

    add-double/2addr v12, v14

    mul-double/2addr v7, v12

    const/4 v3, 0x1

    int-to-double v12, v3

    const-wide/high16 v14, 0x3ff8000000000000L    # 1.5

    sub-double v14, v27, v14

    invoke-static {v14, v15}, Ljava/lang/Math;->abs(D)D

    move-result-wide v14

    const-wide v35, 0x3fdeb851eb851eb8L    # 0.48

    mul-double v14, v14, v35

    add-double/2addr v12, v14

    div-double/2addr v7, v12

    .line 101
    .local v7, "score":D
    cmpl-double v9, v7, v49

    if-lez v9, :cond_25

    const/4 v12, 0x4

    if-lt v5, v12, :cond_2b

    move-wide v13, v7

    .end local v49    # "high":D
    .local v13, "high":D
    move-object v9, v4

    move-object v2, v9

    move-wide v8, v13

    .end local v20    # "result":Ljava/util/List;
    .local v9, "result":Ljava/util/List;
    goto/16 :goto_1e

    .end local v9    # "result":Ljava/util/List;
    .end local v13    # "high":D
    .restart local v20    # "result":Ljava/util/List;
    .restart local v49    # "high":D
    :cond_25
    const/4 v12, 0x4

    goto/16 :goto_1d

    .line 86
    .end local v0    # "n":I
    .end local v5    # "strokes":I
    .end local v7    # "score":D
    .end local v18    # "corners":Ljava/util/List;
    .end local v33    # "angle":D
    .end local v51    # "count":I
    .restart local v3    # "corners":Ljava/util/List;
    .restart local v12    # "angle":D
    .restart local v14    # "count":I
    .restart local v53    # "n":I
    :cond_26
    move-object/from16 v18, v3

    move-wide/from16 v33, v12

    move/from16 v51, v14

    move/from16 v0, v53

    const/4 v3, 0x1

    const/4 v12, 0x4

    .end local v3    # "corners":Ljava/util/List;
    .end local v12    # "angle":D
    .end local v14    # "count":I
    .end local v53    # "n":I
    .restart local v0    # "n":I
    .restart local v18    # "corners":Ljava/util/List;
    .restart local v33    # "angle":D
    .restart local v51    # "count":I
    goto/16 :goto_1d

    .line 74
    .end local v0    # "n":I
    .end local v4    # "p":Ljava/util/List;
    .end local v18    # "corners":Ljava/util/List;
    .end local v33    # "angle":D
    .end local v51    # "count":I
    .restart local v12    # "angle":D
    .restart local v14    # "count":I
    .restart local v53    # "n":I
    :cond_27
    move/from16 v6, p1

    move-wide/from16 v33, v12

    move/from16 v51, v14

    move/from16 v0, v53

    const/4 v3, 0x1

    const/4 v12, 0x4

    .end local v12    # "angle":D
    .end local v14    # "count":I
    .end local v53    # "n":I
    .restart local v0    # "n":I
    .restart local v33    # "angle":D
    .restart local v51    # "count":I
    goto :goto_1d

    .line 60
    .end local v0    # "n":I
    .end local v1    # "fill":D
    .end local v10    # "smallest":D
    .end local v27    # "ratio":D
    .end local v29    # "right":I
    .end local v30    # "top":I
    .end local v31    # "bottom":I
    .end local v33    # "angle":D
    .end local v48    # "left":I
    .end local v49    # "high":D
    .end local v51    # "count":I
    .end local v57    # "gray":[I
    .end local v58    # "queue":[I
    .local v2, "right":I
    .local v3, "n":I
    .local v4, "top":I
    .local v5, "queue":[I
    .local v6, "gray":[I
    .local v7, "bottom":I
    .local v8, "high":D
    .restart local v14    # "count":I
    .local v15, "left":I
    :cond_28
    move/from16 v29, v2

    move v0, v3

    move/from16 v30, v4

    move-object/from16 v58, v5

    move-object/from16 v57, v6

    move/from16 v31, v7

    move-wide/from16 v49, v8

    move/from16 v51, v14

    move/from16 v48, v15

    const/4 v3, 0x1

    const/4 v12, 0x4

    move v6, v1

    .end local v2    # "right":I
    .end local v3    # "n":I
    .end local v4    # "top":I
    .end local v5    # "queue":[I
    .end local v6    # "gray":[I
    .end local v7    # "bottom":I
    .end local v8    # "high":D
    .end local v14    # "count":I
    .end local v15    # "left":I
    .restart local v0    # "n":I
    .restart local v29    # "right":I
    .restart local v30    # "top":I
    .restart local v31    # "bottom":I
    .restart local v48    # "left":I
    .restart local v49    # "high":D
    .restart local v51    # "count":I
    .restart local v57    # "gray":[I
    .restart local v58    # "queue":[I
    goto :goto_1d

    .line 59
    .end local v0    # "n":I
    .end local v23    # "head":I
    .end local v26    # "mask":[Z
    .end local v29    # "right":I
    .end local v30    # "top":I
    .end local v31    # "bottom":I
    .end local v48    # "left":I
    .end local v49    # "high":D
    .end local v51    # "count":I
    .end local v57    # "gray":[I
    .end local v58    # "queue":[I
    .restart local v2    # "right":I
    .restart local v3    # "n":I
    .restart local v4    # "top":I
    .restart local v5    # "queue":[I
    .restart local v6    # "gray":[I
    .restart local v7    # "bottom":I
    .restart local v8    # "high":D
    .local v11, "mask":[Z
    .local v13, "head":I
    .restart local v14    # "count":I
    .restart local v15    # "left":I
    :cond_29
    move/from16 v29, v2

    move v0, v3

    move/from16 v30, v4

    move-object/from16 v58, v5

    move-object/from16 v57, v6

    move/from16 v31, v7

    move-wide/from16 v49, v8

    move-object/from16 v26, v11

    move/from16 v23, v13

    move/from16 v51, v14

    move/from16 v48, v15

    const/4 v3, 0x1

    const/4 v12, 0x4

    move v6, v1

    .end local v2    # "right":I
    .end local v3    # "n":I
    .end local v4    # "top":I
    .end local v5    # "queue":[I
    .end local v6    # "gray":[I
    .end local v7    # "bottom":I
    .end local v8    # "high":D
    .end local v11    # "mask":[Z
    .end local v13    # "head":I
    .end local v14    # "count":I
    .end local v15    # "left":I
    .restart local v0    # "n":I
    .restart local v23    # "head":I
    .restart local v26    # "mask":[Z
    .restart local v29    # "right":I
    .restart local v30    # "top":I
    .restart local v31    # "bottom":I
    .restart local v48    # "left":I
    .restart local v49    # "high":D
    .restart local v51    # "count":I
    .restart local v57    # "gray":[I
    .restart local v58    # "queue":[I
    goto :goto_1d

    .line 47
    .end local v0    # "n":I
    .end local v20    # "result":Ljava/util/List;
    .end local v22    # "channels":[[Z
    .end local v23    # "head":I
    .end local v25    # "seed":I
    .end local v26    # "mask":[Z
    .end local v29    # "right":I
    .end local v30    # "top":I
    .end local v31    # "bottom":I
    .end local v48    # "left":I
    .end local v49    # "high":D
    .end local v51    # "count":I
    .end local v57    # "gray":[I
    .end local v58    # "queue":[I
    .local v2, "result":Ljava/util/List;
    .restart local v3    # "n":I
    .restart local v5    # "queue":[I
    .restart local v6    # "gray":[I
    .local v7, "channels":[[Z
    .restart local v8    # "high":D
    .restart local v11    # "mask":[Z
    .local v12, "seed":I
    :cond_2a
    move-object/from16 v20, v2

    move v0, v3

    move/from16 v21, v4

    move-object/from16 v58, v5

    move-object/from16 v57, v6

    move-object/from16 v22, v7

    move-wide/from16 v49, v8

    move/from16 v24, v10

    move-object/from16 v26, v11

    move/from16 v25, v12

    const/4 v3, 0x1

    const/4 v12, 0x4

    move v6, v1

    .line 46
    .end local v2    # "result":Ljava/util/List;
    .end local v3    # "n":I
    .end local v5    # "queue":[I
    .end local v6    # "gray":[I
    .end local v7    # "channels":[[Z
    .end local v8    # "high":D
    .end local v11    # "mask":[Z
    .end local v12    # "seed":I
    .restart local v0    # "n":I
    .restart local v20    # "result":Ljava/util/List;
    .restart local v22    # "channels":[[Z
    .restart local v25    # "seed":I
    .restart local v26    # "mask":[Z
    .restart local v49    # "high":D
    .restart local v57    # "gray":[I
    .restart local v58    # "queue":[I
    :cond_2b
    :goto_1d
    move-object/from16 v2, v20

    move-wide/from16 v8, v49

    .end local v20    # "result":Ljava/util/List;
    .end local v49    # "high":D
    .restart local v2    # "result":Ljava/util/List;
    .restart local v8    # "high":D
    :goto_1e
    add-int/lit8 v1, v25, 0x1

    move v3, v0

    move v12, v1

    move v1, v6

    move/from16 v4, v21

    move-object/from16 v7, v22

    move/from16 v10, v24

    move-object/from16 v11, v26

    move-object/from16 v6, v57

    move-object/from16 v5, v58

    move/from16 v0, p0

    .end local v25    # "seed":I
    .local v1, "seed":I
    goto/16 :goto_9

    .end local v0    # "n":I
    .end local v1    # "seed":I
    .end local v22    # "channels":[[Z
    .end local v26    # "mask":[Z
    .end local v57    # "gray":[I
    .end local v58    # "queue":[I
    .restart local v3    # "n":I
    .restart local v5    # "queue":[I
    .restart local v6    # "gray":[I
    .restart local v7    # "channels":[[Z
    .restart local v11    # "mask":[Z
    .restart local v12    # "seed":I
    :cond_2c
    move-object/from16 v20, v2

    move v0, v3

    move/from16 v21, v4

    move-object/from16 v58, v5

    move-object/from16 v57, v6

    move-object/from16 v22, v7

    move-wide/from16 v49, v8

    move/from16 v24, v10

    move-object/from16 v26, v11

    move/from16 v25, v12

    const/4 v3, 0x1

    const/4 v12, 0x4

    move v6, v1

    .end local v2    # "result":Ljava/util/List;
    .end local v3    # "n":I
    .end local v5    # "queue":[I
    .end local v6    # "gray":[I
    .end local v7    # "channels":[[Z
    .end local v8    # "high":D
    .end local v11    # "mask":[Z
    .end local v12    # "seed":I
    .restart local v0    # "n":I
    .restart local v20    # "result":Ljava/util/List;
    .restart local v22    # "channels":[[Z
    .restart local v49    # "high":D
    .restart local v57    # "gray":[I
    .restart local v58    # "queue":[I
    add-int/lit8 v10, v24, 0x1

    move v3, v0

    move-object/from16 v6, v57

    move/from16 v0, p0

    goto/16 :goto_8

    .line 103
    .end local v0    # "n":I
    .end local v20    # "result":Ljava/util/List;
    .end local v22    # "channels":[[Z
    .end local v49    # "high":D
    .end local v57    # "gray":[I
    .end local v58    # "queue":[I
    .restart local v2    # "result":Ljava/util/List;
    .restart local v3    # "n":I
    .restart local v5    # "queue":[I
    .restart local v6    # "gray":[I
    .restart local v7    # "channels":[[Z
    .restart local v8    # "high":D
    :cond_2d
    return-object v2

    .line 30
    .end local v2    # "result":Ljava/util/List;
    .end local v5    # "queue":[I
    .end local v6    # "gray":[I
    .end local v7    # "channels":[[Z
    .end local v8    # "high":D
    :cond_2e
    move v6, v1

    move v0, v3

    .end local v3    # "n":I
    .restart local v0    # "n":I
    :goto_1f
    const/4 v1, 0x0

    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static final detectBib$along(ILexplorer/BibPoint;Lexplorer/BibPoint;)Lexplorer/BibPoint;
    .locals 6
    .param p0, "row"    # I
    .param p1, "a"    # Lexplorer/BibPoint;
    .param p2, "b"    # Lexplorer/BibPoint;

    .line 89
    new-instance v0, Lexplorer/BibPoint;

    invoke-virtual {p1}, Lexplorer/BibPoint;->getX()F

    move-result v1

    invoke-virtual {p2}, Lexplorer/BibPoint;->getX()F

    move-result v2

    invoke-virtual {p1}, Lexplorer/BibPoint;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    int-to-float v3, p0

    mul-float/2addr v2, v3

    const/16 v3, 0xa

    int-to-float v3, v3

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    invoke-virtual {p1}, Lexplorer/BibPoint;->getY()F

    move-result v2

    invoke-virtual {p2}, Lexplorer/BibPoint;->getY()F

    move-result v4

    invoke-virtual {p1}, Lexplorer/BibPoint;->getY()F

    move-result v5

    sub-float/2addr v4, v5

    int-to-float v5, p0

    mul-float/2addr v4, v5

    div-float/2addr v4, v3

    add-float/2addr v2, v4

    invoke-direct {v0, v1, v2}, Lexplorer/BibPoint;-><init>(FF)V

    return-object v0
.end method

.method public static final validBib(Ljava/util/List;)Z
    .locals 13
    .param p0, "p"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lexplorer/BibPoint;",
            ">;)Z"
        }
    .end annotation

    const-string v0, "p"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    const/4 v0, 0x0

    .line 14
    .local v0, "area":F
    const/4 v1, 0x0

    .local v1, "i":I
    move-object v2, p0

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v2

    :goto_0
    const/4 v3, 0x0

    if-ge v1, v2, :cond_3

    .line 15
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lexplorer/BibPoint;

    .local v4, "a":Lexplorer/BibPoint;
    add-int/lit8 v5, v1, 0x1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v6

    rem-int/2addr v5, v6

    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lexplorer/BibPoint;

    .line 16
    .local v5, "b":Lexplorer/BibPoint;
    invoke-virtual {v4}, Lexplorer/BibPoint;->getX()F

    move-result v6

    invoke-virtual {v5}, Lexplorer/BibPoint;->getY()F

    move-result v7

    mul-float/2addr v6, v7

    invoke-virtual {v5}, Lexplorer/BibPoint;->getX()F

    move-result v7

    invoke-virtual {v4}, Lexplorer/BibPoint;->getY()F

    move-result v8

    mul-float/2addr v7, v8

    sub-float/2addr v6, v7

    add-float/2addr v0, v6

    .line 17
    add-int/lit8 v6, v1, 0x2

    .local v6, "j":I
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v7

    :goto_1
    if-ge v6, v7, :cond_2

    .line 18
    if-nez v1, :cond_0

    invoke-static {p0}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v8

    if-eq v6, v8, :cond_1

    .line 19
    :cond_0
    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lexplorer/BibPoint;

    .local v8, "c":Lexplorer/BibPoint;
    add-int/lit8 v9, v6, 0x1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v10

    rem-int/2addr v9, v10

    invoke-interface {p0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lexplorer/BibPoint;

    .line 20
    .local v9, "d":Lexplorer/BibPoint;
    invoke-static {v4, v5, v8}, Lexplorer/BibKt;->validBib$cross(Lexplorer/BibPoint;Lexplorer/BibPoint;Lexplorer/BibPoint;)F

    move-result v10

    invoke-static {v4, v5, v9}, Lexplorer/BibKt;->validBib$cross(Lexplorer/BibPoint;Lexplorer/BibPoint;Lexplorer/BibPoint;)F

    move-result v11

    mul-float/2addr v10, v11

    const/4 v11, 0x0

    cmpg-float v10, v10, v11

    if-gtz v10, :cond_1

    invoke-static {v8, v9, v4}, Lexplorer/BibKt;->validBib$cross(Lexplorer/BibPoint;Lexplorer/BibPoint;Lexplorer/BibPoint;)F

    move-result v10

    invoke-static {v8, v9, v5}, Lexplorer/BibKt;->validBib$cross(Lexplorer/BibPoint;Lexplorer/BibPoint;Lexplorer/BibPoint;)F

    move-result v12

    mul-float/2addr v10, v12

    cmpg-float v10, v10, v11

    if-gtz v10, :cond_1

    return v3

    .line 17
    .end local v8    # "c":Lexplorer/BibPoint;
    .end local v9    # "d":Lexplorer/BibPoint;
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 14
    .end local v4    # "a":Lexplorer/BibPoint;
    .end local v5    # "b":Lexplorer/BibPoint;
    .end local v6    # "j":I
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 23
    .end local v1    # "i":I
    :cond_3
    const v1, 0x3a83126f    # 0.001f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_4

    const/4 v3, 0x1

    :cond_4
    return v3
.end method

.method private static final validBib$cross(Lexplorer/BibPoint;Lexplorer/BibPoint;Lexplorer/BibPoint;)F
    .locals 4
    .param p0, "a"    # Lexplorer/BibPoint;
    .param p1, "b"    # Lexplorer/BibPoint;
    .param p2, "c"    # Lexplorer/BibPoint;

    .line 12
    invoke-virtual {p1}, Lexplorer/BibPoint;->getX()F

    move-result v0

    invoke-virtual {p0}, Lexplorer/BibPoint;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p2}, Lexplorer/BibPoint;->getY()F

    move-result v1

    invoke-virtual {p0}, Lexplorer/BibPoint;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    invoke-virtual {p2}, Lexplorer/BibPoint;->getX()F

    move-result v1

    invoke-virtual {p0}, Lexplorer/BibPoint;->getX()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {p1}, Lexplorer/BibPoint;->getY()F

    move-result v2

    invoke-virtual {p0}, Lexplorer/BibPoint;->getY()F

    move-result v3

    sub-float/2addr v2, v3

    mul-float/2addr v1, v2

    sub-float/2addr v0, v1

    return v0
.end method
