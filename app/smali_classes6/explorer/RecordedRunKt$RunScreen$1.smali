.class final Lexplorer/RecordedRunKt$RunScreen$1;
.super Lkotlin/jvm/internal/Lambda;
.source "RecordsBridge.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/RecordedRunKt;->RunScreen(Ljava/time/LocalDate;Ljava/util/List;Ljava/util/Map;ILandroidx/compose/ui/geometry/Rect;Landroidx/compose/ui/geometry/Rect;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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

.field final synthetic $close:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $day:Ljava/time/LocalDate;

.field final synthetic $index:I

.field final synthetic $initial:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $note:Ljava/lang/String;

.field final synthetic $plan:Ljava/lang/String;

.field final synthetic $refs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $source:Landroidx/compose/ui/geometry/Rect;

.field final synthetic $tile:Landroidx/compose/ui/geometry/Rect;


# direct methods
.method constructor <init>(Ljava/time/LocalDate;Ljava/util/List;Ljava/util/Map;ILandroidx/compose/ui/geometry/Rect;Landroidx/compose/ui/geometry/Rect;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;",
            "Ljava/util/Map<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;I",
            "Landroidx/compose/ui/geometry/Rect;",
            "Landroidx/compose/ui/geometry/Rect;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;I)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$day:Ljava/time/LocalDate;

    iput-object p2, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$refs:Ljava/util/List;

    iput-object p3, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$initial:Ljava/util/Map;

    iput p4, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$index:I

    iput-object p5, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$source:Landroidx/compose/ui/geometry/Rect;

    iput-object p6, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$tile:Landroidx/compose/ui/geometry/Rect;

    iput-object p7, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$plan:Ljava/lang/String;

    iput-object p8, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$note:Ljava/lang/String;

    iput-object p9, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$close:Lkotlin/jvm/functions/Function0;

    iput p10, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$$changed:I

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

    invoke-virtual {p0, v0, v1}, Lexplorer/RecordedRunKt$RunScreen$1;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 11

    iget-object v0, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$day:Ljava/time/LocalDate;

    iget-object v1, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$refs:Ljava/util/List;

    iget-object v2, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$initial:Ljava/util/Map;

    iget v3, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$index:I

    iget-object v4, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$source:Landroidx/compose/ui/geometry/Rect;

    iget-object v5, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$tile:Landroidx/compose/ui/geometry/Rect;

    iget-object v6, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$plan:Ljava/lang/String;

    iget-object v7, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$note:Ljava/lang/String;

    iget-object v8, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$close:Lkotlin/jvm/functions/Function0;

    iget v9, p0, Lexplorer/RecordedRunKt$RunScreen$1;->$$changed:I

    or-int/lit8 v9, v9, 0x1

    invoke-static {v9}, Landroidx/compose/runtime/RecomposeScopeImplKt;->updateChangedFlags(I)I

    move-result v10

    move-object v9, p1

    invoke-static/range {v0 .. v10}, Lexplorer/RecordedRunKt;->RunScreen(Ljava/time/LocalDate;Ljava/util/List;Ljava/util/Map;ILandroidx/compose/ui/geometry/Rect;Landroidx/compose/ui/geometry/Rect;Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V

    return-void
.end method
