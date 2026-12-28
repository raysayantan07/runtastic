.class final Lexplorer/MainActivity$onCreate$1$5$2;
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
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity$onCreate$1$5$2\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,439:1\n1247#2,6:440\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity$onCreate$1$5$2\n*L\n98#1:440,6\n*E\n"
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

.field final synthetic $create:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lexplorer/MainActivity;


# direct methods
.method public static synthetic $r8$lambda$fIxWGL5Geg2J7j4KNgI1zE65TDM(Lexplorer/MainActivity;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0, p1, p2}, Lexplorer/MainActivity$onCreate$1$5$2;->invoke$lambda$1$lambda$0(Lexplorer/MainActivity;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroidx/compose/runtime/MutableState;Lexplorer/MainActivity;Landroidx/activity/compose/ManagedActivityResultLauncher;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lexplorer/MainActivity;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/MainActivity$onCreate$1$5$2;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lexplorer/MainActivity$onCreate$1$5$2;->this$0:Lexplorer/MainActivity;

    iput-object p3, p0, Lexplorer/MainActivity$onCreate$1$5$2;->$create:Landroidx/activity/compose/ManagedActivityResultLauncher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$1$lambda$0(Lexplorer/MainActivity;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 2
    .param p0, "this$0"    # Lexplorer/MainActivity;
    .param p1, "$create"    # Landroidx/activity/compose/ManagedActivityResultLauncher;
    .param p2, "$choose$delegate"    # Landroidx/compose/runtime/MutableState;

    .line 99
    const/4 v0, 0x0

    invoke-static {p2, v0}, Lexplorer/MainActivity$onCreate$1;->access$invoke$lambda$17(Landroidx/compose/runtime/MutableState;Z)V

    .line 100
    invoke-static {p0}, Lexplorer/MainActivity;->access$getModel(Lexplorer/MainActivity;)Lexplorer/DashboardModel;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lexplorer/DashboardModel;->setPendingFull(Z)V

    .line 101
    const-string v0, "running-full.json"

    invoke-virtual {p1, v0}, Landroidx/activity/compose/ManagedActivityResultLauncher;->launch(Ljava/lang/Object;)V

    .line 102
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 96
    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lexplorer/MainActivity$onCreate$1$5$2;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 14
    .param p1, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p2, "$changed"    # I

    move-object v10, p1

    move/from16 v13, p2

    const-string v0, "C97@3811L218,96@3757L393:MainActivity.kt#vwezlt"

    invoke-static {p1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, v13, 0x3

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    goto/16 :goto_3

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, -0x1

    const-string v1, "explorer.MainActivity.onCreate.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:96)"

    const v2, -0x7ffe581c

    invoke-static {v2, v13, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    const v0, -0x6815fd56

    invoke-interface {p1, v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v0, "CC(remember):MainActivity.kt#9igjgp"

    invoke-static {p1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v0, p0, Lexplorer/MainActivity$onCreate$1$5$2;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    invoke-interface {p1, v0}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, p0, Lexplorer/MainActivity$onCreate$1$5$2;->this$0:Lexplorer/MainActivity;

    invoke-interface {p1, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    iget-object v1, p0, Lexplorer/MainActivity$onCreate$1$5$2;->$create:Landroidx/activity/compose/ManagedActivityResultLauncher;

    invoke-interface {p1, v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    .line 98
    iget-object v1, p0, Lexplorer/MainActivity$onCreate$1$5$2;->this$0:Lexplorer/MainActivity;

    iget-object v2, p0, Lexplorer/MainActivity$onCreate$1$5$2;->$create:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v3, p0, Lexplorer/MainActivity$onCreate$1$5$2;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    move-object v4, p1

    .local v0, "invalid\\1":Z
    .local v4, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/4 v5, 0x0

    .line 440
    .local v5, "$i$f$cache\\1\\98":I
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

    .line 98
    .local v8, "$i$a$-cache-MainActivity$onCreate$1$5$2$1\\3\\442\\0":I
    new-instance v9, Lexplorer/MainActivity$onCreate$1$5$2$$ExternalSyntheticLambda0;

    invoke-direct {v9, v1, v2, v3}, Lexplorer/MainActivity$onCreate$1$5$2$$ExternalSyntheticLambda0;-><init>(Lexplorer/MainActivity;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;)V

    .line 442
    .end local v8    # "$i$a$-cache-MainActivity$onCreate$1$5$2$1\\3\\442\\0":I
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

    .line 98
    .end local v0    # "invalid\\1":Z
    .end local v4    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v5    # "$i$f$cache\\1\\98":I
    move-object v0, v6

    check-cast v0, Lkotlin/jvm/functions/Function0;

    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    sget-object v1, Lexplorer/ComposableSingletons$MainActivityKt;->INSTANCE:Lexplorer/ComposableSingletons$MainActivityKt;

    invoke-virtual {v1}, Lexplorer/ComposableSingletons$MainActivityKt;->getLambda$1985412321$app_debug()Lkotlin/jvm/functions/Function3;

    move-result-object v9

    .line 97
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/high16 v11, 0x30000000

    const/16 v12, 0x1fe

    invoke-static/range {v0 .. v12}, Landroidx/compose/material3/ButtonKt;->TextButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/ui/graphics/Shape;Landroidx/compose/material3/ButtonColors;Landroidx/compose/material3/ButtonElevation;Landroidx/compose/foundation/BorderStroke;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 106
    :cond_5
    :goto_3
    return-void
.end method
