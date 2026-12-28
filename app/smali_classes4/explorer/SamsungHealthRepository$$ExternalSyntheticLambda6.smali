.class public final synthetic Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/internal/Ref$ObjectRef;

.field public final synthetic f$1:Lexplorer/SamsungHealthRepository;

.field public final synthetic f$2:Lkotlin/jvm/internal/Ref$ObjectRef;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lexplorer/SamsungHealthRepository;Lkotlin/jvm/internal/Ref$ObjectRef;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda6;->f$0:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p2, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda6;->f$1:Lexplorer/SamsungHealthRepository;

    iput-object p3, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda6;->f$2:Lkotlin/jvm/internal/Ref$ObjectRef;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda6;->f$0:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v1, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda6;->f$1:Lexplorer/SamsungHealthRepository;

    iget-object v2, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda6;->f$2:Lkotlin/jvm/internal/Ref$ObjectRef;

    check-cast p1, Ljava/util/List;

    invoke-static {v0, v1, v2, p1}, Lexplorer/SamsungHealthRepository;->$r8$lambda$3Pi8iXQONJdCtsyUsmozcMWA9G0(Lkotlin/jvm/internal/Ref$ObjectRef;Lexplorer/SamsungHealthRepository;Lkotlin/jvm/internal/Ref$ObjectRef;Ljava/util/List;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
