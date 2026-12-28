.class final Lexplorer/DayRecord;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function1;
.field private final page:Lexplorer/YearKt$PosterWeek$3;

.method constructor <init>(Lexplorer/YearKt$PosterWeek$3;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1,p0,Lexplorer/DayRecord;->page:Lexplorer/YearKt$PosterWeek$3;
    return-void
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    iget-object v0,p0,Lexplorer/DayRecord;->page:Lexplorer/YearKt$PosterWeek$3;
    iget-object v1,v0,Lexplorer/YearKt$PosterWeek$3;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;
    const/4 v2,-1
    invoke-interface {v1,v2}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V
    iget-object v0,v0,Lexplorer/YearKt$PosterWeek$3;->$openRecord:Lkotlin/jvm/functions/Function1;
    invoke-interface {v0,p1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    return-object v0
.end method
