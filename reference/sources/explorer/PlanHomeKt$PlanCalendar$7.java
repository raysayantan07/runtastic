package explorer;

import android.content.Context;
import android.content.SharedPreferences;
import androidx.compose.foundation.layout.BoxWithConstraintsScope;
import androidx.compose.foundation.pager.PagerState;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import androidx.compose.ui.semantics.SemanticsPropertiesKt;
import androidx.compose.ui.semantics.SemanticsPropertyReceiver;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.ZoneId;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.sync.Mutex;

/* compiled from: PlanHome.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PlanCalendar$7 implements Function3<BoxWithConstraintsScope, Composer, Integer, Unit> {
    final /* synthetic */ SnapshotStateMap<YearMonth, Boolean> $active;
    final /* synthetic */ Context $app;
    final /* synthetic */ boolean $busy;
    final /* synthetic */ MutableState<Boolean> $direct$delegate;
    final /* synthetic */ SnapshotStateMap<LocalDate, Mark> $draft;
    final /* synthetic */ MutableState<Boolean> $editing$delegate;
    final /* synthetic */ MutableState<String> $editorDate$delegate;
    final /* synthetic */ SnapshotStateMap<YearMonth, String> $errors;
    final /* synthetic */ MutableState<String> $feedback$delegate;
    final /* synthetic */ MutableState<LocalDate> $first$delegate;
    final /* synthetic */ Mutex $gate;
    final /* synthetic */ boolean $inner;
    final /* synthetic */ SnapshotStateMap<YearMonth, MonthIndex> $loaded;
    final /* synthetic */ MutableState<Boolean> $menu$delegate;
    final /* synthetic */ YearMonth $month;
    final /* synthetic */ YearMonth $origin;
    final /* synthetic */ PagerState $pager;
    final /* synthetic */ SharedPreferences $prefs;
    final /* synthetic */ PreviewState $previews;
    final /* synthetic */ SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> $records;
    final /* synthetic */ SnapshotStateMap<LocalDate, Mark> $saved;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ MutableState<LocalDate> $today$delegate;
    final /* synthetic */ ZoneId $zone;

    PlanHomeKt$PlanCalendar$7(YearMonth yearMonth, boolean z, PagerState pagerState, SnapshotStateMap<YearMonth, String> snapshotStateMap, MutableState<Boolean> mutableState, CoroutineScope coroutineScope, YearMonth yearMonth2, SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> snapshotStateMap2, PreviewState previewState, SharedPreferences sharedPreferences, MutableState<String> mutableState2, MutableState<LocalDate> mutableState3, SnapshotStateMap<LocalDate, Mark> snapshotStateMap3, SnapshotStateMap<LocalDate, Mark> snapshotStateMap4, MutableState<Boolean> mutableState4, MutableState<LocalDate> mutableState5, MutableState<Boolean> mutableState6, MutableState<String> mutableState7, boolean z2, ZoneId zoneId, Context context, Mutex mutex, SnapshotStateMap<YearMonth, Boolean> snapshotStateMap5, SnapshotStateMap<YearMonth, MonthIndex> snapshotStateMap6) {
        this.$month = yearMonth;
        this.$inner = z;
        this.$pager = pagerState;
        this.$errors = snapshotStateMap;
        this.$menu$delegate = mutableState;
        this.$scope = coroutineScope;
        this.$origin = yearMonth2;
        this.$records = snapshotStateMap2;
        this.$previews = previewState;
        this.$prefs = sharedPreferences;
        this.$editorDate$delegate = mutableState2;
        this.$today$delegate = mutableState3;
        this.$draft = snapshotStateMap3;
        this.$saved = snapshotStateMap4;
        this.$editing$delegate = mutableState4;
        this.$first$delegate = mutableState5;
        this.$direct$delegate = mutableState6;
        this.$feedback$delegate = mutableState7;
        this.$busy = z2;
        this.$zone = zoneId;
        this.$app = context;
        this.$gate = mutex;
        this.$active = snapshotStateMap5;
        this.$loaded = snapshotStateMap6;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
        invoke((BoxWithConstraintsScope) p1, (Composer) p2, ((Number) p3).intValue());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$19$lambda$6$lambda$5$lambda$2$lambda$1(MutableState $menu$delegate) {
        PlanHomeKt.PlanCalendar_942rkJo$lambda$38($menu$delegate, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$19$lambda$6$lambda$5$lambda$4$lambda$3(MutableState $menu$delegate) {
        PlanHomeKt.PlanCalendar_942rkJo$lambda$38($menu$delegate, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$19$lambda$18$lambda$13$lambda$10$lambda$9(YearMonth $month, SnapshotStateMap $active, SnapshotStateMap $loaded, SnapshotStateMap $errors, CoroutineScope $scope, MutableState $today$delegate, Mutex $gate, Context $app, SnapshotStateMap $records, ZoneId $zone) {
        Intrinsics.checkNotNull($month);
        YearMonth yearMonthNow = YearMonth.now();
        Intrinsics.checkNotNullExpressionValue(yearMonthNow, "now(...)");
        for (YearMonth yearMonth : WorkoutCacheKt.prefetchMonths($month, yearMonthNow)) {
            Intrinsics.checkNotNull(yearMonth);
            PlanHomeKt.PlanCalendar_942rkJo$request($active, $loaded, $errors, $scope, $today$delegate, $gate, $app, $records, $zone, yearMonth, true);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$19$lambda$18$lambda$13$lambda$12$lambda$11(String $error, SemanticsPropertyReceiver $this$semantics) {
        Intrinsics.checkNotNullParameter($this$semantics, "$this$semantics");
        SemanticsPropertiesKt.setContentDescription($this$semantics, $error == null ? "Refresh Samsung Health" : $error);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$19$lambda$18$lambda$15$lambda$14(MutableState $direct$delegate, MutableState $editing$delegate, boolean it) {
        PlanHomeKt.PlanCalendar_942rkJo$lambda$55($direct$delegate, it);
        PlanHomeKt.PlanCalendar_942rkJo$lambda$52($editing$delegate, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$19$lambda$18$lambda$17$lambda$16(SnapshotStateMap $draft, SharedPreferences $prefs, SnapshotStateMap $saved, MutableState $first$delegate, MutableState $editing$delegate, MutableState $feedback$delegate) {
        PlanHomeKt.PlanCalendar_942rkJo$save($prefs, $saved, (Map) $draft);
        PlanHomeKt.PlanCalendar_942rkJo$reset($draft, $first$delegate, $editing$delegate, $feedback$delegate);
        return Unit.INSTANCE;
    }

    /* JADX WARN: Removed duplicated region for block: B:145:0x0a9e  */
    /* JADX WARN: Removed duplicated region for block: B:146:0x0aa5  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void invoke(androidx.compose.foundation.layout.BoxWithConstraintsScope r138, androidx.compose.runtime.Composer r139, int r140) {
        /*
            Method dump skipped, instructions count: 3038
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt$PlanCalendar$7.invoke(androidx.compose.foundation.layout.BoxWithConstraintsScope, androidx.compose.runtime.Composer, int):void");
    }
}
