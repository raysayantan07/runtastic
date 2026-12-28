.class final Lexplorer/DayEdit;
.super Ljava/lang/Object;
.source "Year.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\r\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\u0008\u0082\u0008\u0018\u00002\u00020\u0001B+\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0012\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0005H\u00c6\u0003J\u0015\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007H\u00c6\u0003J3\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0014\u0008\u0002\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007H\u00c6\u0001J\u0013\u0010\u0015\u001a\u00020\u00162\u0008\u0010\u0017\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001J\t\u0010\u001a\u001a\u00020\u001bH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u001d\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u00080\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010"
    }
    d2 = {
        "Lexplorer/DayEdit;",
        "",
        "date",
        "Ljava/time/LocalDate;",
        "initial",
        "Lexplorer/WeekSession;",
        "accept",
        "Lkotlin/Function1;",
        "",
        "<init>",
        "(Ljava/time/LocalDate;Lexplorer/WeekSession;Lkotlin/jvm/functions/Function1;)V",
        "getDate",
        "()Ljava/time/LocalDate;",
        "getInitial",
        "()Lexplorer/WeekSession;",
        "getAccept",
        "()Lkotlin/jvm/functions/Function1;",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
        ""
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field private final accept:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/WeekSession;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field private final date:Ljava/time/LocalDate;

.field private final initial:Lexplorer/WeekSession;


# direct methods
.method public constructor <init>(Ljava/time/LocalDate;Lexplorer/WeekSession;Lkotlin/jvm/functions/Function1;)V
    .locals 1
    .param p1, "date"    # Ljava/time/LocalDate;
    .param p2, "initial"    # Lexplorer/WeekSession;
    .param p3, "accept"    # Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/LocalDate;",
            "Lexplorer/WeekSession;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/WeekSession;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    const-string v0, "date"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initial"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accept"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/DayEdit;->date:Ljava/time/LocalDate;

    iput-object p2, p0, Lexplorer/DayEdit;->initial:Lexplorer/WeekSession;

    iput-object p3, p0, Lexplorer/DayEdit;->accept:Lkotlin/jvm/functions/Function1;

    return-void
.end method

.method public static synthetic copy$default(Lexplorer/DayEdit;Ljava/time/LocalDate;Lexplorer/WeekSession;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Lexplorer/DayEdit;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lexplorer/DayEdit;->date:Ljava/time/LocalDate;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lexplorer/DayEdit;->initial:Lexplorer/WeekSession;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lexplorer/DayEdit;->accept:Lkotlin/jvm/functions/Function1;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lexplorer/DayEdit;->copy(Ljava/time/LocalDate;Lexplorer/WeekSession;Lkotlin/jvm/functions/Function1;)Lexplorer/DayEdit;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/time/LocalDate;
    .locals 1

    iget-object v0, p0, Lexplorer/DayEdit;->date:Ljava/time/LocalDate;

    return-object v0
.end method

.method public final component2()Lexplorer/WeekSession;
    .locals 1

    iget-object v0, p0, Lexplorer/DayEdit;->initial:Lexplorer/WeekSession;

    return-object v0
.end method

.method public final component3()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/WeekSession;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lexplorer/DayEdit;->accept:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final copy(Ljava/time/LocalDate;Lexplorer/WeekSession;Lkotlin/jvm/functions/Function1;)Lexplorer/DayEdit;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/time/LocalDate;",
            "Lexplorer/WeekSession;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/WeekSession;",
            "Lkotlin/Unit;",
            ">;)",
            "Lexplorer/DayEdit;"
        }
    .end annotation

    const-string v0, "date"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "initial"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accept"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lexplorer/DayEdit;

    invoke-direct {v0, p1, p2, p3}, Lexplorer/DayEdit;-><init>(Ljava/time/LocalDate;Lexplorer/WeekSession;Lkotlin/jvm/functions/Function1;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lexplorer/DayEdit;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lexplorer/DayEdit;

    iget-object v3, p0, Lexplorer/DayEdit;->date:Ljava/time/LocalDate;

    iget-object v4, v1, Lexplorer/DayEdit;->date:Ljava/time/LocalDate;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lexplorer/DayEdit;->initial:Lexplorer/WeekSession;

    iget-object v4, v1, Lexplorer/DayEdit;->initial:Lexplorer/WeekSession;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lexplorer/DayEdit;->accept:Lkotlin/jvm/functions/Function1;

    iget-object v1, v1, Lexplorer/DayEdit;->accept:Lkotlin/jvm/functions/Function1;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getAccept()Lkotlin/jvm/functions/Function1;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/WeekSession;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 3161
    iget-object v0, p0, Lexplorer/DayEdit;->accept:Lkotlin/jvm/functions/Function1;

    return-object v0
.end method

.method public final getDate()Ljava/time/LocalDate;
    .locals 1

    .line 3161
    iget-object v0, p0, Lexplorer/DayEdit;->date:Ljava/time/LocalDate;

    return-object v0
.end method

.method public final getInitial()Lexplorer/WeekSession;
    .locals 1

    .line 3161
    iget-object v0, p0, Lexplorer/DayEdit;->initial:Lexplorer/WeekSession;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lexplorer/DayEdit;->date:Ljava/time/LocalDate;

    invoke-virtual {v0}, Ljava/time/LocalDate;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lexplorer/DayEdit;->initial:Lexplorer/WeekSession;

    invoke-virtual {v2}, Lexplorer/WeekSession;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lexplorer/DayEdit;->accept:Lkotlin/jvm/functions/Function1;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DayEdit(date="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lexplorer/DayEdit;->date:Ljava/time/LocalDate;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", initial="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lexplorer/DayEdit;->initial:Lexplorer/WeekSession;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", accept="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lexplorer/DayEdit;->accept:Lkotlin/jvm/functions/Function1;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
