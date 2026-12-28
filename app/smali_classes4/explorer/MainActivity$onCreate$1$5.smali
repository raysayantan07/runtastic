.class final Lexplorer/MainActivity$onCreate$1$5;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/MainActivity$onCreate$1;->invoke(Landroidx/compose/runtime/Composer;I)V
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
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity$onCreate$1$5\n+ 2 Composer.kt\nandroidx/compose/runtime/ComposerKt\n*L\n1#1,439:1\n1247#2,6:440\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\nexplorer/MainActivity$onCreate$1$5\n*L\n89#1:440,6\n*E\n"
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
.method public static synthetic $r8$lambda$XxbQ-_5BLMz55PVRWXRtDA8hVi4(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 0

    invoke-static {p0}, Lexplorer/MainActivity$onCreate$1$5;->invoke$lambda$1$lambda$0(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroidx/compose/runtime/MutableState;Lexplorer/MainActivity;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/State;Landroid/content/ClipboardManager;)V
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
            ">;",
            "Landroidx/compose/runtime/State<",
            "Lexplorer/Snapshot;",
            ">;",
            "Landroid/content/ClipboardManager;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/MainActivity$onCreate$1$5;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lexplorer/MainActivity$onCreate$1$5;->this$0:Lexplorer/MainActivity;

    iput-object p3, p0, Lexplorer/MainActivity$onCreate$1$5;->$create:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p4, p0, Lexplorer/MainActivity$onCreate$1$5;->$state$delegate:Landroidx/compose/runtime/State;

    iput-object p5, p0, Lexplorer/MainActivity$onCreate$1$5;->$clipboard:Landroid/content/ClipboardManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final invoke$lambda$1$lambda$0(Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;
    .locals 1
    .param p0, "$choose$delegate"    # Landroidx/compose/runtime/MutableState;

    .line 89
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lexplorer/MainActivity$onCreate$1;->access$invoke$lambda$17(Landroidx/compose/runtime/MutableState;Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "p1"    # Ljava/lang/Object;
    .param p2, "p2"    # Ljava/lang/Object;

    .line 86
    move-object v0, p1

    check-cast v0, Landroidx/compose/runtime/Composer;

    move-object v1, p2

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lexplorer/MainActivity$onCreate$1$5;->invoke(Landroidx/compose/runtime/Composer;I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Landroidx/compose/runtime/Composer;I)V
    .locals 24
    .param p1, "$composer"    # Landroidx/compose/runtime/Composer;
    .param p2, "$changed"    # I

    move-object/from16 v0, p0

    move-object/from16 v11, p1

    move/from16 v1, p2

    const-string v2, "C118@4773L11,118@4797L15256,118@4719L15334:MainActivity.kt#vwezlt"

    invoke-static {v11, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v2, v1, 0x3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->getSkipping()Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    move-object v14, v0

    goto/16 :goto_4

    .line 0
    :cond_1
    :goto_0
    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, -0x1

    const-string v3, "explorer.MainActivity.onCreate.<anonymous>.<anonymous> (MainActivity.kt:86)"

    const v4, -0x3d56a229

    invoke-static {v4, v1, v2, v3}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    :cond_2
    const v2, -0x4236b3db

    invoke-interface {v11, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v2, "88@3304L18,95@3727L449,106@4218L461,87@3248L1454"

    invoke-static {v11, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    .line 87
    iget-object v2, v0, Lexplorer/MainActivity$onCreate$1$5;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v2}, Lexplorer/MainActivity$onCreate$1;->access$invoke$lambda$16(Landroidx/compose/runtime/MutableState;)Z

    move-result v2

    const/16 v3, 0x36

    const/4 v4, 0x1

    if-eqz v2, :cond_5

    const v2, 0x4c5de2

    invoke-interface {v11, v2}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V

    const-string v2, "CC(remember):MainActivity.kt#9igjgp"

    invoke-static {v11, v2}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    iget-object v2, v0, Lexplorer/MainActivity$onCreate$1$5;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    invoke-interface {v11, v2}, Landroidx/compose/runtime/Composer;->changed(Ljava/lang/Object;)Z

    move-result v2

    .line 89
    iget-object v5, v0, Lexplorer/MainActivity$onCreate$1$5;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    move-object/from16 v6, p1

    .local v2, "invalid\\1":Z
    .local v6, "$this$cache\\1":Landroidx/compose/runtime/Composer;
    const/4 v7, 0x0

    .line 440
    .local v7, "$i$f$cache\\1\\89":I
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;

    move-result-object v8

    .local v8, "it\\1":Ljava/lang/Object;
    const/4 v9, 0x0

    .line 441
    .local v9, "$i$a$-let-ComposerKt$cache$1\\2\\440\\1":I
    if-nez v2, :cond_4

    sget-object v10, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;

    invoke-virtual {v10}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;

    move-result-object v10

    if-ne v8, v10, :cond_3

    goto :goto_1

    .line 445
    :cond_3
    goto :goto_2

    .line 442
    :cond_4
    :goto_1
    const/4 v10, 0x0

    .line 89
    .local v10, "$i$a$-cache-MainActivity$onCreate$1$5$1\\3\\442\\0":I
    new-instance v12, Lexplorer/MainActivity$onCreate$1$5$$ExternalSyntheticLambda0;

    invoke-direct {v12, v5}, Lexplorer/MainActivity$onCreate$1$5$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/runtime/MutableState;)V

    .line 442
    .end local v10    # "$i$a$-cache-MainActivity$onCreate$1$5$1\\3\\442\\0":I
    nop

    .line 443
    .local v12, "value\\2":Ljava/lang/Object;
    invoke-interface {v6, v12}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V

    .line 444
    move-object v8, v12

    .line 440
    .end local v8    # "it\\1":Ljava/lang/Object;
    .end local v9    # "$i$a$-let-ComposerKt$cache$1\\2\\440\\1":I
    .end local v12    # "value\\2":Ljava/lang/Object;
    :goto_2
    nop

    .line 89
    .end local v2    # "invalid\\1":Z
    .end local v6    # "$this$cache\\1":Landroidx/compose/runtime/Composer;
    .end local v7    # "$i$f$cache\\1\\89":I
    check-cast v8, Lkotlin/jvm/functions/Function0;

    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 96
    new-instance v2, Lexplorer/MainActivity$onCreate$1$5$2;

    iget-object v5, v0, Lexplorer/MainActivity$onCreate$1$5;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, v0, Lexplorer/MainActivity$onCreate$1$5;->this$0:Lexplorer/MainActivity;

    iget-object v7, v0, Lexplorer/MainActivity$onCreate$1$5;->$create:Landroidx/activity/compose/ManagedActivityResultLauncher;

    invoke-direct {v2, v5, v6, v7}, Lexplorer/MainActivity$onCreate$1$5$2;-><init>(Landroidx/compose/runtime/MutableState;Lexplorer/MainActivity;Landroidx/activity/compose/ManagedActivityResultLauncher;)V

    const v5, -0x7ffe581c

    invoke-static {v5, v4, v2, v11, v3}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v2

    check-cast v2, Lkotlin/jvm/functions/Function2;

    .line 107
    new-instance v5, Lexplorer/MainActivity$onCreate$1$5$3;

    iget-object v6, v0, Lexplorer/MainActivity$onCreate$1$5;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v7, v0, Lexplorer/MainActivity$onCreate$1$5;->this$0:Lexplorer/MainActivity;

    iget-object v9, v0, Lexplorer/MainActivity$onCreate$1$5;->$create:Landroidx/activity/compose/ManagedActivityResultLauncher;

    invoke-direct {v5, v6, v7, v9}, Lexplorer/MainActivity$onCreate$1$5$3;-><init>(Landroidx/compose/runtime/MutableState;Lexplorer/MainActivity;Landroidx/activity/compose/ManagedActivityResultLauncher;)V

    const v6, 0x1932a6e6

    invoke-static {v6, v4, v5, v11, v3}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v5

    check-cast v5, Lkotlin/jvm/functions/Function2;

    sget-object v6, Lexplorer/ComposableSingletons$MainActivityKt;->INSTANCE:Lexplorer/ComposableSingletons$MainActivityKt;

    invoke-virtual {v6}, Lexplorer/ComposableSingletons$MainActivityKt;->getLambda$-1302092312$app_debug()Lkotlin/jvm/functions/Function2;

    move-result-object v6

    sget-object v7, Lexplorer/ComposableSingletons$MainActivityKt;->INSTANCE:Lexplorer/ComposableSingletons$MainActivityKt;

    invoke-virtual {v7}, Lexplorer/ComposableSingletons$MainActivityKt;->getLambda$-17029783$app_debug()Lkotlin/jvm/functions/Function2;

    move-result-object v7

    .line 88
    move v9, v3

    const/4 v3, 0x0

    move v10, v4

    move-object v4, v5

    const/4 v5, 0x0

    move-object v1, v8

    const/4 v8, 0x0

    move v12, v9

    move v13, v10

    const-wide/16 v9, 0x0

    move v14, v12

    const-wide/16 v11, 0x0

    move/from16 v16, v13

    move v15, v14

    const-wide/16 v13, 0x0

    move/from16 v17, v15

    move/from16 v18, v16

    const-wide/16 v15, 0x0

    move/from16 v19, v17

    const/16 v17, 0x0

    move/from16 v20, v18

    const/16 v18, 0x0

    move/from16 v21, v20

    const v20, 0x1b0c30

    move/from16 v22, v21

    const/16 v21, 0x0

    move/from16 v23, v22

    const/16 v22, 0x3f94

    move-object/from16 v19, p1

    move/from16 v0, v23

    invoke-static/range {v1 .. v22}, Landroidx/compose/material3/AndroidAlertDialog_androidKt;->AlertDialog-Oix01E0(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/ui/graphics/Shape;JJJJFLandroidx/compose/ui/window/DialogProperties;Landroidx/compose/runtime/Composer;III)V

    move-object/from16 v11, v19

    goto :goto_3

    .line 87
    :cond_5
    move v0, v4

    .line 88
    :goto_3
    invoke-interface {v11}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V

    .line 119
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v1, Landroidx/compose/ui/Modifier;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v1, v2, v0, v3}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize$default(Landroidx/compose/ui/Modifier;FILjava/lang/Object;)Landroidx/compose/ui/Modifier;

    move-result-object v1

    sget-object v2, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v3, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v2, v11, v3}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/compose/material3/ColorScheme;->getBackground-0d7_KjU()J

    move-result-wide v3

    new-instance v2, Lexplorer/MainActivity$onCreate$1$5$4;

    move-object/from16 v14, p0

    iget-object v5, v14, Lexplorer/MainActivity$onCreate$1$5;->this$0:Lexplorer/MainActivity;

    iget-object v6, v14, Lexplorer/MainActivity$onCreate$1$5;->$state$delegate:Landroidx/compose/runtime/State;

    iget-object v7, v14, Lexplorer/MainActivity$onCreate$1$5;->$choose$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v8, v14, Lexplorer/MainActivity$onCreate$1$5;->$clipboard:Landroid/content/ClipboardManager;

    invoke-direct {v2, v5, v6, v7, v8}, Lexplorer/MainActivity$onCreate$1$5$4;-><init>(Lexplorer/MainActivity;Landroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Landroid/content/ClipboardManager;)V

    const v5, 0x525a335c

    const/16 v15, 0x36

    invoke-static {v5, v0, v2, v11, v15}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lkotlin/jvm/functions/Function2;

    const v12, 0xc00006

    const/16 v13, 0x7a

    const/4 v2, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v1 .. v13}, Landroidx/compose/material3/SurfaceKt;->Surface-T9BRK9s(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;JJFFLandroidx/compose/foundation/BorderStroke;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    .line 366
    :cond_6
    :goto_4
    return-void
.end method
