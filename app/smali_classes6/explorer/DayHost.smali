.class final Lexplorer/DayHost;
.super Landroid/widget/FrameLayout;
.implements Lkotlin/jvm/functions/Function1;
.implements Landroidx/compose/runtime/DisposableEffectResult;

.field private final root:Landroid/view/ViewGroup;
.field private final selection:Landroidx/compose/runtime/MutableIntState;
.field private final body:Lkotlin/jvm/functions/Function2;
.field private final contextRef:Landroidx/compose/runtime/CompositionContext;

.method constructor <init>(Landroid/view/ViewGroup;Landroidx/compose/runtime/MutableIntState;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/CompositionContext;)V
    .locals 1
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-direct {p0,v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V
    iput-object p1,p0,Lexplorer/DayHost;->root:Landroid/view/ViewGroup;
    iput-object p2,p0,Lexplorer/DayHost;->selection:Landroidx/compose/runtime/MutableIntState;
    iput-object p3,p0,Lexplorer/DayHost;->body:Lkotlin/jvm/functions/Function2;
    iput-object p4,p0,Lexplorer/DayHost;->contextRef:Landroidx/compose/runtime/CompositionContext;
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1
    iget-object v0,p0,Lexplorer/DayHost;->selection:Landroidx/compose/runtime/MutableIntState;
    invoke-interface {v0}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I
    move-result v0
    if-ltz v0,:idle
    invoke-super {p0,p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    const/4 v0,1
    return v0
    :idle
    const/4 v0,0
    return v0
.end method

.method public invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3
    invoke-static {p0}, Lexplorer/Expanded;->attach(Landroid/view/View;)V
    new-instance v0,Landroidx/compose/ui/platform/ComposeView;
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-direct {v0,v1}, Landroidx/compose/ui/platform/ComposeView;-><init>(Landroid/content/Context;)V
    iget-object v1,p0,Lexplorer/DayHost;->contextRef:Landroidx/compose/runtime/CompositionContext;
    invoke-virtual {v0,v1}, Landroidx/compose/ui/platform/ComposeView;->setParentCompositionContext(Landroidx/compose/runtime/CompositionContext;)V
    iget-object v1,p0,Lexplorer/DayHost;->body:Lkotlin/jvm/functions/Function2;
    invoke-virtual {v0,v1}, Landroidx/compose/ui/platform/ComposeView;->setContent(Lkotlin/jvm/functions/Function2;)V
    const/4 v2,-1
    invoke-virtual {p0,v0,v2,v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V
    iget-object v1,p0,Lexplorer/DayHost;->root:Landroid/view/ViewGroup;
    invoke-virtual {v1,p0,v2,v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V
    return-object p0
.end method

.method public dispose()V
    .locals 1
    iget-object v0,p0,Lexplorer/DayHost;->root:Landroid/view/ViewGroup;
    invoke-virtual {v0,p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    return-void
.end method
