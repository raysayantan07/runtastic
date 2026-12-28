.class final Lexplorer/YearKt$YearScreen$13$7$1;
.super Lkotlin/jvm/internal/Lambda;
.source "Year.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lexplorer/YearKt;->YearScreen(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Lexplorer/Program;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0010\u0000\u001a\u00020\u00012\u0008\u0010\u0002\u001a\u0004\u0018\u00010\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "value",
        "Lexplorer/Program;",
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
.field final synthetic $monday:Ljava/time/LocalDate;

.field final synthetic $plans:Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Lexplorer/Program;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $prefs:Landroid/content/SharedPreferences;

.field final synthetic $running:Lexplorer/Program;

.field final synthetic $selected$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $slot$delegate:Landroidx/compose/runtime/MutableIntState;

.field final synthetic $today$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/snapshots/SnapshotStateList;Landroid/content/SharedPreferences;Lexplorer/Program;Landroidx/compose/runtime/MutableIntState;Ljava/time/LocalDate;Landroidx/compose/runtime/MutableState;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableIntState;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Lexplorer/Program;",
            ">;",
            "Landroid/content/SharedPreferences;",
            "Lexplorer/Program;",
            "Landroidx/compose/runtime/MutableIntState;",
            "Ljava/time/LocalDate;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/time/LocalDate;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$slot$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p2, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$plans:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    iput-object p3, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$prefs:Landroid/content/SharedPreferences;

    iput-object p4, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$running:Lexplorer/Program;

    iput-object p5, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iput-object p6, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$monday:Ljava/time/LocalDate;

    iput-object p7, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 725
    move-object v0, p1

    check-cast v0, Lexplorer/Program;

    invoke-virtual {p0, v0}, Lexplorer/YearKt$YearScreen$13$7$1;->invoke(Lexplorer/Program;)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Lexplorer/Program;)V
    .locals 8
    .param p1, "value"    # Lexplorer/Program;

    .line 725
    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$plans:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    iget-object v1, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$prefs:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$running:Lexplorer/Program;

    iget-object v3, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;

    iget-object v4, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$monday:Ljava/time/LocalDate;

    iget-object v5, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$today$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v6, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$slot$delegate:Landroidx/compose/runtime/MutableIntState;

    invoke-static {v6}, Lexplorer/YearKt;->access$YearScreen$lambda$24(Landroidx/compose/runtime/MutableIntState;)I

    move-result v6

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lexplorer/YearKt;->access$YearScreen$commit(Landroidx/compose/runtime/snapshots/SnapshotStateList;Landroid/content/SharedPreferences;Lexplorer/Program;Landroidx/compose/runtime/MutableIntState;Ljava/time/LocalDate;Landroidx/compose/runtime/MutableState;ILexplorer/Program;)V

    iget-object v0, p0, Lexplorer/YearKt$YearScreen$13$7$1;->$slot$delegate:Landroidx/compose/runtime/MutableIntState;

    const/4 v1, -0x1

    invoke-static {v0, v1}, Lexplorer/YearKt;->access$YearScreen$lambda$25(Landroidx/compose/runtime/MutableIntState;I)V

    return-void
.end method
