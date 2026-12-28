.class final Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "PlanHome.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/PlanHomeKt$PlanAction$2$1$1;->invokeSuspend$hop(FLandroidx/compose/runtime/MutableFloatState;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "explorer.PlanHomeKt$PlanAction$2$1$1"
    f = "PlanHome.kt"
    i = {
        0x0
    }
    l = {
        0x29c
    }
    m = "invokeSuspend$hop"
    n = {
        "elevation$delegate"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field L$0:Ljava/lang/Object;

.field label:I

.field synthetic result:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    iput-object p1, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;->result:Ljava/lang/Object;

    iget v0, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;->label:I

    const/high16 v1, -0x80000000

    or-int/2addr v0, v1

    iput v0, p0, Lexplorer/PlanHomeKt$PlanAction$2$1$1$hop$1;->label:I

    const/4 v0, 0x0

    move-object v1, p0

    check-cast v1, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    invoke-static {v2, v0, v2, v1}, Lexplorer/PlanHomeKt$PlanAction$2$1$1;->access$invokeSuspend$hop(FLandroidx/compose/runtime/MutableFloatState;FLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
