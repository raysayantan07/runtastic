.class public final synthetic Lexplorer/ChartsKt$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lexplorer/Run;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:D

.field public final synthetic f$3:D


# direct methods
.method public synthetic constructor <init>(Lexplorer/Run;Ljava/util/List;DD)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda6;->f$0:Lexplorer/Run;

    iput-object p2, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda6;->f$1:Ljava/util/List;

    iput-wide p3, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda6;->f$2:D

    iput-wide p5, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda6;->f$3:D

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 0
    iget-object v0, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda6;->f$0:Lexplorer/Run;

    iget-object v1, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda6;->f$1:Ljava/util/List;

    iget-wide v2, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda6;->f$2:D

    iget-wide v4, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda6;->f$3:D

    move-object v6, p1

    check-cast v6, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-static/range {v0 .. v6}, Lexplorer/ChartsKt;->$r8$lambda$N6rEun1WA99e8w3CZaWnx9yIgP0(Lexplorer/Run;Ljava/util/List;DDLandroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
