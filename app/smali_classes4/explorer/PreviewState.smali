.class final Lexplorer/PreviewState;
.super Ljava/lang/Object;
.source "PlanHome.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nPlanHome.kt\nKotlin\n*S Kotlin\n*F\n+ 1 PlanHome.kt\nexplorer/PreviewState\n+ 2 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,787:1\n85#2:788\n113#2,2:789\n85#2:791\n113#2,2:792\n*S KotlinDebug\n*F\n+ 1 PlanHome.kt\nexplorer/PreviewState\n*L\n697#1:788\n697#1:789,2\n698#1:791\n698#1:792,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0008\u0002\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R/\u0010\u0006\u001a\u0004\u0018\u00010\u00052\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00058F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u000b\u0010\u000c\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR/\u0010\u000e\u001a\u0004\u0018\u00010\r2\u0008\u0010\u0004\u001a\u0004\u0018\u00010\r8F@FX\u0086\u008e\u0002\u00a2\u0006\u0012\n\u0004\u0008\u0013\u0010\u000c\u001a\u0004\u0008\u000f\u0010\u0010\"\u0004\u0008\u0011\u0010\u0012R\u001c\u0010\u0014\u001a\u0004\u0018\u00010\rX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0015\u0010\u0010\"\u0004\u0008\u0016\u0010\u0012R\u001a\u0010\u0017\u001a\u00020\u0018X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0019\u0010\u001a\"\u0004\u0008\u001b\u0010\u001c\u00a8\u0006\u001d"
    }
    d2 = {
        "Lexplorer/PreviewState;",
        "",
        "<init>",
        "()V",
        "<set-?>",
        "Lexplorer/PreviewTarget;",
        "target",
        "getTarget",
        "()Lexplorer/PreviewTarget;",
        "setTarget",
        "(Lexplorer/PreviewTarget;)V",
        "target$delegate",
        "Landroidx/compose/runtime/MutableState;",
        "Ljava/time/LocalDate;",
        "visibleDate",
        "getVisibleDate",
        "()Ljava/time/LocalDate;",
        "setVisibleDate",
        "(Ljava/time/LocalDate;)V",
        "visibleDate$delegate",
        "previous",
        "getPrevious",
        "setPrevious",
        "bounds",
        "Landroidx/compose/ui/geometry/Rect;",
        "getBounds",
        "()Landroidx/compose/ui/geometry/Rect;",
        "setBounds",
        "(Landroidx/compose/ui/geometry/Rect;)V",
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
.field private bounds:Landroidx/compose/ui/geometry/Rect;

.field private previous:Ljava/time/LocalDate;

.field private final target$delegate:Landroidx/compose/runtime/MutableState;

.field private final visibleDate$delegate:Landroidx/compose/runtime/MutableState;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 696
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 697
    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-static {v0, v0, v1, v0}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v2

    iput-object v2, p0, Lexplorer/PreviewState;->target$delegate:Landroidx/compose/runtime/MutableState;

    .line 698
    invoke-static {v0, v0, v1, v0}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    iput-object v0, p0, Lexplorer/PreviewState;->visibleDate$delegate:Landroidx/compose/runtime/MutableState;

    .line 700
    sget-object v0, Landroidx/compose/ui/geometry/Rect;->Companion:Landroidx/compose/ui/geometry/Rect$Companion;

    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect$Companion;->getZero()Landroidx/compose/ui/geometry/Rect;

    move-result-object v0

    iput-object v0, p0, Lexplorer/PreviewState;->bounds:Landroidx/compose/ui/geometry/Rect;

    .line 696
    return-void
.end method


# virtual methods
.method public final getBounds()Landroidx/compose/ui/geometry/Rect;
    .locals 1

    .line 700
    iget-object v0, p0, Lexplorer/PreviewState;->bounds:Landroidx/compose/ui/geometry/Rect;

    return-object v0
.end method

.method public final getPrevious()Ljava/time/LocalDate;
    .locals 1

    .line 699
    iget-object v0, p0, Lexplorer/PreviewState;->previous:Ljava/time/LocalDate;

    return-object v0
.end method

.method public final getTarget()Lexplorer/PreviewTarget;
    .locals 3

    .line 697
    iget-object v0, p0, Lexplorer/PreviewState;->target$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue\\1":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property\\1":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 788
    .local v2, "$i$f$getValue\\1\\697":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue\\1":Landroidx/compose/runtime/State;
    .end local v1    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue\\1\\697":I
    check-cast v0, Lexplorer/PreviewTarget;

    .line 697
    return-object v0
.end method

.method public final getVisibleDate()Ljava/time/LocalDate;
    .locals 3

    .line 698
    iget-object v0, p0, Lexplorer/PreviewState;->visibleDate$delegate:Landroidx/compose/runtime/MutableState;

    check-cast v0, Landroidx/compose/runtime/State;

    .local v0, "$this$getValue\\1":Landroidx/compose/runtime/State;
    const/4 v1, 0x0

    .local v1, "property\\1":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 791
    .local v2, "$i$f$getValue\\1\\698":I
    invoke-interface {v0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "$this$getValue\\1":Landroidx/compose/runtime/State;
    .end local v1    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$getValue\\1\\698":I
    check-cast v0, Ljava/time/LocalDate;

    .line 698
    return-object v0
.end method

.method public final setBounds(Landroidx/compose/ui/geometry/Rect;)V
    .locals 1
    .param p1, "<set-?>"    # Landroidx/compose/ui/geometry/Rect;

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 700
    iput-object p1, p0, Lexplorer/PreviewState;->bounds:Landroidx/compose/ui/geometry/Rect;

    return-void
.end method

.method public final setPrevious(Ljava/time/LocalDate;)V
    .locals 0
    .param p1, "<set-?>"    # Ljava/time/LocalDate;

    .line 699
    iput-object p1, p0, Lexplorer/PreviewState;->previous:Ljava/time/LocalDate;

    return-void
.end method

.method public final setTarget(Lexplorer/PreviewTarget;)V
    .locals 3
    .param p1, "<set-?>"    # Lexplorer/PreviewTarget;

    .line 697
    iget-object v0, p0, Lexplorer/PreviewState;->target$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue\\1":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property\\1":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 789
    .local v2, "$i$f$setValue\\1\\697":I
    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 790
    nop

    .line 697
    .end local v0    # "$this$setValue\\1":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$setValue\\1\\697":I
    return-void
.end method

.method public final setVisibleDate(Ljava/time/LocalDate;)V
    .locals 3
    .param p1, "<set-?>"    # Ljava/time/LocalDate;

    .line 698
    iget-object v0, p0, Lexplorer/PreviewState;->visibleDate$delegate:Landroidx/compose/runtime/MutableState;

    .local v0, "$this$setValue\\1":Landroidx/compose/runtime/MutableState;
    const/4 v1, 0x0

    .local v1, "property\\1":Lkotlin/reflect/KProperty;
    const/4 v2, 0x0

    .line 792
    .local v2, "$i$f$setValue\\1\\698":I
    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 793
    nop

    .line 698
    .end local v0    # "$this$setValue\\1":Landroidx/compose/runtime/MutableState;
    .end local v1    # "property\\1":Lkotlin/reflect/KProperty;
    .end local v2    # "$i$f$setValue\\1\\698":I
    return-void
.end method
