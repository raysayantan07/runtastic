.class final Lexplorer/PreviewTarget;
.super Ljava/lang/Object;
.source "PlanHome.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0008\u0002\u0018\u00002\u00020\u0001B-\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u000c\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0006\u0010\t\u001a\u00020\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014\u00a8\u0006\u0015"
    }
    d2 = {
        "Lexplorer/PreviewTarget;",
        "",
        "date",
        "Ljava/time/LocalDate;",
        "sessions",
        "",
        "Lexplorer/SessionRef;",
        "tile",
        "Landroidx/compose/ui/geometry/Rect;",
        "mark",
        "Lexplorer/Mark;",
        "<init>",
        "(Ljava/time/LocalDate;Ljava/util/List;Landroidx/compose/ui/geometry/Rect;Lexplorer/Mark;)V",
        "getDate",
        "()Ljava/time/LocalDate;",
        "getSessions",
        "()Ljava/util/List;",
        "getTile",
        "()Landroidx/compose/ui/geometry/Rect;",
        "getMark",
        "()Lexplorer/Mark;",
        "app_debug"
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
.field private final date:Ljava/time/LocalDate;

.field private final mark:Lexplorer/Mark;

.field private final sessions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;"
        }
    .end annotation
.end field

.field private final tile:Landroidx/compose/ui/geometry/Rect;


# direct methods
.method public constructor <init>(Ljava/time/LocalDate;Ljava/util/List;Landroidx/compose/ui/geometry/Rect;Lexplorer/Mark;)V
    .locals 1
    .param p1, "date"    # Ljava/time/LocalDate;
    .param p2, "sessions"    # Ljava/util/List;
    .param p3, "tile"    # Landroidx/compose/ui/geometry/Rect;
    .param p4, "mark"    # Lexplorer/Mark;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;",
            "Landroidx/compose/ui/geometry/Rect;",
            "Lexplorer/Mark;",
            ")V"
        }
    .end annotation

    const-string v0, "date"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sessions"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "tile"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mark"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 694
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/PreviewTarget;->date:Ljava/time/LocalDate;

    iput-object p2, p0, Lexplorer/PreviewTarget;->sessions:Ljava/util/List;

    iput-object p3, p0, Lexplorer/PreviewTarget;->tile:Landroidx/compose/ui/geometry/Rect;

    iput-object p4, p0, Lexplorer/PreviewTarget;->mark:Lexplorer/Mark;

    return-void
.end method


# virtual methods
.method public final getDate()Ljava/time/LocalDate;
    .locals 1

    .line 694
    iget-object v0, p0, Lexplorer/PreviewTarget;->date:Ljava/time/LocalDate;

    return-object v0
.end method

.method public final getMark()Lexplorer/Mark;
    .locals 1

    .line 694
    iget-object v0, p0, Lexplorer/PreviewTarget;->mark:Lexplorer/Mark;

    return-object v0
.end method

.method public final getSessions()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;"
        }
    .end annotation

    .line 694
    iget-object v0, p0, Lexplorer/PreviewTarget;->sessions:Ljava/util/List;

    return-object v0
.end method

.method public final getTile()Landroidx/compose/ui/geometry/Rect;
    .locals 1

    .line 694
    iget-object v0, p0, Lexplorer/PreviewTarget;->tile:Landroidx/compose/ui/geometry/Rect;

    return-object v0
.end method
