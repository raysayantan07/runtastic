.class public final enum Lexplorer/Status;
.super Ljava/lang/Enum;
.source "Model.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lexplorer/Status;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u000b\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006j\u0002\u0008\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000b\u00a8\u0006\u000c"
    }
    d2 = {
        "Lexplorer/Status;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "DIRECT",
        "CALCULATED",
        "ESTIMATED",
        "EMPTY",
        "DENIED",
        "UNKNOWN",
        "ERROR",
        "UNSUPPORTED",
        "core"
    }
    k = 0x1
    mv = {
        0x2,
        0x1,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lexplorer/Status;

.field public static final enum CALCULATED:Lexplorer/Status;

.field public static final enum DENIED:Lexplorer/Status;

.field public static final enum DIRECT:Lexplorer/Status;

.field public static final enum EMPTY:Lexplorer/Status;

.field public static final enum ERROR:Lexplorer/Status;

.field public static final enum ESTIMATED:Lexplorer/Status;

.field public static final enum UNKNOWN:Lexplorer/Status;

.field public static final enum UNSUPPORTED:Lexplorer/Status;


# direct methods
.method private static final synthetic $values()[Lexplorer/Status;
    .locals 8

    sget-object v0, Lexplorer/Status;->DIRECT:Lexplorer/Status;

    sget-object v1, Lexplorer/Status;->CALCULATED:Lexplorer/Status;

    sget-object v2, Lexplorer/Status;->ESTIMATED:Lexplorer/Status;

    sget-object v3, Lexplorer/Status;->EMPTY:Lexplorer/Status;

    sget-object v4, Lexplorer/Status;->DENIED:Lexplorer/Status;

    sget-object v5, Lexplorer/Status;->UNKNOWN:Lexplorer/Status;

    sget-object v6, Lexplorer/Status;->ERROR:Lexplorer/Status;

    sget-object v7, Lexplorer/Status;->UNSUPPORTED:Lexplorer/Status;

    filled-new-array/range {v0 .. v7}, [Lexplorer/Status;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 9
    new-instance v0, Lexplorer/Status;

    const-string v1, "DIRECT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lexplorer/Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lexplorer/Status;->DIRECT:Lexplorer/Status;

    .line 10
    new-instance v0, Lexplorer/Status;

    const-string v1, "CALCULATED"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lexplorer/Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lexplorer/Status;->CALCULATED:Lexplorer/Status;

    .line 11
    new-instance v0, Lexplorer/Status;

    const-string v1, "ESTIMATED"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lexplorer/Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lexplorer/Status;->ESTIMATED:Lexplorer/Status;

    .line 12
    new-instance v0, Lexplorer/Status;

    const-string v1, "EMPTY"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lexplorer/Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lexplorer/Status;->EMPTY:Lexplorer/Status;

    .line 13
    new-instance v0, Lexplorer/Status;

    const-string v1, "DENIED"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lexplorer/Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lexplorer/Status;->DENIED:Lexplorer/Status;

    .line 14
    new-instance v0, Lexplorer/Status;

    const-string v1, "UNKNOWN"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lexplorer/Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lexplorer/Status;->UNKNOWN:Lexplorer/Status;

    .line 15
    new-instance v0, Lexplorer/Status;

    const-string v1, "ERROR"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lexplorer/Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lexplorer/Status;->ERROR:Lexplorer/Status;

    .line 16
    new-instance v0, Lexplorer/Status;

    const-string v1, "UNSUPPORTED"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lexplorer/Status;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lexplorer/Status;->UNSUPPORTED:Lexplorer/Status;

    invoke-static {}, Lexplorer/Status;->$values()[Lexplorer/Status;

    move-result-object v0

    sput-object v0, Lexplorer/Status;->$VALUES:[Lexplorer/Status;

    sget-object v0, Lexplorer/Status;->$VALUES:[Lexplorer/Status;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lexplorer/Status;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 8
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lexplorer/Status;",
            ">;"
        }
    .end annotation

    sget-object v0, Lexplorer/Status;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 17
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lexplorer/Status;
    .locals 1
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lexplorer/Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 17
    check-cast v0, Lexplorer/Status;

    return-object v0
.end method

.method public static values()[Lexplorer/Status;
    .locals 1

    sget-object v0, Lexplorer/Status;->$VALUES:[Lexplorer/Status;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 17
    check-cast v0, [Lexplorer/Status;

    return-object v0
.end method
