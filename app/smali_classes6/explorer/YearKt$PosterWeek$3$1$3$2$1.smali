.class final Lexplorer/YearKt$PosterWeek$3$1$3$2$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$PosterWeek$3;->invoke(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "",
        "Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;",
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
.field final synthetic $completion:Landroid/content/SharedPreferences;

.field final synthetic $date:Ljava/time/LocalDate;

.field final synthetic $done:Z

.field final synthetic $i:I

.field final synthetic $last$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $live:Z

.field final synthetic $manual$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $marked:Lkotlin/jvm/functions/Function0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $matches:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $open:Z

.field final synthetic $pause:Lexplorer/BreakDays;

.field final synthetic $recover:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/time/LocalDate;",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $selected$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $stamp:Ljava/lang/String;

.field final synthetic $title:Ljava/lang/String;

.field final synthetic $today:Ljava/time/LocalDate;

.field final synthetic $view:Landroid/view/View;


# direct methods
.method constructor <init>(Ljava/time/LocalDate;Ljava/lang/String;ZZLandroid/view/View;ZILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Lexplorer/BreakDays;Lkotlin/jvm/functions/Function2;Ljava/util/List;Ljava/time/LocalDate;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/LocalDate;",
            "Ljava/lang/String;",
            "ZZ",
            "Landroid/view/View;",
            "ZI",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Lexplorer/BreakDays;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/time/LocalDate;",
            "-",
            "Ljava/lang/Boolean;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;",
            "Ljava/time/LocalDate;",
            "Landroid/content/SharedPreferences;",
            "Ljava/lang/String;",
            "Lkotlin/jvm/functions/Function0<",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$date:Ljava/time/LocalDate;

    move-object/from16 v2, p2

    iput-object v2, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$title:Ljava/lang/String;

    move/from16 v3, p3

    iput-boolean v3, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$done:Z

    move/from16 v4, p4

    iput-boolean v4, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$live:Z

    move-object/from16 v5, p5

    iput-object v5, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$view:Landroid/view/View;

    move/from16 v6, p6

    iput-boolean v6, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$open:Z

    move/from16 v7, p7

    iput v7, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$i:I

    move-object/from16 v8, p8

    iput-object v8, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v9, p9

    iput-object v9, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object/from16 v10, p10

    iput-object v10, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$pause:Lexplorer/BreakDays;

    move-object/from16 v11, p11

    iput-object v11, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$recover:Lkotlin/jvm/functions/Function2;

    move-object/from16 v12, p12

    iput-object v12, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$matches:Ljava/util/List;

    move-object/from16 v13, p13

    iput-object v13, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$today:Ljava/time/LocalDate;

    move-object/from16 v14, p14

    iput-object v14, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$completion:Landroid/content/SharedPreferences;

    move-object/from16 v15, p15

    iput-object v15, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$stamp:Ljava/lang/String;

    move-object/from16 v1, p16

    iput-object v1, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$marked:Lkotlin/jvm/functions/Function0;

    move-object/from16 v1, p17

    iput-object v1, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$manual$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 5287
    move-object v0, p1

    check-cast v0, Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->invoke(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;)V
    .locals 20
    .param p1, "$this$semantics"    # Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "$this$semantics"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5288
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$date:Ljava/time/LocalDate;

    invoke-virtual {v3}, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;

    move-result-object v3

    invoke-virtual {v3}, Ljava/time/DayOfWeek;->name()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$date:Ljava/time/LocalDate;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$done:Z

    if-eqz v3, :cond_0

    const-string v3, " completed"

    goto :goto_0

    :cond_0
    const-string v3, ""

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroidx/compose/ui/semantics/SemanticsPropertiesKt;->setContentDescription(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;Ljava/lang/String;)V

    .line 5289
    iget-boolean v2, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$live:Z

    if-eqz v2, :cond_1

    new-instance v2, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;

    iget-object v4, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$view:Landroid/view/View;

    iget-boolean v5, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$open:Z

    iget v6, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$i:I

    iget-object v7, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v8, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    move-object v3, v2

    invoke-direct/range {v3 .. v8}, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$1;-><init>(Landroid/view/View;ZILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;)V

    check-cast v2, Lkotlin/jvm/functions/Function0;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v1, v3, v2, v4, v3}, Landroidx/compose/ui/semantics/SemanticsPropertiesKt;->onClick$default(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    new-instance v2, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;

    iget-object v6, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$pause:Lexplorer/BreakDays;

    iget-object v7, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$recover:Lkotlin/jvm/functions/Function2;

    iget-object v8, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$date:Ljava/time/LocalDate;

    iget-object v9, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$matches:Ljava/util/List;

    iget-boolean v10, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$open:Z

    iget-object v11, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$today:Ljava/time/LocalDate;

    iget-object v12, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$view:Landroid/view/View;

    iget-object v13, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$completion:Landroid/content/SharedPreferences;

    iget-object v14, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$stamp:Ljava/lang/String;

    iget-object v15, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$marked:Lkotlin/jvm/functions/Function0;

    iget v5, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$i:I

    iget-object v3, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v4, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$last$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v1, v0, Lexplorer/YearKt$PosterWeek$3$1$3$2$1;->$manual$delegate:Landroidx/compose/runtime/MutableState;

    move/from16 v16, v5

    move-object v5, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object/from16 v19, v1

    invoke-direct/range {v5 .. v19}, Lexplorer/YearKt$PosterWeek$3$1$3$2$1$2;-><init>(Lexplorer/BreakDays;Lkotlin/jvm/functions/Function2;Ljava/time/LocalDate;Ljava/util/List;ZLjava/time/LocalDate;Landroid/view/View;Landroid/content/SharedPreferences;Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;)V

    check-cast v2, Lkotlin/jvm/functions/Function0;

    move-object/from16 v1, p1

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v1, v4, v2, v3, v4}, Landroidx/compose/ui/semantics/SemanticsPropertiesKt;->onLongClick$default(Landroidx/compose/ui/semantics/SemanticsPropertyReceiver;Ljava/lang/String;Lkotlin/jvm/functions/Function0;ILjava/lang/Object;)V

    .line 5290
    :cond_1
    return-void
.end method
