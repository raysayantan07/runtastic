.class public final Lexplorer/YearKt$YearScreen$9$1$observer$1;
.super Ljava/lang/Object;
.source "Year.kt"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$9$1;->invoke(Landroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000)\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0005\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0004*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0010\u0010\u000c\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u001a\u0010\r\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0016J\u0010\u0010\u0010\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0010\u0010\u0011\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0010\u0010\u0012\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000bH\u0016J\u0018\u0010\u0013\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\u000b2\u0006\u0010\u000e\u001a\u00020\u000fH\u0016R\u001a\u0010\u0002\u001a\u00020\u0003X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0004\u0010\u0005\"\u0004\u0008\u0006\u0010\u0007"
    }
    d2 = {
        "explorer/YearKt$YearScreen$9$1$observer$1",
        "Landroid/app/Application$ActivityLifecycleCallbacks;",
        "stopped",
        "",
        "getStopped",
        "()Z",
        "setStopped",
        "(Z)V",
        "onActivityStopped",
        "",
        "a",
        "Landroid/app/Activity;",
        "onActivityResumed",
        "onActivityCreated",
        "b",
        "Landroid/os/Bundle;",
        "onActivityStarted",
        "onActivityPaused",
        "onActivityDestroyed",
        "onActivitySaveInstanceState"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $busy$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $foreground$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $today$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;"
        }
    .end annotation
.end field

.field private stopped:Z


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;)V
    .locals 0
    .param p1, "$today$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p2, "$busy$delegate"    # Landroidx/compose/runtime/MutableState;
    .param p3, "$foreground$delegate"    # Landroidx/compose/runtime/MutableIntState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableIntState;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$9$1$observer$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$9$1$observer$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$9$1$observer$1;->$foreground$delegate:Landroidx/compose/runtime/MutableIntState;

    .line 324
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getStopped()Z
    .locals 1

    .line 325
    iget-boolean v0, p0, Lexplorer/YearKt$YearScreen$9$1$observer$1;->stopped:Z

    return v0
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1
    .param p1, "a"    # Landroid/app/Activity;
    .param p2, "b"    # Landroid/os/Bundle;

    const-string v0, "a"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 334
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1
    .param p1, "a"    # Landroid/app/Activity;

    const-string v0, "a"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 337
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 1
    .param p1, "a"    # Landroid/app/Activity;

    const-string v0, "a"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 336
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 2
    .param p1, "a"    # Landroid/app/Activity;

    const-string v0, "a"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 328
    iget-boolean v0, p0, Lexplorer/YearKt$YearScreen$9$1$observer$1;->stopped:Z

    if-eqz v0, :cond_0

    .line 329
    const/4 v0, 0x0

    iput-boolean v0, p0, Lexplorer/YearKt$YearScreen$9$1$observer$1;->stopped:Z

    .line 330
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$9$1$observer$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;

    move-result-object v1

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$YearScreen$lambda$7(Landroidx/compose/runtime/MutableState;Ljava/time/LocalDate;)V

    .line 331
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$9$1$observer$1;->$busy$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {v0}, Lexplorer/YearKt;->access$YearScreen$lambda$59(Landroidx/compose/runtime/MutableState;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$9$1$observer$1;->$foreground$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v0}, Lexplorer/YearKt;->access$YearScreen$lambda$107(Landroidx/compose/runtime/MutableIntState;)I

    move-result v0

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$9$1$observer$1;->$foreground$delegate:Landroidx/compose/runtime/MutableIntState;

    add-int/lit8 v0, v0, 0x1

    invoke-static {v1, v0}, Lexplorer/YearKt;->access$YearScreen$lambda$108(Landroidx/compose/runtime/MutableIntState;I)V

    .line 333
    :cond_0
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 1
    .param p1, "a"    # Landroid/app/Activity;
    .param p2, "b"    # Landroid/os/Bundle;

    const-string v0, "a"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "b"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 338
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 1
    .param p1, "a"    # Landroid/app/Activity;

    const-string v0, "a"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 335
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 1
    .param p1, "a"    # Landroid/app/Activity;

    const-string v0, "a"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 326
    const/4 v0, 0x1

    iput-boolean v0, p0, Lexplorer/YearKt$YearScreen$9$1$observer$1;->stopped:Z

    return-void
.end method

.method public final setStopped(Z)V
    .locals 0
    .param p1, "<set-?>"    # Z

    .line 325
    iput-boolean p1, p0, Lexplorer/YearKt$YearScreen$9$1$observer$1;->stopped:Z

    return-void
.end method
