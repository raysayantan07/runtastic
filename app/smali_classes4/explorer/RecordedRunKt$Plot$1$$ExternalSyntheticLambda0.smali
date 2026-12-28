.class public final synthetic Lexplorer/RecordedRunKt$Plot$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lexplorer/Trace;

.field public final synthetic f$1:J

.field public final synthetic f$2:D

.field public final synthetic f$3:D


# direct methods
.method public synthetic constructor <init>(Lexplorer/Trace;JDD)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/RecordedRunKt$Plot$1$$ExternalSyntheticLambda0;->f$0:Lexplorer/Trace;

    iput-wide p2, p0, Lexplorer/RecordedRunKt$Plot$1$$ExternalSyntheticLambda0;->f$1:J

    iput-wide p4, p0, Lexplorer/RecordedRunKt$Plot$1$$ExternalSyntheticLambda0;->f$2:D

    iput-wide p6, p0, Lexplorer/RecordedRunKt$Plot$1$$ExternalSyntheticLambda0;->f$3:D

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 0
    iget-object v0, p0, Lexplorer/RecordedRunKt$Plot$1$$ExternalSyntheticLambda0;->f$0:Lexplorer/Trace;

    iget-wide v1, p0, Lexplorer/RecordedRunKt$Plot$1$$ExternalSyntheticLambda0;->f$1:J

    iget-wide v3, p0, Lexplorer/RecordedRunKt$Plot$1$$ExternalSyntheticLambda0;->f$2:D

    iget-wide v5, p0, Lexplorer/RecordedRunKt$Plot$1$$ExternalSyntheticLambda0;->f$3:D

    move-object v7, p1

    check-cast v7, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-static/range {v0 .. v7}, Lexplorer/RecordedRunKt$Plot$1;->$r8$lambda$GqK24i5kuoKKuKmFpmhfnT7WFaI(Lexplorer/Trace;JDDLandroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
