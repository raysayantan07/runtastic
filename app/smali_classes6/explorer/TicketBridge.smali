.class public final Lexplorer/TicketBridge;
.super Ljava/lang/Object;

.method public static source(Ljava/lang/Object;)I
    .locals 1
    check-cast p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;
    iget-boolean v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$planned:Z
    if-eqz v0, :modify
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$source$delegate:Landroidx/compose/runtime/MutableIntState;
    invoke-static {v0}, Lexplorer/YearKt;->access$WeeklyPlan$lambda$301(Landroidx/compose/runtime/MutableIntState;)I
    move-result v0
    return v0
    :modify
    const/4 v0, -0x2
    return v0
.end method

.method public static view(Ljava/lang/Object;)Landroid/view/View;
    .locals 1
    check-cast p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$view:Landroid/view/View;
    return-object v0
.end method

.method public static tap(Ljava/lang/Object;I)V
    .locals 11
    check-cast p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$view:Landroid/view/View;
    const/4 v1, 0
    const/4 v2, 1
    move v3, p1
    iget-boolean v4, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$planned:Z
    iget-object v9, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$draft$delegate:Landroidx/compose/runtime/MutableState;
    invoke-static {v9}, Lexplorer/YearKt;->access$WeeklyPlan$lambda$292(Landroidx/compose/runtime/MutableState;)Ljava/util/List;
    move-result-object v5
    invoke-interface {v5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Lexplorer/WeekSession;
    iget-object v6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$saved:Ljava/util/List;
    const/4 v7, 0
    const/4 v8, 0
    iget-object v10, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$source$delegate:Landroidx/compose/runtime/MutableIntState;
    invoke-static/range {v0 .. v10}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$94$tapDay(Landroid/view/View;Lexplorer/BreakDays;ZIZLexplorer/WeekSession;Ljava/util/List;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;)V
    return-void
.end method

.method public static edit(Ljava/lang/Object;ILjava/time/LocalDate;)V
    .locals 9
    check-cast p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$view:Landroid/view/View;
    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$detail:Lkotlin/jvm/functions/Function1;
    move-object v2, p2
    iget-object v8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$draft$delegate:Landroidx/compose/runtime/MutableState;
    invoke-static {v8}, Lexplorer/YearKt;->access$WeeklyPlan$lambda$292(Landroidx/compose/runtime/MutableState;)Ljava/util/List;
    move-result-object v4
    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lexplorer/WeekSession;
    const/4 v5, 1
    iget-object v6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$save:Lkotlin/jvm/functions/Function1;
    move v7, p1
    invoke-static/range {v0 .. v8}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$94$showEditor(Landroid/view/View;Lkotlin/jvm/functions/Function1;Ljava/time/LocalDate;Lexplorer/WeekSession;Ljava/util/List;ZLkotlin/jvm/functions/Function1;ILandroidx/compose/runtime/MutableState;)V
    return-void
.end method

.method public static angle()Ljava/lang/Object;
    .locals 1
    const/4 v0, 0
    invoke-static {v0}, Landroidx/compose/runtime/PrimitiveSnapshotStateKt;->mutableFloatStateOf(F)Landroidx/compose/runtime/MutableFloatState;
    move-result-object v0
    return-object v0
.end method

.method public static readAngle(Ljava/lang/Object;)F
    .locals 1
    check-cast p0, Landroidx/compose/runtime/MutableFloatState;
    invoke-interface {p0}, Landroidx/compose/runtime/MutableFloatState;->getFloatValue()F
    move-result v0
    return v0
.end method

.method public static writeAngle(Ljava/lang/Object;F)V
    .locals 0
    check-cast p0, Landroidx/compose/runtime/MutableFloatState;
    invoke-interface {p0,p1}, Landroidx/compose/runtime/MutableFloatState;->setFloatValue(F)V
    return-void
.end method

.method public static transform(Ljava/lang/Object;FF)V
    .locals 0
    check-cast p0, Landroidx/compose/ui/graphics/GraphicsLayerScope;
    invoke-interface {p0,p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setAlpha(F)V
    invoke-interface {p0,p2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setRotationZ(F)V
    return-void
.end method

.method public static decorate(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)Ljava/lang/Object;
    .locals 9
    check-cast p0, Landroidx/compose/ui/Modifier;
    invoke-static {p0,p1}, Landroidx/compose/ui/graphics/GraphicsLayerModifierKt;->graphicsLayer(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    if-eqz p2, :gestures
    const/high16 v1, 0x40400000
    const-wide v2, -0x1ab80000000000L
    const/4 v4, 0
    const/4 v5, 4
    const/4 v6, 0
    invoke-static/range {v0 .. v6}, Landroidx/compose/foundation/BorderKt;->border-xT4_qwU$default(Landroidx/compose/ui/Modifier;FJLandroidx/compose/ui/graphics/Shape;ILjava/lang/Object;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    :gestures
    const/4 v1, 1
    const/4 v2, 0
    const/4 v3, 0
    const/4 v4, 0
    move-object v5, p4
    const/4 v6, 0
    const/4 v7, 1
    move-object v8, p3
    invoke-static/range {v0 .. v8}, Landroidx/compose/foundation/ClickableKt;->combinedClickable-f5TDLPQ(Landroidx/compose/ui/Modifier;ZLjava/lang/String;Landroidx/compose/ui/semantics/Role;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ZLkotlin/jvm/functions/Function0;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    return-object v0
.end method

.method public static observe(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;
    .locals 1
    check-cast p0, Landroidx/compose/ui/Modifier;
    invoke-static {p0,p1}, Landroidx/compose/ui/layout/OnGloballyPositionedModifierKt;->onGloballyPositioned(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    return-object v0
.end method

.method public static center(Ljava/lang/Object;)J
    .locals 2
    check-cast p0, Landroidx/compose/ui/layout/LayoutCoordinates;
    invoke-static {p0}, Landroidx/compose/ui/layout/LayoutCoordinatesKt;->boundsInRoot(Landroidx/compose/ui/layout/LayoutCoordinates;)Landroidx/compose/ui/geometry/Rect;
    move-result-object v0
    invoke-virtual {v0}, Landroidx/compose/ui/geometry/Rect;->getCenter-F1C5BW0()J
    move-result-wide v0
    return-wide v0
.end method

.method public static overlay(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;
    .locals 1
    check-cast p0, Landroidx/compose/ui/Modifier;
    invoke-static {p0,p1}, Landroidx/compose/ui/draw/DrawModifierKt;->drawWithContent(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    return-object v0
.end method

.method public static content(Ljava/lang/Object;)Landroid/graphics/Canvas;
    .locals 1
    check-cast p0, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;
    invoke-interface {p0}, Landroidx/compose/ui/graphics/drawscope/ContentDrawScope;->drawContent()V
    invoke-interface {p0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;
    move-result-object v0
    invoke-interface {v0}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;
    move-result-object v0
    invoke-static {v0}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;
    move-result-object v0
    return-object v0
.end method

.method public static extent(Ljava/lang/Object;)J
    .locals 2
    check-cast p0, Landroidx/compose/ui/graphics/drawscope/DrawScope;
    invoke-interface {p0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getSize-NH-jbRc()J
    move-result-wide v0
    return-wide v0
.end method

.method public static pill()Landroidx/compose/ui/Modifier;
    .locals 4
    sget-object v0, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
    const/high16 v3, 0x41c00000
    invoke-static {v3}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;
    move-result-object v3
    const-wide v1, -0xe9eae600000000L
    invoke-static {v0,v1,v2,v3}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    const/high16 v1, 0x41a00000
    const/high16 v2, 0x41200000
    invoke-static {v0,v1,v2}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;
    move-result-object v0
    return-object v0
.end method

.method public static setMorning(Ljava/lang/Object;Z)V
    .locals 0
    check-cast p0, Landroidx/compose/runtime/MutableIntState;
    invoke-interface {p0,p1}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V
    return-void
.end method

# Keep the switch and the predicate on one remembered state for this picker.
.method public static morningSwitch(Landroidx/compose/runtime/Composer;)Z
    .locals 8
    const v0, 0x38be1374
    invoke-interface {p0,v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->rememberedValue()Ljava/lang/Object;
    move-result-object v6
    sget-object v0, Landroidx/compose/runtime/Composer;->Companion:Landroidx/compose/runtime/Composer$Companion;
    invoke-virtual {v0}, Landroidx/compose/runtime/Composer$Companion;->getEmpty()Ljava/lang/Object;
    move-result-object v0
    if-ne v6,v0,:remembered
    const/4 v0, 0x1
    invoke-static {v0}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;
    move-result-object v6
    invoke-interface {p0,v6}, Landroidx/compose/runtime/Composer;->updateRememberedValue(Ljava/lang/Object;)V
    :remembered
    check-cast v6, Landroidx/compose/runtime/MutableIntState;
    invoke-interface {v6}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I
    move-result v7
    int-to-byte v7, v7
    and-int/lit8 v7, v7, 0x1
    invoke-static {}, Lexplorer/Morning;->factory()Lkotlin/jvm/functions/Function1;
    move-result-object v0
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
    const/high16 v2, 0x3f800000
    invoke-static {v1,v2}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;
    move-result-object v1
    invoke-static {v6,v7}, Lexplorer/Morning;->update(Ljava/lang/Object;Z)Lkotlin/jvm/functions/Function1;
    move-result-object v2
    move-object v3, p0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V
    return v7
.end method

.method public static gear(Landroidx/compose/runtime/Composer;)V
    .locals 6
    const v0, 0x38be1375
    invoke-interface {p0,v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V
    invoke-static {}, Lexplorer/Settings;->gear()Lkotlin/jvm/functions/Function1;
    move-result-object v0
    const/4 v1, 0x0
    const/4 v2, 0x0
    move-object v3, p0
    const/4 v4, 0x0
    const/4 v5, 0x6
    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V
    return-void
.end method

.field private static calendarYear:Landroidx/compose/runtime/MutableIntState;
.field private static revision:Landroidx/compose/runtime/MutableIntState;

.method static constructor <clinit>()V
    .locals 1
    const/4 v0, 0
    invoke-static {v0}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;
    move-result-object v0
    sput-object v0, Lexplorer/TicketBridge;->revision:Landroidx/compose/runtime/MutableIntState;
    const/4 v0, 0
    invoke-static {v0}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;
    move-result-object v0
    sput-object v0, Lexplorer/TicketBridge;->calendarYear:Landroidx/compose/runtime/MutableIntState;
    const/4 v0,0
    invoke-static {v0}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;
    move-result-object v0
    sput-object v0,Lexplorer/TicketBridge;->achievements:Landroidx/compose/runtime/MutableIntState;
    return-void
.end method

.method public static distanceRevision(Z)V
    .locals 2
    sget-object v0, Lexplorer/TicketBridge;->revision:Landroidx/compose/runtime/MutableIntState;
    invoke-interface {v0}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I
    move-result v1
    if-eqz p0, :done
    add-int/lit8 v1, v1, 1
    invoke-interface {v0,v1}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V
    :done
    return-void
.end method

.method public static distanceButton(Lexplorer/Run;Landroidx/compose/runtime/Composer;)V
    .locals 6
    invoke-static {}, Lexplorer/DistanceEdit;->factory()Lkotlin/jvm/functions/Function1;
    move-result-object v0
    invoke-static {p0}, Lexplorer/TicketBridge;->distanceKey(Lexplorer/Run;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {p0}, Lexplorer/Run;->getMeters()Ljava/lang/Double;
    move-result-object v2
    invoke-static {v1,v2,p0}, Lexplorer/DistanceEdit;->bind(Ljava/lang/String;Ljava/lang/Double;Lexplorer/Run;)Lkotlin/jvm/functions/Function1;
    move-result-object v2
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
    move-object v3, p1
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    return-void
.end method

.method private static distanceKey(Lexplorer/Run;)Ljava/lang/String;
    .locals 3
    const/4 v0, 0x0
    invoke-virtual {p0}, Lexplorer/Run;->getOrigin()Lexplorer/Origin;
    move-result-object v1
    if-eqz v1, :fallback
    invoke-virtual {v1}, Lexplorer/Origin;->getUid()Ljava/lang/String;
    move-result-object v0
    :fallback
    invoke-virtual {p0}, Lexplorer/Run;->getStart()Ljava/time/Instant;
    move-result-object v1
    invoke-virtual {p0}, Lexplorer/Run;->getType()Ljava/lang/String;
    move-result-object v2
    invoke-static {v0,v1,v2}, Lexplorer/DistanceEdit;->key(Ljava/lang/String;Ljava/time/Instant;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static detailMeters(Lexplorer/Run;)Ljava/lang/Double;
    .locals 3
    invoke-static {p0}, Lexplorer/TicketBridge;->distanceKey(Lexplorer/Run;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p0}, Lexplorer/Run;->getMeters()Ljava/lang/Double;
    move-result-object v1
    invoke-static {v0,v1}, Lexplorer/DistanceEdit;->adjust(Ljava/lang/String;Ljava/lang/Double;)Ljava/lang/Double;
    move-result-object v0
    return-object v0
.end method

.method public static detailMeanSpeed(Lexplorer/Run;)Ljava/lang/Double;
    .locals 3
    invoke-static {p0}, Lexplorer/TicketBridge;->distanceKey(Lexplorer/Run;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {p0}, Lexplorer/Run;->getMeanSpeed()Ljava/lang/Double;
    move-result-object v1
    invoke-virtual {p0}, Lexplorer/Run;->getDuration()Ljava/time/Duration;
    move-result-object v2
    invoke-static {v0,v1,v2}, Lexplorer/DistanceEdit;->adjust(Ljava/lang/String;Ljava/lang/Double;Ljava/time/Duration;)Ljava/lang/Double;
    move-result-object v0
    return-object v0
.end method

.method public static displayYear()I
    .locals 1
    sget-object v0, Lexplorer/TicketBridge;->calendarYear:Landroidx/compose/runtime/MutableIntState;
    invoke-interface {v0}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I
    move-result v0
    if-nez v0, :done
    invoke-static {}, Ljava/time/LocalDate;->now()Ljava/time/LocalDate;
    move-result-object v0
    invoke-virtual {v0}, Ljava/time/LocalDate;->getYear()I
    move-result v0
    :done
    return v0
.end method

.method public static selectYear(I)V
    .locals 1
    sget-object v0, Lexplorer/TicketBridge;->calendarYear:Landroidx/compose/runtime/MutableIntState;
    invoke-interface {v0,p0}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V
    return-void
.end method

.method public static window(Ljava/time/LocalDate;I)Lexplorer/RaceWindow;
    .locals 2
    invoke-static {}, Lexplorer/TicketBridge;->displayYear()I
    move-result v0
    new-instance v1, Lexplorer/RaceWindow;
    invoke-direct {v1,p0,p1,v0}, Lexplorer/RaceWindow;-><init>(Ljava/time/LocalDate;II)V
    return-object v1
.end method

.method public static yearHeader(Landroidx/compose/runtime/Composer;Lkotlin/jvm/functions/Function0;ZZ)V
    .locals 6
    invoke-static {}, Lexplorer/YearPicker;->headerFactory()Lkotlin/jvm/functions/Function1;
    move-result-object v0
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
    invoke-static {}, Lexplorer/TicketBridge;->displayYear()I
    move-result v2
    invoke-static {v2,p1,p2,p3}, Lexplorer/YearPicker;->header(ILkotlin/jvm/functions/Function0;ZZ)Lkotlin/jvm/functions/Function1;
    move-result-object v2
    move-object v3, p0
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    return-void
.end method

.method public static yearPicker(Landroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;Lkotlin/jvm/functions/Function0;)V
    .locals 6
    invoke-static {}, Lexplorer/YearPicker;->factory()Lkotlin/jvm/functions/Function1;
    move-result-object v0
    move-object v1, p0
    const/4 v4, 0x0
    if-eqz p2, :header
    const/4 v4, 0x1
    :header
    invoke-static {}, Lexplorer/TicketBridge;->displayYear()I
    move-result v5
    invoke-static {v4,v5,p2}, Lexplorer/YearPicker;->bind(ZILkotlin/jvm/functions/Function0;)Lkotlin/jvm/functions/Function1;
    move-result-object v2
    move-object v3, p1
    const/4 v4, 0
    const/4 v5, 0
    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    return-void
.end method

.method public static summaryMap(Ljava/util/Map;)Ljava/lang/Object;
    .locals 1
    invoke-static {}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateMapOf()Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    move-result-object v0
    invoke-interface {v0,p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V
    return-object v0
.end method

.method public static summaries(Landroidx/compose/runtime/snapshots/SnapshotStateMap;)Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    .locals 1
    invoke-virtual {p0}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->toMap()Ljava/util/Map;
    move-result-object v0
    invoke-static {p0,v0}, Lexplorer/DistanceEdit;->summaries(Ljava/lang/Object;Ljava/util/Map;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    return-object v0
.end method

.method public static epoch()I
    .locals 1
    sget-object v0, Lexplorer/TicketBridge;->revision:Landroidx/compose/runtime/MutableIntState;
    invoke-interface {v0}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I
    move-result v0
    return v0
.end method

.method public static weeklyKey(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    invoke-static {}, Lexplorer/TicketBridge;->epoch()I
    move-result v0
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v0
    new-instance v1, Lkotlin/Pair;
    invoke-direct {v1,p0,v0}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    return-object v1
.end method

.method public static surface(Ljava/lang/Object;)Landroid/graphics/Canvas;
    .locals 1
    check-cast p0, Landroidx/compose/ui/graphics/drawscope/DrawScope;
    invoke-interface {p0}, Landroidx/compose/ui/graphics/drawscope/DrawScope;->getDrawContext()Landroidx/compose/ui/graphics/drawscope/DrawContext;
    move-result-object v0
    invoke-interface {v0}, Landroidx/compose/ui/graphics/drawscope/DrawContext;->getCanvas()Landroidx/compose/ui/graphics/Canvas;
    move-result-object v0
    invoke-static {v0}, Landroidx/compose/ui/graphics/AndroidCanvas_androidKt;->getNativeCanvas(Landroidx/compose/ui/graphics/Canvas;)Landroid/graphics/Canvas;
    move-result-object v0
    return-object v0
.end method

.method public static density(Ljava/lang/Object;)F
    .locals 1
    check-cast p0, Landroidx/compose/ui/unit/Density;
    invoke-interface {p0}, Landroidx/compose/ui/unit/Density;->getDensity()F
    move-result v0
    return v0
.end method

.method public static closeCard(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;)V
    .locals 6
    invoke-static {}, Lexplorer/Expanded;->factory()Lkotlin/jvm/functions/Function1;
    move-result-object v0
    sget-object v1, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
    const/high16 v2, 0x3f800000
    invoke-static {v1,v2}, Landroidx/compose/foundation/layout/SizeKt;->fillMaxWidth(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;
    move-result-object v1
    invoke-static {p0}, Lexplorer/Expanded;->bind(Lkotlin/jvm/functions/Function0;)Lkotlin/jvm/functions/Function1;
    move-result-object v2
    move-object v3,p1
    const/4 v4,0
    const/4 v5,0
    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    return-void
.end method

.method public static wrap(Ljava/util/List;Landroidx/compose/ui/Modifier;)Ljava/util/List;
    .locals 1
    new-instance v0, Lexplorer/Matched;
    invoke-direct {v0,p0,p1}, Lexplorer/Matched;-><init>(Ljava/util/List;Ljava/lang/Object;)V
    return-object v0
.end method

.method public static row(Ljava/util/List;)Landroidx/compose/ui/Modifier;
    .locals 1
    instance-of v0,p0,Lexplorer/Matched;
    if-eqz v0,:plain
    check-cast p0, Lexplorer/Matched;
    invoke-virtual {p0}, Lexplorer/Matched;->getModifier()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroidx/compose/ui/Modifier;
    return-object v0
    :plain
    sget-object v0,Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
    return-object v0
.end method

.method public static healthPill(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;
    .locals 4
    const/4 v0,0
    const/high16 v1,0x41400000
    invoke-static {p0,v0,v1,v0,v0}, Landroidx/compose/foundation/layout/PaddingKt;->padding-qDBjuR0(Landroidx/compose/ui/Modifier;FFFF)Landroidx/compose/ui/Modifier;
    move-result-object p0
    const/high16 v3, 0x41c00000
    invoke-static {v3}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->RoundedCornerShape-0680j_4(F)Landroidx/compose/foundation/shape/RoundedCornerShape;
    move-result-object v3
    const-wide v1, 0x1800000000000000L
    invoke-static {p0,v1,v2,v3}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    const/high16 v1, 0x41600000
    const/high16 v2, 0x40a00000
    invoke-static {v0,v1,v2}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;
    move-result-object v0
    return-object v0
.end method

.method public static finishDay(Ljava/lang/Object;)V
    .locals 1
    check-cast p0,Landroidx/compose/runtime/MutableIntState;
    const/4 v0,-1
    invoke-interface {p0,v0}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V
    return-void
.end method

.method public static bounds(Ljava/lang/Object;)[F
    .locals 3
    check-cast p0,Landroidx/compose/ui/layout/LayoutCoordinates;
    invoke-static {p0}, Landroidx/compose/ui/layout/LayoutCoordinatesKt;->boundsInWindow(Landroidx/compose/ui/layout/LayoutCoordinates;)Landroidx/compose/ui/geometry/Rect;
    move-result-object p0
    const/4 v1,4
    new-array v0,v1,[F
    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getLeft()F
    move-result v2
    const/4 v1,0
    aput v2,v0,v1
    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getTop()F
    move-result v2
    const/4 v1,1
    aput v2,v0,v1
    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getRight()F
    move-result v2
    const/4 v1,2
    aput v2,v0,v1
    invoke-virtual {p0}, Landroidx/compose/ui/geometry/Rect;->getBottom()F
    move-result v2
    const/4 v1,3
    aput v2,v0,v1
    return-object v0
.end method

.method public static screenOrigin(Ljava/lang/Object;)J
    .locals 2
    check-cast p0,Landroidx/compose/ui/layout/LayoutCoordinates;
    invoke-static {p0}, Landroidx/compose/ui/layout/LayoutCoordinatesKt;->positionOnScreen(Landroidx/compose/ui/layout/LayoutCoordinates;)J
    move-result-wide v0
    return-wide v0
.end method

.method public static translateLayer(Ljava/lang/Object;FF)V
    .locals 0
    check-cast p0,Landroidx/compose/ui/graphics/GraphicsLayerScope;
    invoke-interface {p0,p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationX(F)V
    invoke-interface {p0,p2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setTranslationY(F)V
    return-void
.end method

.method public static dialogHost(Ljava/lang/Object;)Landroid/view/Window;
    .locals 1
    instance-of v0,p0,Landroidx/compose/ui/window/DialogWindowProvider;
    if-eqz v0,:none
    check-cast p0,Landroidx/compose/ui/window/DialogWindowProvider;
    invoke-interface {p0}, Landroidx/compose/ui/window/DialogWindowProvider;->getWindow()Landroid/view/Window;
    move-result-object v0
    return-object v0
    :none
    const/4 v0,0
    return-object v0
.end method

.method public static dayLayer(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;)Ljava/lang/Object;
    .locals 1
    check-cast p0,Landroidx/compose/ui/Modifier;
    invoke-static {p0,p1}, Landroidx/compose/ui/graphics/GraphicsLayerModifierKt;->graphicsLayer(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    return-object v0
.end method

.method public static dayScale(Ljava/lang/Object;FF)V
    .locals 0
    check-cast p0,Landroidx/compose/ui/graphics/GraphicsLayerScope;
    invoke-interface {p0,p1}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleX(F)V
    invoke-interface {p0,p2}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->setScaleY(F)V
    return-void
.end method

.method public static updateUri(Landroid/content/Context;Ljava/io/File;)Landroid/net/Uri;
    .locals 1
    const-string v0,"dev.running.explorer.beta.updates"
    invoke-static {p0,v0,p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;
    move-result-object v0
    return-object v0
.end method

.field private static achievements:Landroidx/compose/runtime/MutableIntState;

.method public static achievementSection(I)I
    .locals 1
    sget-object v0, Lexplorer/TicketBridge;->achievements:Landroidx/compose/runtime/MutableIntState;
    if-ltz p0, :read
    invoke-interface {v0,p0}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V
    :read
    invoke-interface {v0}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I
    move-result v0
    return v0
.end method

.method public static achievementPage(Lexplorer/RaceBook;FZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;Lexplorer/YearKt$YearScreen$13$1;)V
    .locals 8
    const v0,0x7851314
    invoke-interface {p4,v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V
    invoke-static {}, Lexplorer/Achievements;->showRaces()Z
    move-result v0
    if-eqz v0,:foil
    const v0,0x7851311
    invoke-interface {p4,v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V
    invoke-static {p2}, Lexplorer/Achievements;->raceYear(Z)Z
    move-result p2
    invoke-static {p3}, Lexplorer/Achievements;->raceDeparture(Lkotlin/jvm/functions/Function0;)Lkotlin/jvm/functions/Function0;
    move-result-object p3
    move-object v7,p5
    const/4 p5,0
    invoke-static/range {p0 .. p5}, Lexplorer/YearKt;->access$RaceShelf-uFdPcIQ(Lexplorer/RaceBook;FZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V
    move-object p5,v7
    :foil
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V
    const v0,0x7851315
    invoke-interface {p4,v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V
    invoke-static {}, Lexplorer/Achievements;->showGallery()Z
    move-result v0
    if-eqz v0,:tabs
    const v0,0x7851312
    invoke-interface {p4,v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V
    invoke-static {}, Lexplorer/Achievements;->focused()Z
    move-result v0
    invoke-static {}, Lexplorer/Achievements;->dismiss()Lkotlin/jvm/functions/Function0;
    move-result-object v1
    const/4 v2,0
    invoke-static {v0,v1,p4,v2,v2}, Landroidx/activity/compose/BackHandlerKt;->BackHandler(ZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;II)V
    invoke-static {}, Lexplorer/Achievements;->card()Lkotlin/jvm/functions/Function1;
    move-result-object v0
    sget-object v1,Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
    invoke-static {v1}, Lexplorer/TicketBridge;->aboveSections(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;
    move-result-object v1
    invoke-virtual {p0}, Lexplorer/RaceBook;->getEntries()Landroidx/compose/runtime/snapshots/SnapshotStateList;
    move-result-object v2
    iget-object v3,p5,Lexplorer/YearKt$YearScreen$13$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    invoke-virtual {v3}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->toMap()Ljava/util/Map;
    move-result-object v3
    iget-object v4,p5,Lexplorer/YearKt$YearScreen$13$1;->$book:Lexplorer/GoalBook;
    invoke-virtual {v4}, Lexplorer/GoalBook;->getItems()Ljava/util/List;
    move-result-object v4
    iget-object v5,p5,Lexplorer/YearKt$YearScreen$13$1;->$stats:Lexplorer/Consistency;
    invoke-virtual {v5}, Lexplorer/Consistency;->getBest()I
    move-result v5
    iget-object v6,p5,Lexplorer/YearKt$YearScreen$13$1;->$plans:Landroidx/compose/runtime/snapshots/SnapshotStateList;
    invoke-virtual {v6}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->toList()Ljava/util/List;
    move-result-object v6
    iget-object v7,p5,Lexplorer/YearKt$YearScreen$13$1;->$recordings:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    invoke-virtual {v7}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->toMap()Ljava/util/Map;
    move-result-object v7
    iget-object p0,p5,Lexplorer/YearKt$YearScreen$13$1;->$breaks$delegate:Landroidx/compose/runtime/MutableState;
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;
    move-result-object p0
    check-cast p0,Ljava/util/List;
    invoke-static/range {v2 .. v8}, Lexplorer/Achievements;->update(Ljava/util/List;Ljava/util/Map;Ljava/util/List;ILjava/util/List;Ljava/util/Map;Ljava/util/List;)Lkotlin/jvm/functions/Function1;
    move-result-object v2
    move-object v3,p4
    const/4 v4,0
    const/4 v5,0
    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V
    :tabs
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V
    const v0,0x7851313
    invoke-interface {p4,v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V
    invoke-static {}, Lexplorer/Achievements;->sections()Lkotlin/jvm/functions/Function1;
    move-result-object v0
    sget-object v1,Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
    sget-object v2,Landroidx/compose/foundation/layout/BoxScopeInstance;->INSTANCE:Landroidx/compose/foundation/layout/BoxScopeInstance;
    new-instance v3,Landroidx/compose/ui/BiasAlignment;
    const/4 v4,0
    const/high16 v5,0x3f800000
    invoke-direct {v3,v4,v5}, Landroidx/compose/ui/BiasAlignment;-><init>(FF)V
    invoke-interface {v2,v1,v3}, Landroidx/compose/foundation/layout/BoxScope;->align(Landroidx/compose/ui/Modifier;Landroidx/compose/ui/Alignment;)Landroidx/compose/ui/Modifier;
    move-result-object v1
    const/high16 v2,0x42500000
    invoke-static {v1,v2}, Landroidx/compose/foundation/layout/SizeKt;->height-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;
    move-result-object v1
    const/4 v2,1
    invoke-static {v1,v2}, Lexplorer/SectionTransition;->layer(Ljava/lang/Object;Z)Ljava/lang/Object;
    move-result-object v1
    check-cast v1,Landroidx/compose/ui/Modifier;
    const/4 v2,0
    move-object v3,p4
    const/4 v4,0
    const/4 v5,4
    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    invoke-interface {p4}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V
    return-void
.end method

.method public static aboveSections(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;
    .locals 7
    move-object v0,p0
    const/4 v1,0
    const/4 v2,0
    const/4 v3,0
    const/high16 v4,0x42500000
    const/4 v5,7
    const/4 v6,0
    invoke-static/range {v0 .. v6}, Landroidx/compose/foundation/layout/PaddingKt;->padding-qDBjuR0$default(Landroidx/compose/ui/Modifier;FFFFILjava/lang/Object;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    return-object v0
.end method

.method public static completion(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)Lkotlin/Pair;
    .locals 1
    invoke-static/range {p0 .. p4}, Lexplorer/YearKt;->access$planProgress(Lexplorer/Program;Ljava/time/LocalDate;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)Lkotlin/Pair;
    move-result-object v0
    return-object v0
.end method

.method public static layerWidth(Ljava/lang/Object;)F
    .locals 2
    check-cast p0,Landroidx/compose/ui/graphics/GraphicsLayerScope;
    invoke-interface {p0}, Landroidx/compose/ui/graphics/GraphicsLayerScope;->getSize-NH-jbRc()J
    move-result-wide v0
    const/16 p0,0x20
    ushr-long/2addr v0,p0
    long-to-int v0,v0
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F
    move-result v0
    return v0
.end method

.method public static sectionTick(Landroid/view/View;)V
    .locals 0
    invoke-static {p0}, Lexplorer/YearKt;->access$selectionTick(Landroid/view/View;)V
    return-void
.end method

.method public static backupState(Ljava/lang/Object;Landroid/content/Context;)Ljava/util/Map;
    .locals 10
    check-cast p0, Lexplorer/YearKt$YearScreen$13$1;
    iget-object v8, p0, Lexplorer/YearKt$YearScreen$13$1;->$races:Lexplorer/RaceBook;
    invoke-virtual {v8}, Lexplorer/RaceBook;->getEntries()Landroidx/compose/runtime/snapshots/SnapshotStateList;
    move-result-object v2
    iget-object v3,p0,Lexplorer/YearKt$YearScreen$13$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    invoke-virtual {v3}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->toMap()Ljava/util/Map;
    move-result-object v3
    iget-object v4,p0,Lexplorer/YearKt$YearScreen$13$1;->$book:Lexplorer/GoalBook;
    invoke-virtual {v4}, Lexplorer/GoalBook;->getItems()Ljava/util/List;
    move-result-object v4
    iget-object v5,p0,Lexplorer/YearKt$YearScreen$13$1;->$stats:Lexplorer/Consistency;
    invoke-virtual {v5}, Lexplorer/Consistency;->getBest()I
    move-result v5
    iget-object v6,p0,Lexplorer/YearKt$YearScreen$13$1;->$plans:Landroidx/compose/runtime/snapshots/SnapshotStateList;
    invoke-virtual {v6}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->toList()Ljava/util/List;
    move-result-object v6
    iget-object v7,p0,Lexplorer/YearKt$YearScreen$13$1;->$recordings:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    invoke-virtual {v7}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->toMap()Ljava/util/Map;
    move-result-object v7
    iget-object v8,p0,Lexplorer/YearKt$YearScreen$13$1;->$breaks$delegate:Landroidx/compose/runtime/MutableState;
    invoke-interface {v8}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;
    move-result-object v8
    check-cast v8,Ljava/util/List;
    iget-object v9, p0, Lexplorer/YearKt$YearScreen$13$1;->calendarJournal:Landroidx/compose/runtime/State;
    invoke-interface {v9}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;
    move-result-object v9
    check-cast v9, Ljava/util/List;
    move-object v10,p1
    invoke-static/range {v2 .. v10}, Lexplorer/Achievements;->snapshot(Ljava/util/List;Ljava/util/Map;Ljava/util/List;ILjava/util/List;Ljava/util/Map;Ljava/util/List;Ljava/util/List;Landroid/content/Context;)Ljava/util/Map;
    move-result-object v0
    return-object v0
.end method

.method public static screenCards(Ljava/lang/Object;Landroid/content/Context;)Ljava/util/List;
    .locals 10
    check-cast p0, Lexplorer/YearKt$YearScreen$13$1;
    iget-object v8, p0, Lexplorer/YearKt$YearScreen$13$1;->$races:Lexplorer/RaceBook;
    invoke-virtual {v8}, Lexplorer/RaceBook;->getEntries()Landroidx/compose/runtime/snapshots/SnapshotStateList;
    move-result-object v2
    iget-object v3,p0,Lexplorer/YearKt$YearScreen$13$1;->$loaded:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    invoke-virtual {v3}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->toMap()Ljava/util/Map;
    move-result-object v3
    iget-object v4,p0,Lexplorer/YearKt$YearScreen$13$1;->$book:Lexplorer/GoalBook;
    invoke-virtual {v4}, Lexplorer/GoalBook;->getItems()Ljava/util/List;
    move-result-object v4
    iget-object v5,p0,Lexplorer/YearKt$YearScreen$13$1;->$stats:Lexplorer/Consistency;
    invoke-virtual {v5}, Lexplorer/Consistency;->getBest()I
    move-result v5
    iget-object v6,p0,Lexplorer/YearKt$YearScreen$13$1;->$plans:Landroidx/compose/runtime/snapshots/SnapshotStateList;
    invoke-virtual {v6}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->toList()Ljava/util/List;
    move-result-object v6
    iget-object v7,p0,Lexplorer/YearKt$YearScreen$13$1;->$recordings:Landroidx/compose/runtime/snapshots/SnapshotStateMap;
    invoke-virtual {v7}, Landroidx/compose/runtime/snapshots/SnapshotStateMap;->toMap()Ljava/util/Map;
    move-result-object v7
    iget-object v8,p0,Lexplorer/YearKt$YearScreen$13$1;->$breaks$delegate:Landroidx/compose/runtime/MutableState;
    invoke-interface {v8}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;
    move-result-object v8
    check-cast v8,Ljava/util/List;
    move-object v9,p1
    invoke-static/range {v2 .. v9}, Lexplorer/Achievements;->current(Ljava/util/List;Ljava/util/Map;Ljava/util/List;ILjava/util/List;Ljava/util/Map;Ljava/util/List;Landroid/content/Context;)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public static openAwards(Ljava/lang/Object;)V
    .locals 8
    check-cast p0, Lexplorer/YearKt$YearScreen$13$1;
    iget-object v0,p0,Lexplorer/YearKt$YearScreen$13$1;->$previews:Lexplorer/PreviewState;
    iget-object v1,p0,Lexplorer/YearKt$YearScreen$13$1;->$scope:Lkotlinx/coroutines/CoroutineScope;
    iget-object v2,p0,Lexplorer/YearKt$YearScreen$13$1;->$movement$delegate:Landroidx/compose/runtime/MutableState;
    iget-object v3,p0,Lexplorer/YearKt$YearScreen$13$1;->$primary$delegate:Landroidx/compose/runtime/MutableIntState;
    iget-object v4,p0,Lexplorer/YearKt$YearScreen$13$1;->$position$delegate:Landroidx/compose/runtime/MutableFloatState;
    iget-object v5,p0,Lexplorer/YearKt$YearScreen$13$1;->$view:Landroid/view/View;
    const/4 v6, 0x2
    const/4 v7, 0x0
    invoke-static/range {v0 .. v7}, Lexplorer/YearKt;->access$YearScreen$glide(Lexplorer/PreviewState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableIntState;Landroidx/compose/runtime/MutableFloatState;Landroid/view/View;IF)V
    return-void
.end method

.method public static weekDraft(Ljava/lang/Object;)Ljava/util/List;
    .locals 1
    check-cast p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$draft$delegate:Landroidx/compose/runtime/MutableState;
    invoke-static {v0}, Lexplorer/YearKt;->access$WeeklyPlan$lambda$292(Landroidx/compose/runtime/MutableState;)Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public static replaceDraft(Ljava/lang/Object;Ljava/util/List;)V
    .locals 2
    check-cast p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$draft$delegate:Landroidx/compose/runtime/MutableState;
    invoke-static {v0,p1}, Lexplorer/YearKt;->access$WeeklyPlan$lambda$293(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$source$delegate:Landroidx/compose/runtime/MutableIntState;
    const/4 v1, -0x1
    invoke-static {v0,v1}, Lexplorer/YearKt;->access$WeeklyPlan$lambda$302(Landroidx/compose/runtime/MutableIntState;I)V
    return-void
.end method

.method public static workoutTypes()Ljava/util/List;
    .locals 1
    invoke-static {}, Lexplorer/YearKt;->access$getTraining$p()Ljava/util/List;
    move-result-object v0
    return-object v0
.end method

.method public static updatePlanDay(ILjava/lang/Object;Ljava/lang/Object;Lexplorer/WeekSession;)V
    .locals 0
    check-cast p1, Landroidx/compose/runtime/MutableState;
    invoke-static {p0,p1,p3}, Lexplorer/YearKt;->access$ProgramEditor$lambda$423$lambda$422$lambda$421$lambda$420$update(ILandroidx/compose/runtime/MutableState;Lexplorer/WeekSession;)V
    if-eqz p2, :done
    check-cast p2, Landroidx/compose/runtime/MutableIntState;
    invoke-static {p2,p0}, Lexplorer/YearKt;->access$ProgramEditor$lambda$370(Landroidx/compose/runtime/MutableIntState;I)V
    :done
    return-void
.end method

.method public static updateWeekDay(Ljava/lang/Object;Lexplorer/WeekSession;)V
    .locals 0
    check-cast p0, Landroidx/compose/runtime/MutableState;
    invoke-static {p0,p1}, Lexplorer/YearKt;->access$SingleWorkoutEditor$lambda$487(Landroidx/compose/runtime/MutableState;Lexplorer/WeekSession;)V
    return-void
.end method

.method public static multiButton(Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 6
    check-cast p0, Landroidx/compose/runtime/Composer;
    const v0, 0x5185ac1
    invoke-interface {p0,v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V
    move-object v0,p1
    const/4 v1,0x0
    move-object v2,p2
    move-object v3,p0
    const/4 v4,0x0
    const/4 v5,0x2
    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V
    return-void
.end method

.method public static multiFields(Ljava/lang/Object;Lexplorer/WeekSession;Ljava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .locals 3
    check-cast p0, Landroidx/compose/runtime/Composer;
    const v0, 0x5185ac2
    invoke-interface {p0,v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V
    const/4 v0,1
    const/4 v1,0
    invoke-static {p2,v0,p3,p0,v1}, Lexplorer/YearKt;->access$Choices(Ljava/util/List;ILkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
    invoke-static {p1,p4,p0,v1}, Lexplorer/YearKt;->access$WorkoutBlocks(Lexplorer/WeekSession;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
    const-string v0,"NOTES"
    invoke-virtual {p1}, Lexplorer/WeekSession;->getNote()Ljava/lang/String;
    move-result-object v2
    invoke-static {v0,v2,p5,p0,v1}, Lexplorer/YearKt;->access$GoalField(Ljava/lang/String;Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V
    invoke-interface {p0}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V
    return-void
.end method

.method public static acceptsWorkout(ILjava/lang/String;Ljava/lang/String;)Z
    .locals 1
    invoke-static {p0,p1,p2}, Lexplorer/YearKt;->access$matchesWeek(ILjava/lang/String;Ljava/lang/String;)Z
    move-result v0
    return v0
.end method

.method public static dayPanel(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;)V
    .locals 6
    check-cast p0,Landroidx/compose/ui/Modifier;
    check-cast p1,Landroidx/compose/runtime/Composer;
    const v0,0x187ac01
    invoke-interface {p1,v0}, Landroidx/compose/runtime/Composer;->startReplaceGroup(I)V
    move-object v0,p2
    move-object v1,p0
    move-object v2,p3
    move-object v3,p1
    const/4 v4,0
    const/4 v5,0
    invoke-static/range {v0 .. v5}, Landroidx/compose/ui/viewinterop/AndroidView_androidKt;->AndroidView(Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;II)V
    invoke-static {p4,p1}, Lexplorer/TicketBridge;->closeCard(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;)V
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->endReplaceGroup()V
    return-void
.end method

.method public static openSession(Ljava/lang/Object;Ljava/time/LocalDate;Ljava/util/List;FFFF)V
    .locals 2
    check-cast p0,Lkotlin/jvm/functions/Function1;
    new-instance v0,Landroidx/compose/ui/geometry/Rect;
    invoke-direct {v0,p3,p4,p5,p6}, Landroidx/compose/ui/geometry/Rect;-><init>(FFFF)V
    new-instance v1,Lexplorer/WeeklyRecord;
    invoke-direct {v1,p1,p2,v0}, Lexplorer/WeeklyRecord;-><init>(Ljava/time/LocalDate;Ljava/util/List;Landroidx/compose/ui/geometry/Rect;)V
    invoke-interface {p0,v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    return-void
.end method

.method public static strengthView(Landroid/content/Context;Lkotlin/jvm/functions/Function2;)Landroid/view/View;
    .locals 1
    new-instance v0,Landroidx/compose/ui/platform/ComposeView;
    invoke-direct {v0,p0}, Landroidx/compose/ui/platform/ComposeView;-><init>(Landroid/content/Context;)V
    invoke-virtual {v0,p1}, Landroidx/compose/ui/platform/ComposeView;->setContent(Lkotlin/jvm/functions/Function2;)V
    return-object v0
.end method

.method public static drawSet(ILexplorer/Circuit;Ljava/lang/Object;)V
    .locals 6
    move v0,p0
    move-object v1,p1
    const-wide v2,0xff19171dL
    invoke-static {v2,v3}, Landroidx/compose/ui/graphics/ColorKt;->Color(J)J
    move-result-wide v2
    move-object v4,p2
    check-cast v4,Landroidx/compose/runtime/Composer;
    const/16 v5,0x180
    invoke-static/range {v0 .. v5}, Lexplorer/YearKt;->access$SetDetails-XO-JAsU(ILexplorer/Circuit;JLandroidx/compose/runtime/Composer;I)V
    return-void
.end method

.method public static intervalPill(Landroidx/compose/ui/Modifier;)Landroidx/compose/ui/Modifier;
    .locals 4
    const/high16 v1,0x40000000
    const/4 v2,0
    invoke-static {p0,v1,v2}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;
    move-result-object v0
    invoke-static {}, Landroidx/compose/foundation/shape/RoundedCornerShapeKt;->getCircleShape()Landroidx/compose/foundation/shape/RoundedCornerShape;
    move-result-object v3
    const-wide v1,0x40ffffff00000000L
    invoke-static {v0,v1,v2,v3}, Landroidx/compose/foundation/BackgroundKt;->background-bw27NRU(Landroidx/compose/ui/Modifier;JLandroidx/compose/ui/graphics/Shape;)Landroidx/compose/ui/Modifier;
    move-result-object v0
    const/high16 v1,0x41000000
    const/high16 v2,0x40c00000
    invoke-static {v0,v1,v2}, Landroidx/compose/foundation/layout/PaddingKt;->padding-VpY3zN4(Landroidx/compose/ui/Modifier;FF)Landroidx/compose/ui/Modifier;
    move-result-object v0
    return-object v0
.end method

.method public static openDayPlan(Ljava/lang/Object;I)V
    .locals 0
    check-cast p0,Landroidx/compose/runtime/MutableIntState;
    invoke-interface {p0,p1}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V
    return-void
.end method

.method public static dayRoute(Ljava/lang/Object;Ljava/time/LocalDate;Ljava/util/List;Lexplorer/Program;Lkotlin/jvm/functions/Function0;)Lkotlin/jvm/functions/Function0;
    .locals 1
    new-instance v0,Lexplorer/DayRoute;
    invoke-direct/range {v0 .. p4}, Lexplorer/DayRoute;-><init>(Ljava/lang/Object;Ljava/time/LocalDate;Ljava/util/List;Lexplorer/Program;Lkotlin/jvm/functions/Function0;)V
    return-object v0
.end method

.method public static daySlot(Landroidx/compose/runtime/MutableIntState;)V
    .locals 1
    invoke-interface {p0}, Landroidx/compose/runtime/IntState;->getIntValue()I
    move-result v0
    invoke-static {p0,v0}, Lexplorer/DayRoute;->state(Ljava/lang/Object;I)V
    return-void
.end method

.method public static editStandalone(Ljava/lang/Object;ILjava/time/LocalDate;Ljava/util/List;)V
    .locals 9
    check-cast p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;
    iget-object v0, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$view:Landroid/view/View;
    iget-object v1, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$detail:Lkotlin/jvm/functions/Function1;
    move-object v2, p2
    iget-object v8, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$draft$delegate:Landroidx/compose/runtime/MutableState;
    move-object v4,p3
    invoke-interface {v4, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lexplorer/WeekSession;
    const/4 v5, 0
    iget-object v6, p0, Lexplorer/YearKt$WeeklyPlan$4$1$2;->$save:Lkotlin/jvm/functions/Function1;
    move v7, p1
    invoke-static/range {v0 .. v8}, Lexplorer/YearKt$WeeklyPlan$4$1$2;->access$invoke$lambda$96$lambda$95$lambda$94$showEditor(Landroid/view/View;Lkotlin/jvm/functions/Function1;Ljava/time/LocalDate;Lexplorer/WeekSession;Ljava/util/List;ZLkotlin/jvm/functions/Function1;ILandroidx/compose/runtime/MutableState;)V
    return-void
.end method

.method public static dayColor(I)I
    .locals 3
    invoke-static {}, Lexplorer/YearKt;->access$getPosterPaper$p()Ljava/util/List;
    move-result-object v0
    invoke-interface {v0,p0}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0,Landroidx/compose/ui/graphics/Color;
    invoke-virtual {v0}, Landroidx/compose/ui/graphics/Color;->unbox-impl()J
    move-result-wide v0
    const/16 v2,32
    ushr-long/2addr v0,v2
    long-to-int v2,v0
    return v2
.end method

.method public static drawDay(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    check-cast p1,Landroidx/compose/runtime/State;
    check-cast p2,Landroidx/compose/runtime/Composer;
    const/4 v0,0
    invoke-static {p0,p1,p2,v0}, Lexplorer/YearKt;->access$PosterWord(ILandroidx/compose/runtime/State;Landroidx/compose/runtime/Composer;I)V
    return-void
.end method
