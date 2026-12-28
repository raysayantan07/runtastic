.class public final synthetic Lexplorer/PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:F

.field public final synthetic f$1:Landroidx/compose/ui/geometry/Rect;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(FLandroidx/compose/ui/geometry/Rect;Landroidx/compose/runtime/MutableState;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda1;->f$0:F

    iput-object p2, p0, Lexplorer/PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda1;->f$1:Landroidx/compose/ui/geometry/Rect;

    iput-object p3, p0, Lexplorer/PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda1;->f$2:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget v0, p0, Lexplorer/PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda1;->f$0:F

    iget-object v1, p0, Lexplorer/PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda1;->f$1:Landroidx/compose/ui/geometry/Rect;

    iget-object v2, p0, Lexplorer/PlanHomeKt$PreviewOverlay$4$$ExternalSyntheticLambda1;->f$2:Landroidx/compose/runtime/MutableState;

    check-cast p1, Landroidx/compose/ui/unit/Density;

    invoke-static {v0, v1, v2, p1}, Lexplorer/PlanHomeKt$PreviewOverlay$4;->$r8$lambda$clwuGBgqZoNI1rJyEPikefK3R4g(FLandroidx/compose/ui/geometry/Rect;Landroidx/compose/runtime/MutableState;Landroidx/compose/ui/unit/Density;)Landroidx/compose/ui/unit/IntOffset;

    move-result-object p1

    return-object p1
.end method
