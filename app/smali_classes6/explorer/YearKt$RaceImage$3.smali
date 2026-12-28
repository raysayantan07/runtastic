.class final Lexplorer/YearKt$RaceImage$3;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->RaceImage(Lexplorer/RaceBook;Ljava/lang/String;Landroidx/compose/ui/Modifier;ZILandroidx/compose/runtime/Composer;II)V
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

.field final synthetic $$default:I

.field final synthetic $book:Lexplorer/RaceBook;

.field final synthetic $fit:Z

.field final synthetic $key:Ljava/lang/String;

.field final synthetic $limit:I

.field final synthetic $modifier:Landroidx/compose/ui/Modifier;


# direct methods
.method constructor <init>(Lexplorer/RaceBook;Ljava/lang/String;Landroidx/compose/ui/Modifier;ZIII)V
    .locals 1

    iput-object p1, p0, Lexplorer/YearKt$RaceImage$3;->$book:Lexplorer/RaceBook;

    iput-object p2, p0, Lexplorer/YearKt$RaceImage$3;->$key:Ljava/lang/String;

    iput-object p3, p0, Lexplorer/YearKt$RaceImage$3;->$modifier:Landroidx/compose/ui/Modifier;

    iput-boolean p4, p0, Lexplorer/YearKt$RaceImage$3;->$fit:Z

    iput p5, p0, Lexplorer/YearKt$RaceImage$3;->$limit:I

    iput p6, p0, Lexplorer/YearKt$RaceImage$3;->$$changed:I

    iput p7, p0, Lexplorer/YearKt$RaceImage$3;->$$default:I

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

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$RaceImage$3;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 8

    iget-object v0, p0, Lexplorer/YearKt$RaceImage$3;->$book:Lexplorer/RaceBook;

    iget-object v1, p0, Lexplorer/YearKt$RaceImage$3;->$key:Ljava/lang/String;

    iget-object v2, p0, Lexplorer/YearKt$RaceImage$3;->$modifier:Landroidx/compose/ui/Modifier;

    iget-boolean v3, p0, Lexplorer/YearKt$RaceImage$3;->$fit:Z

    iget v4, p0, Lexplorer/YearKt$RaceImage$3;->$limit:I

    iget v5, p0, Lexplorer/YearKt$RaceImage$3;->$$changed:I

    or-int/lit8 v5, v5, 0x1

    invoke-static {v5}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v6

    iget v7, p0, Lexplorer/YearKt$RaceImage$3;->$$default:I

    move-object v5, p1

    invoke-static/range {v0 .. v7}, Lexplorer/YearKt;->access$RaceImage(Lexplorer/RaceBook;Ljava/lang/String;Landroidx/compose/ui/Modifier;ZILandroidx/compose/runtime/Composer;II)V

    return-void
.end method
