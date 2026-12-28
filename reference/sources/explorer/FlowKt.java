package explorer;

import androidx.compose.animation.core.AnimateAsStateKt;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.foundation.BackgroundKt;
import androidx.compose.foundation.BorderKt;
import androidx.compose.foundation.CanvasKt;
import androidx.compose.foundation.ClickableKt;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.shape.RoundedCornerShapeKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.draw.ClipKt;
import androidx.compose.ui.geometry.Offset;
import androidx.compose.ui.geometry.Size;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.ColorFilter;
import androidx.compose.ui.graphics.ColorKt;
import androidx.compose.ui.graphics.GraphicsLayerModifierKt;
import androidx.compose.ui.graphics.GraphicsLayerScope;
import androidx.compose.ui.graphics.PathEffect;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.graphics.StrokeCap;
import androidx.compose.ui.graphics.drawscope.DrawScope;
import androidx.compose.ui.graphics.drawscope.Stroke;
import androidx.compose.ui.semantics.Role;
import androidx.compose.ui.semantics.SemanticsModifierKt;
import androidx.compose.ui.semantics.SemanticsPropertiesKt;
import androidx.compose.ui.semantics.SemanticsPropertyReceiver;
import androidx.compose.ui.unit.Dp;
import java.lang.ref.WeakReference;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Flow.kt */
@Metadata(d1 = {"\u0000J\n\u0000\n\u0002\u0010\u000b\n\u0002\b\b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0007\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0004\u001a\u000e\u0010\f\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000b\u001a\u001d\u0010\u000f\u001a\u00020\r2\u000e\u0010\u0010\u001a\n\u0012\u0004\u0012\u00020\r\u0018\u00010\u0011H\u0007¢\u0006\u0002\u0010\u0012\u001a4\u0010\u0013\u001a\u00020\r2\u0006\u0010\u0014\u001a\u00020\u00152\u001d\u0010\u0016\u001a\u0019\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\u0018\u0012\u0004\u0012\u00020\r0\u0017¢\u0006\u0002\b\u0019H\u0007¢\u0006\u0002\u0010\u001a\u001a\u001b\u0010\u001b\u001a\u00020\r2\f\u0010\u001c\u001a\b\u0012\u0004\u0012\u00020\r0\u0011H\u0007¢\u0006\u0002\u0010\u0012\u001a\u0016\u0010\u001d\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u001e2\u0006\u0010 \u001a\u00020!\u001a\u000e\u0010\"\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u001e\u001a\u000e\u0010#\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u001e\u001a\u000e\u0010$\u001a\u00020\u001e2\u0006\u0010\u001f\u001a\u00020\u001e\"+\u0010\u0002\u001a\u00020\u00012\u0006\u0010\u0000\u001a\u00020\u00018B@BX\u0082\u008e\u0002¢\u0006\u0012\n\u0004\b\u0007\u0010\b\u001a\u0004\b\u0003\u0010\u0004\"\u0004\b\u0005\u0010\u0006\"\u0014\u0010\t\u001a\b\u0012\u0004\u0012\u00020\u000b0\nX\u0082\u000e¢\u0006\u0002\n\u0000²\u0006\n\u0010%\u001a\u00020\u0018X\u008a\u0084\u0002"}, d2 = {"<set-?>", "", "flowing", "getFlowing", "()Z", "setFlowing", "(Z)V", "flowing$delegate", "Landroidx/compose/runtime/MutableState;", "island", "Ljava/lang/ref/WeakReference;", "Lexplorer/IslandView;", "bindIsland", "", "view", "themeSwitch", "unused", "Lkotlin/Function0;", "(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "switchHome", "paper", "", "scene", "Lkotlin/Function2;", "", "Landroidx/compose/runtime/Composable;", "(JLkotlin/jvm/functions/Function4;Landroidx/compose/runtime/Composer;I)V", "runnerHost", "open", "dayMotion", "Landroidx/compose/ui/Modifier;", "modifier", "index", "", "weekdayMotion", "headerMotion", "footerMotion", "spin"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
public final class FlowKt {
    private static final MutableState flowing$delegate = SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
    private static WeakReference<IslandView> island = new WeakReference<>(null);

    private static final boolean getFlowing() {
        State $this$getValue$iv = flowing$delegate;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void setFlowing(boolean z) {
        MutableState $this$setValue$iv = flowing$delegate;
        Object value$iv = Boolean.valueOf(z);
        $this$setValue$iv.setValue(value$iv);
    }

    public static final void bindIsland(IslandView view) {
        Intrinsics.checkNotNullParameter(view, "view");
        island = new WeakReference<>(view);
    }

    public static final void themeSwitch(final Function0<Unit> function0, Composer $composer, final int $changed) {
        Composer $composer2 = $composer.startRestartGroup(1120541382);
        if (($changed & 1) == 0 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1120541382, $changed, -1, "explorer.themeSwitch (Flow.kt:26)");
            }
            final boolean active = getFlowing();
            final State spin$delegate = AnimateAsStateKt.animateFloatAsState(active ? 90.0f : 0.0f, AnimationSpecKt.spring$default(0.6f, 260.0f, (Object) null, 4, (Object) null), 0.0f, (String) null, (Function1) null, $composer2, 48, 28);
            final long ink = active ? Color.Companion.getWhite-0d7_KjU() : ColorKt.Color(4280886824L);
            Modifier modifier = BorderKt.border-xT4_qwU(BackgroundKt.background-bw27NRU$default(ClipKt.clip(SizeKt.size-3ABfNKs(Modifier.Companion, Dp.constructor-impl(44)), RoundedCornerShapeKt.getCircleShape()), ColorKt.Color(active ? 4287955146L : 4294966255L), (Shape) null, 2, (Object) null), Dp.constructor-impl((float) 1.5d), ink, RoundedCornerShapeKt.getCircleShape());
            $composer2.startReplaceGroup(5004770);
            boolean invalid$iv = $composer2.changed(active);
            Object it$iv = $composer2.rememberedValue();
            if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
                Object value$iv = (Function1) new Function1<SemanticsPropertyReceiver, Unit>() { // from class: explorer.FlowKt$themeSwitch$1$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((SemanticsPropertyReceiver) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(SemanticsPropertyReceiver $this$semantics) {
                        Intrinsics.checkNotNullParameter($this$semantics, "$this$semantics");
                        SemanticsPropertiesKt.setContentDescription($this$semantics, active ? "Return to pull tab" : "Open running statistics");
                    }
                };
                $composer2.updateRememberedValue(value$iv);
                it$iv = value$iv;
            }
            $composer2.endReplaceGroup();
            Modifier modifierSemantics$default = SemanticsModifierKt.semantics$default(modifier, false, (Function1) it$iv, 1, (Object) null);
            Role role = Role.box-impl(Role.Companion.getButton-o7Vup1c());
            $composer2.startReplaceGroup(5004770);
            boolean invalid$iv2 = $composer2.changed(active);
            Object it$iv2 = $composer2.rememberedValue();
            if (invalid$iv2 || it$iv2 == Composer.Companion.getEmpty()) {
                Object value$iv2 = (Function0) new Function0<Unit>() { // from class: explorer.FlowKt$themeSwitch$2$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(0);
                    }

                    public /* bridge */ /* synthetic */ Object invoke() {
                        m11invoke();
                        return Unit.INSTANCE;
                    }

                    /* renamed from: invoke, reason: collision with other method in class */
                    public final void m11invoke() {
                        FlowKt.setFlowing(!active);
                    }
                };
                $composer2.updateRememberedValue(value$iv2);
                it$iv2 = value$iv2;
            }
            $composer2.endReplaceGroup();
            Modifier modifier2 = ClickableKt.clickable-XHw0xAI$default(modifierSemantics$default, false, (String) null, role, (Function0) it$iv2, 3, (Object) null);
            $composer2.startReplaceGroup(5004770);
            boolean invalid$iv3 = $composer2.changed(spin$delegate);
            Object it$iv3 = $composer2.rememberedValue();
            if (invalid$iv3 || it$iv3 == Composer.Companion.getEmpty()) {
                Object value$iv3 = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.FlowKt$themeSwitch$3$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((GraphicsLayerScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(GraphicsLayerScope $this$graphicsLayer) {
                        Intrinsics.checkNotNullParameter($this$graphicsLayer, "$this$graphicsLayer");
                        $this$graphicsLayer.setRotationZ(FlowKt.themeSwitch$lambda$0(spin$delegate));
                    }
                };
                $composer2.updateRememberedValue(value$iv3);
                it$iv3 = value$iv3;
            }
            $composer2.endReplaceGroup();
            Modifier modifier3 = PaddingKt.padding-3ABfNKs(GraphicsLayerModifierKt.graphicsLayer(modifier2, (Function1) it$iv3), Dp.constructor-impl(10));
            $composer2.startReplaceGroup(-1633490746);
            boolean invalid$iv4 = $composer2.changed(active) | $composer2.changed(ink);
            Object it$iv4 = $composer2.rememberedValue();
            if (invalid$iv4 || it$iv4 == Composer.Companion.getEmpty()) {
                Object value$iv4 = (Function1) new Function1<DrawScope, Unit>() { // from class: explorer.FlowKt$themeSwitch$4$1
                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    {
                        super(1);
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((DrawScope) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(DrawScope $this$Canvas) {
                        Intrinsics.checkNotNullParameter($this$Canvas, "$this$Canvas");
                        float r = Size.getMinDimension-impl($this$Canvas.getSize-NH-jbRc()) / 2;
                        float stroke = $this$Canvas.toPx-0680j_4(Dp.constructor-impl(2));
                        if (active) {
                            int i = 1;
                            Iterator it = CollectionsKt.listOf(new Integer[]{-1, 1}).iterator();
                            while (it.hasNext()) {
                                int i2 = ((Number) it.next()).intValue();
                                long j = ink;
                                float x$iv = r * 0.45f;
                                float f = i;
                                float y$iv = ((i2 * 0.55f) + f) * r;
                                long v1$iv$iv = Float.floatToRawIntBits(x$iv);
                                long v2$iv$iv = Float.floatToRawIntBits(y$iv);
                                long j2 = Offset.constructor-impl((v1$iv$iv << 32) | (v2$iv$iv & 4294967295L));
                                float x$iv2 = 1.55f * r;
                                float y$iv2 = (f - (i2 * 0.55f)) * r;
                                long v1$iv$iv2 = Float.floatToRawIntBits(x$iv2);
                                long v2$iv$iv2 = Float.floatToRawIntBits(y$iv2);
                                DrawScope.drawLine-NGM6Ib0$default($this$Canvas, j, j2, Offset.constructor-impl((v1$iv$iv2 << 32) | (v2$iv$iv2 & 4294967295L)), stroke, StrokeCap.Companion.getRound-KaPHkGw(), (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
                                i = 1;
                                r = r;
                            }
                            return;
                        }
                        float r2 = r;
                        DrawScope.drawCircle-VaOC9Bg$default($this$Canvas, ink, r2 * 0.45f, 0L, 0.0f, new Stroke(stroke, 0.0f, 0, 0, (PathEffect) null, 30, (DefaultConstructorMarker) null), (ColorFilter) null, 0, 108, (Object) null);
                        long j3 = ink;
                        int i3 = 0;
                        while (i3 < 8) {
                            int it2 = i3;
                            double a = (it2 * 3.141592653589793d) / 4;
                            float x$iv3 = (float) Math.cos(a);
                            float y$iv3 = (float) Math.sin(a);
                            long v1$iv$iv3 = Float.floatToRawIntBits(x$iv3);
                            long v2$iv$iv3 = Float.floatToRawIntBits(y$iv3);
                            long j4 = Offset.constructor-impl((v1$iv$iv3 << 32) | (v2$iv$iv3 & 4294967295L));
                            long j5 = Offset.plus-MK-Hz9U($this$Canvas.getCenter-F1C5BW0(), Offset.times-tuRUvjQ(j4, 0.72f * r2));
                            long j6 = Offset.plus-MK-Hz9U($this$Canvas.getCenter-F1C5BW0(), Offset.times-tuRUvjQ(j4, r2));
                            int it3 = StrokeCap.Companion.getRound-KaPHkGw();
                            DrawScope.drawLine-NGM6Ib0$default($this$Canvas, j3, j5, j6, stroke, it3, (PathEffect) null, 0.0f, (ColorFilter) null, 0, 480, (Object) null);
                            i3++;
                            r2 = r2;
                            j3 = j3;
                        }
                    }
                };
                $composer2.updateRememberedValue(value$iv4);
                it$iv4 = value$iv4;
            }
            $composer2.endReplaceGroup();
            CanvasKt.Canvas(modifier3, (Function1) it$iv4, $composer2, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.FlowKt.themeSwitch.5
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i) {
                    FlowKt.themeSwitch(function0, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float themeSwitch$lambda$0(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    public static final void switchHome(final long paper, final Function4<? super Float, ? super Float, ? super Composer, ? super Integer, Unit> function4, Composer $composer, final int $changed) {
        Intrinsics.checkNotNullParameter(function4, "scene");
        Composer $composer2 = $composer.startRestartGroup(1785307361);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changed(paper) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changedInstance(function4) ? 32 : 16;
        }
        if (($dirty & 19) != 18 || !$composer2.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1785307361, $dirty, -1, "explorer.switchHome (Flow.kt:52)");
            }
            PlanHomeKt.m63PlanHomeIv8Zu3U(paper, function4, $composer2, ($dirty & 14) | ($dirty & 112));
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            $composer2.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.FlowKt.switchHome.1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i) {
                    FlowKt.switchHome(paper, function4, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    public static final void runnerHost(final Function0<Unit> function0, Composer $composer, final int $changed) throws NumberFormatException {
        Intrinsics.checkNotNullParameter(function0, "open");
        Composer $composer2 = $composer.startRestartGroup(-1891968593);
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changedInstance(function0) ? 4 : 2;
        }
        if (($dirty & 3) != 2 || !$composer2.getSkipping()) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1891968593, $dirty, -1, "explorer.runnerHost (Flow.kt:58)");
            }
            YearKt.YearScreen(function0, $composer2, $dirty & 14);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            $composer2.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: explorer.FlowKt.runnerHost.1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2) throws NumberFormatException {
                    invoke((Composer) obj, ((Number) obj2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer, int i) throws NumberFormatException {
                    FlowKt.runnerHost(function0, composer, RecomposeScopeImplKt.updateChangedFlags($changed | 1));
                }
            });
        }
    }

    public static final Modifier dayMotion(Modifier modifier, int index) {
        Intrinsics.checkNotNullParameter(modifier, "modifier");
        return modifier;
    }

    public static final Modifier weekdayMotion(Modifier modifier) {
        Intrinsics.checkNotNullParameter(modifier, "modifier");
        return modifier;
    }

    public static final Modifier headerMotion(Modifier modifier) {
        Intrinsics.checkNotNullParameter(modifier, "modifier");
        return modifier;
    }

    public static final Modifier footerMotion(Modifier modifier) {
        Intrinsics.checkNotNullParameter(modifier, "modifier");
        return modifier;
    }
}
