.class final Lexplorer/OpenDay;
.super Ljava/lang/Object;
.source "PlanHome.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u000b\u0008\u0002\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0012\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t\u00a2\u0006\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u001d\u0010\u0008\u001a\u000e\u0012\u0004\u0012\u00020\n\u0012\u0004\u0012\u00020\u000b0\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\u0016"
    }
    d2 = {
        "Lexplorer/OpenDay;",
        "",
        "target",
        "Lexplorer/PreviewTarget;",
        "index",
        "",
        "rect",
        "Landroidx/compose/ui/geometry/Rect;",
        "reads",
        "",
        "Lexplorer/SessionRef;",
        "Lexplorer/CalendarRead;",
        "<init>",
        "(Lexplorer/PreviewTarget;ILandroidx/compose/ui/geometry/Rect;Ljava/util/Map;)V",
        "getTarget",
        "()Lexplorer/PreviewTarget;",
        "getIndex",
        "()I",
        "getRect",
        "()Landroidx/compose/ui/geometry/Rect;",
        "getReads",
        "()Ljava/util/Map;",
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
.field private final index:I

.field private final reads:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;"
        }
    .end annotation
.end field

.field private final rect:Landroidx/compose/ui/geometry/Rect;

.field private final target:Lexplorer/PreviewTarget;


# direct methods
.method public constructor <init>(Lexplorer/PreviewTarget;ILandroidx/compose/ui/geometry/Rect;Ljava/util/Map;)V
    .locals 1
    .param p1, "target"    # Lexplorer/PreviewTarget;
    .param p2, "index"    # I
    .param p3, "rect"    # Landroidx/compose/ui/geometry/Rect;
    .param p4, "reads"    # Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/PreviewTarget;",
            "I",
            "Landroidx/compose/ui/geometry/Rect;",
            "Ljava/util/Map<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;)V"
        }
    .end annotation

    const-string v0, "target"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rect"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reads"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 695
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/OpenDay;->target:Lexplorer/PreviewTarget;

    iput p2, p0, Lexplorer/OpenDay;->index:I

    iput-object p3, p0, Lexplorer/OpenDay;->rect:Landroidx/compose/ui/geometry/Rect;

    iput-object p4, p0, Lexplorer/OpenDay;->reads:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final getIndex()I
    .locals 1

    .line 695
    iget v0, p0, Lexplorer/OpenDay;->index:I

    return v0
.end method

.method public final getReads()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;"
        }
    .end annotation

    .line 695
    iget-object v0, p0, Lexplorer/OpenDay;->reads:Ljava/util/Map;

    return-object v0
.end method

.method public final getRect()Landroidx/compose/ui/geometry/Rect;
    .locals 1

    .line 695
    iget-object v0, p0, Lexplorer/OpenDay;->rect:Landroidx/compose/ui/geometry/Rect;

    return-object v0
.end method

.method public final getTarget()Lexplorer/PreviewTarget;
    .locals 1

    .line 695
    iget-object v0, p0, Lexplorer/OpenDay;->target:Lexplorer/PreviewTarget;

    return-object v0
.end method
