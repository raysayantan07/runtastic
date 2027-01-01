.class final Lexplorer/DayDialog;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function2;

.field private final page:Lexplorer/YearKt$PosterWeek$3;

.method constructor <init>(Lexplorer/YearKt$PosterWeek$3;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1,p0,Lexplorer/DayDialog;->page:Lexplorer/YearKt$PosterWeek$3;
    return-void
.end method

# Compose the selected day in a dimmed, window-sized constraint space.
.method public static show(Lexplorer/YearKt$PosterWeek$3;Landroidx/compose/runtime/Composer;)V
    .locals 8
    const v0, 0x319c1101
    invoke-interface {p1,v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V
    iget-boolean v0,p0,Lexplorer/YearKt$PosterWeek$3;->$live:Z
    if-eqz v0,:done
    iget-object v6,p0,Lexplorer/YearKt$PosterWeek$3;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;
    iget-object v0,p0,Lexplorer/YearKt$PosterWeek$3;->$view:Landroid/view/View;
    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;
    move-result-object v0
    const v1,0x1020002
    invoke-virtual {v0,v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0,Landroid/view/ViewGroup;
    if-eqz v0,:done
    move-object v1,v6
    const/4 v4,1
    new-instance v2,Lexplorer/DayDialog;
    invoke-direct {v2,p0}, Lexplorer/DayDialog;-><init>(Lexplorer/YearKt$PosterWeek$3;)V
    const v6,0x319c1102
    const/16 v7,0x36
    invoke-static {v6,v4,v2,p1,v7}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;
    move-result-object v2
    check-cast v2,Lkotlin/jvm/functions/Function2;
    const/4 v4,0
    invoke-static {p1,v4}, Landroidx/compose/runtime/ComposablesKt;->rememberCompositionContext(Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/CompositionContext;
    move-result-object v3
    invoke-interface {p1,v0}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z
    move-result v6
    invoke-interface {p1,v1}, Landroidx/compose/runtime/Composer;->changedInstance(Ljava/lang/Object;)Z
    move-result v7
    or-int/2addr v6,v7
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;
    move-result-object v5
    if-nez v6,:create_host
    instance-of v7,v5,Lexplorer/DayHost;
    if-eqz v7,:create_host
    check-cast v5,Lexplorer/DayHost;
    goto :host_ready
    :create_host
    new-instance v5,Lexplorer/DayHost;
    invoke-direct {v5,v0,v1,v2,v3}, Lexplorer/DayHost;-><init>(Landroid/view/ViewGroup;Landroidx/compose/runtime/MutableIntState;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/CompositionContext;)V
    invoke-interface {p1,v5}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V
    :host_ready
    invoke-static {v0,v1,v5,p1,v4}, Landroidx/compose/runtime/EffectsKt;->DisposableEffect(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
    :done
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V
    return-void
.end method

.method public invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7
    iget-object v0,p0,Lexplorer/DayDialog;->page:Lexplorer/YearKt$PosterWeek$3;
    iget-object v1,v0,Lexplorer/YearKt$PosterWeek$3;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;
    invoke-interface {v1}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I
    move-result v1
    if-gez v1,:active
    sget-object v0,Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
    :active
    add-int/lit8 v1,v1,1
    iput v1,v0,Lexplorer/YearKt$PosterWeek$3;->focusDay:I
    move-object v4,p1
    check-cast v4,Landroidx/compose/runtime/Composer;
    sget-object v0,Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
    const/high16 v1,0x3f800000
    invoke-static {v0,v1}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxSize(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;
    move-result-object v0
    invoke-static {v0}, Lexplorer/Expanded;->backdrop(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0,Landroidx/compose/ui/Modifier;
    # Keep outside taps dismissible across the full travel area without a screen-wide ripple.
    iget-object v1,p0,Lexplorer/DayDialog;->page:Lexplorer/YearKt$PosterWeek$3;
    iget-object v1,v1,Lexplorer/YearKt$PosterWeek$3;->$selected$delegate:Landroidx/compose/runtime/MutableIntState;
    new-instance v6, Lexplorer/YearKt$PosterWeek$1$1;
    invoke-direct {v6,v1}, Lexplorer/YearKt$PosterWeek$1$1;-><init>(Landroidx/compose/runtime/MutableIntState;)V
    invoke-static {}, Landroidx/compose/foundation/interaction/InteractionSourceKt;->MutableInteractionSource()Landroidx/compose/foundation/interaction/MutableInteractionSource;
    move-result-object v1
    const/4 v2,0
    const/4 v3,1
    const/4 v4,0
    const/4 v5,0
    invoke-static/range {v0 .. v6}, Landroidx/compose/foundation/ClickableKt;->clickable-O2vRcR0(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/foundation/Indication;ZLjava/lang/String;Landroidx/compose/ui/semantics/Role;Lkotlin/jvm/functions/Function0;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    move-object v4,p1
    check-cast v4,Landroidx/compose/runtime/Composer;
    const/high16 v1,0x41b00000
    const/high16 v2,0x41a00000
    invoke-static {v0,v1,v2}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;
    move-result-object v0
    sget-object v1,Landroidx/compose/ui/Alignment;->Companion:Landroidx/compose/ui/Alignment$Companion;
    invoke-virtual {v1}, Landroidx/compose/ui/Alignment$Companion;->getCenter()Landroidx/compose/ui/Alignment;
    move-result-object v1
    const/4 v2,1
    iget-object v3,p0,Lexplorer/DayDialog;->page:Lexplorer/YearKt$PosterWeek$3;
    const v5,0x319c1103
    const/16 v6,0x36
    invoke-static {v5,v2,v3,v4,v6}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;
    move-result-object v3
    check-cast v3,Lkotlin/jvm/functions/Function3;
    const/4 v2,0
    const/16 v5,0xc00
    const/4 v6,0
    invoke-static/range {v0 .. v6}, Landroidx/compose/foundation/layout/BoxWithConstraintsKt;->BoxWithConstraints(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/Alignment;ZLkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;II)V
    sget-object v0,Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method

# Reserve the header and close action first. The existing vertical scroll
# viewport can use the remaining height, but need not fill it.
.method public static body(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;
    .locals 3
    const/high16 v0,0x3f800000
    const/4 v1,0
    invoke-interface {p0,p1,v0,v1}, Landroidx/compose/foundation/layout/ColumnScope;->weight(Landroidx/compose/ui/Modifier;FZ)Landroidx/compose/ui/Modifier;
    move-result-object v0
    const/high16 v2,0x41b00000
    invoke-static {v1,v1,v2,v2}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-a9UjIt4(FFFF)Landroidx/compose/foundation/shape/RoundedCornerShape;
    move-result-object v1
    invoke-static {v0,v1}, Landroidx/compose/ui/draw/ClipKt;->clip(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    return-object v0
.end method

.method public static frame(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;
    .locals 5
    # Cap the paper at 80% of the usable window. The close control sits below it.
    move-object v0,p0
    const/4 v1,0
    const v2,0x3f4ccccd
    mul-float/2addr v2,p1
    const/high16 v3,0x42680000
    add-float/2addr v2,v3
    const/4 v3,1
    const/4 v4,0
    invoke-static {v0,v1,v2,v3,v4}, Landroidx/compose/foundation/layout/SizeKt;->heightIn-VpY3zN4$default(Landroidx/compose/ui/Modifier;FFILjava/lang/Object;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    const/high16 v1,0x3f800000
    invoke-static {v0,v1}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;
    move-result-object v0
    const/high16 v1,0x41b00000
    const/4 v2,0
    invoke-static {v1,v1,v2,v2}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-a9UjIt4(FFFF)Landroidx/compose/foundation/shape/RoundedCornerShape;
    move-result-object v1
    invoke-static {v0,v1}, Landroidx/compose/ui/draw/ClipKt;->clip(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    return-object v0
.end method
