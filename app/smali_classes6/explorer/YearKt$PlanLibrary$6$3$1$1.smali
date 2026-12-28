.class final Lexplorer/YearKt$PlanLibrary$6$3$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->PlanLibrary(Ljava/util/List;Ljava/time/LocalDate;Ljava/util/Map;Ljava/util/List;IILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Pair<",
        "+",
        "Ljava/lang/Integer;",
        "+",
        "Ljava/lang/Integer;",
        ">;>;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0003"
    }
    d2 = {
        "<anonymous>",
        "Lkotlin/Pair;",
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
.field final synthetic $breaks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $manual:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;"
        }
    .end annotation
.end field

.field final synthetic $plan:Lexplorer/Program;

.field final synthetic $records:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;>;"
        }
    .end annotation
.end field

.field final synthetic $today:Ljava/time/LocalDate;


# direct methods
.method constructor <init>(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Program;",
            "Ljava/time/LocalDate;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "*>;",
            "Ljava/util/Map<",
            "Ljava/time/YearMonth;",
            "+",
            "Ljava/util/Map<",
            "Ljava/time/LocalDate;",
            "+",
            "Ljava/util/List<",
            "Lexplorer/SessionRef;",
            ">;>;>;",
            "Ljava/util/List<",
            "Lexplorer/BreakDays;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$PlanLibrary$6$3$1$1;->$plan:Lexplorer/Program;

    iput-object p2, p0, Lexplorer/YearKt$PlanLibrary$6$3$1$1;->$today:Ljava/time/LocalDate;

    iput-object p3, p0, Lexplorer/YearKt$PlanLibrary$6$3$1$1;->$manual:Ljava/util/Map;

    iput-object p4, p0, Lexplorer/YearKt$PlanLibrary$6$3$1$1;->$records:Ljava/util/Map;

    iput-object p5, p0, Lexplorer/YearKt$PlanLibrary$6$3$1$1;->$breaks:Ljava/util/List;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 2617
    invoke-virtual {p0}, Lexplorer/YearKt$PlanLibrary$6$3$1$1;->invoke()Lkotlin/Pair;

    move-result-object v0

    return-object v0
.end method

.method public final invoke()Lkotlin/Pair;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 2617
    iget-object v0, p0, Lexplorer/YearKt$PlanLibrary$6$3$1$1;->$plan:Lexplorer/Program;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lexplorer/YearKt$PlanLibrary$6$3$1$1;->$plan:Lexplorer/Program;

    iget-object v1, p0, Lexplorer/YearKt$PlanLibrary$6$3$1$1;->$today:Ljava/time/LocalDate;

    iget-object v2, p0, Lexplorer/YearKt$PlanLibrary$6$3$1$1;->$manual:Ljava/util/Map;

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    iget-object v3, p0, Lexplorer/YearKt$PlanLibrary$6$3$1$1;->$records:Ljava/util/Map;

    iget-object v4, p0, Lexplorer/YearKt$PlanLibrary$6$3$1$1;->$breaks:Ljava/util/List;

    invoke-static {v0, v1, v2, v3, v4}, Lexplorer/YearKt;->access$planProgress(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)Lkotlin/Pair;

    move-result-object v0

    :goto_0
    return-object v0
.end method
