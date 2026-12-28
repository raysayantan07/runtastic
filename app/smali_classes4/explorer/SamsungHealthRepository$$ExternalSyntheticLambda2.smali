.class public final synthetic Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Ljava/time/Instant;

.field public final synthetic f$2:Lexplorer/SamsungHealthRepository;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/time/Instant;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Ljava/time/Instant;Lexplorer/SamsungHealthRepository;Ljava/lang/String;Ljava/time/Instant;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iput-object p2, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda2;->f$1:Ljava/time/Instant;

    iput-object p3, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda2;->f$2:Lexplorer/SamsungHealthRepository;

    iput-object p4, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda2;->f$4:Ljava/time/Instant;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda2;->f$0:Ljava/util/List;

    iget-object v1, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda2;->f$1:Ljava/time/Instant;

    iget-object v2, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda2;->f$2:Lexplorer/SamsungHealthRepository;

    iget-object v3, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda2;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda2;->f$4:Ljava/time/Instant;

    move-object v5, p1

    check-cast v5, Ljava/util/List;

    invoke-static/range {v0 .. v5}, Lexplorer/SamsungHealthRepository;->$r8$lambda$YWo_kB01EMVnT1WapYbkqs8ZHAM(Ljava/util/List;Ljava/time/Instant;Lexplorer/SamsungHealthRepository;Ljava/lang/String;Ljava/time/Instant;Ljava/util/List;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
