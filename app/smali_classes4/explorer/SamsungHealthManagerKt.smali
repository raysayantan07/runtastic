.class public final Lexplorer/SamsungHealthManagerKt;
.super Ljava/lang/Object;
.source "SamsungHealthManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u0012\u0010\u0000\u001a\u00020\u00012\n\u0010\u0002\u001a\u00060\u0003j\u0002`\u0004\u00a8\u0006\u0005"
    }
    d2 = {
        "failure",
        "",
        "e",
        "Ljava/lang/Exception;",
        "Lkotlin/Exception;",
        "app_debug"
    }
    k = 0x2
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final failure(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 5
    .param p0, "e"    # Ljava/lang/Exception;

    const-string v0, "e"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 14
    instance-of v0, p0, Ljava/util/concurrent/CancellationException;

    if-nez v0, :cond_9

    .line 15
    instance-of v0, p0, Lcom/samsung/android/sdk/health/data/error/HealthDataException;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Lcom/samsung/android/sdk/health/data/error/HealthDataException;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/samsung/android/sdk/health/data/error/HealthDataException;->getErrorCode()Ljava/lang/Integer;

    move-result-object v1

    .line 16
    .local v1, "code":Ljava/lang/Integer;
    :cond_1
    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v2, 0x7d3

    if-ne v0, v2, :cond_3

    const-string v0, "Samsung Health blocked app access (2003)."

    return-object v0

    .line 17
    :cond_3
    :goto_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    if-nez v1, :cond_4

    const-string v2, "n/a"

    goto :goto_2

    :cond_4
    move-object v2, v1

    .line 18
    :goto_2
    nop

    .line 19
    instance-of v3, p0, Lexplorer/RepeatedPageException;

    if-eqz v3, :cond_5

    const-string v3, "Repeated page token. Results are incomplete."

    goto :goto_4

    .line 20
    :cond_5
    instance-of v3, p0, Lcom/samsung/android/sdk/health/data/error/AuthorizationException;

    if-nez v3, :cond_8

    .line 21
    instance-of v3, p0, Ljava/lang/SecurityException;

    if-eqz v3, :cond_6

    goto :goto_3

    .line 22
    :cond_6
    instance-of v3, p0, Lcom/samsung/android/sdk/health/data/error/ResolvablePlatformException;

    if-eqz v3, :cond_7

    .line 23
    const-string v3, "Select Connect to resolve Samsung Health setup or update."

    goto :goto_4

    .line 25
    :cond_7
    const-string v3, "Check Samsung Health version, Data Read developer mode and permissions, then refresh."

    goto :goto_4

    .line 21
    :cond_8
    :goto_3
    const-string v3, "Check read permissions and Data Read developer mode."

    .line 25
    :goto_4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " (code "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "). "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 17
    return-object v0

    .line 14
    .end local v1    # "code":Ljava/lang/Integer;
    :cond_9
    throw p0
.end method
