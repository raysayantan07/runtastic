.class final Lexplorer/MainActivity$onCreate$1$5$4;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/MainActivity$onCreate$1$5;->invoke(Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity$onCreate$1$5$4\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,439:1\n1247#2,6:440\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity$onCreate$1$5$4\n*L\n122#1:440,6\n*E\n"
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


# instance fields
.field final synthetic $choose$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $clipboard:Landroid/content/ClipboardManager;

.field final synthetic $state$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lexplorer/Snapshot;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lexplorer/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$nOGXPuHg0ujZuNweg-Y6xgNG2vM(Lexplorer/MainActivity;Landroidx/compose/runtime/State;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1}, Lexplorer/MainActivity$onCreate$1$5$4;->invoke$lambda$1$lambda$0(Lexplorer/MainActivity;Landroidx/compose/runtime/State;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lexplorer/MainActivity;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroid/content/ClipboardManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/MainActivity;",
            "Landroidx/compose/runtime/State<",
            "Lexplorer/Snapshot;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroid/content/ClipboardManager;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/MainActivity$onCreate$1$5$4;->this$0:Lexplorer/MainActivity;

    iput-object p2, p0, Lexplorer/MainActivity$onCreate$1$5$4;->$state$delegate:Landroidx/compose/runtime/State;

    iput-object p3, p0, Lexplorer/MainActivity$onCreate$1$5$4;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lexplorer/MainActivity$onCreate$1$5$4;->$clipboard:Landroid/content/ClipboardManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$1$lambda$0(Lexplorer/MainActivity;Landroidx/compose/runtime/State;)Lkotlin/Unit;
    .locals 6
    .param p0, "this$0"    # Lexplorer/MainActivity;
    .param p1, "$state$delegate"    # Landroidx/compose/runtime/State;

    .line 122
    invoke-static {p0}, Lexplorer/MainActivity;->access$getModel(Lexplorer/MainActivity;)Lexplorer/DashboardModel;

    move-result-object v0

    invoke-static {p1}, Lexplorer/MainActivity$onCreate$1;->access$invoke$lambda$11(Landroidx/compose/runtime/State;)Lexplorer/Snapshot;

    move-result-object v1

    invoke-virtual {v1}, Lexplorer/Snapshot;->getOutdoor()Z

    move-result v2

    const/4 v4, 0x5

    const/4 v5, 0x0

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-static/range {v0 .. v5}, Lexplorer/DashboardModel;->refresh$default(Lexplorer/DashboardModel;Landroid/app/Activity;ZLjava/lang/String;ILjava/lang/Object;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 119
    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lexplorer/MainActivity$onCreate$1$5$4;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 11
    .param p1, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p2, "$changed"    # I

    const-string v0, "C121@4897L42,123@5018L15017,119@4819L15216:MainActivity.kt#vwezlt"

    invoke-static {p1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 120
    :cond_0
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object v8, p1

    goto/16 :goto_3

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, -0x1

    const-string v1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:119)"

    const v2, 0x525a335c

    invoke-static {v2, p2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 121
    :cond_2
    iget-object v0, p0, Lexplorer/MainActivity$onCreate$1$5$4;->$state$delegate:Landroidx/compose/runtime/State;

    invoke-static {v0}, Lexplorer/MainActivity$onCreate$1;->access$invoke$lambda$11(Landroidx/compose/runtime/State;)Lexplorer/Snapshot;

    move-result-object v0

    invoke-virtual {v0}, Lexplorer/Snapshot;->getBusy()Z

    move-result v1

    const v0, -0x615d173a

    invoke-interface {p1, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v0, "CC(remember):MainActivity.kt#9igjgp"

    invoke-static {p1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v0, p0, Lexplorer/MainActivity$onCreate$1$5$4;->this$0:Lexplorer/MainActivity;

    invoke-interface {p1, v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v0

    iget-object v2, p0, Lexplorer/MainActivity$onCreate$1$5$4;->$state$delegate:Landroidx/compose/runtime/State;

    invoke-interface {p1, v2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    or-int/2addr v0, v2

    .line 122
    iget-object v2, p0, Lexplorer/MainActivity$onCreate$1$5$4;->this$0:Lexplorer/MainActivity;

    iget-object v3, p0, Lexplorer/MainActivity$onCreate$1$5$4;->$state$delegate:Landroidx/compose/runtime/State;

    move-object v4, p1

    .local v0, "invalid\\1":Z
    .local v4, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/4 v5, 0x0

    .line 440
    .local v5, "$i$f$cache\\1\\122":I
    invoke-interface {v4}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v6

    .local v6, "it\\1":Ljava/lang/Object;
    const/4 v7, 0x0

    .line 441
    .local v7, "$i$a$-let-ComposerKt$cache$1\\2\\440\\1":I
    if-nez v0, :cond_4

    sget-object v8, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v8}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v8

    if-ne v6, v8, :cond_3

    goto :goto_1

    .line 445
    :cond_3
    goto :goto_2

    .line 442
    :cond_4
    :goto_1
    const/4 v8, 0x0

    .line 122
    .local v8, "$i$a$-cache-MainActivity$onCreate$1$5$4$1\\3\\442\\0":I
    new-instance v9, Lexplorer/MainActivity$onCreate$1$5$4$$ExternalSyntheticLambda0;

    invoke-direct {v9, v2, v3}, Lexplorer/MainActivity$onCreate$1$5$4$$ExternalSyntheticLambda0;-><init>(Lexplorer/MainActivity;Landroidx/compose/runtime/State;)V

    .line 442
    .end local v8    # "$i$a$-cache-MainActivity$onCreate$1$5$4$1\\3\\442\\0":I
    nop

    .line 443
    .local v9, "value\\2":Ljava/lang/Object;
    invoke-interface {v4, v9}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 444
    move-object v6, v9

    .line 440
    .end local v6    # "it\\1":Ljava/lang/Object;
    .end local v7    # "$i$a$-let-ComposerKt$cache$1\\2\\440\\1":I
    .end local v9    # "value\\2":Ljava/lang/Object;
    :goto_2
    nop

    .line 122
    .end local v0    # "invalid\\1":Z
    .end local v4    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v5    # "$i$f$cache\\1\\122":I
    move-object v2, v6

    check-cast v2, Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 123
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v0, Landroidx/compose/ui/Modifier;

    invoke-static {v0}, Landroidx/compose/foundation/layout/WindowInsetsPadding_androidKt;->safeDrawingPadding(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;

    move-result-object v3

    .line 124
    new-instance v0, Lexplorer/MainActivity$onCreate$1$5$4$2;

    iget-object v4, p0, Lexplorer/MainActivity$onCreate$1$5$4;->$state$delegate:Landroidx/compose/runtime/State;

    iget-object v5, p0, Lexplorer/MainActivity$onCreate$1$5$4;->this$0:Lexplorer/MainActivity;

    iget-object v6, p0, Lexplorer/MainActivity$onCreate$1$5$4;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, p0, Lexplorer/MainActivity$onCreate$1$5$4;->$clipboard:Landroid/content/ClipboardManager;

    invoke-direct {v0, v4, v5, v6, v7}, Lexplorer/MainActivity$onCreate$1$5$4$2;-><init>(Landroidx/compose/runtime/State;Lexplorer/MainActivity;Landroidx/compose/runtime/MutableState;Landroid/content/ClipboardManager;)V

    const/16 v4, 0x36

    const v5, -0x37d4f94a

    const/4 v6, 0x1

    invoke-static {v5, v6, v0, p1, v4}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lkotlin/jvm/functions/Function3;

    .line 120
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v9, 0x180000

    const/16 v10, 0x38

    move-object v8, p1

    .end local p1    # "$composer":Landroidx/compose/runtime/Composer;
    .local v8, "$composer":Landroidx/compose/runtime/Composer;
    invoke-static/range {v1 .. v10}, Landroidx/compose/material3/pulltorefresh/PullToRefreshKt;->PullToRefreshBox(ZLkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;Landroidx/compose/material3/pulltorefresh/PullToRefreshState;Landroidx/compose/ui/Alignment;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 365
    :cond_5
    :goto_3
    return-void
.end method
