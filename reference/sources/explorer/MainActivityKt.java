package explorer;

import androidx.compose.foundation.BorderStroke;
import androidx.compose.foundation.ClickableKt;
import androidx.compose.foundation.OverscrollEffect;
import androidx.compose.foundation.ScrollKt;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.ColumnKt;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.ColumnScopeInstance;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.lazy.LazyDslKt;
import androidx.compose.foundation.lazy.LazyItemScope;
import androidx.compose.foundation.lazy.LazyListScope;
import androidx.compose.foundation.lazy.LazyListState;
import androidx.compose.foundation.shape.RoundedCornerShapeKt;
import androidx.compose.material3.ButtonColors;
import androidx.compose.material3.ButtonElevation;
import androidx.compose.material3.ButtonKt;
import androidx.compose.material3.CardDefaults;
import androidx.compose.material3.CardElevation;
import androidx.compose.material3.CardKt;
import androidx.compose.material3.MaterialTheme;
import androidx.compose.material3.ProgressIndicatorKt;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotMutationPolicy;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.runtime.saveable.RememberSaveableKt;
import androidx.compose.runtime.saveable.Saver;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.ColorKt;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.semantics.Role;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.font.GenericFontFamily;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.compose.ui.unit.Dp;
import explorer.MainActivityKt;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.RangesKt;
import kotlin.text.StringsKt;

/* compiled from: MainActivity.kt */
@Metadata(d1 = {"\u0000\\\n\u0000\n\u0002\u0018\u0002\n\u0002\b\f\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\b\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\u001a\u000f\u0010\u0011\u001a\u00020\u0001*\u00020\u0012¢\u0006\u0002\u0010\u0013\u001a<\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u00172\b\b\u0002\u0010\u0018\u001a\u00020\u00192\b\b\u0002\u0010\u001a\u001a\u00020\u00192\u0011\u0010\u001b\u001a\r\u0012\u0004\u0012\u00020\u00150\u001c¢\u0006\u0002\b\u001dH\u0007¢\u0006\u0002\u0010\u001e\u001a\u001b\u0010\u001f\u001a\u00020\u00152\f\u0010 \u001a\b\u0012\u0004\u0012\u00020\"0!H\u0007¢\u0006\u0002\u0010#\u001a\u001e\u0010$\u001a\u00020\u0017*\n\u0012\u0006\u0012\u0004\u0018\u00010%0!2\b\b\u0002\u0010&\u001a\u00020'H\u0002\u001a1\u0010(\u001a\u00020\u00152\u0006\u0010)\u001a\u00020\u00172\u0006\u0010*\u001a\u00020'2\u0012\u0010+\u001a\u000e\u0012\u0004\u0012\u00020'\u0012\u0004\u0012\u00020\u00170,H\u0007¢\u0006\u0002\u0010-\"\u0013\u0010\u0000\u001a\u00020\u0001¢\u0006\n\n\u0002\u0010\u0004\u001a\u0004\b\u0002\u0010\u0003\"\u0013\u0010\u0005\u001a\u00020\u0001¢\u0006\n\n\u0002\u0010\u0004\u001a\u0004\b\u0006\u0010\u0003\"\u0013\u0010\u0007\u001a\u00020\u0001¢\u0006\n\n\u0002\u0010\u0004\u001a\u0004\b\b\u0010\u0003\"\u0013\u0010\t\u001a\u00020\u0001¢\u0006\n\n\u0002\u0010\u0004\u001a\u0004\b\n\u0010\u0003\"\u0013\u0010\u000b\u001a\u00020\u0001¢\u0006\n\n\u0002\u0010\u0004\u001a\u0004\b\f\u0010\u0003\"\u0011\u0010\r\u001a\u00020\u000e¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u0010¨\u0006.²\u0006\n\u0010/\u001a\u00020\u0019X\u008a\u008e\u0002²\u0006\n\u00100\u001a\u00020\u0019X\u008a\u008e\u0002"}, d2 = {"lime", "Landroidx/compose/ui/graphics/Color;", "getLime", "()J", "J", "muted", "getMuted", "blue", "getBlue", "orange", "getOrange", "red", "getRed", "mono", "Landroidx/compose/ui/text/font/GenericFontFamily;", "getMono", "()Landroidx/compose/ui/text/font/GenericFontFamily;", "color", "Lexplorer/Status;", "(Lexplorer/Status;)J", "Expand", "", "title", "", "initial", "", "loading", "content", "Lkotlin/Function0;", "Landroidx/compose/runtime/Composable;", "(Ljava/lang/String;ZZLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V", "Grid", "rows", "", "Lexplorer/Metric;", "(Ljava/util/List;Landroidx/compose/runtime/Composer;I)V", "line", "", "width", "", "Table", "header", "size", "row", "Lkotlin/Function1;", "(Ljava/lang/String;ILkotlin/jvm/functions/Function1;Landroidx/compose/runtime/Composer;I)V", "app_debug", "open", "all"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class MainActivityKt {
    private static final long lime = ColorKt.Color(4290180945L);
    private static final long muted = ColorKt.Color(4289705404L);
    private static final long blue = ColorKt.Color(4286825215L);
    private static final long orange = ColorKt.Color(4294949728L);
    private static final long red = ColorKt.Color(4294935941L);
    private static final GenericFontFamily mono = FontFamily.Companion.getMonospace();

    /* compiled from: MainActivity.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    public /* synthetic */ class WhenMappings {
        public static final /* synthetic */ int[] $EnumSwitchMapping$0;

        static {
            int[] iArr = new int[Status.values().length];
            try {
                iArr[Status.DIRECT.ordinal()] = 1;
            } catch (NoSuchFieldError e) {
            }
            try {
                iArr[Status.CALCULATED.ordinal()] = 2;
            } catch (NoSuchFieldError e2) {
            }
            try {
                iArr[Status.ESTIMATED.ordinal()] = 3;
            } catch (NoSuchFieldError e3) {
            }
            try {
                iArr[Status.EMPTY.ordinal()] = 4;
            } catch (NoSuchFieldError e4) {
            }
            try {
                iArr[Status.UNSUPPORTED.ordinal()] = 5;
            } catch (NoSuchFieldError e5) {
            }
            try {
                iArr[Status.DENIED.ordinal()] = 6;
            } catch (NoSuchFieldError e6) {
            }
            try {
                iArr[Status.UNKNOWN.ordinal()] = 7;
            } catch (NoSuchFieldError e7) {
            }
            try {
                iArr[Status.ERROR.ordinal()] = 8;
            } catch (NoSuchFieldError e8) {
            }
            $EnumSwitchMapping$0 = iArr;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Expand$lambda$4(String str, boolean z, boolean z2, Function2 function2, int i, int i2, Composer composer, int i3) {
        Expand(str, z, z2, function2, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Grid$lambda$9(List list, int i, Composer composer, int i2) {
        Grid(list, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Table$lambda$21(String str, int i, Function1 function1, int i2, Composer composer, int i3) {
        Table(str, i, function1, composer, RecomposeScopeImplKt.updateChangedFlags(i2 | 1));
        return Unit.INSTANCE;
    }

    public static final long getLime() {
        return lime;
    }

    public static final long getMuted() {
        return muted;
    }

    public static final long getBlue() {
        return blue;
    }

    public static final long getOrange() {
        return orange;
    }

    public static final long getRed() {
        return red;
    }

    public static final GenericFontFamily getMono() {
        return mono;
    }

    /* JADX INFO: Thrown type has an unknown type hierarchy: kotlin.NoWhenBranchMatchedException */
    public static final long color(Status $this$color) throws NoWhenBranchMatchedException {
        Intrinsics.checkNotNullParameter($this$color, "<this>");
        switch (WhenMappings.$EnumSwitchMapping$0[$this$color.ordinal()]) {
            case 1:
                return lime;
            case 2:
            case 3:
                return blue;
            case 4:
            case 5:
                return muted;
            case 6:
            case 7:
                return orange;
            case 8:
                return red;
            default:
                throw new NoWhenBranchMatchedException();
        }
    }

    public static final void Expand(final String title, boolean initial, boolean loading, final Function2<? super Composer, ? super Integer, Unit> function2, Composer $composer, final int $changed, final int i) {
        boolean z;
        boolean z2;
        final boolean initial2;
        boolean loading2;
        int $dirty;
        final boolean loading3;
        final boolean initial3;
        Intrinsics.checkNotNullParameter(title, "title");
        Intrinsics.checkNotNullParameter(function2, "content");
        Composer $composer2 = $composer.startRestartGroup(1523433795);
        ComposerKt.sourceInformation($composer2, "C(Expand)P(3,1,2)377@20264L27,377@20247L44,380@20417L11,380@20375L62,381@20445L534,378@20296L683:MainActivity.kt#vwezlt");
        int $dirty2 = $changed;
        if ((i & 1) != 0) {
            $dirty2 |= 6;
        } else if (($changed & 6) == 0) {
            $dirty2 |= $composer2.changed(title) ? 4 : 2;
        }
        int i2 = i & 2;
        if (i2 != 0) {
            $dirty2 |= 48;
            z = initial;
        } else if (($changed & 48) == 0) {
            z = initial;
            $dirty2 |= $composer2.changed(z) ? 32 : 16;
        } else {
            z = initial;
        }
        int i3 = i & 4;
        if (i3 != 0) {
            $dirty2 |= 384;
            z2 = loading;
        } else if (($changed & 384) == 0) {
            z2 = loading;
            $dirty2 |= $composer2.changed(z2) ? 256 : 128;
        } else {
            z2 = loading;
        }
        if ((i & 8) != 0) {
            $dirty2 |= 3072;
        } else if (($changed & 3072) == 0) {
            $dirty2 |= $composer2.changedInstance(function2) ? 2048 : 1024;
        }
        if (($dirty2 & 1171) != 1170 || !$composer2.getSkipping()) {
            if (i2 != 0) {
                initial2 = false;
            } else {
                initial2 = z;
            }
            if (i3 == 0) {
                loading2 = z2;
            } else {
                loading2 = false;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1523433795, $dirty2, -1, "explorer.Expand (MainActivity.kt:376)");
            }
            Object[] objArr = new Object[0];
            $composer2.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer2, "CC(remember):MainActivity.kt#9igjgp");
            boolean z3 = ($dirty2 & 112) == 32;
            Object objRememberedValue = $composer2.rememberedValue();
            if (z3 || objRememberedValue == Composer.Companion.getEmpty()) {
                Object obj = new Function0() { // from class: explorer.MainActivityKt$$ExternalSyntheticLambda5
                    public final Object invoke() {
                        return MainActivityKt.Expand$lambda$1$lambda$0(initial2);
                    }
                };
                $composer2.updateRememberedValue(obj);
                objRememberedValue = obj;
            }
            $composer2.endReplaceGroup();
            MutableState open$delegate = (MutableState) RememberSaveableKt.rememberSaveable(objArr, (Saver) null, (String) null, (Function0) objRememberedValue, $composer2, 0, 6);
            boolean loading4 = loading2;
            $dirty = $dirty2;
            boolean loading5 = initial2;
            CardKt.Card((Modifier) null, RoundedCornerShapeKt.RoundedCornerShape-0680j_4(Dp.constructor-impl(18)), CardDefaults.INSTANCE.cardColors-ro_MJ88(MaterialTheme.INSTANCE.getColorScheme($composer2, MaterialTheme.$stable).getSurface-0d7_KjU(), 0L, 0L, 0L, $composer2, CardDefaults.$stable << 12, 14), (CardElevation) null, (BorderStroke) null, ComposableLambdaKt.rememberComposableLambda(2135449745, true, new AnonymousClass1(title, open$delegate, loading4, function2), $composer2, 54), $composer2, 196608, 25);
            $composer2 = $composer2;
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            loading3 = loading4;
            initial3 = loading5;
        } else {
            $composer2.skipToGroupEnd();
            $dirty = $dirty2;
            initial3 = z;
            loading3 = z2;
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.MainActivityKt$$ExternalSyntheticLambda6
                public final Object invoke(Object obj2, Object obj3) {
                    return MainActivityKt.Expand$lambda$4(title, initial3, loading3, function2, $changed, i, (Composer) obj2, ((Integer) obj3).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState Expand$lambda$1$lambda$0(boolean $initial) {
        return SnapshotStateKt.mutableStateOf$default(Boolean.valueOf($initial), (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean Expand$lambda$2(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Expand$lambda$3(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* compiled from: MainActivity.kt */
    @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
    /* renamed from: explorer.MainActivityKt$Expand$1, reason: invalid class name */
    static final class AnonymousClass1 implements Function3<ColumnScope, Composer, Integer, Unit> {
        final /* synthetic */ Function2<Composer, Integer, Unit> $content;
        final /* synthetic */ boolean $loading;
        final /* synthetic */ MutableState<Boolean> $open$delegate;
        final /* synthetic */ String $title;

        AnonymousClass1(String str, MutableState<Boolean> mutableState, boolean z, Function2<? super Composer, ? super Integer, Unit> function2) {
            this.$title = str;
            this.$open$delegate = mutableState;
            this.$loading = z;
            this.$content = function2;
        }

        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
            invoke((ColumnScope) p1, (Composer) p2, ((Number) p3).intValue());
            return Unit.INSTANCE;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public static final Unit invoke$lambda$1$lambda$0(MutableState $open$delegate) {
            MainActivityKt.Expand$lambda$3($open$delegate, !MainActivityKt.Expand$lambda$2($open$delegate));
            return Unit.INSTANCE;
        }

        public final void invoke(ColumnScope $this$Card, Composer $composer, int $changed) {
            float f;
            Object obj;
            int i;
            Function0 function0;
            int i2;
            Intrinsics.checkNotNullParameter($this$Card, "$this$Card");
            ComposerKt.sourceInformation($composer, "C384@20557L16,385@20624L10,382@20455L202,389@20758L215:MainActivity.kt#vwezlt");
            if (($changed & 17) == 16 && $composer.getSkipping()) {
                $composer.skipToGroupEnd();
                return;
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(2135449745, $changed, -1, "explorer.Expand.<anonymous> (MainActivity.kt:382)");
            }
            String str = (MainActivityKt.Expand$lambda$2(this.$open$delegate) ? "−  " : "+  ") + this.$title;
            Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
            $composer.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChanged = $composer.changed(this.$open$delegate);
            final MutableState<Boolean> mutableState = this.$open$delegate;
            Object objRememberedValue = $composer.rememberedValue();
            if (zChanged || objRememberedValue == Composer.Companion.getEmpty()) {
                Object obj2 = new Function0() { // from class: explorer.MainActivityKt$Expand$1$$ExternalSyntheticLambda0
                    public final Object invoke() {
                        return MainActivityKt.AnonymousClass1.invoke$lambda$1$lambda$0(mutableState);
                    }
                };
                $composer.updateRememberedValue(obj2);
                objRememberedValue = obj2;
            }
            $composer.endReplaceGroup();
            TextKt.Text--4IGK_g(str, PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(modifierFillMaxWidth$default, false, (String) null, (Role) null, (Function0) objRememberedValue, 7, (Object) null), Dp.constructor-impl(16)), 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, MaterialTheme.INSTANCE.getTypography($composer, MaterialTheme.$stable).getTitleMedium(), $composer, 0, 0, 65532);
            $composer.startReplaceGroup(-827155410);
            ComposerKt.sourceInformation($composer, "387@20679L48");
            if (this.$loading) {
                f = 0.0f;
                obj = null;
                i = 1;
                ProgressIndicatorKt.LinearProgressIndicator-rIrjwxo(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), 0L, 0L, 0, 0.0f, $composer, 6, 30);
            } else {
                f = 0.0f;
                obj = null;
                i = 1;
            }
            $composer.endReplaceGroup();
            if (MainActivityKt.Expand$lambda$2(this.$open$delegate)) {
                Modifier modifier = PaddingKt.padding-VpY3zN4(SizeKt.fillMaxWidth$default(Modifier.Companion, f, i, obj), Dp.constructor-impl(14), Dp.constructor-impl(8));
                Arrangement.Vertical vertical = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(8));
                Function2<Composer, Integer, Unit> function2 = this.$content;
                ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
                MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(vertical, Alignment.Companion.getStart(), $composer, ((54 >> 3) & 14) | ((54 >> 3) & 112));
                ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
                CompositionLocalMap currentCompositionLocalMap = $composer.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier($composer, modifier);
                Function0 constructor = ComposeUiNode.Companion.getConstructor();
                int i3 = ((((54 << 3) & 112) << 6) & 896) | 6;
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
                Updater.set-impl(composer, measurePolicyColumnMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
                Updater.set-impl(composer, currentCompositionLocalMap, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
                Function2 setCompositeKeyHash = ComposeUiNode.Companion.getSetCompositeKeyHash();
                if (composer.getInserting()) {
                    i2 = 54;
                } else {
                    i2 = 54;
                    if (!Intrinsics.areEqual(composer.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                    }
                    Updater.set-impl(composer, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
                    int i4 = (i3 >> 6) & 14;
                    ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
                    ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
                    int i5 = ((i2 >> 6) & 112) | 6;
                    ComposerKt.sourceInformationMarkerStart($composer, -1623601679, "C393@20950L9:MainActivity.kt#vwezlt");
                    function2.invoke($composer, 0);
                    ComposerKt.sourceInformationMarkerEnd($composer);
                    ComposerKt.sourceInformationMarkerEnd($composer);
                    $composer.endNode();
                    ComposerKt.sourceInformationMarkerEnd($composer);
                    ComposerKt.sourceInformationMarkerEnd($composer);
                    ComposerKt.sourceInformationMarkerEnd($composer);
                }
                composer.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                Updater.set-impl(composer, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
                int i42 = (i3 >> 6) & 14;
                ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
                ColumnScope columnScope2 = ColumnScopeInstance.INSTANCE;
                int i52 = ((i2 >> 6) & 112) | 6;
                ComposerKt.sourceInformationMarkerStart($composer, -1623601679, "C393@20950L9:MainActivity.kt#vwezlt");
                function2.invoke($composer, 0);
                ComposerKt.sourceInformationMarkerEnd($composer);
                ComposerKt.sourceInformationMarkerEnd($composer);
                $composer.endNode();
                ComposerKt.sourceInformationMarkerEnd($composer);
                ComposerKt.sourceInformationMarkerEnd($composer);
                ComposerKt.sourceInformationMarkerEnd($composer);
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:39:0x01b3  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public static final void Grid(final java.util.List<explorer.Metric> r88, androidx.compose.runtime.Composer r89, final int r90) {
        /*
            Method dump skipped, instructions count: 963
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.MainActivityKt.Grid(java.util.List, androidx.compose.runtime.Composer, int):void");
    }

    static /* synthetic */ String line$default(List list, int i, int i2, Object obj) {
        if ((i2 & 1) != 0) {
            i = 9;
        }
        return line(list, i);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String line(List<? extends Object> list, int width) {
        String string;
        List<? extends Object> list2 = list;
        Collection arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(list2, 10));
        int i = 0;
        for (Object obj : list2) {
            int i2 = i + 1;
            if (i < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            if (obj == null || (string = obj.toString()) == null) {
                string = "—";
            }
            arrayList.add(StringsKt.padEnd$default(string, i == 0 ? 37 : width, (char) 0, 2, (Object) null));
            i = i2;
        }
        return CollectionsKt.joinToString$default((List) arrayList, "", (CharSequence) null, (CharSequence) null, 0, (CharSequence) null, (Function1) null, 62, (Object) null);
    }

    public static final void Table(String header, final int size, Function1<? super Integer, String> function1, Composer $composer, final int $changed) {
        final int i;
        final Function1<? super Integer, String> function12;
        final String str = header;
        Intrinsics.checkNotNullParameter(str, "header");
        Intrinsics.checkNotNullParameter(function1, "row");
        Composer $composer2 = $composer.startRestartGroup(-1636488126);
        ComposerKt.sourceInformation($composer2, "C(Table)P(!1,2)422@21883L25,422@21866L42,424@21935L92,425@22043L14,425@22059L83,425@22032L110,428@22180L21,428@22147L428:MainActivity.kt#vwezlt");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer2.changed(str) ? 4 : 2;
        }
        if (($changed & 48) == 0) {
            $dirty |= $composer2.changed(size) ? 32 : 16;
        }
        if (($changed & 384) == 0) {
            $dirty |= $composer2.changedInstance(function1) ? 256 : 128;
        }
        int $dirty2 = $dirty;
        if (($dirty2 & 147) == 146 && $composer2.getSkipping()) {
            $composer2.skipToGroupEnd();
            i = size;
            function12 = function1;
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1636488126, $dirty2, -1, "explorer.Table (MainActivity.kt:421)");
            }
            Object[] objArr = new Object[0];
            $composer2.startReplaceGroup(1849434622);
            ComposerKt.sourceInformation($composer2, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue = $composer2.rememberedValue();
            if (objRememberedValue == Composer.Companion.getEmpty()) {
                Object obj = new Function0() { // from class: explorer.MainActivityKt$$ExternalSyntheticLambda1
                    public final Object invoke() {
                        return MainActivityKt.Table$lambda$12$lambda$11();
                    }
                };
                $composer2.updateRememberedValue(obj);
                objRememberedValue = obj;
            }
            $composer2.endReplaceGroup();
            final MutableState all$delegate = (MutableState) RememberSaveableKt.rememberSaveable(objArr, (Saver) null, (String) null, (Function0) objRememberedValue, $composer2, 3072, 6);
            $composer2.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer2, "CC(remember):MainActivity.kt#9igjgp");
            boolean z = ($dirty2 & 112) == 32;
            Object objRememberedValue2 = $composer2.rememberedValue();
            if (z || objRememberedValue2 == Composer.Companion.getEmpty()) {
                Object objDistinct = CollectionsKt.distinct(CollectionsKt.plus(RangesKt.until(0, Math.min(10, size)), RangesKt.until(Math.max(0, size - 10), size)));
                $composer2.updateRememberedValue(objDistinct);
                objRememberedValue2 = objDistinct;
            }
            final List indices = (List) objRememberedValue2;
            $composer2.endReplaceGroup();
            $composer2.startReplaceGroup(5004770);
            ComposerKt.sourceInformation($composer2, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChanged = $composer2.changed(all$delegate);
            Object objRememberedValue3 = $composer2.rememberedValue();
            if (zChanged || objRememberedValue3 == Composer.Companion.getEmpty()) {
                Object obj2 = new Function0() { // from class: explorer.MainActivityKt$$ExternalSyntheticLambda2
                    public final Object invoke() {
                        return MainActivityKt.Table$lambda$17$lambda$16(all$delegate);
                    }
                };
                $composer2.updateRememberedValue(obj2);
                objRememberedValue3 = obj2;
            }
            $composer2.endReplaceGroup();
            ButtonKt.TextButton((Function0) objRememberedValue3, (Modifier) null, false, (Shape) null, (ButtonColors) null, (ButtonElevation) null, (BorderStroke) null, (PaddingValues) null, (MutableInteractionSource) null, ComposableLambdaKt.rememberComposableLambda(-1565977729, true, new Function3<RowScope, Composer, Integer, Unit>() { // from class: explorer.MainActivityKt.Table.2
                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
                    invoke((RowScope) p1, (Composer) p2, ((Number) p3).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(RowScope $this$TextButton, Composer $composer3, int $changed2) {
                    String str2;
                    Intrinsics.checkNotNullParameter($this$TextButton, "$this$TextButton");
                    ComposerKt.sourceInformation($composer3, "C426@22069L67:MainActivity.kt#vwezlt");
                    if (($changed2 & 17) == 16 && $composer3.getSkipping()) {
                        $composer3.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(-1565977729, $changed2, -1, "explorer.Table.<anonymous> (MainActivity.kt:426)");
                    }
                    if (MainActivityKt.Table$lambda$13(all$delegate)) {
                        str2 = "First and last 10";
                    } else {
                        str2 = "Inspect all " + size + " samples";
                    }
                    TextKt.Text--4IGK_g(str2, (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer3, 0, 0, 131070);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, $composer2, 54), $composer2, 805306368, 510);
            Modifier modifierHorizontalScroll$default = ScrollKt.horizontalScroll$default(Modifier.Companion, ScrollKt.rememberScrollState(0, $composer2, 0, 1), false, (FlingBehavior) null, false, 14, (Object) null);
            ComposerKt.sourceInformationMarkerStart($composer2, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.Companion.getStart(), $composer2, ((0 >> 3) & 14) | ((0 >> 3) & 112));
            ComposerKt.sourceInformationMarkerStart($composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash($composer2, 0);
            CompositionLocalMap currentCompositionLocalMap = $composer2.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier($composer2, modifierHorizontalScroll$default);
            Function0 constructor = ComposeUiNode.Companion.getConstructor();
            int i2 = ((((0 << 3) & 112) << 6) & 896) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer2.startReusableNode();
            if ($composer2.getInserting()) {
                $composer2.createNode(constructor);
            } else {
                $composer2.useNode();
            }
            Composer composer = Updater.constructor-impl($composer2);
            Updater.set-impl(composer, measurePolicyColumnMeasurePolicy, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl(composer, currentCompositionLocalMap, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 setCompositeKeyHash = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if (composer.getInserting() || !Intrinsics.areEqual(composer.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composer.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composer.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.set-impl(composer, modifierMaterializeModifier, ComposeUiNode.Companion.getSetModifier());
            int i3 = (i2 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer2, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
            int i4 = ((0 >> 6) & 112) | 6;
            ComposerKt.sourceInformationMarkerStart($composer2, -1048122872, "C429@22214L46,430@22320L249,430@22269L300:MainActivity.kt#vwezlt");
            str = header;
            TextKt.Text--4IGK_g(str, (Modifier) null, muted, 0L, (FontStyle) null, (FontWeight) null, mono, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer2, ($dirty2 & 14) | 1573248, 0, 131002);
            Modifier modifier = SizeKt.height-3ABfNKs(SizeKt.width-3ABfNKs(Modifier.Companion, Dp.constructor-impl(1100)), Dp.constructor-impl(300));
            $composer2.startReplaceGroup(-1224400529);
            ComposerKt.sourceInformation($composer2, "CC(remember):MainActivity.kt#9igjgp");
            $composer2 = $composer2;
            boolean zChanged2 = $composer2.changed(all$delegate) | (($dirty2 & 112) == 32) | $composer2.changedInstance(indices) | (($dirty2 & 896) == 256);
            Object objRememberedValue4 = $composer2.rememberedValue();
            if (zChanged2 || objRememberedValue4 == Composer.Companion.getEmpty()) {
                i = size;
                function12 = function1;
                Object obj3 = new Function1() { // from class: explorer.MainActivityKt$$ExternalSyntheticLambda3
                    public final Object invoke(Object obj4) {
                        return MainActivityKt.Table$lambda$20$lambda$19$lambda$18(i, indices, all$delegate, function12, (LazyListScope) obj4);
                    }
                };
                $composer2.updateRememberedValue(obj3);
                objRememberedValue4 = obj3;
            } else {
                i = size;
                function12 = function1;
            }
            $composer2.endReplaceGroup();
            LazyDslKt.LazyColumn(modifier, (LazyListState) null, (PaddingValues) null, false, (Arrangement.Vertical) null, (Alignment.Horizontal) null, (FlingBehavior) null, false, (OverscrollEffect) null, (Function1) objRememberedValue4, $composer2, 6, 510);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            $composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            ComposerKt.sourceInformationMarkerEnd($composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = $composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: explorer.MainActivityKt$$ExternalSyntheticLambda4
                public final Object invoke(Object obj4, Object obj5) {
                    return MainActivityKt.Table$lambda$21(str, i, function12, $changed, (Composer) obj4, ((Integer) obj5).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final MutableState Table$lambda$12$lambda$11() {
        return SnapshotStateKt.mutableStateOf$default(false, (SnapshotMutationPolicy) null, 2, (Object) null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean Table$lambda$13(MutableState<Boolean> mutableState) {
        return ((Boolean) ((State) mutableState).getValue()).booleanValue();
    }

    private static final void Table$lambda$14(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Table$lambda$17$lambda$16(MutableState $all$delegate) {
        Table$lambda$14($all$delegate, !Table$lambda$13($all$delegate));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Table$lambda$20$lambda$19$lambda$18(final int $size, final List $indices, final MutableState $all$delegate, final Function1 $row, LazyListScope $this$LazyColumn) {
        Intrinsics.checkNotNullParameter($this$LazyColumn, "$this$LazyColumn");
        LazyListScope.items$default($this$LazyColumn, Table$lambda$13($all$delegate) ? $size : $indices.size(), (Function1) null, (Function1) null, ComposableLambdaKt.composableLambdaInstance(-971490858, true, new Function4<LazyItemScope, Integer, Composer, Integer, Unit>() { // from class: explorer.MainActivityKt$Table$3$1$1$1
            public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3, Object p4) {
                invoke((LazyItemScope) p1, ((Number) p2).intValue(), (Composer) p3, ((Number) p4).intValue());
                return Unit.INSTANCE;
            }

            public final void invoke(LazyItemScope $this$items, int i, Composer $composer, int $changed) {
                Intrinsics.checkNotNullParameter($this$items, "$this$items");
                ComposerKt.sourceInformation($composer, "C433@22471L74:MainActivity.kt#vwezlt");
                int $dirty = $changed;
                if (($changed & 48) == 0) {
                    $dirty |= $composer.changed(i) ? 32 : 16;
                }
                if (($dirty & 145) == 144 && $composer.getSkipping()) {
                    $composer.skipToGroupEnd();
                    return;
                }
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-971490858, $dirty, -1, "explorer.Table.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:432)");
                }
                $composer.startReplaceGroup(-1594810512);
                ComposerKt.sourceInformation($composer, "432@22430L24");
                if (!MainActivityKt.Table$lambda$13($all$delegate) && $size > 20 && i == 10) {
                    TextKt.Text--4IGK_g("…", (Modifier) null, MainActivityKt.getMuted(), 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 390, 0, 131066);
                }
                $composer.endReplaceGroup();
                TextKt.Text--4IGK_g((String) $row.invoke(Integer.valueOf(MainActivityKt.Table$lambda$13($all$delegate) ? i : $indices.get(i).intValue())), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, MainActivityKt.getMono(), 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (TextStyle) null, $composer, 1572864, 384, 126910);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
            }
        }), 6, (Object) null);
        return Unit.INSTANCE;
    }
}
