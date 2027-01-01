.class public final Lexplorer/MainActivity;
.super Landroidx/activity/ComponentActivity;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity\n+ 2 ActivityViewModelLazy.kt\nandroidx/activity/ActivityViewModelLazyKt\n*L\n1#1,439:1\n70#2,11:440\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity\n*L\n44#1:440,11\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0014R\u001b\u0010\u0004\u001a\u00020\u00058BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0008\u0010\t\u001a\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u000e\u00b2\u0006\n\u0010\u000f\u001a\u00020\u0010X\u008a\u008e\u0002\u00b2\u0006\n\u0010\u0011\u001a\u00020\u0012X\u008a\u0084\u0002\u00b2\u0006\u000c\u0010\u0013\u001a\u0004\u0018\u00010\u0014X\u008a\u0084\u0002\u00b2\u0006\n\u0010\u0015\u001a\u00020\u0010X\u008a\u008e\u0002"
    }
    d2 = {
        "Lexplorer/MainActivity;",
        "Landroidx/activity/ComponentActivity;",
        "<init>",
        "()V",
        "model",
        "Lexplorer/DashboardModel;",
        "getModel",
        "()Lexplorer/DashboardModel;",
        "model$delegate",
        "Lkotlin/Lazy;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "app_debug",
        "explorerOpen",
        "",
        "state",
        "Lexplorer/Snapshot;",
        "message",
        "",
        "choose"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final model$delegate:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lexplorer/MainActivity;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .locals 9

    .line 43
    invoke-direct {p0}, Landroidx/activity/ComponentActivity;-><init>()V

    .line 44
    move-object v0, p0

    check-cast v0, Landroidx/activity/ComponentActivity;

    .line 440
    .local v0, "$this$viewModels_u24default\\1":Landroidx/activity/ComponentActivity;
    nop

    .line 441
    const/4 v1, 0x0

    .line 440
    .local v1, "extrasProducer\\1":Lkotlin/jvm/functions/Function0;
    nop

    .line 442
    const/4 v2, 0x0

    .line 440
    .local v2, "factoryProducer\\1":Lkotlin/jvm/functions/Function0;
    const/4 v3, 0x0

    .line 444
    .local v3, "$i$f$viewModels\\1\\44":I
    new-instance v4, Lexplorer/MainActivity$special$$inlined$viewModels$default$1;

    invoke-direct {v4, v0}, Lexplorer/MainActivity$special$$inlined$viewModels$default$1;-><init>(Landroidx/activity/ComponentActivity;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    .line 446
    .local v4, "factoryPromise\\1":Lkotlin/jvm/functions/Function0;
    new-instance v5, Landroidx/lifecycle/ViewModelLazy;

    const-class v6, Lexplorer/DashboardModel;

    invoke-static {v6}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v6

    .line 448
    new-instance v7, Lexplorer/MainActivity$special$$inlined$viewModels$default$2;

    invoke-direct {v7, v0}, Lexplorer/MainActivity$special$$inlined$viewModels$default$2;-><init>(Landroidx/activity/ComponentActivity;)V

    check-cast v7, Lkotlin/jvm/functions/Function0;

    .line 449
    nop

    .line 450
    new-instance v8, Lexplorer/MainActivity$special$$inlined$viewModels$default$3;

    invoke-direct {v8, v1, v0}, Lexplorer/MainActivity$special$$inlined$viewModels$default$3;-><init>(Lkotlin/jvm/functions/Function0;Landroidx/activity/ComponentActivity;)V

    check-cast v8, Lkotlin/jvm/functions/Function0;

    .line 446
    invoke-direct {v5, v6, v7, v4, v8}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lkotlin/reflect/KClass;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    check-cast v5, Lkotlin/Lazy;

    .line 44
    .end local v0    # "$this$viewModels_u24default\\1":Landroidx/activity/ComponentActivity;
    .end local v1    # "extrasProducer\\1":Lkotlin/jvm/functions/Function0;
    .end local v2    # "factoryProducer\\1":Lkotlin/jvm/functions/Function0;
    .end local v3    # "$i$f$viewModels\\1\\44":I
    .end local v4    # "factoryPromise\\1":Lkotlin/jvm/functions/Function0;
    iput-object v5, p0, Lexplorer/MainActivity;->model$delegate:Lkotlin/Lazy;

    .line 43
    return-void
.end method

.method public static final synthetic access$getModel(Lexplorer/MainActivity;)Lexplorer/DashboardModel;
    .locals 1
    .param p0, "$this"    # Lexplorer/MainActivity;

    .line 43
    invoke-direct {p0}, Lexplorer/MainActivity;->getModel()Lexplorer/DashboardModel;

    move-result-object v0

    return-object v0
.end method

.method private final getModel()Lexplorer/DashboardModel;
    .locals 1

    .line 44
    iget-object v0, p0, Lexplorer/MainActivity;->model$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lexplorer/DashboardModel;

    return-object v0
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x3556

    if-ne p1, v0, :cond_0

    invoke-static {p2, p3}, Lexplorer/YearKt;->racePhotoResult(ILandroid/content/Intent;)V

    return-void

    :cond_0
    const/16 v0, 0x3555

    if-ne p1, v0, :cond_1

    const/4 v0, -0x1

    if-ne p2, v0, :cond_3

    if-eqz p3, :cond_3

    invoke-static {p0, p3}, Lexplorer/YearKt;->saveRecovery(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x3554

    if-ne p1, v0, :cond_2

    const/4 v0, -0x1

    if-ne p2, v0, :cond_3

    if-eqz p3, :cond_3

    invoke-static {p0, p3}, Lexplorer/YearKt;->writePlanGuide(Landroid/content/Context;Landroid/content/Intent;)V

    goto :goto_0

    :cond_2
    const/16 v0, 0x3553

    if-ne p1, v0, :cond_4

    const/4 v0, -0x1

    if-ne p2, v0, :cond_3

    if-eqz p3, :cond_3

    invoke-static {p3}, Lexplorer/YearKt;->receivePlan(Landroid/content/Intent;)V

    :cond_3
    :goto_0
    return-void

    :cond_4
    invoke-super {p0, p1, p2, p3}, Landroidx/activity/ComponentActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 48
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onCreate(Landroid/os/Bundle;)V
    invoke-static {p0}, Lexplorer/DistanceEdit;->init(Landroid/content/Context;)V
    invoke-static {p0}, Lexplorer/IdentityStore;->init(Landroid/content/Context;)V
    invoke-static {p0}, Lexplorer/Updates;->launch(Landroid/content/Context;)V

    .line 49
    move-object v0, p0

    check-cast v0, Landroidx/activity/ComponentActivity;

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {v0, v2, v2, v1, v2}, Landroidx/activity/EdgeToEdge;->enable$default(Landroidx/activity/ComponentActivity;Landroidx/activity/SystemBarStyle;Landroidx/activity/SystemBarStyle;ILjava/lang/Object;)V

    .line 50
    move-object v0, p0

    check-cast v0, Landroidx/activity/ComponentActivity;

    new-instance v1, Lexplorer/MainActivity$onCreate$1;

    invoke-direct {v1, p0}, Lexplorer/MainActivity$onCreate$1;-><init>(Lexplorer/MainActivity;)V

    const v3, 0x295e4903

    const/4 v4, 0x1

    invoke-static {v3, v4, v1}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v1

    check-cast v1, Lkotlin/jvm/functions/Function2;

    invoke-static {v0, v2, v1, v4, v2}, Landroidx/activity/compose/ComponentActivityKt;->setContent$default(Landroidx/activity/ComponentActivity;Landroidx/compose/runtime/CompositionContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)V

    .line 368
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    invoke-static {p1}, Lexplorer/FooterDrag;->touch(Landroid/view/MotionEvent;)V
    invoke-super {p0,p1}, Landroidx/activity/ComponentActivity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    move-result v0
    return v0
.end method
