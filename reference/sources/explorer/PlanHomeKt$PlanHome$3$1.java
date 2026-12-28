package explorer;

import androidx.compose.foundation.BackgroundKt;
import androidx.compose.foundation.gestures.DraggableKt;
import androidx.compose.foundation.gestures.DraggableState;
import androidx.compose.foundation.gestures.Orientation;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScope;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.BoxWithConstraintsScope;
import androidx.compose.foundation.layout.ColumnKt;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.ColumnScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.shape.GenericShape;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.Updater;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.draw.ClipKt;
import androidx.compose.ui.geometry.Size;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.GraphicsLayerModifierKt;
import androidx.compose.ui.graphics.GraphicsLayerScope;
import androidx.compose.ui.graphics.Path;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.CompositionLocalsKt;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.unit.LayoutDirection;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.comparisons.ComparisonsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* compiled from: PlanHome.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PlanHome$3$1 implements Function3<BoxWithConstraintsScope, Composer, Integer, Unit> {
    final /* synthetic */ MutableState<Boolean> $expanded$delegate;
    final /* synthetic */ MutableFloatState $fraction$delegate;
    final /* synthetic */ MutableState<Job> $motion$delegate;
    final /* synthetic */ PreviewState $previews;
    final /* synthetic */ Function4<Float, Float, Composer, Integer, Unit> $scene;
    final /* synthetic */ CoroutineScope $scope;

    /* JADX WARN: Multi-variable type inference failed */
    PlanHomeKt$PlanHome$3$1(MutableState<Boolean> mutableState, CoroutineScope coroutineScope, MutableFloatState mutableFloatState, Function4<? super Float, ? super Float, ? super Composer, ? super Integer, Unit> function4, MutableState<Job> mutableState2, PreviewState previewState) {
        this.$expanded$delegate = mutableState;
        this.$scope = coroutineScope;
        this.$fraction$delegate = mutableFloatState;
        this.$scene = function4;
        this.$motion$delegate = mutableState2;
        this.$previews = previewState;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
        invoke((BoxWithConstraintsScope) p1, (Composer) p2, ((Number) p3).intValue());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$2$lambda$1(float $travel, MutableFloatState $fraction$delegate, float it) {
        $fraction$delegate.setFloatValue(RangesKt.coerceIn(PlanHomeKt.PlanHome_Iv8Zu3U$lambda$5($fraction$delegate) - (it / $travel), 0.0f, 1.0f));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$4$lambda$3(Path $this$GenericShape, Size size, LayoutDirection layoutDirection) {
        Intrinsics.checkNotNullParameter($this$GenericShape, "$this$GenericShape");
        Intrinsics.checkNotNullParameter(layoutDirection, "<unused var>");
        float w = Float.intBitsToFloat((int) (size.unbox-impl() >> 32));
        float h = Math.min(w * 0.065f, Float.intBitsToFloat((int) (size.unbox-impl() & 4294967295L)) * 0.065f);
        float rise = h * 0.57f;
        float slope = rise / (w - (2 * h));
        float k = h * 0.552285f;
        $this$GenericShape.moveTo(0.0f, rise + h);
        $this$GenericShape.cubicTo(0.0f, (rise + h) - k, h - k, rise + (k * slope), h, rise);
        $this$GenericShape.lineTo(w - h, 0.0f);
        $this$GenericShape.cubicTo((w - h) + k, (-k) * slope, w, h - k, w, h);
        $this$GenericShape.lineTo(w, Float.intBitsToFloat((int) (size.unbox-impl() & 4294967295L)));
        $this$GenericShape.lineTo(0.0f, Float.intBitsToFloat((int) (size.unbox-impl() & 4294967295L)));
        $this$GenericShape.close();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$7$lambda$6(float $sheet, float $shown, MutableFloatState $fraction$delegate, GraphicsLayerScope $this$graphicsLayer) {
        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
        $this$graphicsLayer.setTranslationY($this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl($sheet - $shown)));
        $this$graphicsLayer.setScaleX((PlanHomeKt.PlanHome_Iv8Zu3U$lambda$5($fraction$delegate) * 0.12f) + 0.88f);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$14$lambda$13$lambda$12(MutableState $expanded$delegate, CoroutineScope $scope, MutableState $motion$delegate, MutableFloatState $fraction$delegate) {
        PlanHomeKt.PlanHome_Iv8Zu3U$settle($scope, $motion$delegate, $expanded$delegate, $fraction$delegate, !PlanHomeKt.PlanHome_Iv8Zu3U$lambda$2($expanded$delegate));
        return Unit.INSTANCE;
    }

    public final void invoke(BoxWithConstraintsScope $this$BoxWithConstraints, Composer $composer, int $changed) {
        float height;
        Function0 function0;
        boolean z;
        float f;
        Intrinsics.checkNotNullParameter($this$BoxWithConstraints, "$this$BoxWithConstraints");
        ComposerKt.sourceInformation($composer, "C79@3183L7,81@3314L49,81@3291L72,82@3386L578,95@3977L88,99@4184L119,103@4405L20,104@4461L84,98@4078L592:PlanHome.kt#vwezlt");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer.changed($this$BoxWithConstraints) ? 4 : 2;
        }
        if (($dirty & 19) == 18 && $composer.getSkipping()) {
            $composer.skipToGroupEnd();
            return;
        }
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(1861499509, $dirty, -1, "explorer.PlanHome.<anonymous>.<anonymous> (PlanHome.kt:75)");
        }
        float height2 = $this$BoxWithConstraints.getMaxHeight-D9Ej5fM();
        final float f2 = Dp.constructor-impl(height2 * 0.65f);
        float peek = ComparisonsKt.minOf(Dp.box-impl(Dp.constructor-impl(68)), Dp.box-impl(Dp.constructor-impl(f2 * 0.4f))).unbox-impl();
        float delta = Dp.constructor-impl(f2 - peek);
        CompositionLocal localDensity = CompositionLocalsKt.getLocalDensity();
        ComposerKt.sourceInformationMarkerStart($composer, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
        Object objConsume = $composer.consume(localDensity);
        ComposerKt.sourceInformationMarkerEnd($composer);
        final float travel = RangesKt.coerceAtLeast(((Density) objConsume).toPx-0680j_4(delta), 1.0f);
        final float f3 = Dp.constructor-impl(peek + Dp.constructor-impl(delta * PlanHomeKt.PlanHome_Iv8Zu3U$lambda$5(this.$fraction$delegate)));
        $composer.startReplaceGroup(-1633490746);
        ComposerKt.sourceInformation($composer, "CC(remember):PlanHome.kt#9igjgp");
        boolean zChanged = $composer.changed(travel);
        final MutableFloatState mutableFloatState = this.$fraction$delegate;
        Object objRememberedValue = $composer.rememberedValue();
        if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
            Object obj = new Function1() { // from class: explorer.PlanHomeKt$PlanHome$3$1$$ExternalSyntheticLambda0
                public final Object invoke(Object obj2) {
                    return PlanHomeKt$PlanHome$3$1.invoke$lambda$2$lambda$1(travel, mutableFloatState, ((Float) obj2).floatValue());
                }
            };
            $composer.updateRememberedValue(obj);
            objRememberedValue = obj;
        }
        $composer.endReplaceGroup();
        DraggableState drag = DraggableKt.rememberDraggableState((Function1) objRememberedValue, $composer, 0);
        $composer.startReplaceGroup(1849434622);
        ComposerKt.sourceInformation($composer, "CC(remember):PlanHome.kt#9igjgp");
        Object objRememberedValue2 = $composer.rememberedValue();
        if (objRememberedValue2 == Composer.Companion.getEmpty()) {
            height = height2;
            Object genericShape = new GenericShape(new Function3() { // from class: explorer.PlanHomeKt$PlanHome$3$1$$ExternalSyntheticLambda1
                public final Object invoke(Object obj2, Object obj3, Object obj4) {
                    return PlanHomeKt$PlanHome$3$1.invoke$lambda$4$lambda$3((Path) obj2, (Size) obj3, (LayoutDirection) obj4);
                }
            });
            $composer.updateRememberedValue(genericShape);
            objRememberedValue2 = genericShape;
        } else {
            height = height2;
        }
        Shape shape = (GenericShape) objRememberedValue2;
        $composer.endReplaceGroup();
        Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
        Function4<Float, Float, Composer, Integer, Unit> function4 = this.$scene;
        MutableFloatState mutableFloatState2 = this.$fraction$delegate;
        ComposerKt.sourceInformationMarkerStart($composer, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
        MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.Companion.getTopStart(), false);
        ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
        int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
        CompositionLocalMap currentCompositionLocalMap = $composer.getCurrentCompositionLocalMap();
        Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier($composer, modifierFillMaxSize$default);
        Function0 constructor = ComposeUiNode.Companion.getConstructor();
        int i = ((((6 << 3) & 112) << 6) & 896) | 6;
        ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
        if (!($composer.getApplier() instanceof Applier)) {
            ComposablesKt.invalidApplier();
        }
        $composer.startReusableNode();
        if ($composer.getInserting()) {
            function0 = constructor;
            $composer.createNode(function0);
        } else {
            function0 = constructor;
            $composer.useNode();
        }
        Composer composer = Updater.constructor-impl($composer);
        Updater.set-impl(composer, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
        Updater.set-impl(composer, currentCompositionLocalMap, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
        Function2 setCompositeKeyHash = ComposeUiNode.Companion.getSetCompositeKeyHash();
        if (composer.getInserting() || !Intrinsics.areEqual(composer.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
            composer.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
            composer.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
        }
        Updater.set-impl(composer, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
        int i2 = (i >> 6) & 14;
        ComposerKt.sourceInformationMarkerStart($composer, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
        BoxScope boxScope = BoxScopeInstance.INSTANCE;
        int i3 = ((6 >> 6) & 112) | 6;
        ComposerKt.sourceInformationMarkerStart($composer, -772660404, "C96@4023L28:PlanHome.kt#vwezlt");
        function4.invoke(Float.valueOf(PlanHomeKt.PlanHome_Iv8Zu3U$lambda$5(mutableFloatState2)), Float.valueOf(f3 / height), $composer, 0);
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        $composer.endNode();
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        Modifier modifier = SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default($this$BoxWithConstraints.align(Modifier.Companion, Alignment.Companion.getBottomCenter()), 0.0f, 1, (Object) null), f2);
        $composer.startReplaceGroup(-1746271574);
        ComposerKt.sourceInformation($composer, "CC(remember):PlanHome.kt#9igjgp");
        boolean zChanged2 = $composer.changed(f2) | $composer.changed(f3);
        final MutableFloatState mutableFloatState3 = this.$fraction$delegate;
        Object objRememberedValue3 = $composer.rememberedValue();
        if (zChanged2 || objRememberedValue3 == Composer.Companion.getEmpty()) {
            Object obj2 = new Function1() { // from class: explorer.PlanHomeKt$PlanHome$3$1$$ExternalSyntheticLambda2
                public final Object invoke(Object obj3) {
                    return PlanHomeKt$PlanHome$3$1.invoke$lambda$7$lambda$6(f2, f3, mutableFloatState3, (GraphicsLayerScope) obj3);
                }
            };
            $composer.updateRememberedValue(obj2);
            objRememberedValue3 = obj2;
        }
        $composer.endReplaceGroup();
        Modifier modifier2 = BackgroundKt.background-bw27NRU$default(ClipKt.clip(GraphicsLayerModifierKt.graphicsLayer(modifier, (Function1) objRememberedValue3), shape), Color.Companion.getWhite-0d7_KjU(), (Shape) null, 2, (Object) null);
        Orientation orientation = Orientation.Vertical;
        $composer.startReplaceGroup(5004770);
        ComposerKt.sourceInformation($composer, "CC(remember):PlanHome.kt#9igjgp");
        MutableState<Job> mutableState = this.$motion$delegate;
        Object objRememberedValue4 = $composer.rememberedValue();
        if (objRememberedValue4 == Composer.Companion.getEmpty()) {
            Object obj3 = (Function3) new PlanHomeKt$PlanHome$3$1$3$1(mutableState, null);
            $composer.updateRememberedValue(obj3);
            objRememberedValue4 = obj3;
        }
        Function3 function3 = (Function3) objRememberedValue4;
        $composer.endReplaceGroup();
        $composer.startReplaceGroup(-1224400529);
        ComposerKt.sourceInformation($composer, "CC(remember):PlanHome.kt#9igjgp");
        boolean zChanged3 = $composer.changed(this.$expanded$delegate) | $composer.changedInstance(this.$scope) | $composer.changed(travel);
        MutableFloatState mutableFloatState4 = this.$fraction$delegate;
        CoroutineScope coroutineScope = this.$scope;
        MutableState<Job> mutableState2 = this.$motion$delegate;
        MutableState<Boolean> mutableState3 = this.$expanded$delegate;
        Object objRememberedValue5 = $composer.rememberedValue();
        if (zChanged3 || objRememberedValue5 == Composer.Companion.getEmpty()) {
            z = true;
            f = 0.0f;
            objRememberedValue5 = (Function3) new PlanHomeKt$PlanHome$3$1$4$1(travel, mutableFloatState4, coroutineScope, mutableState2, mutableState3, null);
            $composer.updateRememberedValue(objRememberedValue5);
        } else {
            z = true;
            f = 0.0f;
        }
        $composer.endReplaceGroup();
        Modifier modifierDraggable$default = DraggableKt.draggable$default(modifier2, drag, orientation, false, (MutableInteractionSource) null, false, function3, (Function3) objRememberedValue5, false, 156, (Object) null);
        PreviewState previewState = this.$previews;
        final MutableState<Boolean> mutableState4 = this.$expanded$delegate;
        final CoroutineScope coroutineScope2 = this.$scope;
        final MutableFloatState mutableFloatState5 = this.$fraction$delegate;
        final MutableState<Job> mutableState5 = this.$motion$delegate;
        ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
        MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.Companion.getStart(), $composer, ((0 >> 3) & 14) | ((0 >> 3) & 112));
        ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
        int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
        CompositionLocalMap currentCompositionLocalMap2 = $composer.getCurrentCompositionLocalMap();
        Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier($composer, modifierDraggable$default);
        Function0 constructor2 = ComposeUiNode.Companion.getConstructor();
        int i4 = ((((0 << 3) & 112) << 6) & 896) | 6;
        ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
        if (!($composer.getApplier() instanceof Applier)) {
            ComposablesKt.invalidApplier();
        }
        $composer.startReusableNode();
        if ($composer.getInserting()) {
            $composer.createNode(constructor2);
        } else {
            $composer.useNode();
        }
        Composer composer2 = Updater.constructor-impl($composer);
        Updater.set-impl(composer2, measurePolicyColumnMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
        Updater.set-impl(composer2, currentCompositionLocalMap2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
        Function2 setCompositeKeyHash2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
        if (composer2.getInserting() || !Intrinsics.areEqual(composer2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
            composer2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
            composer2.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
        }
        Updater.set-impl(composer2, modifierMaterializeModifier2, ComposeUiNode.Companion.getSetModifier());
        int i5 = (i4 >> 6) & 14;
        ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
        ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
        int i6 = ((0 >> 6) & 112) | 6;
        ComposerKt.sourceInformationMarkerStart($composer, -325053749, "C106@4621L12,106@4635L21,106@4579L77:PlanHome.kt#vwezlt");
        boolean z2 = PlanHomeKt.PlanHome_Iv8Zu3U$lambda$5(mutableFloatState5) > f ? z : false;
        $composer.startReplaceGroup(5004770);
        ComposerKt.sourceInformation($composer, "CC(remember):PlanHome.kt#9igjgp");
        Object objRememberedValue6 = $composer.rememberedValue();
        if (objRememberedValue6 == Composer.Companion.getEmpty()) {
            objRememberedValue6 = new Function0() { // from class: explorer.PlanHomeKt$PlanHome$3$1$$ExternalSyntheticLambda3
                public final Object invoke() {
                    return Float.valueOf(PlanHomeKt.access$PlanHome_Iv8Zu3U$lambda$5(mutableFloatState5));
                }
            };
            $composer.updateRememberedValue(objRememberedValue6);
        }
        Function0 function02 = (Function0) objRememberedValue6;
        $composer.endReplaceGroup();
        $composer.startReplaceGroup(-1224400529);
        ComposerKt.sourceInformation($composer, "CC(remember):PlanHome.kt#9igjgp");
        boolean zChanged4 = $composer.changed(mutableState4) | $composer.changedInstance(coroutineScope2);
        Object objRememberedValue7 = $composer.rememberedValue();
        if (zChanged4 || objRememberedValue7 == Composer.Companion.getEmpty()) {
            objRememberedValue7 = new Function0() { // from class: explorer.PlanHomeKt$PlanHome$3$1$$ExternalSyntheticLambda4
                public final Object invoke() {
                    return PlanHomeKt$PlanHome$3$1.invoke$lambda$14$lambda$13$lambda$12(mutableState4, coroutineScope2, mutableState5, mutableFloatState5);
                }
            };
            $composer.updateRememberedValue(objRememberedValue7);
        }
        $composer.endReplaceGroup();
        PlanHomeKt.m62PlanCalendar942rkJo(previewState, z2, peek, function02, (Function0) objRememberedValue7, $composer, 3072);
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        $composer.endNode();
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
    }
}
