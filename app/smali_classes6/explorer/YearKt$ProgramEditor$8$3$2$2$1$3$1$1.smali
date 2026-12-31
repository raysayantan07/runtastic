.class final Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->ProgramEditor(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $d:I

.field final synthetic $draft$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $item:Lexplorer/WeekSession;


# direct methods
.method constructor <init>(Lexplorer/WeekSession;ILandroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/WeekSession;",
            "I",
            "Landroidx/compose/runtime/MutableState<",
            "Lexplorer/Program;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$1$1;->$item:Lexplorer/WeekSession;

    iput p2, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$1$1;->$d:I

    iput-object p3, p0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$1$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 2894
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$1$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 17
    .param p1, "j"    # I

    .line 2895
    move-object/from16 v0, p0

    iget-object v1, v0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$1$1;->$item:Lexplorer/WeekSession;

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
    iget-object v3,v0,Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$1$1;->$item:Lexplorer/WeekSession;
    iget-object v3,v3,Lexplorer/WeekSession;->extraWorkouts:Ljava/util/List;
    if-eqz v3,:type_ready
    move/from16 v3,p1
    const/4 v1,1
    if-nez v3,:type_ready
    add-int/lit8 v1,v2,-1
    :type_ready

    .line 2896
    .local v1, "t":I
    iget-object v2, v0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$1$1;->$item:Lexplorer/WeekSession;

    invoke-virtual {v2}, Lexplorer/WeekSession;->getType()I

    move-result v2

    if-eq v1, v2, :cond_1

    iget v2, v0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$1$1;->$d:I

    iget-object v3, v0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$1$1;->$draft$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v4, 0x4

    if-ne v1, v4, :cond_0

    new-instance v4, Lexplorer/WeekSession;

    const/16 v15, 0xfe

    const/16 v16, 0x0

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    move-object v5, v4

    invoke-direct/range {v5 .. v16}, Lexplorer/WeekSession;-><init>(IILjava/lang/String;DLjava/util/List;ZLjava/util/List;Ljava/util/List;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    goto :goto_0

    :cond_0
    iget-object v4, v0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$1$1;->$item:Lexplorer/WeekSession;

    invoke-virtual {v4, v1}, Lexplorer/WeekSession;->switch(I)Lexplorer/WeekSession;

    move-result-object v4

    :goto_0
    iget-object v5,v0, Lexplorer/YearKt$ProgramEditor$8$3$2$2$1$3$1$1;->$item:Lexplorer/WeekSession;
    invoke-static {v5,v4}, Lexplorer/DayWorkouts;->primary(Lexplorer/WeekSession;Lexplorer/WeekSession;)Lexplorer/WeekSession;
    move-result-object v4
    invoke-static {v2, v3, v4}, Lexplorer/YearKt;->access$ProgramEditor$lambda$423$lambda$422$lambda$421$lambda$420$update(ILandroidx/compose/runtime/MutableState;Lexplorer/WeekSession;)V

    .line 2897
    :cond_1
    return-void
.end method
