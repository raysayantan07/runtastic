package explorer;

import androidx.compose.animation.core.AnimateAsStateKt;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.foundation.ClickableKt;
import androidx.compose.foundation.ScrollKt;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScope;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.ColumnKt;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.ColumnScopeInstance;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.RowKt;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.RowScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.text.BasicTextKt;
import androidx.compose.foundation.text.TextAutoSize;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.IntState;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.SnapshotIntStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.draw.ClipKt;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.ColorProducer;
import androidx.compose.ui.graphics.GraphicsLayerModifierKt;
import androidx.compose.ui.graphics.GraphicsLayerScope;
import androidx.compose.ui.graphics.Shadow;
import androidx.compose.ui.graphics.drawscope.DrawStyle;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.layout.OnRemeasuredModifierKt;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.CompositionLocalsKt;
import androidx.compose.ui.semantics.Role;
import androidx.compose.ui.semantics.SemanticsModifierKt;
import androidx.compose.ui.semantics.SemanticsPropertyReceiver;
import androidx.compose.ui.text.PlatformTextStyle;
import androidx.compose.ui.text.TextStyle;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontSynthesis;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.intl.LocaleList;
import androidx.compose.ui.text.style.BaselineShift;
import androidx.compose.ui.text.style.LineHeightStyle;
import androidx.compose.ui.text.style.TextDecoration;
import androidx.compose.ui.text.style.TextGeometricTransform;
import androidx.compose.ui.text.style.TextIndent;
import androidx.compose.ui.text.style.TextMotion;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.unit.IntSize;
import androidx.compose.ui.unit.TextUnitKt;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;
import kotlin.ranges.RangesKt;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/layout/ColumnScope;", "invoke", "(Landroidx/compose/foundation/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)V"}, k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class YearKt$Recovery$5$3$1 extends Lambda implements Function3<ColumnScope, Composer, Integer, Unit> {
    final /* synthetic */ Map.Entry<YearMonth, List<LogDay>> $best;
    final /* synthetic */ DateTimeFormatter $monthFormat;
    final /* synthetic */ Map<YearMonth, List<LogDay>> $months;
    final /* synthetic */ MutableState<Boolean> $rules$delegate;
    final /* synthetic */ Consistency $stats;
    final /* synthetic */ long $tint;
    final /* synthetic */ LocalDate $today;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    YearKt$Recovery$5$3$1(long j, Map<YearMonth, ? extends List<LogDay>> map, LocalDate localDate, Consistency consistency, Map.Entry<YearMonth, ? extends List<LogDay>> entry, DateTimeFormatter dateTimeFormatter, MutableState<Boolean> mutableState) {
        super(3);
        this.$tint = j;
        this.$months = map;
        this.$today = localDate;
        this.$stats = consistency;
        this.$best = entry;
        this.$monthFormat = dateTimeFormatter;
        this.$rules$delegate = mutableState;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
        invoke((ColumnScope) p1, (Composer) p2, ((Number) p3).intValue());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$1(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    private static final int invoke$lambda$3(MutableIntState $textHeight$delegate) {
        IntState $this$getValue$iv = (IntState) $textHeight$delegate;
        return $this$getValue$iv.getIntValue();
    }

    public final void invoke(ColumnScope $this$MotionSection, Composer $composer, int $changed) {
        String str;
        String strRecovery$rate;
        int i;
        Function0 factory$iv$iv$iv;
        Function0 factory$iv$iv$iv2;
        Object value$iv;
        Modifier modifierClearAndSetSemantics;
        Function0 factory$iv$iv$iv3;
        Function0 factory$iv$iv$iv4;
        YearMonth key;
        Intrinsics.checkNotNullParameter($this$MotionSection, "$this$MotionSection");
        if (($changed & 17) == 16 && $composer.getSkipping()) {
            $composer.skipToGroupEnd();
            return;
        }
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(1922831818, $changed, -1, "explorer.Recovery.<anonymous>.<anonymous>.<anonymous> (Year.kt:3341)");
        }
        YearKt.m118LabelT042LqI("TRAINING RECORD", 20.0f, this.$tint, null, true, $composer, 24630, 8);
        Pair[] pairArr = new Pair[3];
        List<LogDay> listEmptyList = this.$months.get(YearMonth.from(this.$today));
        if (listEmptyList == null) {
            listEmptyList = CollectionsKt.emptyList();
        }
        pairArr[0] = TuplesKt.to("This month", YearKt.Recovery$rate(listEmptyList));
        pairArr[1] = TuplesKt.to("Missed sessions", String.valueOf(this.$stats.getMissed()));
        Map.Entry<YearMonth, List<LogDay>> entry = this.$best;
        if (entry == null || (key = entry.getKey()) == null || (str = key.format(this.$monthFormat)) == null) {
            str = "Best month";
        }
        Map.Entry it = this.$best;
        if (it == null || (strRecovery$rate = YearKt.Recovery$rate(it.getValue())) == null) {
            strRecovery$rate = "—";
        }
        pairArr[2] = TuplesKt.to(str, strRecovery$rate);
        YearKt.m123StreakNumbersRPmYEkk(CollectionsKt.listOf(pairArr), Color.Companion.getWhite-0d7_KjU(), $composer, 48);
        $composer.startReplaceGroup(1005451029);
        if (this.$best != null) {
            i = 48;
            YearKt.m118LabelT042LqI("Best month · " + this.$best.getKey().format(this.$monthFormat), 13.0f, YearKt.gray, null, false, $composer, 432, 24);
        } else {
            i = 48;
        }
        $composer.endReplaceGroup();
        final State reveal$delegate = AnimateAsStateKt.animateFloatAsState(YearKt.Recovery$lambda$540(this.$rules$delegate) ? 1.0f : 0.0f, AnimationSpecKt.spring$default(0.79f, 215.0f, (Object) null, 4, (Object) null), 0.0f, (String) null, (Function1) null, $composer, 48, 28);
        $composer.startReplaceGroup(1849434622);
        Object it$iv = $composer.rememberedValue();
        if (it$iv == Composer.Companion.getEmpty()) {
            Object value$iv2 = SnapshotIntStateKt.mutableIntStateOf(0);
            $composer.updateRememberedValue(value$iv2);
            it$iv = value$iv2;
        }
        final MutableIntState textHeight$delegate = (MutableIntState) it$iv;
        $composer.endReplaceGroup();
        Modifier modifier$iv = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
        final MutableState<Boolean> mutableState = this.$rules$delegate;
        long j = this.$tint;
        ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
        Arrangement.Vertical verticalArrangement$iv = Arrangement.INSTANCE.getTop();
        Alignment.Horizontal horizontalAlignment$iv = Alignment.Companion.getStart();
        MeasurePolicy measurePolicy$iv = ColumnKt.columnMeasurePolicy(verticalArrangement$iv, horizontalAlignment$iv, $composer, ((6 >> 3) & 14) | ((6 >> 3) & 112));
        int $changed$iv$iv = (6 << 3) & 112;
        ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
        int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
        CompositionLocalMap localMap$iv$iv = $composer.getCurrentCompositionLocalMap();
        Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer, modifier$iv);
        Function0 factory$iv$iv$iv5 = ComposeUiNode.Companion.getConstructor();
        int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
        ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
        if (!($composer.getApplier() instanceof Applier)) {
            ComposablesKt.invalidApplier();
        }
        $composer.startReusableNode();
        if ($composer.getInserting()) {
            factory$iv$iv$iv = factory$iv$iv$iv5;
            $composer.createNode(factory$iv$iv$iv);
        } else {
            factory$iv$iv$iv = factory$iv$iv$iv5;
            $composer.useNode();
        }
        Composer $this$Layout_u24lambda_u240$iv$iv = Updater.constructor-impl($composer);
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, measurePolicy$iv, ComposeUiNode.Companion.getSetMeasurePolicy());
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, localMap$iv$iv, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
        Function2 block$iv$iv$iv = ComposeUiNode.Companion.getSetCompositeKeyHash();
        if ($this$Layout_u24lambda_u240$iv$iv.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv))) {
            $this$Layout_u24lambda_u240$iv$iv.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv));
            $this$Layout_u24lambda_u240$iv$iv.apply(Integer.valueOf(compositeKeyHash$iv$iv), block$iv$iv$iv);
        }
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv, materialized$iv$iv, ComposeUiNode.Companion.getSetModifier());
        int i2 = ($changed$iv$iv$iv >> 6) & 14;
        ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
        ColumnScope columnScope = ColumnScopeInstance.INSTANCE;
        int i3 = ((6 >> 6) & 112) | 6;
        Modifier modifierFillMaxWidth$default = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
        $composer.startReplaceGroup(5004770);
        Object value$iv3 = $composer.rememberedValue();
        if (value$iv3 == Composer.Companion.getEmpty()) {
            value$iv3 = (Function0) new Function0<Unit>() { // from class: explorer.YearKt$Recovery$5$3$1$2$1$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(0);
                }

                public /* bridge */ /* synthetic */ Object invoke() {
                    m246invoke();
                    return Unit.INSTANCE;
                }

                /* renamed from: invoke, reason: collision with other method in class */
                public final void m246invoke() {
                    YearKt.Recovery$lambda$541(mutableState, !YearKt.Recovery$lambda$540(mutableState));
                }
            };
            $composer.updateRememberedValue(value$iv3);
        }
        $composer.endReplaceGroup();
        Modifier modifier$iv$iv = PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(modifierFillMaxWidth$default, false, (String) null, (Role) null, (Function0) value$iv3, 7, (Object) null), Dp.constructor-impl(9));
        Alignment.Vertical centerVertically = Alignment.Companion.getCenterVertically();
        Arrangement.Horizontal spaceBetween = Arrangement.INSTANCE.getSpaceBetween();
        ComposerKt.sourceInformationMarkerStart($composer, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
        MeasurePolicy measurePolicy$iv2 = RowKt.rowMeasurePolicy(spaceBetween, centerVertically, $composer, ((432 >> 3) & 14) | ((432 >> 3) & 112));
        int $changed$iv$iv2 = (432 << 3) & 112;
        ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
        int compositeKeyHash$iv$iv2 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
        CompositionLocalMap localMap$iv$iv2 = $composer.getCurrentCompositionLocalMap();
        Modifier materialized$iv$iv2 = ComposedModifierKt.materializeModifier($composer, modifier$iv$iv);
        Function0 factory$iv$iv$iv6 = ComposeUiNode.Companion.getConstructor();
        int $changed$iv$iv$iv2 = (($changed$iv$iv2 << 6) & 896) | 6;
        ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
        if (!($composer.getApplier() instanceof Applier)) {
            ComposablesKt.invalidApplier();
        }
        $composer.startReusableNode();
        if ($composer.getInserting()) {
            factory$iv$iv$iv2 = factory$iv$iv$iv6;
            $composer.createNode(factory$iv$iv$iv2);
        } else {
            factory$iv$iv$iv2 = factory$iv$iv$iv6;
            $composer.useNode();
        }
        Composer $this$Layout_u24lambda_u240$iv$iv2 = Updater.constructor-impl($composer);
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, measurePolicy$iv2, ComposeUiNode.Companion.getSetMeasurePolicy());
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, localMap$iv$iv2, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
        Function2 block$iv$iv$iv2 = ComposeUiNode.Companion.getSetCompositeKeyHash();
        if ($this$Layout_u24lambda_u240$iv$iv2.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv2.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv2))) {
            $this$Layout_u24lambda_u240$iv$iv2.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv2));
            $this$Layout_u24lambda_u240$iv$iv2.apply(Integer.valueOf(compositeKeyHash$iv$iv2), block$iv$iv$iv2);
        }
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv2, materialized$iv$iv2, ComposeUiNode.Companion.getSetModifier());
        int i4 = ($changed$iv$iv$iv2 >> 6) & 14;
        ComposerKt.sourceInformationMarkerStart($composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
        RowScope rowScope = RowScopeInstance.INSTANCE;
        int i5 = ((432 >> 6) & 112) | 6;
        YearKt.m118LabelT042LqI(YearKt.Recovery$lambda$540(mutableState) ? "Hide streak rules" : "How streaks work", 14.0f, j, null, false, $composer, 48, 24);
        Modifier modifier = Modifier.Companion;
        $composer.startReplaceGroup(5004770);
        boolean invalid$iv = $composer.changed(reveal$delegate);
        Object it$iv2 = $composer.rememberedValue();
        if (invalid$iv || it$iv2 == Composer.Companion.getEmpty()) {
            value$iv = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$Recovery$5$3$1$2$2$1$1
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
                    $this$graphicsLayer.setRotationZ(YearKt$Recovery$5$3$1.invoke$lambda$1(reveal$delegate) * 45.0f);
                }
            };
            $composer.updateRememberedValue(value$iv);
        } else {
            value$iv = it$iv2;
        }
        $composer.endReplaceGroup();
        YearKt.m118LabelT042LqI("+", 20.0f, j, GraphicsLayerModifierKt.graphicsLayer(modifier, (Function1) value$iv), false, $composer, 54, 16);
        ComposerKt.sourceInformationMarkerEnd($composer);
        $composer.endNode();
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        CompositionLocal this_$iv = CompositionLocalsKt.getLocalDensity();
        ComposerKt.sourceInformationMarkerStart($composer, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
        Object objConsume = $composer.consume(this_$iv);
        ComposerKt.sourceInformationMarkerEnd($composer);
        Density $this$invoke_u24lambda_u2414_u24lambda_u248 = (Density) objConsume;
        float height = $this$invoke_u24lambda_u2414_u24lambda_u248.toDp-u2uoSUM(invoke$lambda$3(textHeight$delegate));
        Modifier modifierFillMaxWidth$default2 = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
        float other$iv = RangesKt.coerceAtLeast(invoke$lambda$1(reveal$delegate), 0.0f);
        Modifier modifierClipToBounds = ClipKt.clipToBounds(SizeKt.height-3ABfNKs(modifierFillMaxWidth$default2, Dp.constructor-impl(height * other$iv)));
        $composer.startReplaceGroup(758514765);
        if (YearKt.Recovery$lambda$540(mutableState)) {
            modifierClearAndSetSemantics = Modifier.Companion;
        } else {
            Modifier modifier2 = Modifier.Companion;
            $composer.startReplaceGroup(1849434622);
            Object it$iv3 = $composer.rememberedValue();
            if (it$iv3 == Composer.Companion.getEmpty()) {
                Object value$iv4 = (Function1) new Function1<SemanticsPropertyReceiver, Unit>() { // from class: explorer.YearKt$Recovery$5$3$1$2$3$1
                    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                        invoke((SemanticsPropertyReceiver) p1);
                        return Unit.INSTANCE;
                    }

                    public final void invoke(SemanticsPropertyReceiver $this$clearAndSetSemantics) {
                        Intrinsics.checkNotNullParameter($this$clearAndSetSemantics, "$this$clearAndSetSemantics");
                    }
                };
                $composer.updateRememberedValue(value$iv4);
                it$iv3 = value$iv4;
            }
            $composer.endReplaceGroup();
            modifierClearAndSetSemantics = SemanticsModifierKt.clearAndSetSemantics(modifier2, (Function1) it$iv3);
        }
        $composer.endReplaceGroup();
        Modifier modifier$iv2 = ScrollKt.verticalScroll$default(modifierClipToBounds.then(modifierClearAndSetSemantics), ScrollKt.rememberScrollState(0, $composer, 0, 1), false, (FlingBehavior) null, false, 12, (Object) null);
        ComposerKt.sourceInformationMarkerStart($composer, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
        Alignment contentAlignment$iv = Alignment.Companion.getTopStart();
        MeasurePolicy measurePolicy$iv3 = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv, false);
        int $changed$iv$iv3 = (0 << 3) & 112;
        ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
        int compositeKeyHash$iv$iv3 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
        CompositionLocalMap localMap$iv$iv3 = $composer.getCurrentCompositionLocalMap();
        Modifier materialized$iv$iv3 = ComposedModifierKt.materializeModifier($composer, modifier$iv2);
        Function0 factory$iv$iv$iv7 = ComposeUiNode.Companion.getConstructor();
        int $changed$iv$iv$iv3 = (($changed$iv$iv3 << 6) & 896) | 6;
        ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
        if (!($composer.getApplier() instanceof Applier)) {
            ComposablesKt.invalidApplier();
        }
        $composer.startReusableNode();
        if ($composer.getInserting()) {
            factory$iv$iv$iv3 = factory$iv$iv$iv7;
            $composer.createNode(factory$iv$iv$iv3);
        } else {
            factory$iv$iv$iv3 = factory$iv$iv$iv7;
            $composer.useNode();
        }
        Composer $this$Layout_u24lambda_u240$iv$iv3 = Updater.constructor-impl($composer);
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, measurePolicy$iv3, ComposeUiNode.Companion.getSetMeasurePolicy());
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, localMap$iv$iv3, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
        Function2 block$iv$iv$iv3 = ComposeUiNode.Companion.getSetCompositeKeyHash();
        if ($this$Layout_u24lambda_u240$iv$iv3.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv3.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv3))) {
            $this$Layout_u24lambda_u240$iv$iv3.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv3));
            $this$Layout_u24lambda_u240$iv$iv3.apply(Integer.valueOf(compositeKeyHash$iv$iv3), block$iv$iv$iv3);
        }
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv3, materialized$iv$iv3, ComposeUiNode.Companion.getSetModifier());
        int i6 = ($changed$iv$iv$iv3 >> 6) & 14;
        ComposerKt.sourceInformationMarkerStart($composer, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
        BoxScope boxScope = BoxScopeInstance.INSTANCE;
        int i7 = ((0 >> 6) & 112) | 6;
        Modifier modifierFillMaxWidth$default3 = SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null);
        $composer.startReplaceGroup(5004770);
        Object value$iv5 = $composer.rememberedValue();
        if (value$iv5 == Composer.Companion.getEmpty()) {
            value$iv5 = (Function1) new Function1<IntSize, Unit>() { // from class: explorer.YearKt$Recovery$5$3$1$2$4$1$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(1);
                }

                public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                    m247invokeozmzZPI(((IntSize) p1).unbox-impl());
                    return Unit.INSTANCE;
                }

                /* renamed from: invoke-ozmzZPI, reason: not valid java name */
                public final void m247invokeozmzZPI(long it2) {
                    textHeight$delegate.setIntValue((int) (4294967295L & it2));
                }
            };
            $composer.updateRememberedValue(value$iv5);
        }
        $composer.endReplaceGroup();
        Modifier modifierOnSizeChanged = OnRemeasuredModifierKt.onSizeChanged(modifierFillMaxWidth$default3, (Function1) value$iv5);
        $composer.startReplaceGroup(5004770);
        boolean invalid$iv2 = $composer.changed(reveal$delegate);
        Object value$iv6 = $composer.rememberedValue();
        if (invalid$iv2 || value$iv6 == Composer.Companion.getEmpty()) {
            value$iv6 = (Function1) new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$Recovery$5$3$1$2$4$2$1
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
                    $this$graphicsLayer.setAlpha(RangesKt.coerceIn(YearKt$Recovery$5$3$1.invoke$lambda$1(reveal$delegate), 0.0f, 1.0f));
                    $this$graphicsLayer.setTranslationY((YearKt$Recovery$5$3$1.invoke$lambda$1(reveal$delegate) - 1.0f) * $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(10)));
                }
            };
            $composer.updateRememberedValue(value$iv6);
        }
        $composer.endReplaceGroup();
        Modifier modifier$iv$iv2 = PaddingKt.padding-3ABfNKs(GraphicsLayerModifierKt.graphicsLayer(modifierOnSizeChanged, (Function1) value$iv6), Dp.constructor-impl(9));
        Arrangement.Vertical verticalArrangement$iv2 = Arrangement.INSTANCE.spacedBy-0680j_4(Dp.constructor-impl(9));
        int $changed$iv = i;
        ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
        Alignment.Horizontal horizontalAlignment$iv2 = Alignment.Companion.getStart();
        MeasurePolicy measurePolicy$iv4 = ColumnKt.columnMeasurePolicy(verticalArrangement$iv2, horizontalAlignment$iv2, $composer, (($changed$iv >> 3) & 14) | (($changed$iv >> 3) & 112));
        int $changed$iv$iv4 = ($changed$iv << 3) & 112;
        ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
        int compositeKeyHash$iv$iv4 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
        CompositionLocalMap localMap$iv$iv4 = $composer.getCurrentCompositionLocalMap();
        Modifier materialized$iv$iv4 = ComposedModifierKt.materializeModifier($composer, modifier$iv$iv2);
        Function0 factory$iv$iv$iv8 = ComposeUiNode.Companion.getConstructor();
        int $changed$iv$iv$iv4 = (($changed$iv$iv4 << 6) & 896) | 6;
        ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
        if (!($composer.getApplier() instanceof Applier)) {
            ComposablesKt.invalidApplier();
        }
        $composer.startReusableNode();
        if ($composer.getInserting()) {
            factory$iv$iv$iv4 = factory$iv$iv$iv8;
            $composer.createNode(factory$iv$iv$iv4);
        } else {
            factory$iv$iv$iv4 = factory$iv$iv$iv8;
            $composer.useNode();
        }
        Composer $this$Layout_u24lambda_u240$iv$iv4 = Updater.constructor-impl($composer);
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, measurePolicy$iv4, ComposeUiNode.Companion.getSetMeasurePolicy());
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, localMap$iv$iv4, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
        Function2 block$iv$iv$iv4 = ComposeUiNode.Companion.getSetCompositeKeyHash();
        if ($this$Layout_u24lambda_u240$iv$iv4.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv4.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv4))) {
            $this$Layout_u24lambda_u240$iv$iv4.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv4));
            $this$Layout_u24lambda_u240$iv$iv4.apply(Integer.valueOf(compositeKeyHash$iv$iv4), block$iv$iv$iv4);
        }
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, materialized$iv$iv4, ComposeUiNode.Companion.getSetModifier());
        int i8 = ($changed$iv$iv$iv4 >> 6) & 14;
        ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
        ColumnScope columnScope2 = ColumnScopeInstance.INSTANCE;
        int i9 = (($changed$iv >> 6) & 112) | 6;
        YearKt.m118LabelT042LqI("MONDAY TO SUNDAY", 16.0f, j, null, true, $composer, 24630, 8);
        $composer.startReplaceGroup(1789912510);
        for (String line : CollectionsKt.listOf(new String[]{"With a plan, complete every scheduled workout. Manual marks and matching Samsung Health sessions count.", "Without a plan, record workouts on at least 5 different days. Multiple sessions on one day count once.", "Each active day adds one to your streak. Rest days add nothing. Missing the weekly target resets it next Monday.", "Breaks excuse protected sessions. Your streak freezes if all planned sessions are protected or fewer than 5 days are available without a plan.", "Comeback counts active days since a break or the next reset."})) {
            BasicTextKt.BasicText-RWo7tUw(line, (Modifier) null, new TextStyle(Color.Companion.getLightGray-0d7_KjU(), TextUnitKt.getSp(14), (FontWeight) null, (FontStyle) null, (FontSynthesis) null, (FontFamily) null, (String) null, 0L, (BaselineShift) null, (TextGeometricTransform) null, (LocaleList) null, 0L, (TextDecoration) null, (Shadow) null, (DrawStyle) null, 0, 0, TextUnitKt.getSp(20), (TextIndent) null, (PlatformTextStyle) null, (LineHeightStyle) null, 0, 0, (TextMotion) null, 16646140, (DefaultConstructorMarker) null), (Function1) null, 0, false, 0, 0, (ColorProducer) null, (TextAutoSize) null, $composer, 384, 1018);
        }
        $composer.endReplaceGroup();
        ComposerKt.sourceInformationMarkerEnd($composer);
        $composer.endNode();
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        $composer.endNode();
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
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
