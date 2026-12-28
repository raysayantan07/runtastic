.class public final synthetic Lexplorer/PlanHomeKt$PlanCalendar$7$1$2$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/time/LocalDate;

.field public final synthetic f$1:Landroid/content/SharedPreferences;

.field public final synthetic f$2:Landroidx/compose/runtime/snapshots/SnapshotStateMap;


# direct methods
.method public synthetic constructor <init>(Ljava/time/LocalDate;Landroid/content/SharedPreferences;Landroidx/compose/runtime/snapshots/SnapshotStateMap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$2$$ExternalSyntheticLambda2;->f$0:Ljava/time/LocalDate;

    iput-object p2, p0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$2$$ExternalSyntheticLambda2;->f$1:Landroid/content/SharedPreferences;

    iput-object p3, p0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$2$$ExternalSyntheticLambda2;->f$2:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$2$$ExternalSyntheticLambda2;->f$0:Ljava/time/LocalDate;

    iget-object v1, p0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$2$$ExternalSyntheticLambda2;->f$1:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lexplorer/PlanHomeKt$PlanCalendar$7$1$2$$ExternalSyntheticLambda2;->f$2:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    check-cast p1, Lexplorer/Mark;

    invoke-static {v0, v1, v2, p1}, Lexplorer/PlanHomeKt$PlanCalendar$7$1$2;->$r8$lambda$juCE0NYOOkiwSIn2cNFxUQMVyFU(Ljava/time/LocalDate;Landroid/content/SharedPreferences;Landroidx/compose/runtime/snapshots/SnapshotStateMap;Lexplorer/Mark;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
