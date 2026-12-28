.class public final synthetic Lexplorer/ChartsKt$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lexplorer/Sleep;

.field public final synthetic f$1:Ljava/util/Map;

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lexplorer/Sleep;Ljava/util/Map;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda1;->f$0:Lexplorer/Sleep;

    iput-object p2, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda1;->f$1:Ljava/util/Map;

    iput-wide p3, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda1;->f$2:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 0
    iget-object v0, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda1;->f$0:Lexplorer/Sleep;

    iget-object v1, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda1;->f$1:Ljava/util/Map;

    iget-wide v2, p0, Lexplorer/ChartsKt$$ExternalSyntheticLambda1;->f$2:J

    check-cast p1, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-static {v0, v1, v2, v3, p1}, Lexplorer/ChartsKt;->$r8$lambda$lHTBaWlsi7ey4KbLDc9aWqzHgzE(Lexplorer/Sleep;Ljava/util/Map;JLandroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
