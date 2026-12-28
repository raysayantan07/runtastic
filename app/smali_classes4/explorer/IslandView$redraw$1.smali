.class public final Lexplorer/IslandView$redraw$1;
.super Ljava/lang/Object;
.source "RunnerHome.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/IslandView;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "explorer/IslandView$redraw$1",
        "Ljava/lang/Runnable;",
        "run",
        "",
        "app_debug"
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
.field final synthetic this$0:Lexplorer/IslandView;


# direct methods
.method constructor <init>(Lexplorer/IslandView;)V
    .locals 0
    .param p1, "$receiver"    # Lexplorer/IslandView;

    iput-object p1, p0, Lexplorer/IslandView$redraw$1;->this$0:Lexplorer/IslandView;

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 142
    iget-object v0, p0, Lexplorer/IslandView$redraw$1;->this$0:Lexplorer/IslandView;

    invoke-static {v0}, Lexplorer/IslandView;->access$getRunning$p(Lexplorer/IslandView;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lexplorer/IslandView$redraw$1;->this$0:Lexplorer/IslandView;

    invoke-virtual {v0}, Lexplorer/IslandView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 143
    :cond_0
    iget-object v0, p0, Lexplorer/IslandView$redraw$1;->this$0:Lexplorer/IslandView;

    invoke-virtual {v0}, Lexplorer/IslandView;->requestRender()V

    .line 144
    iget-object v0, p0, Lexplorer/IslandView$redraw$1;->this$0:Lexplorer/IslandView;

    move-object v1, p0

    check-cast v1, Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lexplorer/IslandView;->postOnAnimation(Ljava/lang/Runnable;)V

    .line 145
    return-void

    .line 142
    :cond_1
    :goto_0
    return-void
.end method
