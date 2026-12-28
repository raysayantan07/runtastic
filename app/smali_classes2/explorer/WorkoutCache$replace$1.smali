.class final Lexplorer/WorkoutCache$replace$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "WorkoutCache.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/WorkoutCache;->replace(Ljava/time/YearMonth;Ljava/time/LocalDate;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "explorer.WorkoutCache"
    f = "WorkoutCache.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x3a
    }
    m = "replace"
    n = {
        "month",
        "today",
        "temp",
        "refs",
        "out"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$5"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;

.field final synthetic this$0:Lexplorer/WorkoutCache;


# direct methods
.method constructor <init>(Lexplorer/WorkoutCache;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/WorkoutCache;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/WorkoutCache$replace$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/WorkoutCache$replace$1;->this$0:Lexplorer/WorkoutCache;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iput-object p1, p0, Lexplorer/WorkoutCache$replace$1;->result:Ljava/lang/Object;

    iget v0, p0, Lexplorer/WorkoutCache$replace$1;->label:I

    const/high16 v1, -0x80000000

    or-int/2addr v0, v1

    iput v0, p0, Lexplorer/WorkoutCache$replace$1;->label:I

    iget-object v0, p0, Lexplorer/WorkoutCache$replace$1;->this$0:Lexplorer/WorkoutCache;

    const/4 v1, 0x0

    move-object v2, p0

    check-cast v2, Lkotlin/coroutines/Continuation;

    invoke-virtual {v0, v1, v1, v1, v2}, Lexplorer/WorkoutCache;->replace(Ljava/time/YearMonth;Ljava/time/LocalDate;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
