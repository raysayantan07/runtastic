.class public final synthetic Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Lexplorer/Run;

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Landroidx/compose/runtime/State;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Lexplorer/Run;Ljava/lang/String;Landroidx/compose/runtime/State;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iput-boolean p2, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$1:Z

    iput-object p3, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$4:Lexplorer/Run;

    iput-object p6, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$6:Landroidx/compose/runtime/State;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 0
    iget-object v0, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$0:Ljava/lang/String;

    iget-boolean v1, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$1:Z

    iget-object v2, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$4:Lexplorer/Run;

    iget-object v5, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lexplorer/RecordedRunKt$$ExternalSyntheticLambda0;->f$6:Landroidx/compose/runtime/State;

    move-object v7, p1

    check-cast v7, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-static/range {v0 .. v7}, Lexplorer/RecordedRunKt;->$r8$lambda$b0G5mrlKLTdPtT22ggjfYfMCgDE(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Lexplorer/Run;Ljava/lang/String;Landroidx/compose/runtime/State;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
