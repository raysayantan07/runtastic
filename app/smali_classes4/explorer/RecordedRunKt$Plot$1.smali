.class final Lexplorer/RecordedRunKt$Plot$1;
.super Ljava/lang/Object;
.source "RecordedRun.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/RecordedRunKt;->Plot(Lexplorer/Trace;Lexplorer/Run;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function3<",
        "Landroidx/compose/foundation/layout/ColumnScope;",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nRecordedRun.kt\nKotlin\n*S Kotlin\n*F\n+ 1 RecordedRun.kt\nexplorer/RecordedRunKt$Plot$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Composer.kt\nandroidx/compose/runtime/ComposerKt\n+ 4 Row.kt\nandroidx/compose/foundation/layout/RowKt\n+ 5 Layout.kt\nandroidx/compose/ui/layout/LayoutKt\n+ 6 Composables.kt\nandroidx/compose/runtime/ComposablesKt\n+ 7 Composer.kt\nandroidx/compose/runtime/Updater\n+ 8 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 9 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 10 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 11 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n*L\n1#1,265:1\n113#2:266\n118#2:332\n118#2:337\n1247#3,6:267\n99#4:273\n97#4,8:274\n106#4:312\n79#5,6:282\n86#5,3:297\n89#5,2:306\n93#5:311\n347#6,9:288\n356#6,3:308\n4206#7,6:300\n61#8:313\n57#8:320\n57#8:326\n61#8:329\n70#9:314\n53#9,3:317\n60#9:321\n53#9,3:323\n60#9:327\n70#9:330\n53#9,3:334\n22#10:315\n22#10:322\n22#10:328\n22#10:331\n30#11:316\n30#11:333\n*S KotlinDebug\n*F\n+ 1 RecordedRun.kt\nexplorer/RecordedRunKt$Plot$1\n*L\n108#1:266\n121#1:332\n125#1:337\n108#1:267,6\n127#1:273\n127#1:274,8\n127#1:312\n127#1:282,6\n127#1:297,3\n127#1:306,2\n127#1:311\n127#1:288,9\n127#1:308,3\n127#1:300,6\n110#1:313\n111#1:320\n116#1:326\n118#1:329\n110#1:314\n111#1:317,3\n111#1:321\n111#1:323,3\n116#1:327\n118#1:330\n121#1:334,3\n110#1:315\n111#1:322\n116#1:328\n118#1:331\n111#1:316\n121#1:333\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $high:D

.field final synthetic $low:D

.field final synthetic $run:Lexplorer/Run;

.field final synthetic $span:J

.field final synthetic $trace:Lexplorer/Trace;


# direct methods
.method public static synthetic $r8$lambda$GqK24i5kuoKKuKmFpmhfnT7WFaI(Lexplorer/Trace;JDDLandroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;
    .locals 0

    invoke-static/range {p0 .. p7}, Lexplorer/RecordedRunKt$Plot$1;->invoke$lambda$2$lambda$1(Lexplorer/Trace;JDDLandroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(DDLexplorer/Trace;JLexplorer/Run;)V
    .locals 0

    iput-wide p1, p0, Lexplorer/RecordedRunKt$Plot$1;->$low:D

    iput-wide p3, p0, Lexplorer/RecordedRunKt$Plot$1;->$high:D

    iput-object p5, p0, Lexplorer/RecordedRunKt$Plot$1;->$trace:Lexplorer/Trace;

    iput-wide p6, p0, Lexplorer/RecordedRunKt$Plot$1;->$span:J

    iput-object p8, p0, Lexplorer/RecordedRunKt$Plot$1;->$run:Lexplorer/Run;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$2$lambda$1(Lexplorer/Trace;JDDLandroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;
    .locals 36
    .param p0, "$trace"    # Lexplorer/Trace;
    .param p1, "$span"    # J
    .param p3, "$high"    # D
    .param p5, "$low"    # D
    .param p7, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v0, p7

    const-string v1, "$this$Canvas"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 109
    const/4 v1, 0x0

    :goto_0
    const/16 v12, 0x20

    const-wide v13, 0xffffffffL

    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    move v2, v1

    .local v2, "it\\1":I
    const/16 v16, 0x0

    .line 110
    .local v16, "$i$a$-repeat-RecordedRunKt$Plot$1$1$1$1\\1\\109\\0":I
    invoke-interface {v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0\\2":J
    const/4 v5, 0x0

    .line 313
    .local v5, "$i$f$getHeight-impl\\2\\110":I
    move-wide v6, v3

    .local v6, "value\\3":J
    const/4 v8, 0x0

    .line 314
    .local v8, "$i$f$unpackFloat2\\3\\313":I
    and-long v9, v6, v13

    long-to-int v9, v9

    .local v9, "bits\\4":I
    const/4 v10, 0x0

    .line 315
    .local v10, "$i$f$floatFromBits\\4\\314":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 314
    .end local v9    # "bits\\4":I
    .end local v10    # "$i$f$floatFromBits\\4\\314":I
    nop

    .line 313
    .end local v6    # "value\\3":J
    .end local v8    # "$i$f$unpackFloat2\\3\\313":I
    nop

    .line 110
    .end local v3    # "arg0\\2":J
    .end local v5    # "$i$f$getHeight-impl\\2\\110":I
    int-to-float v3, v2

    mul-float/2addr v9, v3

    const/4 v3, 0x3

    int-to-float v3, v3

    div-float v17, v9, v3

    .line 111
    .local v17, "y\\1":F
    sget-object v3, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v3}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v4

    const/16 v10, 0xe

    const/4 v11, 0x0

    const v6, 0x3e051eb8    # 0.13f

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v4 .. v11}, Landroidx/compose/ui/graphics/Color;->copy-wmQWz5c$default(JFFFFILjava/lang/Object;)J

    move-result-wide v3

    const/4 v5, 0x0

    .local v5, "x\\5":F
    const/4 v6, 0x0

    .line 316
    .local v6, "$i$f$Offset\\5\\111":I
    const/4 v7, 0x0

    .line 317
    .local v7, "$i$f$packFloats\\6\\316":I
    invoke-static {v5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 318
    .local v8, "v1\\6":J
    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v10, v10

    .line 319
    .local v10, "v2\\6":J
    shl-long v18, v8, v12

    and-long v20, v10, v13

    or-long v7, v18, v20

    .line 316
    .end local v7    # "$i$f$packFloats\\6\\316":I
    .end local v8    # "v1\\6":J
    .end local v10    # "v2\\6":J
    invoke-static {v7, v8}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v5

    .line 111
    .end local v5    # "x\\5":F
    .end local v6    # "$i$f$Offset\\5\\111":I
    invoke-interface {v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v7

    .local v7, "arg0\\7":J
    const/4 v9, 0x0

    .line 320
    .local v9, "$i$f$getWidth-impl\\7\\111":I
    move-wide v10, v7

    .local v10, "value\\8":J
    const/16 v18, 0x0

    .line 321
    .local v18, "$i$f$unpackFloat1\\8\\320":I
    move/from16 v19, v12

    move-wide/from16 v20, v13

    shr-long v12, v10, v19

    long-to-int v12, v12

    .local v12, "bits\\9":I
    const/4 v13, 0x0

    .line 322
    .local v13, "$i$f$floatFromBits\\9\\321":I
    invoke-static {v12}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v12

    .line 321
    .end local v12    # "bits\\9":I
    .end local v13    # "$i$f$floatFromBits\\9\\321":I
    nop

    .line 320
    .end local v10    # "value\\8":J
    .end local v18    # "$i$f$unpackFloat1\\8\\320":I
    nop

    .line 111
    .end local v7    # "arg0\\7":J
    .end local v9    # "$i$f$getWidth-impl\\7\\111":I
    nop

    .local v12, "x\\10":F
    const/4 v7, 0x0

    .line 316
    .local v7, "$i$f$Offset\\10\\111":I
    const/4 v8, 0x0

    .line 323
    .local v8, "$i$f$packFloats\\11\\316":I
    invoke-static {v12}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v9

    int-to-long v9, v9

    .line 324
    .local v9, "v1\\11":J
    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v11

    int-to-long v13, v11

    .line 325
    .local v13, "v2\\11":J
    shl-long v18, v9, v19

    and-long v20, v13, v20

    or-long v8, v18, v20

    .line 316
    .end local v8    # "$i$f$packFloats\\11\\316":I
    .end local v9    # "v1\\11":J
    .end local v13    # "v2\\11":J
    invoke-static {v8, v9}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v7

    .line 111
    .end local v7    # "$i$f$Offset\\10\\111":I
    .end local v12    # "x\\10":F
    const/16 v13, 0x1f8

    const/4 v14, 0x0

    move v9, v2

    move-wide/from16 v34, v7

    move v8, v1

    move-wide v1, v3

    move-wide v3, v5

    move-wide/from16 v5, v34

    .end local v2    # "it\\1":I
    .local v9, "it\\1":I
    const/4 v7, 0x0

    move v10, v8

    const/4 v8, 0x0

    move v11, v9

    .end local v9    # "it\\1":I
    .local v11, "it\\1":I
    const/4 v9, 0x0

    move v12, v10

    const/4 v10, 0x0

    move/from16 v18, v11

    .end local v11    # "it\\1":I
    .local v18, "it\\1":I
    const/4 v11, 0x0

    move/from16 v19, v12

    const/4 v12, 0x0

    move/from16 v34, v19

    move/from16 v19, v18

    move/from16 v18, v34

    .end local v18    # "it\\1":I
    .local v19, "it\\1":I
    invoke-static/range {v0 .. v14}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 112
    nop

    .line 109
    .end local v16    # "$i$a$-repeat-RecordedRunKt$Plot$1$1$1$1\\1\\109\\0":I
    .end local v17    # "y\\1":F
    .end local v19    # "it\\1":I
    add-int/lit8 v1, v18, 0x1

    goto/16 :goto_0

    .line 113
    :cond_0
    move/from16 v19, v12

    move-wide/from16 v20, v13

    invoke-static {}, Landroidx/compose/ui/graphics/AndroidPath_androidKt;->Path()Landroidx/compose/ui/graphics/Path;

    move-result-object v12

    .line 114
    .local v12, "line":Landroidx/compose/ui/graphics/Path;
    const-wide/16 v1, -0x2710

    .line 115
    .local v1, "last":J
    invoke-virtual/range {p0 .. p0}, Lexplorer/Trace;->getPoints()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move-wide/from16 v16, v1

    .end local v1    # "last":J
    .local v16, "last":J
    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlin/Pair;

    invoke-virtual {v1}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    .local v2, "time":J
    invoke-virtual {v1}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v22

    .line 116
    .local v22, "value":D
    invoke-interface {v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v4

    .local v4, "arg0\\12":J
    const/4 v1, 0x0

    .line 326
    .local v1, "$i$f$getWidth-impl\\12\\116":I
    move-wide v6, v4

    .local v6, "value\\13":J
    const/4 v8, 0x0

    .line 327
    .local v8, "$i$f$unpackFloat1\\13\\326":I
    shr-long v9, v6, v19

    long-to-int v9, v9

    .local v9, "bits\\14":I
    const/4 v10, 0x0

    .line 328
    .local v10, "$i$f$floatFromBits\\14\\327":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 327
    .end local v9    # "bits\\14":I
    .end local v10    # "$i$f$floatFromBits\\14\\327":I
    nop

    .line 326
    .end local v6    # "value\\13":J
    .end local v8    # "$i$f$unpackFloat1\\13\\326":I
    nop

    .line 116
    .end local v1    # "$i$f$getWidth-impl\\12\\116":I
    .end local v4    # "arg0\\12":J
    long-to-float v1, v2

    mul-float/2addr v9, v1

    move-wide/from16 v4, p1

    long-to-float v1, v4

    div-float v14, v9, v1

    .line 117
    .local v14, "x":F
    cmpg-double v1, p3, p5

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_2

    :cond_1
    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_2

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    goto :goto_3

    :cond_2
    sub-double v7, v22, p5

    sub-double v9, p3, p5

    div-double/2addr v7, v9

    :goto_3
    move-wide/from16 v24, v7

    .line 118
    .local v24, "ratio":D
    invoke-interface {v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v7

    .local v7, "arg0\\15":J
    const/4 v1, 0x0

    .line 329
    .local v1, "$i$f$getHeight-impl\\15\\118":I
    move-wide v9, v7

    .local v9, "value\\16":J
    const/4 v11, 0x0

    .line 330
    .local v11, "$i$f$unpackFloat2\\16\\329":I
    move-wide/from16 v26, v7

    .end local v7    # "arg0\\15":J
    .local v26, "arg0\\15":J
    and-long v6, v9, v20

    long-to-int v6, v6

    .local v6, "bits\\17":I
    const/4 v7, 0x0

    .line 331
    .local v7, "$i$f$floatFromBits\\17\\330":I
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 330
    .end local v6    # "bits\\17":I
    .end local v7    # "$i$f$floatFromBits\\17\\330":I
    nop

    .line 329
    .end local v9    # "value\\16":J
    .end local v11    # "$i$f$unpackFloat2\\16\\329":I
    nop

    .line 118
    .end local v1    # "$i$f$getHeight-impl\\15\\118":I
    .end local v26    # "arg0\\15":J
    invoke-virtual/range {p0 .. p0}, Lexplorer/Trace;->getPace()Z

    move-result v1

    if-eqz v1, :cond_3

    move-wide/from16 v7, v24

    goto :goto_4

    :cond_3
    const/4 v1, 0x1

    int-to-double v7, v1

    sub-double v7, v7, v24

    :goto_4
    double-to-float v1, v7

    mul-float/2addr v1, v6

    .line 119
    .local v1, "y":F
    sub-long v6, v2, v16

    const-wide/16 v8, 0x1388

    cmp-long v6, v6, v8

    if-lez v6, :cond_4

    .line 120
    invoke-interface {v12, v14, v1}, Landroidx/compose/ui/graphics/Path;->moveTo(FF)V

    .line 121
    move-wide v6, v2

    move v3, v1

    .end local v1    # "y":F
    .end local v2    # "time":J
    .local v3, "y":F
    .local v6, "time":J
    invoke-virtual/range {p0 .. p0}, Lexplorer/Trace;->getColor-0d7_KjU()J

    move-result-wide v1

    const-wide v8, 0x3ff999999999999aL    # 1.6

    .local v8, "$this$dp\\18":D
    const/4 v10, 0x0

    .line 332
    .local v10, "$i$f$getDp\\18\\121":I
    double-to-float v11, v8

    invoke-static {v11}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v8

    .line 121
    .end local v8    # "$this$dp\\18":D
    .end local v10    # "$i$f$getDp\\18\\121":I
    invoke-interface {v0, v8}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v8

    const/4 v9, 0x0

    .line 333
    .local v9, "$i$f$Offset\\19\\121":I
    const/4 v10, 0x0

    .line 334
    .local v10, "$i$f$packFloats\\20\\333":I
    invoke-static {v14}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v11

    move-wide/from16 v26, v1

    int-to-long v0, v11

    .line 335
    .local v0, "v1\\20":J
    invoke-static {v3}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v2

    move-wide/from16 v28, v0

    .end local v0    # "v1\\20":J
    .local v28, "v1\\20":J
    int-to-long v0, v2

    .line 336
    .local v0, "v2\\20":J
    shl-long v30, v28, v19

    and-long v32, v0, v20

    or-long v0, v30, v32

    .line 333
    .end local v0    # "v2\\20":J
    .end local v10    # "$i$f$packFloats\\20\\333":I
    .end local v28    # "v1\\20":J
    invoke-static {v0, v1}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v0

    .line 121
    .end local v9    # "$i$f$Offset\\19\\121":I
    const/16 v10, 0x78

    const/4 v11, 0x0

    move-wide/from16 v28, v6

    .end local v6    # "time":J
    .local v28, "time":J
    const/4 v6, 0x0

    const/4 v7, 0x0

    move v2, v3

    move v3, v8

    .end local v3    # "y":F
    .local v2, "y":F
    const/4 v8, 0x0

    const/4 v9, 0x0

    move-wide v4, v0

    move v15, v2

    move-wide/from16 v1, v26

    move-object/from16 v0, p7

    .end local v2    # "y":F
    .local v15, "y":F
    invoke-static/range {v0 .. v11}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawCircle-VaOC9Bg$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JFJFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    goto :goto_5

    .line 122
    .end local v15    # "y":F
    .end local v28    # "time":J
    .restart local v1    # "y":F
    .local v2, "time":J
    :cond_4
    move v15, v1

    move-wide/from16 v28, v2

    .end local v1    # "y":F
    .end local v2    # "time":J
    .restart local v15    # "y":F
    .restart local v28    # "time":J
    invoke-interface {v12, v14, v15}, Landroidx/compose/ui/graphics/Path;->lineTo(FF)V

    .line 123
    :goto_5
    move-wide/from16 v16, v28

    .end local v14    # "x":F
    .end local v15    # "y":F
    .end local v22    # "value":D
    .end local v24    # "ratio":D
    .end local v28    # "time":J
    goto/16 :goto_1

    .line 125
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lexplorer/Trace;->getColor-0d7_KjU()J

    move-result-wide v2

    new-instance v4, Landroidx/compose/ui/graphics/drawscope/Stroke;

    const-wide v5, 0x3ffa666666666666L    # 1.65

    .local v5, "$this$dp\\21":D
    const/4 v1, 0x0

    .line 337
    .local v1, "$i$f$getDp\\21\\125":I
    double-to-float v7, v5

    invoke-static {v7}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v1

    .line 125
    .end local v1    # "$i$f$getDp\\21\\125":I
    .end local v5    # "$this$dp\\21":D
    invoke-interface {v0, v1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v5

    sget-object v1, Landroidx/compose/ui/graphics/StrokeCap;->Companion:Landroidx/compose/ui/graphics/StrokeCap$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/StrokeCap$Companion;->getRound-KaPHkGw()I

    move-result v7

    sget-object v1, Landroidx/compose/ui/graphics/StrokeJoin;->Companion:Landroidx/compose/ui/graphics/StrokeJoin$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/StrokeJoin$Companion;->getRound-LxFBmk8()I

    move-result v8

    const/16 v10, 0x12

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v4 .. v11}, Landroidx/compose/ui/graphics/drawscope/Stroke;-><init>(FFIILandroidx/compose/ui/graphics/PathEffect;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    move-object v5, v4

    check-cast v5, Landroidx/compose/ui/graphics/drawscope/DrawStyle;

    const/16 v8, 0x34

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, v12

    .end local v12    # "line":Landroidx/compose/ui/graphics/Path;
    .local v1, "line":Landroidx/compose/ui/graphics/Path;
    invoke-static/range {v0 .. v9}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawPath-LG529CI$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;Landroidx/compose/ui/graphics/Path;JFLandroidx/compose/ui/graphics/drawscope/DrawStyle;Landroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 126
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;
    .param p3, "p3"    # Ljava/lang/Object;

    .line 106
    move-object v0, p1

    check-cast v0, Landroidx/compose/foundation/layout/ColumnScope;

    move-object v1, p2

    check-cast v1, Landroidx/compose/runtime/Composer;

    move-object v2, p3

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Lexplorer/RecordedRunKt$Plot$1;->invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V
    .locals 53
    .param p1, "$this$Section"    # Landroidx/compose/foundation/layout/ColumnScope;
    .param p2, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p3, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "$this$Section"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "C106@4548L85,107@4713L820,107@4642L891,126@5542L243:RecordedRun.kt#vwezlt"

    invoke-static {v1, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v3, v2, 0x11

    const/16 v5, 0x10

    if-ne v3, v5, :cond_1

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    .line 312
    :cond_0
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_7

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, -0x1

    const-string v5, "explorer.Plot.<anonymous> (RecordedRun.kt:106)"

    const v6, -0x2b4fb07d

    invoke-static {v6, v2, v3, v5}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 107
    :cond_2
    iget-object v3, v0, Lexplorer/RecordedRunKt$Plot$1;->$trace:Lexplorer/Trace;

    iget-wide v5, v0, Lexplorer/RecordedRunKt$Plot$1;->$low:D

    invoke-static {v3, v5, v6}, Lexplorer/RecordedRunKt;->access$Plot$label(Lexplorer/Trace;D)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Lexplorer/RecordedRunKt$Plot$1;->$trace:Lexplorer/Trace;

    iget-wide v6, v0, Lexplorer/RecordedRunKt$Plot$1;->$high:D

    invoke-static {v5, v6, v7}, Lexplorer/RecordedRunKt;->access$Plot$label(Lexplorer/Trace;D)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lexplorer/RecordedRunKt$Plot$1;->$trace:Lexplorer/Trace;

    invoke-virtual {v6}, Lexplorer/Trace;->getUnit()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " \u2013 "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v5, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v5}, Landroidx/compose/ui/graphics/Color$Companion;->getWhite-0d7_KjU()J

    move-result-wide v5

    const/16 v7, 0xf

    invoke-static {v7}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v7

    const/16 v24, 0x0

    const v25, 0x1fff2

    const/4 v2, 0x0

    move-object v1, v3

    move-wide v3, v5

    move-wide v5, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v23, 0xd80

    move-object/from16 v22, p2

    invoke-static/range {v1 .. v25}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .line 108
    move-object/from16 v1, v22

    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v2, v3, v4, v5}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    const/16 v6, 0x86

    .local v6, "$this$dp\\1":I
    const/4 v7, 0x0

    .line 266
    .local v7, "$i$f$getDp\\1\\108":I
    int-to-float v8, v6

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 108
    .end local v6    # "$this$dp\\1":I
    .end local v7    # "$i$f$getDp\\1\\108":I
    invoke-static {v2, v6}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v2

    const/16 v6, 0xa

    .local v6, "$this$dp\\2":I
    const/4 v7, 0x0

    .line 266
    .local v7, "$i$f$getDp\\2\\108":I
    int-to-float v8, v6

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v6

    .line 108
    .end local v6    # "$this$dp\\2":I
    .end local v7    # "$i$f$getDp\\2\\108":I
    invoke-static {v2, v3, v6, v4, v5}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    const v6, -0x48fade91

    invoke-interface {v1, v6}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v6, "CC(remember):RecordedRun.kt#9igjgp"

    invoke-static {v1, v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v6, v0, Lexplorer/RecordedRunKt$Plot$1;->$trace:Lexplorer/Trace;

    invoke-interface {v1, v6}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v6

    iget-wide v7, v0, Lexplorer/RecordedRunKt$Plot$1;->$span:J

    invoke-interface {v1, v7, v8}, Landroidx/compose/runtime/Composer;->changed(J)Z

    move-result v7

    or-int/2addr v6, v7

    iget-wide v7, v0, Lexplorer/RecordedRunKt$Plot$1;->$high:D

    invoke-interface {v1, v7, v8}, Landroidx/compose/runtime/Composer;->changed(D)Z

    move-result v7

    or-int/2addr v6, v7

    iget-wide v7, v0, Lexplorer/RecordedRunKt$Plot$1;->$low:D

    invoke-interface {v1, v7, v8}, Landroidx/compose/runtime/Composer;->changed(D)Z

    move-result v7

    or-int/2addr v6, v7

    .local v6, "invalid\\3":Z
    iget-object v8, v0, Lexplorer/RecordedRunKt$Plot$1;->$trace:Lexplorer/Trace;

    iget-wide v9, v0, Lexplorer/RecordedRunKt$Plot$1;->$span:J

    iget-wide v11, v0, Lexplorer/RecordedRunKt$Plot$1;->$high:D

    iget-wide v13, v0, Lexplorer/RecordedRunKt$Plot$1;->$low:D

    move-object/from16 v15, p2

    .local v15, "$this$cache\\3":Landroidx/compose/runtime/Composer;
    const/16 v16, 0x0

    .line 267
    .local v16, "$i$f$cache\\3\\108":I
    invoke-interface {v15}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v7

    .local v7, "it\\3":Ljava/lang/Object;
    const/16 v17, 0x0

    .line 268
    .local v17, "$i$a$-let-ComposerKt$cache$1\\4\\267\\3":I
    if-nez v6, :cond_4

    sget-object v18, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual/range {v18 .. v18}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v3

    if-ne v7, v3, :cond_3

    goto :goto_1

    .line 272
    :cond_3
    goto :goto_2

    .line 269
    :cond_4
    :goto_1
    const/4 v3, 0x0

    .line 108
    .local v3, "$i$a$-cache-RecordedRunKt$Plot$1$1\\5\\269\\0":I
    move-object/from16 v18, v7

    .end local v7    # "it\\3":Ljava/lang/Object;
    .local v18, "it\\3":Ljava/lang/Object;
    new-instance v7, Lexplorer/RecordedRunKt$Plot$1$$ExternalSyntheticLambda0;

    invoke-direct/range {v7 .. v14}, Lexplorer/RecordedRunKt$Plot$1$$ExternalSyntheticLambda0;-><init>(Lexplorer/Trace;JDD)V

    .line 269
    .end local v3    # "$i$a$-cache-RecordedRunKt$Plot$1$1\\5\\269\\0":I
    nop

    .line 270
    .local v7, "value\\4":Ljava/lang/Object;
    invoke-interface {v15, v7}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 271
    nop

    .line 267
    .end local v7    # "value\\4":Ljava/lang/Object;
    .end local v17    # "$i$a$-let-ComposerKt$cache$1\\4\\267\\3":I
    .end local v18    # "it\\3":Ljava/lang/Object;
    :goto_2
    nop

    .line 108
    .end local v6    # "invalid\\3":Z
    .end local v15    # "$this$cache\\3":Landroidx/compose/runtime/Composer;
    .end local v16    # "$i$f$cache\\3\\108":I
    check-cast v7, Lkotlin/jvm/functions/Function1;

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    const/4 v3, 0x6

    invoke-static {v2, v7, v1, v3}, Landroidx/compose/foundation/CanvasKt;->Canvas(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V

    .line 127
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/4 v6, 0x0

    invoke-static {v2, v6, v4, v5}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v2

    .local v2, "modifier\\6":Landroidx/compose/ui/Modifier;
    sget-object v5, Landroidx/compose/foundation/layout/Arrangement;->INSTANCE:Landroidx/compose/foundation/layout/Arrangement;

    invoke-virtual {v5}, Landroidx/compose/foundation/layout/Arrangement;->getSpaceBetween()Landroidx/compose/foundation/layout/Arrangement$HorizontalOrVertical;

    move-result-object v5

    check-cast v5, Landroidx/compose/foundation/layout/Arrangement$Horizontal;

    .local v5, "horizontalArrangement\\6":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    iget-object v6, v0, Lexplorer/RecordedRunKt$Plot$1;->$run:Lexplorer/Run;

    iget-object v7, v0, Lexplorer/RecordedRunKt$Plot$1;->$trace:Lexplorer/Trace;

    const/16 v8, 0x36

    .local v8, "$changed\\6":I
    const/4 v9, 0x0

    .line 273
    .local v9, "$i$f$Row\\6\\127":I
    const v10, 0x2952b718

    const-string v11, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo"

    invoke-static {v1, v10, v11}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 274
    sget-object v10, Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;

    invoke-virtual {v10}, Landroidx/compose/ui/Alignment$Companion;->getTop()Landroidx/compose/ui/Alignment$Vertical;

    move-result-object v10

    .line 277
    .local v10, "verticalAlignment\\6":Landroidx/compose/ui/Alignment$Vertical;
    shr-int/lit8 v11, v8, 0x3

    and-int/lit8 v11, v11, 0xe

    shr-int/lit8 v12, v8, 0x3

    and-int/lit8 v12, v12, 0x70

    or-int/2addr v11, v12

    invoke-static {v5, v10, v1, v11}, Landroidx/compose/foundation/layout/RowKt;->rowMeasurePolicy(Landroidx/compose/foundation/layout/Arrangement$Horizontal;Landroidx/compose/ui/Alignment$Vertical;Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/layout/MeasurePolicy;

    move-result-object v11

    .line 281
    .local v11, "measurePolicy\\6":Landroidx/compose/ui/layout/MeasurePolicy;
    shl-int/lit8 v12, v8, 0x3

    and-int/lit8 v12, v12, 0x70

    .line 278
    move-object v13, v2

    .local v12, "$changed\\7":I
    .local v13, "modifier\\7":Landroidx/compose/ui/Modifier;
    const/4 v14, 0x0

    .line 282
    .local v14, "$i$f$Layout\\7\\278":I
    const v15, -0x4ee9b9da

    move/from16 v16, v3

    const-string v3, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh"

    invoke-static {v1, v15, v3}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 283
    const/4 v3, 0x0

    invoke-static {v1, v3}, Landroidx/compose/runtime/ComposablesKt;->getCurrentCompositeKeyHash(Landroidx/compose/runtime/Composer;I)I

    move-result v15

    .line 284
    .local v15, "compositeKeyHash\\7":I
    move/from16 v17, v3

    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getCurrentCompositionLocalMap()Landroidx/compose/runtime/CompositionLocalMap;

    move-result-object v3

    .line 285
    .local v3, "localMap\\7":Landroidx/compose/runtime/CompositionLocalMap;
    move/from16 v18, v4

    invoke-static {v1, v13}, Landroidx/compose/ui/ComposedModifierKt;->materializeModifier(Landroidx/compose/runtime/Composer;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v4

    .line 287
    .local v4, "materialized\\7":Landroidx/compose/ui/Modifier;
    sget-object v19, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual/range {v19 .. v19}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getConstructor()Lkotlin/jvm/functions/Function0;

    move-result-object v19

    shl-int/lit8 v0, v12, 0x6

    and-int/lit16 v0, v0, 0x380

    or-int/lit8 v0, v0, 0x6

    .line 286
    nop

    .local v0, "$changed\\8":I
    move-object/from16 v20, v19

    .local v20, "factory\\8":Lkotlin/jvm/functions/Function0;
    const/16 v19, 0x0

    .line 288
    .local v19, "$i$f$ReusableComposeNode\\8\\286":I
    move/from16 v21, v0

    .end local v0    # "$changed\\8":I
    .local v21, "$changed\\8":I
    const v0, -0x2942ffcf

    move-object/from16 v22, v2

    .end local v2    # "modifier\\6":Landroidx/compose/ui/Modifier;
    .local v22, "modifier\\6":Landroidx/compose/ui/Modifier;
    const-string v2, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp"

    invoke-static {v1, v0, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    .line 289
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getApplier()Landroidx/compose/runtime/Applier;

    move-result-object v0

    instance-of v0, v0, Landroidx/compose/runtime/Applier;

    if-nez v0, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposablesKt;->invalidApplier()V

    .line 290
    :cond_5
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->startReusableNode()V

    .line 291
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 292
    move-object/from16 v0, v20

    .end local v20    # "factory\\8":Lkotlin/jvm/functions/Function0;
    .local v0, "factory\\8":Lkotlin/jvm/functions/Function0;
    invoke-interface {v1, v0}, Landroidx/compose/runtime/Composer;->createNode(Lkotlin/jvm/functions/Function0;)V

    goto :goto_3

    .line 294
    .end local v0    # "factory\\8":Lkotlin/jvm/functions/Function0;
    .restart local v20    # "factory\\8":Lkotlin/jvm/functions/Function0;
    :cond_6
    move-object/from16 v0, v20

    .end local v20    # "factory\\8":Lkotlin/jvm/functions/Function0;
    .restart local v0    # "factory\\8":Lkotlin/jvm/functions/Function0;
    invoke-interface {v1}, Landroidx/compose/runtime/Composer;->useNode()V

    .line 296
    :goto_3
    invoke-static {v1}, Landroidx/compose/runtime/Updater;->constructor-impl(Landroidx/compose/runtime/Composer;)Landroidx/compose/runtime/Composer;

    move-result-object v2

    .local v2, "$this$Layout_u24lambda_u240\\9":Landroidx/compose/runtime/Composer;
    const/16 v20, 0x0

    .line 297
    .local v20, "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\9\\296\\7":I
    sget-object v23, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    move-object/from16 v24, v0

    .end local v0    # "factory\\8":Lkotlin/jvm/functions/Function0;
    .local v24, "factory\\8":Lkotlin/jvm/functions/Function0;
    invoke-virtual/range {v23 .. v23}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetMeasurePolicy()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v2, v11, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 298
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetResolvedCompositionLocals()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v2, v3, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 299
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetCompositeKeyHash()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    .local v0, "block\\10":Lkotlin/jvm/functions/Function2;
    const/16 v23, 0x0

    .line 300
    .local v23, "$i$f$set-impl\\10\\299":I
    move-object/from16 v25, v2

    .local v25, "$this$set_impl_u24lambda_u240\\10":Landroidx/compose/runtime/Composer;
    const/16 v26, 0x0

    .line 301
    .local v26, "$i$a$-with-Updater$set$1\\11\\300\\10":I
    invoke-interface/range {v25 .. v25}, Landroidx/compose/runtime/Composer;->getInserting()Z

    move-result v27

    if-nez v27, :cond_8

    invoke-interface/range {v25 .. v25}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v27, v3

    .end local v3    # "localMap\\7":Landroidx/compose/runtime/CompositionLocalMap;
    .local v27, "localMap\\7":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto :goto_4

    :cond_7
    move-object/from16 v3, v25

    goto :goto_5

    .end local v27    # "localMap\\7":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v3    # "localMap\\7":Landroidx/compose/runtime/CompositionLocalMap;
    :cond_8
    move-object/from16 v27, v3

    .line 302
    .end local v3    # "localMap\\7":Landroidx/compose/runtime/CompositionLocalMap;
    .restart local v27    # "localMap\\7":Landroidx/compose/runtime/CompositionLocalMap;
    :goto_4
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 v3, v25

    .end local v25    # "$this$set_impl_u24lambda_u240\\10":Landroidx/compose/runtime/Composer;
    .local v3, "$this$set_impl_u24lambda_u240\\10":Landroidx/compose/runtime/Composer;
    invoke-interface {v3, v1}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 303
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1, v0}, Landroidx/compose/runtime/Composer;->apply(Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 305
    :goto_5
    nop

    .line 300
    .end local v3    # "$this$set_impl_u24lambda_u240\\10":Landroidx/compose/runtime/Composer;
    .end local v26    # "$i$a$-with-Updater$set$1\\11\\300\\10":I
    nop

    .line 305
    nop

    .line 306
    .end local v0    # "block\\10":Lkotlin/jvm/functions/Function2;
    .end local v23    # "$i$f$set-impl\\10\\299":I
    sget-object v0, Landroidx/compose/ui/node/ComposeUiNode;->Companion:Landroidx/compose/ui/node/ComposeUiNode$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/node/ComposeUiNode$Companion;->getSetModifier()Lkotlin/jvm/functions/Function2;

    move-result-object v0

    invoke-static {v2, v4, v0}, Landroidx/compose/runtime/Updater;->set-impl(Landroidx/compose/runtime/Composer;Ljava/lang/Object;Lkotlin/jvm/functions/Function2;)V

    .line 307
    nop

    .line 296
    .end local v2    # "$this$Layout_u24lambda_u240\\9":Landroidx/compose/runtime/Composer;
    .end local v20    # "$i$a$-ReusableComposeNode-LayoutKt$Layout$1\\9\\296\\7":I
    nop

    .line 308
    shr-int/lit8 v0, v21, 0x6

    and-int/lit8 v0, v0, 0xe

    .local v0, "$changed\\12":I
    move-object/from16 v1, p2

    .local v1, "$composer\\12":Landroidx/compose/runtime/Composer;
    const/4 v2, 0x0

    .line 279
    .local v2, "$i$a$-Layout-RowKt$Row$1\\12\\308\\6":I
    const v3, -0x184d8b46

    move/from16 v20, v0

    .end local v0    # "$changed\\12":I
    .local v20, "$changed\\12":I
    const-string v0, "C101@5232L9:Row.kt#2w3rfo"

    invoke-static {v1, v3, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    sget-object v0, Landroidx/compose/foundation/layout/RowScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/RowScopeInstance;

    shr-int/lit8 v3, v8, 0x6

    and-int/lit8 v3, v3, 0x70

    or-int/lit8 v3, v3, 0x6

    .local v3, "$changed\\13":I
    check-cast v0, Landroidx/compose/foundation/layout/RowScope;

    .local v0, "$this$invoke_u24lambda_u243\\13":Landroidx/compose/foundation/layout/RowScope;
    move-object/from16 v49, v1

    .local v49, "$composer\\13":Landroidx/compose/runtime/Composer;
    const/16 v16, 0x0

    .line 128
    .local v16, "$i$a$-Row-RecordedRunKt$Plot$1$2\\13\\279\\0":I
    move-object/from16 v23, v0

    .end local v0    # "$this$invoke_u24lambda_u243\\13":Landroidx/compose/foundation/layout/RowScope;
    .local v23, "$this$invoke_u24lambda_u243\\13":Landroidx/compose/foundation/layout/RowScope;
    const v0, 0x29edec4d

    move-object/from16 v25, v1

    .end local v1    # "$composer\\12":Landroidx/compose/runtime/Composer;
    .local v25, "$composer\\12":Landroidx/compose/runtime/Composer;
    const-string v1, "C:RecordedRun.kt#vwezlt"

    move/from16 v26, v2

    move-object/from16 v2, v49

    .end local v49    # "$composer\\13":Landroidx/compose/runtime/Composer;
    .local v2, "$composer\\13":Landroidx/compose/runtime/Composer;
    .local v26, "$i$a$-Layout-RowKt$Row$1\\12\\308\\6":I
    invoke-static {v2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerStart(Landroidx/compose/runtime/Composer;ILjava/lang/String;)V

    const v0, 0x11de6276

    invoke-interface {v2, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v0, "*128@5731L44"

    invoke-static {v2, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v6}, Lexplorer/Run;->getStart()Ljava/time/Instant;

    move-result-object v1

    invoke-static {v1}, Lexplorer/RecordedRunKt;->access$clock(Ljava/time/Instant;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v17

    invoke-virtual {v7}, Lexplorer/Trace;->getPoints()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v7, " samples"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v18

    invoke-virtual {v6}, Lexplorer/Run;->getEnd()Ljava/time/Instant;

    move-result-object v1

    invoke-static {v1}, Lexplorer/RecordedRunKt;->access$clock(Ljava/time/Instant;)Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x2

    aput-object v1, v0, v6

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v28, v1

    check-cast v28, Ljava/lang/String;

    .line 129
    .local v28, "s\\13":Ljava/lang/String;
    invoke-static/range {v28 .. v28}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object v1, Landroidx/compose/ui/graphics/Color;->Companion:Landroidx/compose/ui/graphics/Color$Companion;

    invoke-virtual {v1}, Landroidx/compose/ui/graphics/Color$Companion;->getLightGray-0d7_KjU()J

    move-result-wide v30

    const/16 v1, 0xb

    invoke-static {v1}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v32

    const/16 v51, 0x0

    const v52, 0x1fff2

    const/16 v29, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const-wide/16 v37, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const-wide/16 v41, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v50, 0xd80

    move-object/from16 v49, v2

    .end local v2    # "$composer\\13":Landroidx/compose/runtime/Composer;
    .restart local v49    # "$composer\\13":Landroidx/compose/runtime/Composer;
    invoke-static/range {v28 .. v52}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    .end local v28    # "s\\13":Ljava/lang/String;
    goto :goto_6

    .end local v49    # "$composer\\13":Landroidx/compose/runtime/Composer;
    .restart local v2    # "$composer\\13":Landroidx/compose/runtime/Composer;
    :cond_9
    move-object/from16 v49, v2

    .end local v2    # "$composer\\13":Landroidx/compose/runtime/Composer;
    .restart local v49    # "$composer\\13":Landroidx/compose/runtime/Composer;
    invoke-interface/range {v49 .. v49}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 128
    invoke-static/range {v49 .. v49}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 130
    nop

    .line 279
    .end local v3    # "$changed\\13":I
    .end local v16    # "$i$a$-Row-RecordedRunKt$Plot$1$2\\13\\279\\0":I
    .end local v23    # "$this$invoke_u24lambda_u243\\13":Landroidx/compose/foundation/layout/RowScope;
    .end local v49    # "$composer\\13":Landroidx/compose/runtime/Composer;
    invoke-static/range {v25 .. v25}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 308
    .end local v20    # "$changed\\12":I
    .end local v25    # "$composer\\12":Landroidx/compose/runtime/Composer;
    .end local v26    # "$i$a$-Layout-RowKt$Row$1\\12\\308\\6":I
    nop

    .line 309
    invoke-interface/range {p2 .. p2}, Landroidx/compose/runtime/Composer;->endNode()V

    .line 288
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 310
    nop

    .line 282
    .end local v19    # "$i$f$ReusableComposeNode\\8\\286":I
    .end local v21    # "$changed\\8":I
    .end local v24    # "factory\\8":Lkotlin/jvm/functions/Function0;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 311
    nop

    .line 273
    .end local v4    # "materialized\\7":Landroidx/compose/ui/Modifier;
    .end local v12    # "$changed\\7":I
    .end local v13    # "modifier\\7":Landroidx/compose/ui/Modifier;
    .end local v14    # "$i$f$Layout\\7\\278":I
    .end local v15    # "compositeKeyHash\\7":I
    .end local v27    # "localMap\\7":Landroidx/compose/runtime/CompositionLocalMap;
    invoke-static/range {p2 .. p2}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 312
    nop

    .end local v5    # "horizontalArrangement\\6":Landroidx/compose/foundation/layout/Arrangement$Horizontal;
    .end local v8    # "$changed\\6":I
    .end local v9    # "$i$f$Row\\6\\127":I
    .end local v10    # "verticalAlignment\\6":Landroidx/compose/ui/Alignment$Vertical;
    .end local v11    # "measurePolicy\\6":Landroidx/compose/ui/layout/MeasurePolicy;
    .end local v22    # "modifier\\6":Landroidx/compose/ui/Modifier;
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 131
    :cond_a
    :goto_7
    return-void
.end method
