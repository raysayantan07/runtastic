.class public final Lexplorer/YearKt$YearScreen$9$1$invoke$$inlined$onDispose$1;
.super Ljava/lang/Object;
.source "Effects.kt"

# interfaces
.implements Landroidx/compose/runtime/DisposableEffectResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$YearScreen$9$1;->invoke(Landroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEffects.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Effects.kt\nandroidx/compose/runtime/DisposableEffectScope$onDispose$1\n+ 2 Year.kt\nexplorer/YearKt$YearScreen$9$1\n*L\n1#1,67:1\n341#2:68\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004\u00b8\u0006\u0000"
    }
    d2 = {
        "androidx/compose/runtime/DisposableEffectScope$onDispose$1",
        "Landroidx/compose/runtime/DisposableEffectResult;",
        "dispose",
        "",
        "runtime_release"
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
.field final synthetic $application$inlined:Landroid/app/Application;

.field final synthetic $observer$inlined:Lexplorer/YearKt$YearScreen$9$1$observer$1;


# direct methods
.method public constructor <init>(Landroid/app/Application;Lexplorer/YearKt$YearScreen$9$1$observer$1;)V
    .locals 0

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$9$1$invoke$$inlined$onDispose$1;->$application$inlined:Landroid/app/Application;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$9$1$invoke$$inlined$onDispose$1;->$observer$inlined:Lexplorer/YearKt$YearScreen$9$1$observer$1;

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 3

    .line 66
    const/4 v0, 0x0

    .line 68
    .local v0, "$i$a$-onDispose-YearKt$YearScreen$9$1$1":I
    iget-object v1, p0, Lexplorer/YearKt$YearScreen$9$1$invoke$$inlined$onDispose$1;->$application$inlined:Landroid/app/Application;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$9$1$invoke$$inlined$onDispose$1;->$observer$inlined:Lexplorer/YearKt$YearScreen$9$1$observer$1;

    check-cast v2, Landroid/app/Application$ActivityLifecycleCallbacks;

    invoke-virtual {v1, v2}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 66
    .end local v0    # "$i$a$-onDispose-YearKt$YearScreen$9$1$1":I
    nop

    .line 67
    return-void
.end method
