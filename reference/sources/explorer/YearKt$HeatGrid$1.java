package explorer;

import android.view.View;
import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.foundation.BackgroundKt;
import androidx.compose.foundation.ClickableKt;
import androidx.compose.foundation.OverscrollEffect;
import androidx.compose.foundation.gestures.FlingBehavior;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScope;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.BoxWithConstraintsScope;
import androidx.compose.foundation.layout.ColumnKt;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.ColumnScopeInstance;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.layout.RowKt;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.RowScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.lazy.LazyDslKt;
import androidx.compose.foundation.lazy.LazyItemScope;
import androidx.compose.foundation.lazy.LazyListScope;
import androidx.compose.foundation.lazy.LazyListState;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocal;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.GraphicsLayerModifierKt;
import androidx.compose.ui.graphics.GraphicsLayerScope;
import androidx.compose.ui.graphics.Shape;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.CompositionLocalsKt;
import androidx.compose.ui.semantics.Role;
import androidx.compose.ui.unit.Constraints;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.Dp;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;
import kotlin.ranges.RangesKt;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/layout/BoxWithConstraintsScope;", "invoke", "(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V"}, k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class YearKt$HeatGrid$1 extends Lambda implements Function3<BoxWithConstraintsScope, Composer, Integer, Unit> {
    final /* synthetic */ boolean $busy;
    final /* synthetic */ LocalDate $end;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $fold;
    final /* synthetic */ boolean $hidden;
    final /* synthetic */ LocalDate $lastMonday;
    final /* synthetic */ Map<YearMonth, Map<LocalDate, DayRuns>> $loaded;
    final /* synthetic */ Function1<LocalDate, Unit> $openWeek;
    final /* synthetic */ PreviewState $previews;
    final /* synthetic */ Function0<Unit> $retry;
    final /* synthetic */ long $rim;
    final /* synthetic */ int $rows;
    final /* synthetic */ Function0<Float> $scatter;
    final /* synthetic */ LocalDate $start;
    final /* synthetic */ String $status;
    final /* synthetic */ int $targetRow;
    final /* synthetic */ LocalDate $today;
    final /* synthetic */ View $view;
    final /* synthetic */ LazyListState $weeks;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    YearKt$HeatGrid$1(boolean z, LazyListState lazyListState, int i, LocalDate localDate, LocalDate localDate2, LocalDate localDate3, LocalDate localDate4, Animatable<Float, AnimationVector1D> animatable, Function0<Float> function0, Function1<? super LocalDate, Unit> function1, Map<YearMonth, ? extends Map<LocalDate, DayRuns>> map, PreviewState previewState, int i2, long j, View view, String str, boolean z2, Function0<Unit> function02) {
        super(3);
        this.$hidden = z;
        this.$weeks = lazyListState;
        this.$rows = i;
        this.$lastMonday = localDate;
        this.$start = localDate2;
        this.$end = localDate3;
        this.$today = localDate4;
        this.$fold = animatable;
        this.$scatter = function0;
        this.$openWeek = function1;
        this.$loaded = map;
        this.$previews = previewState;
        this.$targetRow = i2;
        this.$rim = j;
        this.$view = view;
        this.$status = str;
        this.$busy = z2;
        this.$retry = function02;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
        invoke((BoxWithConstraintsScope) p1, (Composer) p2, ((Number) p3).intValue());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Modifier invoke$chrome(final Animatable<Float, AnimationVector1D> animatable, final Function0<Float> function0, final float x, final float y) {
        return GraphicsLayerModifierKt.graphicsLayer(Modifier.Companion, new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$HeatGrid$1$chrome$1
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
                float gap = 1.0f - ((Number) animatable.getValue()).floatValue();
                float travel = gap * gap;
                float f = x * travel;
                long arg0$iv = $this$graphicsLayer.getSize-NH-jbRc();
                int bits$iv$iv$iv = (int) (arg0$iv >> 32);
                $this$graphicsLayer.setTranslationX(f * Float.intBitsToFloat(bits$iv$iv$iv));
                float f2 = y * travel;
                long arg0$iv2 = $this$graphicsLayer.getSize-NH-jbRc();
                int bits$iv$iv$iv2 = (int) (4294967295L & arg0$iv2);
                $this$graphicsLayer.setTranslationY(f2 * Float.intBitsToFloat(bits$iv$iv$iv2));
                $this$graphicsLayer.setRotationZ(x * travel * 12.0f);
                $this$graphicsLayer.setAlpha(RangesKt.coerceIn(1 - (((Number) function0.invoke()).floatValue() * 3), 0.0f, 1.0f) * YearKt.glassEase(((Number) animatable.getValue()).floatValue() * 2.0f));
            }
        });
    }

    public final void invoke(BoxWithConstraintsScope $this$BoxWithConstraints, Composer $composer, int $changed) {
        Function0 factory$iv$iv$iv;
        Function0 factory$iv$iv$iv2;
        String str;
        LazyListState lazyListState;
        final boolean z;
        String str2;
        final Animatable<Float, AnimationVector1D> animatable;
        float f;
        Object value$iv;
        Function0 factory$iv$iv$iv3;
        Function0 factory$iv$iv$iv4;
        Function0 factory$iv$iv$iv5;
        Intrinsics.checkNotNullParameter($this$BoxWithConstraints, "$this$BoxWithConstraints");
        int $dirty = $changed;
        if (($changed & 6) == 0) {
            $dirty |= $composer.changed($this$BoxWithConstraints) ? 4 : 2;
        }
        if (($dirty & 19) == 18 && $composer.getSkipping()) {
            $composer.skipToGroupEnd();
            return;
        }
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-376000531, $dirty, -1, "explorer.HeatGrid.<anonymous> (Year.kt:746)");
        }
        CompositionLocal this_$iv = CompositionLocalsKt.getLocalDensity();
        ComposerKt.sourceInformationMarkerStart($composer, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
        Object objConsume = $composer.consume(this_$iv);
        ComposerKt.sourceInformationMarkerEnd($composer);
        Density $this$invoke_u24lambda_u240 = (Density) objConsume;
        float arg0$iv = $this$BoxWithConstraints.getMaxWidth-D9Ej5fM();
        float other$iv = Dp.constructor-impl(84);
        final float side = $this$invoke_u24lambda_u240.toDp-u2uoSUM((int) ($this$invoke_u24lambda_u240.toPx-0680j_4(Dp.constructor-impl(arg0$iv - other$iv)) / 7));
        final float w = Constraints.getMaxWidth-impl($this$BoxWithConstraints.getConstraints-msEJaDk());
        final float h = Constraints.getMaxHeight-impl($this$BoxWithConstraints.getConstraints-msEJaDk());
        Modifier modifier$iv = SizeKt.fillMaxSize$default(Modifier.Companion, 0.0f, 1, (Object) null);
        Alignment.Horizontal horizontalAlignment$iv = Alignment.Companion.getCenterHorizontally();
        boolean z2 = this.$hidden;
        LazyListState lazyListState2 = this.$weeks;
        final int i = this.$rows;
        final LocalDate localDate = this.$lastMonday;
        final LocalDate localDate2 = this.$start;
        final LocalDate localDate3 = this.$end;
        final LocalDate localDate4 = this.$today;
        Animatable<Float, AnimationVector1D> animatable2 = this.$fold;
        final Function0<Float> function0 = this.$scatter;
        final Function1<LocalDate, Unit> function1 = this.$openWeek;
        final Map<YearMonth, Map<LocalDate, DayRuns>> map = this.$loaded;
        final PreviewState previewState = this.$previews;
        final int i2 = this.$targetRow;
        final long j = this.$rim;
        final View view = this.$view;
        String str3 = this.$status;
        boolean z3 = this.$busy;
        Function0<Unit> function02 = this.$retry;
        ComposerKt.sourceInformationMarkerStart($composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
        Arrangement.Vertical verticalArrangement$iv = Arrangement.INSTANCE.getTop();
        MeasurePolicy measurePolicy$iv = ColumnKt.columnMeasurePolicy(verticalArrangement$iv, horizontalAlignment$iv, $composer, ((390 >> 3) & 14) | ((390 >> 3) & 112));
        int $changed$iv$iv = (390 << 3) & 112;
        ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
        int compositeKeyHash$iv$iv = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
        CompositionLocalMap localMap$iv$iv = $composer.getCurrentCompositionLocalMap();
        Modifier materialized$iv$iv = ComposedModifierKt.materializeModifier($composer, modifier$iv);
        Function0 factory$iv$iv$iv6 = ComposeUiNode.Companion.getConstructor();
        int $changed$iv$iv$iv = (($changed$iv$iv << 6) & 896) | 6;
        ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
        if (!($composer.getApplier() instanceof Applier)) {
            ComposablesKt.invalidApplier();
        }
        $composer.startReusableNode();
        if ($composer.getInserting()) {
            factory$iv$iv$iv = factory$iv$iv$iv6;
            $composer.createNode(factory$iv$iv$iv);
        } else {
            factory$iv$iv$iv = factory$iv$iv$iv6;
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
        int i3 = ($changed$iv$iv$iv >> 6) & 14;
        ComposerKt.sourceInformationMarkerStart($composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
        int i4 = ((390 >> 6) & 112) | 6;
        ColumnScope $this$invoke_u24lambda_u247 = ColumnScopeInstance.INSTANCE;
        Modifier modifier$iv$iv = SizeKt.height-3ABfNKs(invoke$chrome(animatable2, function0, 0.0f, -4.0f), Dp.constructor-impl(26));
        Alignment.Vertical verticalAlignment$iv = Alignment.Companion.getCenterVertically();
        ComposerKt.sourceInformationMarkerStart($composer, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
        Arrangement.Horizontal horizontalArrangement$iv = Arrangement.INSTANCE.getStart();
        MeasurePolicy measurePolicy$iv2 = RowKt.rowMeasurePolicy(horizontalArrangement$iv, verticalAlignment$iv, $composer, ((384 >> 3) & 14) | ((384 >> 3) & 112));
        int $changed$iv$iv2 = (384 << 3) & 112;
        ComposerKt.sourceInformationMarkerStart($composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
        int compositeKeyHash$iv$iv2 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
        CompositionLocalMap localMap$iv$iv2 = $composer.getCurrentCompositionLocalMap();
        Modifier materialized$iv$iv2 = ComposedModifierKt.materializeModifier($composer, modifier$iv$iv);
        Function0 factory$iv$iv$iv7 = ComposeUiNode.Companion.getConstructor();
        int $changed$iv$iv$iv2 = (($changed$iv$iv2 << 6) & 896) | 6;
        ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
        if (!($composer.getApplier() instanceof Applier)) {
            ComposablesKt.invalidApplier();
        }
        $composer.startReusableNode();
        if ($composer.getInserting()) {
            factory$iv$iv$iv2 = factory$iv$iv$iv7;
            $composer.createNode(factory$iv$iv$iv2);
        } else {
            factory$iv$iv$iv2 = factory$iv$iv$iv7;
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
        int i5 = ($changed$iv$iv$iv2 >> 6) & 14;
        ComposerKt.sourceInformationMarkerStart($composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
        RowScope rowScope = RowScopeInstance.INSTANCE;
        int i6 = ((384 >> 6) & 112) | 6;
        $composer.startReplaceGroup(-753908415);
        for (String day : CollectionsKt.listOf(new String[]{"Mon", "Tue", "Wed", "Thu", "Fri", "Sat", "Sun"})) {
            YearKt.m118LabelT042LqI(day, 11.0f, YearKt.gray, SizeKt.width-3ABfNKs(Modifier.Companion, side), false, $composer, 432, 16);
            materialized$iv$iv2 = materialized$iv$iv2;
        }
        $composer.endReplaceGroup();
        ComposerKt.sourceInformationMarkerEnd($composer);
        $composer.endNode();
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        Modifier modifierWeight$default = ColumnScope.weight$default($this$invoke_u24lambda_u247, SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), 1.0f, false, 2, (Object) null);
        boolean z4 = !z2;
        Alignment.Horizontal centerHorizontally = Alignment.Companion.getCenterHorizontally();
        $composer.startReplaceGroup(-1224400529);
        boolean invalid$iv = $composer.changedInstance(view) | $composer.changed(i) | $composer.changedInstance(localDate) | $composer.changedInstance(localDate2) | $composer.changedInstance(localDate3) | $composer.changed(side) | $composer.changedInstance(localDate4) | $composer.changedInstance(animatable2) | $composer.changed(function0) | $composer.changed(z2) | $composer.changed(function1) | $composer.changedInstance(map) | $composer.changedInstance(previewState) | $composer.changed(i2) | $composer.changed(w) | $composer.changed(h) | $composer.changed(j);
        Object it$iv = $composer.rememberedValue();
        if (invalid$iv || it$iv == Composer.Companion.getEmpty()) {
            str = "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo";
            lazyListState = lazyListState2;
            z = z2;
            str2 = "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh";
            animatable = animatable2;
            f = 0.0f;
            value$iv = new Function1<LazyListScope, Unit>() { // from class: explorer.YearKt$HeatGrid$1$1$2$1
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(1);
                }

                /* compiled from: Year.kt */
                @Metadata(d1 = {"\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n¢\u0006\u0004\b\u0005\u0010\u0006"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/lazy/LazyItemScope;", "index", "", "invoke", "(Landroidx/compose/foundation/lazy/LazyItemScope;ILandroidx/compose/runtime/Composer;I)V"}, k = 3, mv = {2, 1, 0}, xi = 48)
                /* renamed from: explorer.YearKt$HeatGrid$1$1$2$1$1, reason: invalid class name */
                static final class AnonymousClass1 extends Lambda implements Function4<LazyItemScope, Integer, Composer, Integer, Unit> {
                    final /* synthetic */ LocalDate $end;
                    final /* synthetic */ Animatable<Float, AnimationVector1D> $fold;
                    final /* synthetic */ float $h;
                    final /* synthetic */ boolean $hidden;
                    final /* synthetic */ LocalDate $lastMonday;
                    final /* synthetic */ Map<YearMonth, Map<LocalDate, DayRuns>> $loaded;
                    final /* synthetic */ Function1<LocalDate, Unit> $openWeek;
                    final /* synthetic */ PreviewState $previews;
                    final /* synthetic */ long $rim;
                    final /* synthetic */ Function0<Float> $scatter;
                    final /* synthetic */ float $side;
                    final /* synthetic */ LocalDate $start;
                    final /* synthetic */ int $targetRow;
                    final /* synthetic */ LocalDate $today;
                    final /* synthetic */ View $view;
                    final /* synthetic */ float $w;

                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                    /* JADX WARN: Multi-variable type inference failed */
                    AnonymousClass1(LocalDate localDate, float f, LocalDate localDate2, LocalDate localDate3, LocalDate localDate4, boolean z, Function1<? super LocalDate, Unit> function1, Animatable<Float, AnimationVector1D> animatable, Function0<Float> function0, Map<YearMonth, ? extends Map<LocalDate, DayRuns>> map, PreviewState previewState, int i, float f2, float f3, long j, View view) {
                        super(4);
                        this.$lastMonday = localDate;
                        this.$side = f;
                        this.$today = localDate2;
                        this.$start = localDate3;
                        this.$end = localDate4;
                        this.$hidden = z;
                        this.$openWeek = function1;
                        this.$fold = animatable;
                        this.$scatter = function0;
                        this.$loaded = map;
                        this.$previews = previewState;
                        this.$targetRow = i;
                        this.$w = f2;
                        this.$h = f3;
                        this.$rim = j;
                        this.$view = view;
                    }

                    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3, Object p4) {
                        invoke((LazyItemScope) p1, ((Number) p2).intValue(), (Composer) p3, ((Number) p4).intValue());
                        return Unit.INSTANCE;
                    }

                    /* JADX INFO: Access modifiers changed from: private */
                    public static final float invoke$lambda$12$lambda$11$lambda$5(State<Float> state) {
                        Object thisObj$iv = state.getValue();
                        return ((Number) thisObj$iv).floatValue();
                    }

                    /* JADX WARN: Removed duplicated region for block: B:128:0x050b  */
                    /* JADX WARN: Removed duplicated region for block: B:131:0x0562  */
                    /* JADX WARN: Removed duplicated region for block: B:132:0x0565  */
                    /* JADX WARN: Removed duplicated region for block: B:135:0x0580  */
                    /* JADX WARN: Removed duplicated region for block: B:136:0x0582  */
                    /* JADX WARN: Removed duplicated region for block: B:139:0x05d3  */
                    /* JADX WARN: Removed duplicated region for block: B:143:0x0625  */
                    /* JADX WARN: Removed duplicated region for block: B:147:0x06ad  */
                    /* JADX WARN: Removed duplicated region for block: B:148:0x06c7  */
                    /* JADX WARN: Removed duplicated region for block: B:154:0x06eb  */
                    /* JADX WARN: Removed duplicated region for block: B:155:0x0707  */
                    /* JADX WARN: Removed duplicated region for block: B:190:0x08d8  */
                    /* JADX WARN: Removed duplicated region for block: B:200:? A[RETURN, SYNTHETIC] */
                    /* JADX WARN: Removed duplicated region for block: B:64:0x027c  */
                    /* JADX WARN: Removed duplicated region for block: B:67:0x0301  */
                    /* JADX WARN: Removed duplicated region for block: B:70:0x030d  */
                    /* JADX WARN: Removed duplicated region for block: B:71:0x0313  */
                    /* JADX WARN: Removed duplicated region for block: B:82:0x03aa  */
                    /* JADX WARN: Removed duplicated region for block: B:90:0x0408  */
                    /* JADX WARN: Removed duplicated region for block: B:94:0x042d  */
                    /*
                        Code decompiled incorrectly, please refer to instructions dump.
                        To view partially-correct add '--show-bad-code' argument
                    */
                    public final void invoke(androidx.compose.foundation.lazy.LazyItemScope r97, final int r98, androidx.compose.runtime.Composer r99, int r100) {
                        /*
                            Method dump skipped, instructions count: 2268
                            To view this dump add '--comments-level debug' option
                        */
                        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$HeatGrid$1$1$2$1.AnonymousClass1.invoke(androidx.compose.foundation.lazy.LazyItemScope, int, androidx.compose.runtime.Composer, int):void");
                    }
                }

                public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                    invoke((LazyListScope) p1);
                    return Unit.INSTANCE;
                }

                public final void invoke(LazyListScope $this$LazyColumn) {
                    Intrinsics.checkNotNullParameter($this$LazyColumn, "$this$LazyColumn");
                    LazyListScope.items$default($this$LazyColumn, i, (Function1) null, (Function1) null, ComposableLambdaKt.composableLambdaInstance(454050945, true, new AnonymousClass1(localDate, side, localDate4, localDate2, localDate3, z, function1, animatable, function0, map, previewState, i2, w, h, j, view)), 6, (Object) null);
                }
            };
            $composer.updateRememberedValue(value$iv);
        } else {
            value$iv = it$iv;
            z = z2;
            lazyListState = lazyListState2;
            str = "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo";
            str2 = "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh";
            f = 0.0f;
            animatable = animatable2;
        }
        $composer.endReplaceGroup();
        LazyDslKt.LazyColumn(modifierWeight$default, lazyListState, (PaddingValues) null, true, (Arrangement.Vertical) null, centerHorizontally, (FlingBehavior) null, z4, (OverscrollEffect) null, (Function1) value$iv, $composer, 199680, 340);
        Animatable<Float, AnimationVector1D> animatable3 = animatable;
        Modifier modifier$iv2 = SizeKt.height-3ABfNKs(SizeKt.width-3ABfNKs(invoke$chrome(animatable3, function0, f, 2.0f), Dp.constructor-impl(7 * side)), Dp.constructor-impl(30));
        Arrangement.Horizontal horizontalArrangement$iv2 = Arrangement.INSTANCE.getSpaceBetween();
        Alignment.Vertical verticalAlignment$iv2 = Alignment.Companion.getCenterVertically();
        int $changed$iv = 432;
        ComposerKt.sourceInformationMarkerStart($composer, 693286680, str);
        MeasurePolicy measurePolicy$iv3 = RowKt.rowMeasurePolicy(horizontalArrangement$iv2, verticalAlignment$iv2, $composer, ((432 >> 3) & 14) | ((432 >> 3) & 112));
        int $changed$iv$iv3 = (432 << 3) & 112;
        String str4 = str2;
        ComposerKt.sourceInformationMarkerStart($composer, -1323940314, str4);
        int compositeKeyHash$iv$iv3 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
        CompositionLocalMap localMap$iv$iv3 = $composer.getCurrentCompositionLocalMap();
        Modifier materialized$iv$iv3 = ComposedModifierKt.materializeModifier($composer, modifier$iv2);
        Function0 factory$iv$iv$iv8 = ComposeUiNode.Companion.getConstructor();
        int $changed$iv$iv$iv3 = (($changed$iv$iv3 << 6) & 896) | 6;
        ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
        if (!($composer.getApplier() instanceof Applier)) {
            ComposablesKt.invalidApplier();
        }
        $composer.startReusableNode();
        if ($composer.getInserting()) {
            factory$iv$iv$iv3 = factory$iv$iv$iv8;
            $composer.createNode(factory$iv$iv$iv3);
        } else {
            factory$iv$iv$iv3 = factory$iv$iv$iv8;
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
        int $changed$iv2 = ($changed$iv$iv$iv3 >> 6) & 14;
        int i7 = 0;
        ComposerKt.sourceInformationMarkerStart($composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
        RowScope rowScope2 = RowScopeInstance.INSTANCE;
        int i8 = ((432 >> 6) & 112) | 6;
        $composer.startReplaceGroup(-1417950203);
        Iterable $this$forEachIndexed$iv = YearKt.legend;
        int index$iv = 0;
        for (Object item$iv : $this$forEachIndexed$iv) {
            int index$iv2 = index$iv + 1;
            if (index$iv < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            String text = (String) item$iv;
            int i9 = index$iv;
            Iterable $this$forEachIndexed$iv2 = $this$forEachIndexed$iv;
            Alignment.Vertical verticalAlignment$iv3 = Alignment.Companion.getCenterVertically();
            int $changed$iv3 = $changed$iv2;
            ComposerKt.sourceInformationMarkerStart($composer, 693286680, str);
            Modifier modifier$iv3 = Modifier.Companion;
            Arrangement.Horizontal horizontalArrangement$iv3 = Arrangement.INSTANCE.getStart();
            String str5 = str;
            MeasurePolicy measurePolicy$iv4 = RowKt.rowMeasurePolicy(horizontalArrangement$iv3, verticalAlignment$iv3, $composer, ((384 >> 3) & 14) | ((384 >> 3) & 112));
            int $changed$iv$iv4 = (384 << 3) & 112;
            ComposerKt.sourceInformationMarkerStart($composer, -1323940314, str4);
            int compositeKeyHash$iv$iv4 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
            CompositionLocalMap localMap$iv$iv4 = $composer.getCurrentCompositionLocalMap();
            int $changed$iv4 = $changed$iv;
            Modifier materialized$iv$iv4 = ComposedModifierKt.materializeModifier($composer, modifier$iv3);
            Function0 factory$iv$iv$iv9 = ComposeUiNode.Companion.getConstructor();
            int $changed$iv$iv$iv4 = (($changed$iv$iv4 << 6) & 896) | 6;
            int i10 = i7;
            ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!($composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            $composer.startReusableNode();
            if ($composer.getInserting()) {
                factory$iv$iv$iv5 = factory$iv$iv$iv9;
                $composer.createNode(factory$iv$iv$iv5);
            } else {
                factory$iv$iv$iv5 = factory$iv$iv$iv9;
                $composer.useNode();
            }
            Composer $this$Layout_u24lambda_u240$iv$iv4 = Updater.constructor-impl($composer);
            int $changed$iv$iv5 = $changed$iv$iv3;
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, measurePolicy$iv4, ComposeUiNode.Companion.getSetMeasurePolicy());
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, localMap$iv$iv4, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
            Function2 block$iv$iv$iv4 = ComposeUiNode.Companion.getSetCompositeKeyHash();
            if ($this$Layout_u24lambda_u240$iv$iv4.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv4.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv4))) {
                $this$Layout_u24lambda_u240$iv$iv4.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv4));
                $this$Layout_u24lambda_u240$iv$iv4.apply(Integer.valueOf(compositeKeyHash$iv$iv4), block$iv$iv$iv4);
            }
            Updater.set-impl($this$Layout_u24lambda_u240$iv$iv4, materialized$iv$iv4, ComposeUiNode.Companion.getSetModifier());
            int i11 = ($changed$iv$iv$iv4 >> 6) & 14;
            ComposerKt.sourceInformationMarkerStart($composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScope rowScope3 = RowScopeInstance.INSTANCE;
            int i12 = ((384 >> 6) & 112) | 6;
            BoxKt.Box(BackgroundKt.background-bw27NRU$default(SizeKt.size-3ABfNKs(Modifier.Companion, Dp.constructor-impl(9)), ((Color) YearKt.palette.get(i9)).unbox-impl(), (Shape) null, 2, (Object) null), $composer, 0);
            YearKt.m118LabelT042LqI(text, 10.0f, Color.Companion.getLightGray-0d7_KjU(), PaddingKt.padding-qDBjuR0$default(Modifier.Companion, Dp.constructor-impl(3), 0.0f, 0.0f, 0.0f, 14, (Object) null), false, $composer, 3504, 16);
            ComposerKt.sourceInformationMarkerEnd($composer);
            $composer.endNode();
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            ComposerKt.sourceInformationMarkerEnd($composer);
            index$iv = index$iv2;
            $this$forEachIndexed$iv = $this$forEachIndexed$iv2;
            $changed$iv2 = $changed$iv3;
            str = str5;
            $changed$iv = $changed$iv4;
            i7 = i10;
            $changed$iv$iv3 = $changed$iv$iv5;
        }
        $composer.endReplaceGroup();
        YearKt.m118LabelT042LqI("km", 10.0f, 0L, null, false, $composer, 54, 28);
        ComposerKt.sourceInformationMarkerEnd($composer);
        $composer.endNode();
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        ComposerKt.sourceInformationMarkerEnd($composer);
        Modifier modifier$iv4 = SizeKt.height-3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.Companion, 0.0f, 1, (Object) null), Dp.constructor-impl(22));
        Alignment contentAlignment$iv = Alignment.Companion.getCenter();
        ComposerKt.sourceInformationMarkerStart($composer, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
        MeasurePolicy measurePolicy$iv5 = BoxKt.maybeCachedBoxMeasurePolicy(contentAlignment$iv, false);
        int $changed$iv$iv6 = (54 << 3) & 112;
        ComposerKt.sourceInformationMarkerStart($composer, -1323940314, str4);
        int compositeKeyHash$iv$iv5 = ComposablesKt.getCurrentCompositeKeyHash($composer, 0);
        CompositionLocalMap localMap$iv$iv5 = $composer.getCurrentCompositionLocalMap();
        Modifier materialized$iv$iv5 = ComposedModifierKt.materializeModifier($composer, modifier$iv4);
        Function0 factory$iv$iv$iv10 = ComposeUiNode.Companion.getConstructor();
        int $changed$iv$iv$iv5 = (($changed$iv$iv6 << 6) & 896) | 6;
        ComposerKt.sourceInformationMarkerStart($composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
        if (!($composer.getApplier() instanceof Applier)) {
            ComposablesKt.invalidApplier();
        }
        $composer.startReusableNode();
        if ($composer.getInserting()) {
            factory$iv$iv$iv4 = factory$iv$iv$iv10;
            $composer.createNode(factory$iv$iv$iv4);
        } else {
            factory$iv$iv$iv4 = factory$iv$iv$iv10;
            $composer.useNode();
        }
        Composer $this$Layout_u24lambda_u240$iv$iv5 = Updater.constructor-impl($composer);
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv5, measurePolicy$iv5, ComposeUiNode.Companion.getSetMeasurePolicy());
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv5, localMap$iv$iv5, ComposeUiNode.Companion.getSetResolvedCompositionLocals());
        Function2 block$iv$iv$iv5 = ComposeUiNode.Companion.getSetCompositeKeyHash();
        if ($this$Layout_u24lambda_u240$iv$iv5.getInserting() || !Intrinsics.areEqual($this$Layout_u24lambda_u240$iv$iv5.rememberedValue(), Integer.valueOf(compositeKeyHash$iv$iv5))) {
            $this$Layout_u24lambda_u240$iv$iv5.updateRememberedValue(Integer.valueOf(compositeKeyHash$iv$iv5));
            $this$Layout_u24lambda_u240$iv$iv5.apply(Integer.valueOf(compositeKeyHash$iv$iv5), block$iv$iv$iv5);
        }
        Updater.set-impl($this$Layout_u24lambda_u240$iv$iv5, materialized$iv$iv5, ComposeUiNode.Companion.getSetModifier());
        int i13 = ($changed$iv$iv$iv5 >> 6) & 14;
        ComposerKt.sourceInformationMarkerStart($composer, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
        BoxScope boxScope = BoxScopeInstance.INSTANCE;
        int i14 = ((54 >> 6) & 112) | 6;
        $composer.startReplaceGroup(-371808539);
        if (str3.length() > 0) {
            YearKt.m118LabelT042LqI(str3, 11.0f, YearKt.gray, PaddingKt.padding-3ABfNKs(ClickableKt.clickable-XHw0xAI$default(invoke$chrome(animatable3, function0, 0.0f, 2.0f), (z3 || z) ? false : true, (String) null, (Role) null, function02, 6, (Object) null), Dp.constructor-impl(3)), false, $composer, 432, 16);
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
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
    }
}
