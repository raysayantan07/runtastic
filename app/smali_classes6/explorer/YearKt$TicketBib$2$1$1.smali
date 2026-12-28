.class final Lexplorer/YearKt$TicketBib$2$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->TicketBib(Lexplorer/RaceBook;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nYear.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Year.kt\nexplorer/YearKt$TicketBib$2$1$1\n+ 2 Dp.kt\nandroidx/compose/ui/unit/DpKt\n+ 3 Size.kt\nandroidx/compose/ui/geometry/Size\n+ 4 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 5 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n+ 6 Offset.kt\nandroidx/compose/ui/geometry/OffsetKt\n*L\n1#1,5557:1\n113#2:5558\n113#2:5576\n61#3:5559\n57#3:5562\n61#3:5565\n70#4:5560\n60#4:5563\n70#4:5566\n53#4,3:5569\n70#4:5572\n53#4,3:5573\n22#5:5561\n22#5:5564\n22#5:5567\n30#6:5568\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$TicketBib$2$1$1\n*L\n5036#1:5558\n5039#1:5576\n5037#1:5559\n5038#1:5562\n5039#1:5565\n5037#1:5560\n5038#1:5563\n5039#1:5566\n5039#1:5569,3\n5039#1:5572\n5039#1:5573,3\n5037#1:5561\n5038#1:5564\n5039#1:5567\n5039#1:5568\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/graphics/drawscope/DrawScope;",
        "invoke"
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lexplorer/YearKt$TicketBib$2$1$1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lexplorer/YearKt$TicketBib$2$1$1;

    invoke-direct {v0}, Lexplorer/YearKt$TicketBib$2$1$1;-><init>()V

    sput-object v0, Lexplorer/YearKt$TicketBib$2$1$1;->INSTANCE:Lexplorer/YearKt$TicketBib$2$1$1;

    return-void
.end method

.method constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 5035
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$TicketBib$2$1$1;->invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/graphics/drawscope/DrawScope;)V
    .locals 24
    .param p1, "$this$Canvas"    # Landroidx/compose/ui/graphics/drawscope/DrawScope;

    move-object/from16 v15, p1

    const-string v0, "$this$Canvas"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5036
    const/16 v0, 0xe

    .local v0, "$this$dp$iv":I
    const/4 v1, 0x0

    .line 5558
    .local v1, "$i$f$getDp":I
    int-to-float v2, v0

    invoke-static {v2}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 5036
    .end local v0    # "$this$dp$iv":I
    .end local v1    # "$i$f$getDp":I
    invoke-interface {v15, v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v16

    .line 5037
    .local v16, "step":F
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v0

    .local v0, "arg0$iv":J
    const/4 v2, 0x0

    .line 5559
    .local v2, "$i$f$getHeight-impl":I
    move-wide v3, v0

    .local v3, "value$iv$iv":J
    const/4 v5, 0x0

    .line 5560
    .local v5, "$i$f$unpackFloat2":I
    const-wide v17, 0xffffffffL

    and-long v6, v3, v17

    long-to-int v6, v6

    .local v6, "bits$iv$iv$iv":I
    const/4 v7, 0x0

    .line 5561
    .local v7, "$i$f$floatFromBits":I
    invoke-static {v6}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v6

    .line 5560
    .end local v6    # "bits$iv$iv$iv":I
    .end local v7    # "$i$f$floatFromBits":I
    nop

    .line 5559
    .end local v3    # "value$iv$iv":J
    .end local v5    # "$i$f$unpackFloat2":I
    nop

    .line 5037
    .end local v0    # "arg0$iv":J
    .end local v2    # "$i$f$getHeight-impl":I
    neg-float v0, v6

    move/from16 v19, v0

    .line 5038
    .local v19, "x":F
    :goto_0
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v0

    .restart local v0    # "arg0$iv":J
    const/4 v2, 0x0

    .line 5562
    .local v2, "$i$f$getWidth-impl":I
    move-wide v3, v0

    .restart local v3    # "value$iv$iv":J
    const/4 v5, 0x0

    .line 5563
    .local v5, "$i$f$unpackFloat1":I
    const/16 v6, 0x20

    shr-long v7, v3, v6

    long-to-int v7, v7

    .local v7, "bits$iv$iv$iv":I
    const/4 v8, 0x0

    .line 5564
    .local v8, "$i$f$floatFromBits":I
    invoke-static {v7}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    .line 5563
    .end local v7    # "bits$iv$iv$iv":I
    .end local v8    # "$i$f$floatFromBits":I
    nop

    .line 5562
    .end local v3    # "value$iv$iv":J
    .end local v5    # "$i$f$unpackFloat1":I
    nop

    .end local v0    # "arg0$iv":J
    .end local v2    # "$i$f$getWidth-impl":I
    cmpg-float v0, v19, v7

    .line 5038
    if-gez v0, :cond_0

    .line 5039
    const-wide v0, 0xff45454cL

    invoke-static {v0, v1}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J

    move-result-wide v1

    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v3

    .local v3, "arg0$iv":J
    const/4 v0, 0x0

    .line 5565
    .local v0, "$i$f$getHeight-impl":I
    move-wide v7, v3

    .local v7, "value$iv$iv":J
    const/4 v5, 0x0

    .line 5566
    .local v5, "$i$f$unpackFloat2":I
    and-long v9, v7, v17

    long-to-int v9, v9

    .local v9, "bits$iv$iv$iv":I
    const/4 v10, 0x0

    .line 5567
    .local v10, "$i$f$floatFromBits":I
    invoke-static {v9}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v9

    .line 5566
    .end local v9    # "bits$iv$iv$iv":I
    .end local v10    # "$i$f$floatFromBits":I
    nop

    .line 5565
    .end local v5    # "$i$f$unpackFloat2":I
    .end local v7    # "value$iv$iv":J
    nop

    .line 5039
    .end local v0    # "$i$f$getHeight-impl":I
    .end local v3    # "arg0$iv":J
    move v0, v9

    .local v0, "y$iv":F
    const/4 v3, 0x0

    .line 5568
    .local v3, "$i$f$Offset":I
    const/4 v4, 0x0

    .line 5569
    .local v4, "$i$f$packFloats":I
    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v7, v5

    .line 5570
    .local v7, "v1$iv$iv":J
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v5

    int-to-long v9, v5

    .line 5571
    .local v9, "v2$iv$iv":J
    shl-long v11, v7, v6

    and-long v13, v9, v17

    or-long v4, v11, v13

    .line 5568
    .end local v4    # "$i$f$packFloats":I
    .end local v7    # "v1$iv$iv":J
    .end local v9    # "v2$iv$iv":J
    invoke-static {v4, v5}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v3

    .line 5039
    .end local v0    # "y$iv":F
    .end local v3    # "$i$f$Offset":I
    invoke-interface/range {p1 .. p1}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J

    move-result-wide v7

    .local v7, "arg0$iv":J
    const/4 v0, 0x0

    .line 5565
    .local v0, "$i$f$getHeight-impl":I
    move-wide v9, v7

    .local v9, "value$iv$iv":J
    const/4 v5, 0x0

    .line 5572
    .restart local v5    # "$i$f$unpackFloat2":I
    and-long v11, v9, v17

    long-to-int v11, v11

    .local v11, "bits$iv$iv$iv":I
    const/4 v12, 0x0

    .line 5567
    .local v12, "$i$f$floatFromBits":I
    invoke-static {v11}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v11

    .line 5572
    .end local v11    # "bits$iv$iv$iv":I
    .end local v12    # "$i$f$floatFromBits":I
    nop

    .line 5565
    .end local v5    # "$i$f$unpackFloat2":I
    .end local v9    # "value$iv$iv":J
    nop

    .line 5039
    .end local v0    # "$i$f$getHeight-impl":I
    .end local v7    # "arg0$iv":J
    add-float v11, v19, v11

    .local v11, "x$iv":F
    const/4 v0, 0x0

    .local v0, "y$iv":F
    const/4 v5, 0x0

    .line 5568
    .local v5, "$i$f$Offset":I
    const/4 v7, 0x0

    .line 5573
    .local v7, "$i$f$packFloats":I
    invoke-static {v11}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v8

    int-to-long v8, v8

    .line 5574
    .local v8, "v1$iv$iv":J
    invoke-static {v0}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    int-to-long v12, v10

    .line 5575
    .local v12, "v2$iv$iv":J
    shl-long v20, v8, v6

    and-long v22, v12, v17

    or-long v6, v20, v22

    .line 5568
    .end local v7    # "$i$f$packFloats":I
    .end local v8    # "v1$iv$iv":J
    .end local v12    # "v2$iv$iv":J
    invoke-static {v6, v7}, Landroidx/compose/ui/geometry/Offset;->constructor-impl(J)J

    move-result-wide v5

    .line 5039
    .end local v0    # "y$iv":F
    .end local v5    # "$i$f$Offset":I
    .end local v11    # "x$iv":F
    const/4 v0, 0x6

    .local v0, "$this$dp$iv":I
    const/4 v7, 0x0

    .line 5576
    .local v7, "$i$f$getDp":I
    int-to-float v8, v0

    invoke-static {v8}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v0

    .line 5039
    .end local v0    # "$this$dp$iv":I
    .end local v7    # "$i$f$getDp":I
    invoke-interface {v15, v0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->toPx-0680j_4(F)F

    move-result v7

    const/16 v13, 0x1f0

    const/4 v14, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v14}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->drawLine-NGM6Ib0$default(Landroidx/compose/ui/graphics/drawscope/DrawScope;JJJFILandroidx/compose/ui/graphics/PathEffect;FLandroidx/compose/ui/graphics/ColorFilter;IILjava/lang/Object;)V

    .line 5040
    add-float v19, v19, v16

    goto/16 :goto_0

    .line 5042
    :cond_0
    return-void
.end method
