.class final Lexplorer/RaceGlass;
.super Ljava/lang/Object;
.source "Year.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0007\u0008\u0002\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007R\u0019\u0010\u0008\u001a\n \t*\u0004\u0018\u00010\u00030\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u0007"
    }
    d2 = {
        "Lexplorer/RaceGlass;",
        "",
        "poster",
        "Landroid/graphics/Bitmap;",
        "<init>",
        "(Landroid/graphics/Bitmap;)V",
        "getPoster",
        "()Landroid/graphics/Bitmap;",
        "mirror",
        "kotlin.jvm.PlatformType",
        "getMirror"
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
.field public final bibTint:I

.field private final mirror:Landroid/graphics/Bitmap;

.field private final poster:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .locals 14
    .param p1, "poster"    # Landroid/graphics/Bitmap;

    const-string v0, "poster"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3783
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/RaceGlass;->poster:Landroid/graphics/Bitmap;
    invoke-static {p1}, Lexplorer/BibTint;->lookup(Landroid/graphics/Bitmap;)I
    move-result v0
    iput v0, p0, Lexplorer/RaceGlass;->bibTint:I

    .line 3785
    const/16 v0, 0x32

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v2, 0x28

    invoke-static {v2, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lexplorer/RaceGlass;->mirror:Landroid/graphics/Bitmap;

    .line 3786
    nop

    .line 3787
    iget-object v0, p0, Lexplorer/RaceGlass;->poster:Landroid/graphics/Bitmap;

    .line 3788
    .local v0, "small":Landroid/graphics/Bitmap;
    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/Integer;

    const/16 v2, 0x168

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const/16 v2, 0xb4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const/16 v2, 0x58

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v5, 0x2

    aput-object v2, v1, v5

    const/16 v2, 0x2c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v5, 0x3

    aput-object v2, v1, v5

    const/16 v2, 0x14

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v6, 0x4

    aput-object v2, v1, v6

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .local v2, "n":I
    mul-int/lit8 v7, v2, 0x5

    div-int/2addr v7, v6

    invoke-static {v0, v2, v7, v4}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v7

    const-string v8, "createScaledBitmap(...)"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, v7

    .end local v2    # "n":I
    goto :goto_0

    .line 3789
    :cond_0
    new-instance v1, Landroid/graphics/Canvas;

    iget-object v2, p0, Lexplorer/RaceGlass;->mirror:Landroid/graphics/Bitmap;

    invoke-direct {v1, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 3790
    .local v1, "c":Landroid/graphics/Canvas;
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v5}, Landroid/graphics/Paint;-><init>(I)V

    .line 3791
    .local v2, "p":Landroid/graphics/Paint;
    new-instance v4, Landroid/graphics/RectF;

    const/high16 v6, 0x42200000    # 40.0f

    const/high16 v7, 0x42480000    # 50.0f

    const/4 v8, 0x0

    invoke-direct {v4, v8, v8, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v6, 0x0

    invoke-virtual {v1, v0, v6, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 3792
    new-instance v4, Landroid/graphics/PorterDuffXfermode;

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v6}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    check-cast v4, Landroid/graphics/Xfermode;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 3793
    const/high16 v4, 0x3fa00000    # 1.25f

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v1, v6, v4}, Landroid/graphics/Canvas;->scale(FF)V

    .line 3794
    new-instance v4, Landroid/graphics/RadialGradient;

    const/4 v6, -0x1

    const v7, -0x3f000001    # -7.9999995f

    filled-new-array {v6, v7, v3}, [I

    move-result-object v11

    new-array v12, v5, [F

    fill-array-data v12, :array_0

    sget-object v13, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v8, 0x41a00000    # 20.0f

    const/high16 v9, 0x41a00000    # 20.0f

    const/high16 v10, 0x41980000    # 19.0f

    move-object v7, v4

    invoke-direct/range {v7 .. v13}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    check-cast v4, Landroid/graphics/Shader;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3795
    const/high16 v9, 0x42200000    # 40.0f

    const/high16 v10, 0x42200000    # 40.0f

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, v1

    move-object v11, v2

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 3796
    .end local v0    # "small":Landroid/graphics/Bitmap;
    .end local v1    # "c":Landroid/graphics/Canvas;
    .end local v2    # "p":Landroid/graphics/Paint;
    nop

    .line 3783
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f0a3d71    # 0.54f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public final getMirror()Landroid/graphics/Bitmap;
    .locals 1

    .line 3785
    iget-object v0, p0, Lexplorer/RaceGlass;->mirror:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getPoster()Landroid/graphics/Bitmap;
    .locals 1

    .line 3783
    iget-object v0, p0, Lexplorer/RaceGlass;->poster:Landroid/graphics/Bitmap;

    return-object v0
.end method
