.class final Lexplorer/SamsungHealthRepository$pages$1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SamsungHealthRepository.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/SamsungHealthRepository;->pages(Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    c = "explorer.SamsungHealthRepository"
    f = "SamsungHealthRepository.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x9e
    }
    m = "pages"
    n = {
        "name",
        "from",
        "to",
        "consume",
        "token",
        "seen"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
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

.field final synthetic this$0:Lexplorer/SamsungHealthRepository;


# direct methods
.method constructor <init>(Lexplorer/SamsungHealthRepository;Lkotlin/coroutines/Continuation;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/SamsungHealthRepository;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lexplorer/SamsungHealthRepository$pages$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/SamsungHealthRepository$pages$1;->this$0:Lexplorer/SamsungHealthRepository;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iput-object p1, p0, Lexplorer/SamsungHealthRepository$pages$1;->result:Ljava/lang/Object;

    iget v0, p0, Lexplorer/SamsungHealthRepository$pages$1;->label:I

    const/high16 v1, -0x80000000

    or-int/2addr v0, v1

    iput v0, p0, Lexplorer/SamsungHealthRepository$pages$1;->label:I

    iget-object v1, p0, Lexplorer/SamsungHealthRepository$pages$1;->this$0:Lexplorer/SamsungHealthRepository;

    const/4 v5, 0x0

    move-object v6, p0

    check-cast v6, Lkotlin/coroutines/Continuation;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lexplorer/SamsungHealthRepository;->access$pages(Lexplorer/SamsungHealthRepository;Ljava/lang/String;Ljava/time/Instant;Ljava/time/Instant;Lkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
