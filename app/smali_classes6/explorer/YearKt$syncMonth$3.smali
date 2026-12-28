.class final Lexplorer/YearKt$syncMonth$3;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->syncMonth(Lexplorer/WorkoutCache;Lexplorer/SamsungHealthRepository;Ljava/time/YearMonth;Ljava/time/LocalDate;Ljava/time/ZoneId;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lexplorer/SessionRef;",
        "Lexplorer/CalendarRead;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\n\u00a2\u0006\u0002\u0008\u0006"
    }
    d2 = {
        "<anonymous>",
        "",
        "ref",
        "Lexplorer/SessionRef;",
        "read",
        "Lexplorer/CalendarRead;",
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
.field final synthetic $fresh:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $since:Ljava/time/Instant;


# direct methods
.method constructor <init>(Ljava/time/Instant;Ljava/util/LinkedHashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/Instant;",
            "Ljava/util/LinkedHashMap<",
            "Lexplorer/SessionRef;",
            "Lexplorer/CalendarRead;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$syncMonth$3;->$since:Ljava/time/Instant;

    iput-object p2, p0, Lexplorer/YearKt$syncMonth$3;->$fresh:Ljava/util/LinkedHashMap;

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 110
    move-object v0, p1

    check-cast v0, Lexplorer/SessionRef;

    move-object v1, p2

    check-cast v1, Lexplorer/CalendarRead;

    invoke-virtual {p0, v0, v1}, Lexplorer/YearKt$syncMonth$3;->invoke(Lexplorer/SessionRef;Lexplorer/CalendarRead;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Lexplorer/SessionRef;Lexplorer/CalendarRead;)V
    .locals 2
    .param p1, "ref"    # Lexplorer/SessionRef;
    .param p2, "read"    # Lexplorer/CalendarRead;

    const-string v0, "ref"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "read"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 110
    invoke-virtual {p1}, Lexplorer/SessionRef;->getStart()Ljava/time/Instant;

    move-result-object v0

    iget-object v1, p0, Lexplorer/YearKt$syncMonth$3;->$since:Ljava/time/Instant;

    invoke-virtual {v0, v1}, Ljava/time/Instant;->compareTo(Ljava/time/Instant;)I

    move-result v0

    if-ltz v0, :cond_0

    iget-object v0, p0, Lexplorer/YearKt$syncMonth$3;->$fresh:Ljava/util/LinkedHashMap;

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method
