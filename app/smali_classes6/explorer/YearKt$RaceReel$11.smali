.class final Lexplorer/YearKt$RaceReel$11;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceReel(Lexplorer/RaceBook;Ljava/util/List;Lkotlin/jvm/functions/Function0;Landroidx/compose/animation/core/Animatable;ZLjava/util/Map;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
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
.field final synthetic $$changed:I

.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $cards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/Finish;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $changing:Z

.field final synthetic $departure:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $previews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lexplorer/Finish;",
            "Lexplorer/RaceGlass;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $slide:Landroidx/compose/animation/core/Animatable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lexplorer/RaceBook;Ljava/util/List;Lkotlin/jvm/functions/Function0;Landroidx/compose/animation/core/Animatable;ZLjava/util/Map;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/RaceBook;",
            "Ljava/util/List<",
            "Lexplorer/Finish;",
            ">;",
            "Lkotlin/jvm/functions/Function0<",
            "Ljava/lang/Float;",
            ">;",
            "Landroidx/compose/animation/core/Animatable<",
            "Ljava/lang/Float;",
            "*>;Z",
            "Ljava/util/Map<",
            "Lexplorer/Finish;",
            "Lexplorer/RaceGlass;",
            ">;I)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$RaceReel$11;->$book:Lexplorer/RaceBook;

    iput-object p2, p0, Lexplorer/YearKt$RaceReel$11;->$cards:Ljava/util/List;

    iput-object p3, p0, Lexplorer/YearKt$RaceReel$11;->$departure:Lkotlin/jvm/functions/Function0;

    iput-object p4, p0, Lexplorer/YearKt$RaceReel$11;->$slide:Landroidx/compose/animation/core/Animatable;

    iput-boolean p5, p0, Lexplorer/YearKt$RaceReel$11;->$changing:Z

    iput-object p6, p0, Lexplorer/YearKt$RaceReel$11;->$previews:Ljava/util/Map;

    iput p7, p0, Lexplorer/YearKt$RaceReel$11;->$$changed:I

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$RaceReel$11;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 8

    iget-object v0, p0, Lexplorer/YearKt$RaceReel$11;->$book:Lexplorer/RaceBook;

    iget-object v1, p0, Lexplorer/YearKt$RaceReel$11;->$cards:Ljava/util/List;

    iget-object v2, p0, Lexplorer/YearKt$RaceReel$11;->$departure:Lkotlin/jvm/functions/Function0;

    iget-object v3, p0, Lexplorer/YearKt$RaceReel$11;->$slide:Landroidx/compose/animation/core/Animatable;

    iget-boolean v4, p0, Lexplorer/YearKt$RaceReel$11;->$changing:Z

    iget-object v5, p0, Lexplorer/YearKt$RaceReel$11;->$previews:Ljava/util/Map;

    iget v6, p0, Lexplorer/YearKt$RaceReel$11;->$$changed:I

    or-int/lit8 v6, v6, 0x1

    invoke-static {v6}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v7

    move-object v6, p1

    invoke-static/range {v0 .. v7}, Lexplorer/YearKt;->access$RaceReel(Lexplorer/RaceBook;Ljava/util/List;Lkotlin/jvm/functions/Function0;Landroidx/compose/animation/core/Animatable;ZLjava/util/Map;Landroidx/compose/runtime/Composer;I)V

    return-void
.end method
