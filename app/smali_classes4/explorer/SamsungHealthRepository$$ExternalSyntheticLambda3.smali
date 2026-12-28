.class public final synthetic Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/internal/Ref$ObjectRef;

.field public final synthetic f$1:Lkotlin/jvm/internal/Ref$BooleanRef;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Lexplorer/SamsungHealthRepository;

.field public final synthetic f$4:Lkotlin/jvm/functions/Function2;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$BooleanRef;ZLexplorer/SamsungHealthRepository;Lkotlin/jvm/functions/Function2;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda3;->f$0:Lkotlin/jvm/internal/Ref$ObjectRef;

    iput-object p2, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda3;->f$1:Lkotlin/jvm/internal/Ref$BooleanRef;

    iput-boolean p3, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda3;->f$2:Z

    iput-object p4, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda3;->f$3:Lexplorer/SamsungHealthRepository;

    iput-object p5, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda3;->f$4:Lkotlin/jvm/functions/Function2;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 0
    iget-object v0, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda3;->f$0:Lkotlin/jvm/internal/Ref$ObjectRef;

    iget-object v1, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda3;->f$1:Lkotlin/jvm/internal/Ref$BooleanRef;

    iget-boolean v2, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda3;->f$2:Z

    iget-object v3, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda3;->f$3:Lexplorer/SamsungHealthRepository;

    iget-object v4, p0, Lexplorer/SamsungHealthRepository$$ExternalSyntheticLambda3;->f$4:Lkotlin/jvm/functions/Function2;

    move-object v5, p1

    check-cast v5, Ljava/util/List;

    invoke-static/range {v0 .. v5}, Lexplorer/SamsungHealthRepository;->$r8$lambda$drWsK5v9_aiDDToADIZbRqMsks4(Lkotlin/jvm/internal/Ref$ObjectRef;Lkotlin/jvm/internal/Ref$BooleanRef;ZLexplorer/SamsungHealthRepository;Lkotlin/jvm/functions/Function2;Ljava/util/List;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
