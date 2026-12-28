.class public final synthetic Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lexplorer/CalendarWindow;

.field public final synthetic f$1:Lexplorer/SamsungHealthRepository;

.field public final synthetic f$2:Lkotlin/jvm/functions/Function2;


# direct methods
.method public synthetic constructor <init>(Lexplorer/CalendarWindow;Lexplorer/SamsungHealthRepository;Lkotlin/jvm/functions/Function2;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda14;->f$0:Lexplorer/CalendarWindow;

    iput-object p2, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda14;->f$1:Lexplorer/SamsungHealthRepository;

    iput-object p3, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda14;->f$2:Lkotlin/jvm/functions/Function2;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda14;->f$0:Lexplorer/CalendarWindow;

    iget-object v1, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda14;->f$1:Lexplorer/SamsungHealthRepository;

    iget-object v2, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda14;->f$2:Lkotlin/jvm/functions/Function2;

    check-cast p1, Ljava/util/List;

    invoke-static {v0, v1, v2, p1}, Lexplorer/SamsungHealthRepository;->$r8$lambda$DktWw-b-iO0-CHQZq9yPifSCaQg(Lexplorer/CalendarWindow;Lexplorer/SamsungHealthRepository;Lkotlin/jvm/functions/Function2;Ljava/util/List;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
