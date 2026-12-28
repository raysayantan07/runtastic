.class final Lexplorer/YearKt$LegControls$1$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->LegControls(Ljava/lang/String;Lexplorer/Leg;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "j",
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
.field final synthetic $change:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lexplorer/Leg;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $part:Lexplorer/Leg;

.field final synthetic $title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lexplorer/Leg;Lkotlin/jvm/functions/Function1;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lexplorer/Leg;",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lexplorer/Leg;",
            "Lkotlin/Unit;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$LegControls$1$1;->$part:Lexplorer/Leg;

    iput-object p2, p0, Lexplorer/YearKt$LegControls$1$1;->$change:Lkotlin/jvm/functions/Function1;

    iput-object p3, p0, Lexplorer/YearKt$LegControls$1$1;->$title:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 3012
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lexplorer/YearKt$LegControls$1$1;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 4
    .param p1, "j"    # I

    .line 3013
    if-nez p1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lexplorer/YearKt$LegControls$1$1;->$part:Lexplorer/Leg;

    invoke-virtual {v1}, Lexplorer/Leg;->getTime()Z

    move-result v1

    if-eq v0, v1, :cond_3

    iget-object v0, p0, Lexplorer/YearKt$LegControls$1$1;->$change:Lkotlin/jvm/functions/Function1;

    new-instance v1, Lexplorer/Leg;

    if-nez p1, :cond_1

    const-string v2, "seconds"

    const/16 v3, 0x3c

    invoke-direct {v1, v2, v3}, Lexplorer/Leg;-><init>(Ljava/lang/String;I)V

    goto :goto_2

    :cond_1
    iget-object v2, p0, Lexplorer/YearKt$LegControls$1$1;->$title:Ljava/lang/String;

    const-string v3, "Rest"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v2, 0x64

    goto :goto_1

    :cond_2
    const/16 v2, 0x190

    :goto_1
    const-string v3, "meters"

    invoke-direct {v1, v3, v2}, Lexplorer/Leg;-><init>(Ljava/lang/String;I)V

    :goto_2
    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3014
    :cond_3
    return-void
.end method
