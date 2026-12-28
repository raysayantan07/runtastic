.class final Lexplorer/YearKt$ProgramEditor$8$3$1$4$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->ProgramEditor(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/List;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $ctx:Landroid/content/Context;

.field final synthetic $errorText$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $export:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/Program;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $old:Lexplorer/Program;


# direct methods
.method constructor <init>(Lkotlin/jvm/functions/Function1;Lexplorer/Program;Landroid/content/Context;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/Program;",
            "Ljava/lang/String;",
            ">;",
            "Lexplorer/Program;",
            "Landroid/content/Context;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$4$1;->$export:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$4$1;->$old:Lexplorer/Program;

    iput-object p3, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$4$1;->$ctx:Landroid/content/Context;

    iput-object p4, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$4$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 2845
    invoke-virtual {p0}, Lexplorer/YearKt$ProgramEditor$8$3$1$4$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 6

    .line 2846
    nop

    .line 2847
    :try_start_0
    iget-object v0, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$4$1;->$export:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$4$1;->$old:Lexplorer/Program;

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2848
    .local v0, "file":Ljava/lang/String;
    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$4$1;->$ctx:Landroid/content/Context;

    .line 2849
    .local v1, "host":Landroid/content/Context;
    :goto_0
    instance-of v2, v1, Landroid/content/ContextWrapper;

    if-eqz v2, :cond_0

    instance-of v2, v1, Landroid/app/Activity;

    if-nez v2, :cond_0

    move-object v2, v1

    check-cast v2, Landroid/content/ContextWrapper;

    invoke-virtual {v2}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "getBaseContext(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, v2

    goto :goto_0

    .line 2850
    :cond_0
    invoke-static {v0}, Lexplorer/YearKt;->access$setRecoveryFile$p(Ljava/lang/String;)V

    .line 2851
    const-string v2, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v1

    check-cast v2, Landroid/app/Activity;

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.CREATE_DOCUMENT"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2852
    const-string v4, "android.intent.category.OPENABLE"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    const-string v4, "application/json"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 2853
    const-string v4, "android.intent.extra.TITLE"

    const-string v5, "Adjust-Plan.json"

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v3

    .line 2851
    const/16 v4, 0x3555

    invoke-virtual {v2, v3, v4}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .end local v0    # "file":Ljava/lang/String;
    .end local v1    # "host":Landroid/content/Context;
    goto :goto_1

    .line 2854
    :catch_0
    move-exception v0

    .local v0, "<unused var>":Ljava/lang/Exception;
    iget-object v1, p0, Lexplorer/YearKt$ProgramEditor$8$3$1$4$1;->$errorText$delegate:Landroidx/compose/runtime/MutableState;

    const-string v2, "Could not export the plan."

    invoke-static {v1, v2}, Lexplorer/YearKt;->access$ProgramEditor$lambda$373(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 2855
    .end local v0    # "<unused var>":Ljava/lang/Exception;
    :goto_1
    return-void
.end method
