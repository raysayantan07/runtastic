package explorer;

import android.content.Context;
import androidx.compose.foundation.CanvasKt;
import androidx.compose.foundation.ClickableKt;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.RowKt;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.RowScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.shape.RoundedCornerShapeKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.DisposableEffectResult;
import androidx.compose.runtime.DisposableEffectScope;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.draw.ClipKt;
import androidx.compose.ui.geometry.Offset;
import androidx.compose.ui.graphics.AndroidPath_androidKt;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.ColorFilter;
import androidx.compose.ui.graphics.ColorKt;
import androidx.compose.ui.graphics.Path;
import androidx.compose.ui.graphics.PathEffect;
import androidx.compose.ui.graphics.StrokeCap;
import androidx.compose.ui.graphics.StrokeJoin;
import androidx.compose.ui.graphics.drawscope.DrawScope;
import androidx.compose.ui.graphics.drawscope.DrawStyle;
import androidx.compose.ui.graphics.drawscope.Stroke;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.compose.ui.semantics.CustomAccessibilityAction;
import androidx.compose.ui.semantics.Role;
import androidx.compose.ui.semantics.SemanticsModifierKt;
import androidx.compose.ui.semantics.SemanticsPropertiesKt;
import androidx.compose.ui.semantics.SemanticsPropertyReceiver;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.viewinterop.AndroidView_androidKt;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleEventObserver;
import androidx.lifecycle.LifecycleObserver;
import androidx.lifecycle.LifecycleOwner;
import androidx.lifecycle.compose.LocalLifecycleOwnerKt;
import explorer.RunnerHomeKt;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: RunnerHome.kt */
@Metadata(d1 = {"\u0000\u0018\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\u001a\u001b\u0010\u0004\u001a\u00020\u00052\f\u0010\u0006\u001a\b\u0012\u0004\u0012\u00020\u00050\u0007H\u0007¢\u0006\u0002\u0010\b\u001a\u001d\u0010\t\u001a\u00020\u00052\u000e\u0010\n\u001a\n\u0012\u0004\u0012\u00020\u0005\u0018\u00010\u0007H\u0003¢\u0006\u0002\u0010\b\"\u0010\u0010\u0000\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\u0003\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002¨\u0006\u000b"}, d2 = {"paper", "Landroidx/compose/ui/graphics/Color;", "J", "pen", "RunnerHome", "", "onSettings", "Lkotlin/Function0;", "(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "RoundControl", "action", "app_debug"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class RunnerHomeKt {
    private static final long paper = ColorKt.Color(4292798159L);
    private static final long pen = ColorKt.Color(4280821288L);

    /* compiled from: RunnerHome.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[Lifecycle.Event.values().length];
            try {
                iArr[Lifecycle.Event.ON_RESUME.ordinal()] = 1;
            } catch (NoSuchFieldError e) {
            }
            try {
                iArr[Lifecycle.Event.ON_PAUSE.ordinal()] = 2;
            } catch (NoSuchFieldError e2) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit RoundControl$lambda$10(Function0 function0, int i, Composer composer, int i2) {
        RoundControl(function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit RunnerHome$lambda$5(Function0 function0, int i, Composer composer, int i2) {
        RunnerHome(function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    public static final void RunnerHome(final Function0<Unit> function0, Composer $composer, final int $changed) {
        Intrinsics.checkNotNullParameter(function0, "onSettings");
        Composer $composer2 = $composer.startRestartGroup(-1601680809);
        ComposerKt.sourceInformation($composer2, "C(RunnerHome)38@1381L7,39@1404L41,40@1486L7,41@1542L364,41@1508L398,52@1927L1067,52@1911L1083:RunnerHome.kt#vwezlt");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changedInstance(function0) ? 4 : 2;
        }
        if (($dirty & 3) != 2 || !$composer2.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1601680809, $dirty, -1, "explorer.RunnerHome (RunnerHome.kt:37)");
            }
            CompositionLocal localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart($composer2, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = $composer2.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            Context context = (Context) objConsume;
            $composer2.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer2, "CC(remember):RunnerHome.kt#9igjgp");
            boolean zChanged = $composer2.changed(context);
            Object objRememberedValue = $composer2.rememberedValue();
            if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                IslandView islandView = new IslandView(context);
                FlowKt.bindIsland(islandView);
                $composer2.updateRememberedValue(islandView);
                objRememberedValue = islandView;
            }
            final IslandView view = (IslandView) objRememberedValue;
            $composer2.endReplaceGroup();
            CompositionLocal localLifecycleOwner = LocalLifecycleOwnerKt.getLocalLifecycleOwner();
            ComposerKt.sourceInformationMarkerStart($composer2, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume2 = $composer2.consume(localLifecycleOwner);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            final Lifecycle lifecycle = ((LifecycleOwner) objConsume2).getLifecycle();
            $composer2.startReplaceGroup(-1633490746);
            ComposerKt.sourceInformation($composer2, "CC(remember):RunnerHome.kt#9igjgp");
            boolean zChangedInstance = $composer2.changedInstance(view) | $composer2.changedInstance(lifecycle);
            Object objRememberedValue2 = $composer2.rememberedValue();
            if (zChangedInstance || objRememberedValue2 == Composer.Companion.getEmpty()) {
                Object obj = new Function1() { // from class: explorer.RunnerHomeKt$$ExternalSyntheticLambda1
                    public final Object invoke(Object obj2) {
                        return RunnerHomeKt.RunnerHome$lambda$4$lambda$3(lifecycle, view, (DisposableEffectScope) obj2);
                    }
                };
                $composer2.updateRememberedValue(obj);
                objRememberedValue2 = obj;
            }
            $composer2.endReplaceGroup();
            EffectsKt.DisposableEffect(view, lifecycle, (Function1) objRememberedValue2, $composer2, 0);
            FlowKt.switchHome(paper, ComposableLambdaKt.rememberComposableLambda(181673431, true, new AnonymousClass2(view, function0), $composer2, 54), $composer2, 54);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            $composer2.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.RunnerHomeKt$$ExternalSyntheticLambda2
                public final Object invoke(Object obj2, Object obj3) {
                    return RunnerHomeKt.RunnerHome$lambda$5(function0, $changed, (Composer) obj2, ((Integer) obj3).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final DisposableEffectResult RunnerHome$lambda$4$lambda$3(final Lifecycle $lifecycle, final IslandView $view, DisposableEffectScope $this$DisposableEffect) {
        Intrinsics.checkNotNullParameter($this$DisposableEffect, "$this$DisposableEffect");
        final LifecycleObserver lifecycleObserver = new LifecycleEventObserver() { // from class: explorer.RunnerHomeKt$$ExternalSyntheticLambda0
            public final void onStateChanged(LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
                RunnerHomeKt.RunnerHome$lambda$4$lambda$3$lambda$1($view, lifecycleOwner, event);
            }
        };
        $lifecycle.addObserver(lifecycleObserver);
        return new DisposableEffectResult() { // from class: explorer.RunnerHomeKt$RunnerHome$lambda$4$lambda$3$$inlined$onDispose$1
            public void dispose() {
                $lifecycle.removeObserver(lifecycleObserver);
            }
        };
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RunnerHome$lambda$4$lambda$3$lambda$1(IslandView $view, LifecycleOwner lifecycleOwner, Lifecycle.Event event) {
        Intrinsics.checkNotNullParameter(lifecycleOwner, "<unused var>");
        Intrinsics.checkNotNullParameter(event, "event");
        switch (WhenMappings.$EnumSwitchMapping$0[event.ordinal()]) {
            case 1:
                $view.onResume();
                break;
            case 2:
                $view.onPause();
                break;
        }
    }

    /* compiled from: RunnerHome.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.RunnerHomeKt$RunnerHome$2, reason: invalid class name */
    static final class AnonymousClass2 implements Function4<Float, Float, Composer, Integer, Unit> {
        final /* synthetic */ Function0<Unit> $onSettings;
        final /* synthetic */ IslandView $view;

        AnonymousClass2(IslandView islandView, Function0<Unit> function0) {
            this.$view = islandView;
            this.$onSettings = function0;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3, Object p4) {
            invoke(((Number) p1).floatValue(), ((Number) p2).floatValue(), (Composer) p3, ((Number) p4).intValue());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final IslandView invoke$lambda$5$lambda$4(IslandView $view, Context it) {
            Intrinsics.checkNotNullParameter(it, "it");
            return $view;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$7$lambda$6(float $fraction, float $covered, IslandView it) {
            Intrinsics.checkNotNullParameter(it, "it");
            it.plan($fraction, $covered);
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$3$lambda$2(final IslandView $view, SemanticsPropertyReceiver $this$semantics) {
            Intrinsics.checkNotNullParameter($this$semantics, "$this$semantics");
            SemanticsPropertiesKt.setContentDescription($this$semantics, "Sasquatch hovering over a grassy island. Drag to rotate.");
            SemanticsPropertiesKt.setCustomActions($this$semantics, CollectionsKt.listOf(new CustomAccessibilityAction[]{new CustomAccessibilityAction("Turn left", new Function0() { // from class: explorer.RunnerHomeKt$RunnerHome$2$$ExternalSyntheticLambda3
                public final Object invoke() {
                    return Boolean.valueOf(RunnerHomeKt.AnonymousClass2.invoke$lambda$3$lambda$2$lambda$0($view));
                }
            }), new CustomAccessibilityAction("Turn right", new Function0() { // from class: explorer.RunnerHomeKt$RunnerHome$2$$ExternalSyntheticLambda4
                public final Object invoke() {
                    return Boolean.valueOf(RunnerHomeKt.AnonymousClass2.invoke$lambda$3$lambda$2$lambda$1($view));
                }
            })}));
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean invoke$lambda$3$lambda$2$lambda$0(IslandView $view) {
            $view.turn(-0.52d);
            return true;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final boolean invoke$lambda$3$lambda$2$lambda$1(IslandView $view) {
            $view.turn(0.52d);
            return true;
        }

        public final void invoke(final float fraction, final float covered, Composer $composer, int $changed) {
            Function0 function0;
            ComposerKt.sourceInformation($composer, "CP(1)57@2128L583,54@1993L8,55@2024L30,53@1958L764,72@2731L257:RunnerHome.kt#vwezlt");
            int $dirty = $changed;
            if (($changed & 6) == 0) {
                $dirty |= $composer.changed(fraction) ? 4 : 2;
            }
            if (($changed & 48) == 0) {
                $dirty |= $composer.changed(covered) ? 32 : 16;
            }
            int $dirty2 = $dirty;
            if (($dirty2 & 147) == 146 && $composer.getSkipping()) {
                $composer.skipToGroupEnd();
                return;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(181673431, $dirty2, -1, "explorer.RunnerHome.<anonymous> (RunnerHome.kt:53)");
            }
            Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
            $composer.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer, "CC(remember):RunnerHome.kt#9igjgp");
            boolean zChangedInstance = $composer.changedInstance(this.$view);
            final IslandView islandView = this.$view;
            Object objRememberedValue = $composer.rememberedValue();
            if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                Object obj = new Function1() { // from class: explorer.RunnerHomeKt$RunnerHome$2$$ExternalSyntheticLambda0
                    public final Object invoke(Object obj2) {
                        return RunnerHomeKt.AnonymousClass2.invoke$lambda$3$lambda$2(islandView, (SemanticsPropertyReceiver) obj2);
                    }
                };
                $composer.updateRememberedValue(obj);
                objRememberedValue = obj;
            }
            $composer.endReplaceGroup();
            Modifier modifierSemantics$default = SemanticsModifierKt.semantics$default(modifierFillMaxSize$default, false, (Function1) objRememberedValue, 1, (Object) null);
            $composer.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer, "CC(remember):RunnerHome.kt#9igjgp");
            boolean zChangedInstance2 = $composer.changedInstance(this.$view);
            final IslandView islandView2 = this.$view;
            Object objRememberedValue2 = $composer.rememberedValue();
            if (zChangedInstance2 || objRememberedValue2 == Composer.Companion.getEmpty()) {
                Object obj2 = new Function1() { // from class: explorer.RunnerHomeKt$RunnerHome$2$$ExternalSyntheticLambda1
                    public final Object invoke(Object obj3) {
                        return RunnerHomeKt.AnonymousClass2.invoke$lambda$5$lambda$4(islandView2, (Context) obj3);
                    }
                };
                $composer.updateRememberedValue(obj2);
                objRememberedValue2 = obj2;
            }
            Function1 function1 = (Function1) objRememberedValue2;
            $composer.endReplaceGroup();
            $composer.startReplaceGroup(-1633490746);
            ComposerKt.sourceInformation($composer, "CC(remember):RunnerHome.kt#9igjgp");
            boolean z = (($dirty2 & 14) == 4) | (($dirty2 & 112) == 32);
            Object objRememberedValue3 = $composer.rememberedValue();
            if (z || objRememberedValue3 == Composer.Companion.getEmpty()) {
                Object obj3 = new Function1() { // from class: explorer.RunnerHomeKt$RunnerHome$2$$ExternalSyntheticLambda2
                    public final Object invoke(Object obj4) {
                        return RunnerHomeKt.AnonymousClass2.invoke$lambda$7$lambda$6(fraction, covered, (IslandView) obj4);
                    }
                };
                $composer.updateRememberedValue(obj3);
                objRememberedValue3 = obj3;
            }
            $composer.endReplaceGroup();
            AndroidView_androidKt.AndroidView(function1, modifierSemantics$default, (Function1) objRememberedValue3, $composer, 0, 0);
            Modifier modifier = PaddingKt.padding-VpY3zN4(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(18), Dp.constructor-impl(12));
            Arrangement.Horizontal spaceBetween = Arrangement.INSTANCE.getSpaceBetween();
            Function0<Unit> function02 = this.$onSettings;
            ComposerKt.sourceInformationMarkerStart($composer, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(spaceBetween, Alignment.Companion.getTop(), $composer, ((54 >> 3) & 14) | ((54 >> 3) & 112));
            ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
            CompositionLocalMap currentCompositionLocalMap = $composer.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier($composer, modifier);
            Function0 constructor = ComposeUiNode.Companion.getConstructor();
            int i = ((((54 << 3) & 112) << 6) & 896) | 6;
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
            Updater.set-impl(composer, measurePolicyRowMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl(composer, currentCompositionLocalMap, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 setCompositeKeyHash = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if (composer.getInserting() || !Intrinsics.areEqual(composer.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composer.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
            int i2 = (i >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScope rowScope = RowScopeInstance.INSTANCE;
            int i3 = ((54 >> 6) & 112) | 6;
            ComposerKt.sourceInformationMarkerStart($composer, 418383385, "C78@2923L24,79@2960L18:RunnerHome.kt#vwezlt");
            RunnerHomeKt.RoundControl(function02, $composer, 0);
            FlowKt.themeSwitch(null, $composer, 6);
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

    /* JADX INFO: Access modifiers changed from: private */
    public static final void RoundControl(final Function0<Unit> function0, Composer $composer, final int $changed) {
        Composer $composer2 = $composer.startRestartGroup(-61016553);
        ComposerKt.sourceInformation($composer2, "C(RoundControl)92@3333L184,97@3524L1254,88@3152L1626:RunnerHome.kt#vwezlt");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changedInstance(function0) ? 4 : 2;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 3) != 2 || !$composer2.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-61016553, $dirty2, -1, "explorer.RoundControl (RunnerHome.kt:85)");
            }
            final boolean gear = function0 != null;
            final long paint = gear ? pen : Color.copy-wmQWz5c$default(pen, 0.5f, 0.0f, 0.0f, 0.0f, 14, (Object) null);
            Modifier modifierClip = ClipKt.clip(SizeKt.size-3ABfNKs(Modifier.Companion, Dp.constructor-impl(48)), RoundedCornerShapeKt.getCircleShape());
            Modifier modifier = Modifier.Companion;
            if (function0 != null) {
                modifier = ClickableKt.clickable-XHw0xAI$default(modifier, false, (String) null, (Role) null, function0, 7, (Object) null);
            }
            Modifier modifierThen = modifierClip.then(modifier);
            $composer2.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer2, "CC(remember):RunnerHome.kt#9igjgp");
            boolean zChanged = $composer2.changed(gear);
            Object objRememberedValue = $composer2.rememberedValue();
            if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                Object obj = new Function1() { // from class: explorer.RunnerHomeKt$$ExternalSyntheticLambda3
                    public final Object invoke(Object obj2) {
                        return RunnerHomeKt.RoundControl$lambda$7$lambda$6(gear, (SemanticsPropertyReceiver) obj2);
                    }
                };
                $composer2.updateRememberedValue(obj);
                objRememberedValue = obj;
            }
            $composer2.endReplaceGroup();
            Modifier modifierSemantics$default = SemanticsModifierKt.semantics$default(modifierThen, false, (Function1) objRememberedValue, 1, (Object) null);
            $composer2.startReplaceGroup(-1633490746);
            ComposerKt.sourceInformation($composer2, "CC(remember):RunnerHome.kt#9igjgp");
            boolean zChanged2 = $composer2.changed(paint) | $composer2.changed(gear);
            Object objRememberedValue2 = $composer2.rememberedValue();
            if (zChanged2 || objRememberedValue2 == Composer.Companion.getEmpty()) {
                Object obj2 = new Function1() { // from class: explorer.RunnerHomeKt$$ExternalSyntheticLambda4
                    public final Object invoke(Object obj3) {
                        return RunnerHomeKt.RoundControl$lambda$9$lambda$8(paint, gear, (DrawScope) obj3);
                    }
                };
                $composer2.updateRememberedValue(obj2);
                objRememberedValue2 = obj2;
            }
            $composer2.endReplaceGroup();
            CanvasKt.Canvas(modifierSemantics$default, (Function1) objRememberedValue2, $composer2, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            $composer2.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.RunnerHomeKt$$ExternalSyntheticLambda5
                public final Object invoke(Object obj3, Object obj4) {
                    return RunnerHomeKt.RoundControl$lambda$10(function0, $changed, (Composer) obj3, ((Integer) obj4).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit RoundControl$lambda$7$lambda$6(boolean $gear, SemanticsPropertyReceiver $this$semantics) {
        Intrinsics.checkNotNullParameter($this$semantics, "$this$semantics");
        SemanticsPropertiesKt.setRole-kuIjeqM($this$semantics, Role.Companion.getButton-o7Vup1c());
        SemanticsPropertiesKt.setContentDescription($this$semantics, $gear ? "Settings, Samsung Health explorer" : "Theme");
        if (!$gear) {
            SemanticsPropertiesKt.disabled($this$semantics);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit RoundControl$lambda$9$lambda$8(long $paint, boolean $gear, DrawScope $this$Canvas) {
        DrawScope drawScope = $this$Canvas;
        Intrinsics.checkNotNullParameter(drawScope, "$this$Canvas");
        DrawScope.drawCircle-VaOC9Bg$default(drawScope, ColorKt.Color(4294966515L), drawScope.toPx-0680j_4(Dp.constructor-impl(21)), 0L, 0.0f, (DrawStyle) null, (ColorFilter) null, 0, 124, (Object) null);
        DrawScope.drawCircle-VaOC9Bg$default(drawScope, $paint, drawScope.toPx-0680j_4(Dp.constructor-impl(21)), 0L, 0.0f, new Stroke(drawScope.toPx-0680j_4(Dp.constructor-impl((float) 1.35d)), 0.0f, 0, 0, (PathEffect) null, 30, (DefaultConstructorMarker) null), (ColorFilter) null, 0, 108, (Object) null);
        float line = drawScope.toPx-0680j_4(Dp.constructor-impl((float) 1.8d));
        float f = 10.4f;
        Float fValueOf = Float.valueOf(10.4f);
        int i = 4;
        float f2 = 8.0f;
        Float fValueOf2 = Float.valueOf(8.0f);
        if ($gear) {
            Path p = AndroidPath_androidKt.Path();
            int i2 = 0;
            while (i2 < 8) {
                Pair[] pairArr = new Pair[5];
                long q = -4620693217682128896L;
                boolean z = false;
                pairArr[0] = TuplesKt.to(Double.valueOf(-0.5d), fValueOf2);
                pairArr[1] = TuplesKt.to(Double.valueOf(-0.26d), fValueOf2);
                pairArr[2] = TuplesKt.to(Double.valueOf(-0.17d), fValueOf);
                pairArr[3] = TuplesKt.to(Double.valueOf(0.17d), fValueOf);
                pairArr[i] = TuplesKt.to(Double.valueOf(0.26d), fValueOf2);
                for (Pair pair : CollectionsKt.listOf(pairArr)) {
                    double offset = ((Number) pair.component1()).doubleValue();
                    float r = ((Number) pair.component2()).floatValue();
                    long j = q;
                    long q2 = RoundControl$lambda$9$lambda$8$point(drawScope, ((i2 + offset) * 3.141592653589793d) / i, r);
                    if (i2 == 0) {
                        if (offset == j ? true : z) {
                            p.moveTo(Float.intBitsToFloat((int) (q2 >> 32)), Float.intBitsToFloat((int) (q2 & 4294967295L)));
                            q = j;
                            i = 4;
                        }
                    }
                    Path p2 = p;
                    p2.lineTo(Float.intBitsToFloat((int) (q2 >> 32)), Float.intBitsToFloat((int) (q2 & 4294967295L)));
                    drawScope = $this$Canvas;
                    p = p2;
                    q = j;
                    fValueOf = fValueOf;
                    z = false;
                    i = 4;
                }
                i2++;
                drawScope = $this$Canvas;
                fValueOf = fValueOf;
                i = 4;
            }
            Path p3 = p;
            p3.close();
            DrawScope.drawPath-LG529CI$default($this$Canvas, p3, $paint, 0.0f, new Stroke(line, 0.0f, 0, StrokeJoin.Companion.getRound-LxFBmk8(), (PathEffect) null, 22, (DefaultConstructorMarker) null), (ColorFilter) null, 0, 52, (Object) null);
            DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, $paint, $this$Canvas.toPx-0680j_4(Dp.constructor-impl((float) 3.25d)), 0L, 0.0f, new Stroke(line, 0.0f, 0, 0, (PathEffect) null, 30, (DefaultConstructorMarker) null), (ColorFilter) null, 0, 108, (Object) null);
        } else {
            float line2 = line;
            DrawScope.drawCircle-VaOC9Bg$default(drawScope, $paint, drawScope.toPx-0680j_4(Dp.constructor-impl(5)), 0L, 0.0f, new Stroke(line2, 0.0f, 0, 0, (PathEffect) null, 30, (DefaultConstructorMarker) null), (ColorFilter) null, 0, 108, (Object) null);
            int i3 = 0;
            while (i3 < 8) {
                double d = 4;
                float line3 = line2;
                DrawScope.drawLine-NGM6Ib0$default(drawScope, $paint, RoundControl$lambda$9$lambda$8$point(drawScope, (i3 * 3.141592653589793d) / d, f2), RoundControl$lambda$9$lambda$8$point(drawScope, (i3 * 3.141592653589793d) / d, f), line3, StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
                i3++;
                drawScope = $this$Canvas;
                line2 = line3;
                f = f;
                f2 = f2;
            }
        }
        return Unit.INSTANCE;
    }

    private static final long RoundControl$lambda$9$lambda$8$point(DrawScope $this_Canvas, double i, float r) {
        long j = $this_Canvas.getCenter-F1C5BW0();
        float fCos = (float) Math.cos(i);
        float fSin = (float) Math.sin(i);
        return Offset.plus-MK-Hz9U(j, Offset.times-tuRUvjQ(Offset.constructor-impl((Float.floatToRawIntBits(fCos) << 32) | (4294967295L & Float.floatToRawIntBits(fSin))), $this_Canvas.toPx-0680j_4(Dp.constructor-impl(r))));
    }
}
