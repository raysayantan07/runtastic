.class public final synthetic Lexplorer/SamsungHealthManager$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lexplorer/SamsungHealthManager;


# direct methods
.method public synthetic constructor <init>(Lexplorer/SamsungHealthManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/SamsungHealthManager$$ExternalSyntheticLambda0;->f$0:Lexplorer/SamsungHealthManager;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    .line 0
    iget-object v0, p0, Lexplorer/SamsungHealthManager$$ExternalSyntheticLambda0;->f$0:Lexplorer/SamsungHealthManager;

    invoke-static {v0}, Lexplorer/SamsungHealthManager;->$r8$lambda$FLEoKQ9Ga-61u5FCifgYhh-VUXA(Lexplorer/SamsungHealthManager;)Lcom/samsung/android/sdk/health/data/HealthDataStore;

    move-result-object v0

    return-object v0
.end method
