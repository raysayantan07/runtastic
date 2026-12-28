.class public final enum Lexplorer/ActivityKind;
.super Ljava/lang/Enum;
.source "Workout.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lexplorer/ActivityKind;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\n\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000c\u00a8\u0006\r"
    }
    d2 = {
        "Lexplorer/ActivityKind;",
        "",
        "label",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;)V",
        "getLabel",
        "()Ljava/lang/String;",
        "Run",
        "Strength",
        "PB",
        "Race",
        "Rest",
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

.field private static final synthetic $VALUES:[Lexplorer/ActivityKind;

.field public static final enum PB:Lexplorer/ActivityKind;

.field public static final enum Race:Lexplorer/ActivityKind;

.field public static final enum Rest:Lexplorer/ActivityKind;

.field public static final enum Run:Lexplorer/ActivityKind;

.field public static final enum Strength:Lexplorer/ActivityKind;


# instance fields
.field private final label:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lexplorer/ActivityKind;
    .locals 5

    sget-object v0, Lexplorer/ActivityKind;->Run:Lexplorer/ActivityKind;

    sget-object v1, Lexplorer/ActivityKind;->Strength:Lexplorer/ActivityKind;

    sget-object v2, Lexplorer/ActivityKind;->PB:Lexplorer/ActivityKind;

    sget-object v3, Lexplorer/ActivityKind;->Race:Lexplorer/ActivityKind;

    sget-object v4, Lexplorer/ActivityKind;->Rest:Lexplorer/ActivityKind;

    filled-new-array {v0, v1, v2, v3, v4}, [Lexplorer/ActivityKind;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    .line 17
    new-instance v0, Lexplorer/ActivityKind;

    const-string v1, "Run"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v1}, Lexplorer/ActivityKind;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lexplorer/ActivityKind;->Run:Lexplorer/ActivityKind;

    new-instance v0, Lexplorer/ActivityKind;

    const/4 v1, 0x1

    const-string v2, "Strength training"

    const-string v3, "Strength"

    invoke-direct {v0, v3, v1, v2}, Lexplorer/ActivityKind;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lexplorer/ActivityKind;->Strength:Lexplorer/ActivityKind;

    new-instance v0, Lexplorer/ActivityKind;

    const/4 v1, 0x2

    const-string v2, "PB attempt"

    const-string v3, "PB"

    invoke-direct {v0, v3, v1, v2}, Lexplorer/ActivityKind;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lexplorer/ActivityKind;->PB:Lexplorer/ActivityKind;

    new-instance v0, Lexplorer/ActivityKind;

    const-string v1, "Race"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v1}, Lexplorer/ActivityKind;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lexplorer/ActivityKind;->Race:Lexplorer/ActivityKind;

    new-instance v0, Lexplorer/ActivityKind;

    const-string v1, "Rest"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2, v1}, Lexplorer/ActivityKind;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lexplorer/ActivityKind;->Rest:Lexplorer/ActivityKind;

    invoke-static {}, Lexplorer/ActivityKind;->$values()[Lexplorer/ActivityKind;

    move-result-object v0

    sput-object v0, Lexplorer/ActivityKind;->$VALUES:[Lexplorer/ActivityKind;

    sget-object v0, Lexplorer/ActivityKind;->$VALUES:[Lexplorer/ActivityKind;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lexplorer/ActivityKind;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .param p1, "$enum$name"    # Ljava/lang/String;
    .param p2, "$enum$ordinal"    # I
    .param p3, "label"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 16
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lexplorer/ActivityKind;->label:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lexplorer/ActivityKind;",
            ">;"
        }
    .end annotation

    sget-object v0, Lexplorer/ActivityKind;->$ENTRIES:Lkotlin/enums/EnumEntries;

    .line 18
    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lexplorer/ActivityKind;
    .locals 1
    .param p0, "value"    # Ljava/lang/String;

    const-class v0, Lexplorer/ActivityKind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    .line 18
    check-cast v0, Lexplorer/ActivityKind;

    return-object v0
.end method

.method public static values()[Lexplorer/ActivityKind;
    .locals 1

    sget-object v0, Lexplorer/ActivityKind;->$VALUES:[Lexplorer/ActivityKind;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    .line 18
    check-cast v0, [Lexplorer/ActivityKind;

    return-object v0
.end method


# virtual methods
.method public final getLabel()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lexplorer/ActivityKind;->label:Ljava/lang/String;

    return-object v0
.end method
