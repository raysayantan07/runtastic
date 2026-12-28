.class public final synthetic Lexplorer/WorkoutCache$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/util/LinkedHashSet;

.field public final synthetic f$1:Ljava/util/zip/ZipOutputStream;


# direct methods
.method public synthetic constructor <init>(Ljava/util/LinkedHashSet;Ljava/util/zip/ZipOutputStream;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lexplorer/WorkoutCache$$ExternalSyntheticLambda0;->f$0:Ljava/util/LinkedHashSet;

    iput-object p2, p0, Lexplorer/WorkoutCache$$ExternalSyntheticLambda0;->f$1:Ljava/util/zip/ZipOutputStream;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 0
    iget-object v0, p0, Lexplorer/WorkoutCache$$ExternalSyntheticLambda0;->f$0:Ljava/util/LinkedHashSet;

    iget-object v1, p0, Lexplorer/WorkoutCache$$ExternalSyntheticLambda0;->f$1:Ljava/util/zip/ZipOutputStream;

    check-cast p1, Lexplorer/SessionRef;

    check-cast p2, Lexplorer/CalendarRead;

    invoke-static {v0, v1, p1, p2}, Lexplorer/WorkoutCache;->$r8$lambda$n4YqTW94TIVbw8GjvV7Qn_uQbJQ(Ljava/util/LinkedHashSet;Ljava/util/zip/ZipOutputStream;Lexplorer/SessionRef;Lexplorer/CalendarRead;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
