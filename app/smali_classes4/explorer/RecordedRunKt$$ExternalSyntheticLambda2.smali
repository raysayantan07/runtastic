.class public final synthetic Lexplorer/RecordedRunKt$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lexplorer/Trace;

.field public final synthetic f$1:Lexplorer/Run;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lexplorer/Trace;Lexplorer/Run;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda2;->f$0:Lexplorer/Trace;

    iput-object p2, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda2;->f$1:Lexplorer/Run;

    iput p3, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda2;->f$2:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    .line 0
    iget-object v0, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda2;->f$0:Lexplorer/Trace;

    iget-object v1, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda2;->f$1:Lexplorer/Run;

    iget v2, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda2;->f$2:I

    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, v1, v2, p1, p2}, Lexplorer/RecordedRunKt;->$r8$lambda$U6P0A4Gf_3H0oIWgVyPr_nAspSg(Lexplorer/Trace;Lexplorer/Run;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
