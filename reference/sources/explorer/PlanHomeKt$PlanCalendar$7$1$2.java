package explorer;

import android.content.SharedPreferences;
import androidx.compose.foundation.pager.PagerScope;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.State;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.NoWhenBranchMatchedException;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: PlanHome.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
final class PlanHomeKt$PlanCalendar$7$1$2 implements Function4<PagerScope, Integer, Composer, Integer, Unit> {
    final /* synthetic */ MutableState<Boolean> $direct$delegate;
    final /* synthetic */ SnapshotStateMap<LocalDate, Mark> $draft;
    final /* synthetic */ MutableState<Boolean> $editing$delegate;
    final /* synthetic */ MutableState<String> $editorDate$delegate;
    final /* synthetic */ MutableState<String> $feedback$delegate;
    final /* synthetic */ MutableState<LocalDate> $first$delegate;
    final /* synthetic */ boolean $inner;
    final /* synthetic */ YearMonth $origin;
    final /* synthetic */ SharedPreferences $prefs;
    final /* synthetic */ PreviewState $previews;
    final /* synthetic */ SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> $records;
    final /* synthetic */ SnapshotStateMap<LocalDate, Mark> $saved;
    final /* synthetic */ float $side;
    final /* synthetic */ MutableState<LocalDate> $today$delegate;

    PlanHomeKt$PlanCalendar$7$1$2(YearMonth yearMonth, boolean z, float f, SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> snapshotStateMap, PreviewState previewState, SharedPreferences sharedPreferences, MutableState<String> mutableState, MutableState<LocalDate> mutableState2, SnapshotStateMap<LocalDate, Mark> snapshotStateMap2, SnapshotStateMap<LocalDate, Mark> snapshotStateMap3, MutableState<Boolean> mutableState3, MutableState<LocalDate> mutableState4, MutableState<Boolean> mutableState5, MutableState<String> mutableState6) {
        this.$origin = yearMonth;
        this.$inner = z;
        this.$side = f;
        this.$records = snapshotStateMap;
        this.$previews = previewState;
        this.$prefs = sharedPreferences;
        this.$editorDate$delegate = mutableState;
        this.$today$delegate = mutableState2;
        this.$draft = snapshotStateMap2;
        this.$saved = snapshotStateMap3;
        this.$editing$delegate = mutableState3;
        this.$first$delegate = mutableState4;
        this.$direct$delegate = mutableState5;
        this.$feedback$delegate = mutableState6;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3, Object p4) throws NoWhenBranchMatchedException {
        invoke((PagerScope) p1, ((Number) p2).intValue(), (Composer) p3, ((Number) p4).intValue());
        return Unit.INSTANCE;
    }

    /* JADX WARN: Removed duplicated region for block: B:100:0x0657  */
    /* JADX WARN: Removed duplicated region for block: B:104:0x0679  */
    /* JADX WARN: Removed duplicated region for block: B:108:0x06d4  */
    /* JADX WARN: Removed duplicated region for block: B:112:0x06e2 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:116:0x0722  */
    /* JADX WARN: Removed duplicated region for block: B:120:0x0730  */
    /* JADX WARN: Removed duplicated region for block: B:80:0x0554  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void invoke(androidx.compose.foundation.pager.PagerScope r105, int r106, androidx.compose.runtime.Composer r107, int r108) throws kotlin.NoWhenBranchMatchedException {
        /*
            Method dump skipped, instructions count: 2090
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.PlanHomeKt$PlanCalendar$7$1$2.invoke(androidx.compose.foundation.pager.PagerScope, int, androidx.compose.runtime.Composer, int):void");
    }

    private static final Integer invoke$lambda$1(MutableState<Integer> mutableState) {
        return (Integer) ((State) mutableState).getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$15$lambda$14$lambda$13$lambda$12$lambda$5$lambda$4(int $index, MutableState $lifted$delegate, boolean it) {
        Integer numValueOf;
        if (!it) {
            Integer numInvoke$lambda$1 = invoke$lambda$1($lifted$delegate);
            if (numInvoke$lambda$1 != null && numInvoke$lambda$1.intValue() == $index) {
                numValueOf = null;
            }
            return Unit.INSTANCE;
        }
        numValueOf = Integer.valueOf($index);
        $lifted$delegate.setValue(numValueOf);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$15$lambda$14$lambda$13$lambda$12$lambda$11$lambda$10(LocalDate $date, MutableState $editorDate$delegate) {
        $editorDate$delegate.setValue($date.toString());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$15$lambda$14$lambda$13$lambda$12$lambda$7$lambda$6(LocalDate $date, SnapshotStateMap $draft, SnapshotStateMap $records, SnapshotStateMap $saved, MutableState $today$delegate, MutableState $first$delegate, MutableState $direct$delegate, MutableState $feedback$delegate) {
        Intrinsics.checkNotNull($date);
        PlanHomeKt.PlanCalendar_942rkJo$choose($draft, $records, $saved, $today$delegate, $first$delegate, $direct$delegate, $feedback$delegate, $date);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit invoke$lambda$15$lambda$14$lambda$13$lambda$12$lambda$9$lambda$8(LocalDate $date, SharedPreferences $prefs, SnapshotStateMap $saved, Mark it) {
        Intrinsics.checkNotNullParameter(it, "it");
        PlanHomeKt.PlanCalendar_942rkJo$save($prefs, $saved, MapsKt.mapOf(TuplesKt.to($date, it)));
        return Unit.INSTANCE;
    }
}
