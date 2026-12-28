.class final Lexplorer/GoalMask;
.super Ljava/lang/Object;
.source "Year.kt"

# interfaces
.implements Landroidx/compose/ui/graphics/Shape;


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/GoalMask\n+ 2 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 5 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 6 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,5557:1\n65#2:5558\n69#2:5562\n60#3:5559\n70#3:5563\n60#3:5567\n70#3:5570\n22#4:5560\n22#4:5564\n22#4:5568\n57#5:5561\n61#5:5565\n57#5:5566\n61#5:5569\n1#6:5571\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/GoalMask\n*L\n1538#1:5558\n1539#1:5562\n1538#1:5559\n1539#1:5563\n1540#1:5567\n1540#1:5570\n1538#1:5560\n1539#1:5564\n1540#1:5568\n1538#1:5561\n1539#1:5565\n1540#1:5566\n1540#1:5569\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0002\u0018\u00002\u00020\u0001B\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007J\'\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0016\u00a2\u0006\u0004\u0008\u0015\u0010\u0016R\u0013\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\n\n\u0002\u0010\n\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000c"
    }
    d2 = {
        "Lexplorer/GoalMask;",
        "Landroidx/compose/ui/graphics/Shape;",
        "origin",
        "Landroidx/compose/ui/geometry/Offset;",
        "progress",
        "",
        "<init>",
        "(JFLkotlin/jvm/internal/DefaultConstructorMarker;)V",
        "getOrigin-F1C5BW0",
        "()J",
        "J",
        "getProgress",
        "()F",
        "createOutline",
        "Landroidx/compose/ui/graphics/Outline;",
        "size",
        "Landroidx/compose/ui/geometry/Size;",
        "layoutDirection",
        "Landroidx/compose/ui/unit/LayoutDirection;",
        "density",
        "Landroidx/compose/ui/unit/Density;",
        "createOutline-Pq9zytI",
        "(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;"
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
.field private final origin:J

.field private final progress:F


# direct methods
.method private constructor <init>(JF)V
    .locals 0
    .param p1, "origin"    # J
    .param p3, "progress"    # F

    .line 1536
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lexplorer/GoalMask;->origin:J

    iput p3, p0, Lexplorer/GoalMask;->progress:F

    return-void
.end method

.method public synthetic constructor <init>(JFLkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lexplorer/GoalMask;-><init>(JF)V

    return-void
.end method


# virtual methods
.method public createOutline-Pq9zytI(JLandroidx/compose/ui/unit/LayoutDirection;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/graphics/Outline;
    .locals 16
    .param p1, "size"    # J
    .param p3, "layoutDirection"    # Landroidx/compose/ui/unit/LayoutDirection;
    .param p4, "density"    # Landroidx/compose/ui/unit/Density;

    move-object/from16 v0, p0

    const-string v1, "layoutDirection"

    move-object/from16 v2, p3

    invoke-static {v2, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "density"

    move-object/from16 v3, p4

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1538
    iget-wide v4, v0, Lexplorer/GoalMask;->origin:J

    .local v4, "arg0$iv":J
    const/4 v1, 0x0

    .line 5558
    .local v1, "$i$f$getX-impl":I
    move-wide v6, v4

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5559
    .local v8, "$i$f$unpackFloat1":I
    const/16 v9, 0x20

    shr-long v10, v6, v9

    long-to-int v10, v10

    .local v10, "bits$iv$iv$iv":I
    const/4 v11, 0x0

    .line 5560
    .local v11, "$i$f$floatFromBits":I
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    .line 5559
    .end local v10    # "bits$iv$iv$iv":I
    .end local v11    # "$i$f$floatFromBits":I
    nop

    .line 5558
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat1":I
    nop

    .line 1538
    .end local v1    # "$i$f$getX-impl":I
    .end local v4    # "arg0$iv":J
    const/4 v1, 0x0

    .line 5561
    .local v1, "$i$f$getWidth-impl":I
    move-wide/from16 v4, p1

    .local v4, "value$iv$iv":J
    const/4 v6, 0x0

    .line 5559
    .local v6, "$i$f$unpackFloat1":I
    shr-long v7, v4, v9

    long-to-int v7, v7

    .local v7, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5560
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5559
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5561
    .end local v4    # "value$iv$iv":J
    .end local v6    # "$i$f$unpackFloat1":I
    nop

    .line 1538
    .end local v1    # "$i$f$getWidth-impl":I
    const/4 v1, 0x0

    invoke-static {v10, v1, v7}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v4

    .line 1539
    .local v4, "x":F
    iget-wide v5, v0, Lexplorer/GoalMask;->origin:J

    .local v5, "arg0$iv":J
    const/4 v7, 0x0

    .line 5562
    .local v7, "$i$f$getY-impl":I
    move-wide v10, v5

    .local v10, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5563
    .local v8, "$i$f$unpackFloat2":I
    const-wide v12, 0xffffffffL

    and-long v14, v10, v12

    long-to-int v14, v14

    .local v14, "bits$iv$iv$iv":I
    const/4 v15, 0x0

    .line 5564
    .local v15, "$i$f$floatFromBits":I
    invoke-static {v14}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v14

    .line 5563
    .end local v14    # "bits$iv$iv$iv":I
    .end local v15    # "$i$f$floatFromBits":I
    nop

    .line 5562
    .end local v8    # "$i$f$unpackFloat2":I
    .end local v10    # "value$iv$iv":J
    nop

    .line 1539
    .end local v5    # "arg0$iv":J
    .end local v7    # "$i$f$getY-impl":I
    const/4 v5, 0x0

    .line 5565
    .local v5, "$i$f$getHeight-impl":I
    move-wide/from16 v6, p1

    .local v6, "value$iv$iv":J
    const/4 v8, 0x0

    .line 5563
    .restart local v8    # "$i$f$unpackFloat2":I
    and-long v10, v6, v12

    long-to-int v10, v10

    .local v10, "bits$iv$iv$iv":I
    const/4 v11, 0x0

    .line 5564
    .restart local v11    # "$i$f$floatFromBits":I
    invoke-static {v10}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v10

    .line 5563
    .end local v10    # "bits$iv$iv$iv":I
    .end local v11    # "$i$f$floatFromBits":I
    nop

    .line 5565
    .end local v6    # "value$iv$iv":J
    .end local v8    # "$i$f$unpackFloat2":I
    nop

    .line 1539
    .end local v5    # "$i$f$getHeight-impl":I
    invoke-static {v14, v1, v10}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v5

    .line 1540
    .local v5, "y":F
    const/4 v6, 0x0

    .line 5566
    .local v6, "$i$f$getWidth-impl":I
    move-wide/from16 v7, p1

    .local v7, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5567
    .local v10, "$i$f$unpackFloat1":I
    shr-long v14, v7, v9

    long-to-int v9, v14

    .local v9, "bits$iv$iv$iv":I
    const/4 v11, 0x0

    .line 5568
    .restart local v11    # "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5567
    .end local v9    # "bits$iv$iv$iv":I
    .end local v11    # "$i$f$floatFromBits":I
    nop

    .line 5566
    .end local v7    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat1":I
    nop

    .line 1540
    .end local v6    # "$i$f$getWidth-impl":I
    sub-float/2addr v9, v4

    invoke-static {v4, v9}, Ljava/lang/Math;->max(FF)F

    move-result v6

    const/4 v7, 0x0

    .line 5569
    .local v7, "$i$f$getHeight-impl":I
    move-wide/from16 v8, p1

    .local v8, "value$iv$iv":J
    const/4 v10, 0x0

    .line 5570
    .local v10, "$i$f$unpackFloat2":I
    and-long v11, v8, v12

    long-to-int v11, v11

    .local v11, "bits$iv$iv$iv":I
    const/4 v12, 0x0

    .line 5568
    .local v12, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5570
    .end local v11    # "bits$iv$iv$iv":I
    .end local v12    # "$i$f$floatFromBits":I
    nop

    .line 5569
    .end local v8    # "value$iv$iv":J
    .end local v10    # "$i$f$unpackFloat2":I
    nop

    .line 1540
    .end local v7    # "$i$f$getHeight-impl":I
    sub-float/2addr v11, v5

    invoke-static {v5, v11}, Ljava/lang/Math;->max(FF)F

    move-result v7

    float-to-double v8, v6

    float-to-double v6, v7

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 1541
    invoke-static {}, Landroidx/compose/animation/core/EasingKt;->getFastOutSlowInEasing()Landroidx/compose/animation/core/Easing;

    move-result-object v7

    iget v8, v0, Lexplorer/GoalMask;->progress:F

    const v9, 0x3faccccd    # 1.35f

    mul-float/2addr v8, v9

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v8, v1, v9}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    invoke-interface {v7, v1}, Landroidx/compose/animation/core/Easing;->transform(F)F

    move-result v1

    .line 1540
    mul-float/2addr v6, v1

    .line 1542
    .local v6, "radius":F
    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v1

    move-object v7, v1

    .line 5571
    .local v7, "$this$createOutline_Pq9zytI_u24lambda_u240":Landroidx/compose/ui/graphics/Path;
    const/4 v8, 0x0

    .line 1542
    .local v8, "$i$a$-apply-GoalMask$createOutline$1":I
    new-instance v9, Landroidx/compose/ui/geometry/Rect;

    sub-float v10, v4, v6

    sub-float v11, v5, v6

    add-float v12, v4, v6

    add-float v13, v5, v6

    invoke-direct {v9, v10, v11, v12, v13}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V

    const/4 v10, 0x0

    const/4 v11, 0x2

    invoke-static {v7, v9, v10, v11, v10}, Landroidx/compose/ui/graphics/Path;->addOval$default(Landroidx/compose/ui/graphics/Path;Landroidx/compose/ui/geometry/Rect;Landroidx/compose/ui/graphics/Path$Direction;ILjava/lang/Object;)V

    .end local v7    # "$this$createOutline_Pq9zytI_u24lambda_u240":Landroidx/compose/ui/graphics/Path;
    .end local v8    # "$i$a$-apply-GoalMask$createOutline$1":I
    new-instance v7, Landroidx/compose/ui/graphics/Outline$Generic;

    invoke-direct {v7, v1}, Landroidx/compose/ui/graphics/Outline$Generic;-><init>(Landroidx/compose/ui/graphics/Path;)V

    check-cast v7, Landroidx/compose/ui/graphics/Outline;

    return-object v7
.end method

.method public final getOrigin-F1C5BW0()J
    .locals 2

    .line 1536
    iget-wide v0, p0, Lexplorer/GoalMask;->origin:J

    return-wide v0
.end method

.method public final getProgress()F
    .locals 1

    .line 1536
    iget v0, p0, Lexplorer/GoalMask;->progress:F

    return v0
.end method
