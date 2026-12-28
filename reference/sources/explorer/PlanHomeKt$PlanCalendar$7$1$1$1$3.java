package explorer;

import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.pager.PagerState;
import androidx.compose.material3.AndroidMenu_androidKt;
import androidx.compose.material3.MenuItemColors;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.text.font.FontFamily;
import androidx.compose.ui.text.font.FontStyle;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.text.style.TextAlign;
import androidx.compose.ui.text.style.TextDecoration;
import java.time.YearMonth;
import java.time.format.TextStyle;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Locale;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.collections.LongIterator;
import kotlin.coroutines.CoroutineContext;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlin.ranges.LongRange;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;

/* compiled from: PlanHome.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PlanCalendar$7$1$1$1$3 implements Function3<ColumnScope, Composer, Integer, Unit> {
    final /* synthetic */ MutableState<Boolean> $menu$delegate;
    final /* synthetic */ YearMonth $origin;
    final /* synthetic */ PagerState $pager;
    final /* synthetic */ CoroutineScope $scope;

    PlanHomeKt$PlanCalendar$7$1$1$1$3(CoroutineScope coroutineScope, PagerState pagerState, YearMonth yearMonth, MutableState<Boolean> mutableState) {
        this.$scope = coroutineScope;
        this.$pager = pagerState;
        this.$origin = yearMonth;
        this.$menu$delegate = mutableState;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
        invoke((ColumnScope) p1, (Composer) p2, ((Number) p3).intValue());
        return Unit.INSTANCE;
    }

    public final void invoke(ColumnScope $this$DropdownMenu, Composer $composer, int $changed) {
        Composer composer = $composer;
        Intrinsics.checkNotNullParameter($this$DropdownMenu, "$this$DropdownMenu");
        ComposerKt.sourceInformation(composer, "C*290@13912L74,291@14024L127,289@13861L291:PlanHome.kt#vwezlt");
        if (($changed & 17) == 16 && composer.getSkipping()) {
            composer.skipToGroupEnd();
            return;
        }
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-1362650194, $changed, -1, "explorer.PlanCalendar.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (PlanHome.kt:289)");
        }
        Iterable longRange = new LongRange(0L, 11L);
        YearMonth yearMonth = this.$origin;
        Collection arrayList = new ArrayList(CollectionsKt.collectionSizeOrDefault(longRange, 10));
        LongIterator it = longRange.iterator();
        while (it.hasNext()) {
            arrayList.add(yearMonth.minusMonths(it.nextLong()));
        }
        for (final YearMonth m : (List) arrayList) {
            Function2 function2RememberComposableLambda = ComposableLambdaKt.rememberComposableLambda(384916156, true, new Function2<Composer, Integer, Unit>() { // from class: explorer.PlanHomeKt$PlanCalendar$7$1$1$1$3.2
                public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                    invoke((Composer) p1, ((Number) p2).intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer $composer2, int $changed2) {
                    ComposerKt.sourceInformation($composer2, "C290@13914L70:PlanHome.kt#vwezlt");
                    if (($changed2 & 3) == 2 && $composer2.getSkipping()) {
                        $composer2.skipToGroupEnd();
                        return;
                    }
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventStart(384916156, $changed2, -1, "explorer.PlanCalendar.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous>.<anonymous> (PlanHome.kt:290)");
                    }
                    TextKt.Text--4IGK_g(m.getMonth().getDisplayName(TextStyle.FULL, Locale.ENGLISH) + " " + m.getYear(), (Modifier) null, 0L, 0L, (FontStyle) null, (FontWeight) null, (FontFamily) null, 0L, (TextDecoration) null, (TextAlign) null, 0L, 0, false, 0, 0, (Function1) null, (androidx.compose.ui.text.TextStyle) null, $composer2, 0, 0, 131070);
                    if (ComposerKt.isTraceInProgress()) {
                        ComposerKt.traceEventEnd();
                    }
                }
            }, composer, 54);
            composer.startReplaceGroup(-1224400529);
            ComposerKt.sourceInformation(composer, "CC(remember):PlanHome.kt#9igjgp");
            boolean zChangedInstance = composer.changedInstance(this.$scope) | composer.changed(this.$pager) | composer.changedInstance(this.$origin) | composer.changedInstance(m);
            final CoroutineScope coroutineScope = this.$scope;
            final MutableState<Boolean> mutableState = this.$menu$delegate;
            final PagerState pagerState = this.$pager;
            final YearMonth yearMonth2 = this.$origin;
            Object objRememberedValue = $composer.rememberedValue();
            if (zChangedInstance || objRememberedValue == Composer.Companion.getEmpty()) {
                Object obj = new Function0() { // from class: explorer.PlanHomeKt$PlanCalendar$7$1$1$1$3$$ExternalSyntheticLambda0
                    public final Object invoke() {
                        return PlanHomeKt$PlanCalendar$7$1$1$1$3.invoke$lambda$2$lambda$1(coroutineScope, mutableState, pagerState, yearMonth2, m);
                    }
                };
                $composer.updateRememberedValue(obj);
                objRememberedValue = obj;
            }
            composer.endReplaceGroup();
            AndroidMenu_androidKt.DropdownMenuItem(function2RememberComposableLambda, (Function0) objRememberedValue, (Modifier) null, (Function2) null, (Function2) null, false, (MenuItemColors) null, (PaddingValues) null, (MutableInteractionSource) null, composer, 6, 508);
            composer = $composer;
        }
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$2$lambda$1(CoroutineScope $scope, MutableState $menu$delegate, PagerState $pager, YearMonth $origin, YearMonth $m) {
        PlanHomeKt.PlanCalendar_942rkJo$lambda$38($menu$delegate, false);
        BuildersKt.launch$default($scope, (CoroutineContext) null, (CoroutineStart) null, new PlanHomeKt$PlanCalendar$7$1$1$1$3$3$1$1($pager, $origin, $m, null), 3, (Object) null);
        return Unit.INSTANCE;
    }
}
