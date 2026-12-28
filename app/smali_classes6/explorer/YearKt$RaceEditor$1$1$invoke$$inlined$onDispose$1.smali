.class public final Lexplorer/YearKt$RaceEditor$1$1$invoke$$inlined$onDispose$1;
.super Ljava/lang/Object;
.source "Effects.kt"

# interfaces
.implements Landroidx/compose/runtime/DisposableEffectResult;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt$RaceEditor$1$1;->invoke(Landroidx/compose/runtime/DisposableEffectScope;)Landroidx/compose/runtime/DisposableEffectResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEffects.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Effects.kt\nandroidx/compose/runtime/DisposableEffectScope$onDispose$1\n+ 2 Year.kt\nexplorer/YearKt$RaceEditor$1$1\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,67:1\n4423#2:68\n1869#3,2:69\n*S KotlinDebug\n*F\n+ 1 Year.kt\nexplorer/YearKt$RaceEditor$1$1\n*L\n4423#1:69,2\n*E\n"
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
.field final synthetic $files$inlined:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 0

    iput-object p1, p0, Lexplorer/YearKt$RaceEditor$1$1$invoke$$inlined$onDispose$1;->$files$inlined:Ljava/util/List;

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 7

    .line 66
    const/4 v0, 0x0

    .line 68
    .local v0, "$i$a$-onDispose-YearKt$RaceEditor$1$1$1":I
    const/4 v1, 0x0

    invoke-static {v1}, Lexplorer/YearKt;->access$setPickedRacePhoto$p(Lkotlin/jvm/functions/Function1;)V

    iget-object v1, p0, Lexplorer/YearKt$RaceEditor$1$1$invoke$$inlined$onDispose$1;->$files$inlined:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 69
    .local v2, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Ljava/io/File;

    .local v5, "it":Ljava/io/File;
    const/4 v6, 0x0

    .line 68
    .local v6, "$i$a$-forEach-YearKt$RaceEditor$1$1$1$1":I
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 69
    .end local v5    # "it":Ljava/io/File;
    .end local v6    # "$i$a$-forEach-YearKt$RaceEditor$1$1$1$1":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 70
    :cond_0
    nop

    .line 68
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    nop

    .line 66
    .end local v0    # "$i$a$-onDispose-YearKt$RaceEditor$1$1$1":I
    nop

    .line 67
    return-void
.end method
