.class final Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->SingleWorkoutEditor(Lexplorer/DayEdit;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "j",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $item$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/WeekSession;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $message$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $options:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/lang/Integer;",
            "Lexplorer/WeekSession;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/compose/runtime/snapshots/SnapshotStateMap;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/snapshots/SnapshotStateMap<",
            "Ljava/lang/Integer;",
            "Lexplorer/WeekSession;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/WeekSession;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;->$options:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    iput-object p2, p0, Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;->$item$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 3193
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 28
    .param p1, "j"    # I

    .line 3194
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;->$options:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    check-cast v1, Ljava/util/Map;

    iget-object v2, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;->$item$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$486(Landroidx/compose/runtime/MutableState;)Lexplorer/WeekSession;

    move-result-object v2

    invoke-virtual {v2}, Lexplorer/WeekSession;->getType()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget-object v3, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;->$item$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v3}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$486(Landroidx/compose/runtime/MutableState;)Lexplorer/WeekSession;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 3195
    iget-object v1, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;->$item$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v1}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$486(Landroidx/compose/runtime/MutableState;)Lexplorer/WeekSession;

    move-result-object v1

    invoke-virtual {v1}, Lexplorer/WeekSession;->getType()I

    move-result v1

    add-int v1, v1, p1

    add-int/lit8 v1, v1, -0x1

    invoke-static {}, Lexplorer/YearKt;->access$getTraining$p()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-static {}, Lexplorer/YearKt;->access$getTraining$p()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v1, v2
    if-nez v1,:type_ready
    iget-object v3,v0,Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;->$item$delegate:Landroidx/compose/runtime/MutableState;
    invoke-static {v3}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$486(Landroidx/compose/runtime/MutableState;)Lexplorer/WeekSession;
    move-result-object v3
    iget-object v3,v3,Lexplorer/WeekSession;->extraWorkouts:Ljava/util/List;
    if-eqz v3,:type_ready
    move/from16 v3,p1
    const/4 v1,1
    if-nez v3,:type_ready
    add-int/lit8 v1,v2,-1
    :type_ready

    .line 3196
    .local v1, "t":I
    iget-object v2, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;->$item$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v3, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;->$options:Landroidx/compose/runtime/snapshots/SnapshotStateMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lexplorer/WeekSession;

    if-nez v3, :cond_1

    const/4 v3, 0x4

    if-ne v1, v3, :cond_0

    new-instance v3, Lexplorer/WeekSession;

    const/16 v14, 0xfe

    const/4 v15, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v4, v3

    invoke-direct/range {v4 .. v15}, Lexplorer/WeekSession;-><init>(IILjava/lang/String;DLjava/util/List;ZLjava/util/List;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_0

    :cond_0
    new-instance v3, Lexplorer/WeekSession;

    const/16 v26, 0xff

    const/16 v27, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const-wide/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v16, v3

    invoke-direct/range {v16 .. v27}, Lexplorer/WeekSession;-><init>(IILjava/lang/String;DLjava/util/List;ZLjava/util/List;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-virtual {v3, v1}, Lexplorer/WeekSession;->switch(I)Lexplorer/WeekSession;

    move-result-object v3

    :cond_1
    :goto_0
    invoke-static {v2}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$486(Landroidx/compose/runtime/MutableState;)Lexplorer/WeekSession;
    move-result-object v4
    invoke-static {v4,v3}, Lexplorer/DayWorkouts;->primary(Lexplorer/WeekSession;Lexplorer/WeekSession;)Lexplorer/WeekSession;
    move-result-object v3
    invoke-static {v2, v3}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$487(Landroidx/compose/runtime/MutableState;Lexplorer/WeekSession;)V

    .line 3197
    iget-object v2, v0, Lexplorer/YearKt$SingleWorkoutEditor$5$2$1$1$1;->$message$delegate:Landroidx/compose/runtime/MutableState;

    const-string v3, ""

    invoke-static {v2, v3}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$490(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 3198
    return-void
.end method
