.class final Lexplorer/TrainingBounds;
.super Ljava/lang/Object;
.source "Year.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R-\u0010\u0004\u001a\u001c\u0012\u0018\u0012\u0016\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u0008\u0012\u0004\u0012\u00020\t\u0018\u00010\u00060\u0005\u00a2\u0006\n\n\u0002\u0010\u000c\u001a\u0004\u0008\n\u0010\u000bR\u001c\u0010\r\u001a\u00020\u000eX\u0086\u000e\u00a2\u0006\u0010\n\u0002\u0010\u0013\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012"
    }
    d2 = {
        "Lexplorer/TrainingBounds;",
        "",
        "<init>",
        "()V",
        "rows",
        "",
        "Lkotlin/Triple;",
        "Ljava/time/LocalDate;",
        "Landroidx/compose/ui/geometry/Rect;",
        "Landroidx/compose/ui/graphics/Color;",
        "getRows",
        "()[Lkotlin/Triple;",
        "[Lkotlin/Triple;",
        "origin",
        "Landroidx/compose/ui/geometry/Offset;",
        "getOrigin-F1C5BW0",
        "()J",
        "setOrigin-k-4lQ0M",
        "(J)V",
        "J"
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
.field private origin:J

.field private final rows:[Lkotlin/Triple;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lkotlin/Triple<",
            "Ljava/time/LocalDate;",
            "Landroidx/compose/ui/geometry/Rect;",
            "Landroidx/compose/ui/graphics/Color;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 5074
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5075
    const/4 v0, 0x7

    new-array v0, v0, [Lkotlin/Triple;

    iput-object v0, p0, Lexplorer/TrainingBounds;->rows:[Lkotlin/Triple;

    .line 5076
    sget-object v0, Landroidx/compose/ui/geometry/Offset;->Companion:Landroidx/compose/ui/geometry/Offset$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Offset$Companion;->getZero-F1C5BW0()J

    move-result-wide v0

    iput-wide v0, p0, Lexplorer/TrainingBounds;->origin:J

    .line 5074
    return-void
.end method


# virtual methods
.method public final getOrigin-F1C5BW0()J
    .locals 2

    .line 5076
    iget-wide v0, p0, Lexplorer/TrainingBounds;->origin:J

    return-wide v0
.end method

.method public final getRows()[Lkotlin/Triple;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lkotlin/Triple<",
            "Ljava/time/LocalDate;",
            "Landroidx/compose/ui/geometry/Rect;",
            "Landroidx/compose/ui/graphics/Color;",
            ">;"
        }
    .end annotation

    .line 5075
    iget-object v0, p0, Lexplorer/TrainingBounds;->rows:[Lkotlin/Triple;

    return-object v0
.end method

.method public final setOrigin-k-4lQ0M(J)V
    .locals 0
    .param p1, "<set-?>"    # J

    .line 5076
    iput-wide p1, p0, Lexplorer/TrainingBounds;->origin:J

    return-void
.end method
