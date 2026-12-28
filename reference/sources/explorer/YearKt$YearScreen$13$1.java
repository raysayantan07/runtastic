package explorer;

import android.content.SharedPreferences;
import android.view.View;
import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.foundation.layout.BoxWithConstraintsScope;
import androidx.compose.foundation.lazy.LazyListState;
import androidx.compose.foundation.pager.PagerState;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.FloatState;
import androidx.compose.runtime.IntState;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.State;
import androidx.compose.runtime.snapshots.SnapshotStateList;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import java.time.LocalDate;
import java.time.YearMonth;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.CoroutineContext;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Lambda;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Job;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/layout/BoxWithConstraintsScope;", "invoke", "(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V"}, k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$13$1 extends Lambda implements Function3<BoxWithConstraintsScope, Composer, Integer, Unit> {
    final /* synthetic */ int $active;
    final /* synthetic */ GoalBook $book;
    final /* synthetic */ TrainingBounds $bounds;
    final /* synthetic */ MutableState<List<BreakDays>> $breaks$delegate;
    final /* synthetic */ MutableState<Boolean> $busy$delegate;
    final /* synthetic */ Function0<Unit> $close;
    final /* synthetic */ MutableState<Boolean> $connected$delegate;
    final /* synthetic */ MutableState<Boolean> $editWeek$delegate;
    final /* synthetic */ LocalDate $endOfGrid;
    final /* synthetic */ MutableState<Boolean> $expanded$delegate;
    final /* synthetic */ LocalDate $firstGridDay;
    final /* synthetic */ MutableState<Boolean> $focusBreak$delegate;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $fold;
    final /* synthetic */ LocalDate $gridMonday;
    final /* synthetic */ boolean $historyMode;
    final /* synthetic */ MutableFloatState $kick$delegate;
    final /* synthetic */ SnapshotStateMap<YearMonth, Map<LocalDate, DayRuns>> $loaded;
    final /* synthetic */ MutableIntState $markRevision$delegate;
    final /* synthetic */ LocalDate $monday;
    final /* synthetic */ List<YearMonth> $months;
    final /* synthetic */ MutableState<Job> $movement$delegate;
    final /* synthetic */ SharedPreferences $oldPlan;
    final /* synthetic */ SnapshotStateList<Program> $plans;
    final /* synthetic */ MutableFloatState $position$delegate;
    final /* synthetic */ SharedPreferences $prefs;
    final /* synthetic */ PreviewState $previews;
    final /* synthetic */ MutableIntState $primary$delegate;
    final /* synthetic */ RaceBook $races;
    final /* synthetic */ SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> $recordings;
    final /* synthetic */ MutableState<LocalDate> $recovery$delegate;
    final /* synthetic */ MutableIntState $retry$delegate;
    final /* synthetic */ MutableIntState $revision$delegate;
    final /* synthetic */ long $rim;
    final /* synthetic */ int $rowCount;
    final /* synthetic */ Program $running;
    final /* synthetic */ List<WeekSession> $savedWeek;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ PagerState $sections;
    final /* synthetic */ MutableIntState $selected$delegate;
    final /* synthetic */ LocalDate $shown;
    final /* synthetic */ MutableState<DayEdit> $singleDay$delegate;
    final /* synthetic */ MutableIntState $slot$delegate;
    final /* synthetic */ Consistency $stats;
    final /* synthetic */ MutableState<String> $status$delegate;
    final /* synthetic */ MutableState<LocalDate> $today$delegate;
    final /* synthetic */ View $view;
    final /* synthetic */ PagerState $weekPager;
    final /* synthetic */ MutableState<WeeklyRecord> $weeklyRecord$delegate;
    final /* synthetic */ MutableState<String> $weeklyText$delegate;
    final /* synthetic */ LazyListState $weeks;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$13$1(LocalDate localDate, LocalDate localDate2, int i, MutableState<Boolean> mutableState, PreviewState previewState, int i2, List<YearMonth> list, SnapshotStateMap<YearMonth, Map<LocalDate, DayRuns>> snapshotStateMap, Animatable<Float, AnimationVector1D> animatable, TrainingBounds trainingBounds, LazyListState lazyListState, LocalDate localDate3, LocalDate localDate4, RaceBook raceBook, GoalBook goalBook, View view, MutableIntState mutableIntState, MutableState<Boolean> mutableState2, MutableFloatState mutableFloatState, Function0<Unit> function0, MutableState<Boolean> mutableState3, MutableState<Boolean> mutableState4, MutableIntState mutableIntState2, long j, CoroutineScope coroutineScope, PagerState pagerState, LocalDate localDate5, PagerState pagerState2, MutableState<LocalDate> mutableState5, MutableState<String> mutableState6, Program program, List<WeekSession> list2, Consistency consistency, SnapshotStateMap<YearMonth, Map<LocalDate, List<SessionRef>>> snapshotStateMap2, SharedPreferences sharedPreferences, SharedPreferences sharedPreferences2, MutableState<DayEdit> mutableState7, MutableIntState mutableIntState3, MutableState<List<BreakDays>> mutableState8, MutableState<Boolean> mutableState9, MutableState<LocalDate> mutableState10, MutableIntState mutableIntState4, MutableState<WeeklyRecord> mutableState11, MutableIntState mutableIntState5, SnapshotStateList<Program> snapshotStateList, MutableIntState mutableIntState6, MutableFloatState mutableFloatState2, MutableState<Job> mutableState12, boolean z, MutableState<String> mutableState13) {
        super(3);
        this.$shown = localDate;
        this.$gridMonday = localDate2;
        this.$rowCount = i;
        this.$editWeek$delegate = mutableState;
        this.$previews = previewState;
        this.$active = i2;
        this.$months = list;
        this.$loaded = snapshotStateMap;
        this.$fold = animatable;
        this.$bounds = trainingBounds;
        this.$weeks = lazyListState;
        this.$firstGridDay = localDate3;
        this.$endOfGrid = localDate4;
        this.$races = raceBook;
        this.$book = goalBook;
        this.$view = view;
        this.$primary$delegate = mutableIntState;
        this.$expanded$delegate = mutableState2;
        this.$kick$delegate = mutableFloatState;
        this.$close = function0;
        this.$connected$delegate = mutableState3;
        this.$busy$delegate = mutableState4;
        this.$retry$delegate = mutableIntState2;
        this.$rim = j;
        this.$scope = coroutineScope;
        this.$weekPager = pagerState;
        this.$monday = localDate5;
        this.$sections = pagerState2;
        this.$today$delegate = mutableState5;
        this.$status$delegate = mutableState6;
        this.$running = program;
        this.$savedWeek = list2;
        this.$stats = consistency;
        this.$recordings = snapshotStateMap2;
        this.$prefs = sharedPreferences;
        this.$oldPlan = sharedPreferences2;
        this.$singleDay$delegate = mutableState7;
        this.$revision$delegate = mutableIntState3;
        this.$breaks$delegate = mutableState8;
        this.$focusBreak$delegate = mutableState9;
        this.$recovery$delegate = mutableState10;
        this.$markRevision$delegate = mutableIntState4;
        this.$weeklyRecord$delegate = mutableState11;
        this.$selected$delegate = mutableIntState5;
        this.$plans = snapshotStateList;
        this.$slot$delegate = mutableIntState6;
        this.$position$delegate = mutableFloatState2;
        this.$movement$delegate = mutableState12;
        this.$historyMode = z;
        this.$weeklyText$delegate = mutableState13;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
        invoke((BoxWithConstraintsScope) p1, (Composer) p2, ((Number) p3).intValue());
        return Unit.INSTANCE;
    }

    private static final boolean invoke$lambda$1(State<Boolean> state) {
        Object thisObj$iv = state.getValue();
        return ((Boolean) thisObj$iv).booleanValue();
    }

    private static final boolean invoke$lambda$3(State<Boolean> state) {
        Object thisObj$iv = state.getValue();
        return ((Boolean) thisObj$iv).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean invoke$lambda$5(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void invoke$lambda$6(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    private static final boolean invoke$lambda$10(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void invoke$lambda$11(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$13(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    private static final boolean invoke$lambda$19(State<Boolean> state) {
        Object thisObj$iv = state.getValue();
        return ((Boolean) thisObj$iv).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int invoke$lambda$22(MutableIntState $page$delegate) {
        IntState $this$getValue$iv = (IntState) $page$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$25(MutableFloatState $cursor$delegate) {
        FloatState $this$getValue$iv = (FloatState) $cursor$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Job invoke$lambda$28(MutableState<Job> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return (Job) $this$getValue$iv.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$51(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean invoke$lambda$53(State<Boolean> state) {
        Object thisObj$iv = state.getValue();
        return ((Boolean) thisObj$iv).booleanValue();
    }

    private static final boolean invoke$lambda$55(State<Boolean> state) {
        Object thisObj$iv = state.getValue();
        return ((Boolean) thisObj$iv).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$56(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    private static final boolean invoke$lambda$58(State<Boolean> state) {
        Object thisObj$iv = state.getValue();
        return ((Boolean) thisObj$iv).booleanValue();
    }

    private static final boolean invoke$lambda$64(State<Boolean> state) {
        Object thisObj$iv = state.getValue();
        return ((Boolean) thisObj$iv).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int invoke$lambda$115$lambda$84(MutableIntState $departing$delegate) {
        IntState $this$getValue$iv = (IntState) $departing$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void invoke$lambda$115$trackPeriod(View view, MutableFloatState cursor$delegate, float value) {
        if (MathKt.roundToInt(invoke$lambda$25(cursor$delegate)) != MathKt.roundToInt(value)) {
            YearKt.selectionTick(view);
        }
        cursor$delegate.setFloatValue(value);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void invoke$lambda$115$movePeriod(CoroutineScope scope, MutableState<Job> mutableState, MutableState<LocalDate> mutableState2, MutableIntState page$delegate, MutableIntState departing$delegate, MutableFloatState cursor$delegate, View view, int target, float speed) {
        Job jobInvoke$lambda$28 = invoke$lambda$28(mutableState);
        if (jobInvoke$lambda$28 != null) {
            Job.DefaultImpls.cancel$default(jobInvoke$lambda$28, (CancellationException) null, 1, (Object) null);
        }
        int next = RangesKt.coerceIn(target, 0, YearKt.YearScreen$lambda$6(mutableState2).getMonthValue());
        if (next != invoke$lambda$22(page$delegate)) {
            departing$delegate.setIntValue(invoke$lambda$22(page$delegate));
            page$delegate.setIntValue(next);
        }
        mutableState.setValue(BuildersKt.launch$default(scope, (CoroutineContext) null, (CoroutineStart) null, new YearKt$YearScreen$13$1$13$movePeriod$1(speed, cursor$delegate, page$delegate, view, null), 3, (Object) null));
    }

    /* JADX WARN: Removed duplicated region for block: B:1107:0x3554 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:189:0x0781  */
    /* JADX WARN: Removed duplicated region for block: B:200:0x07e9  */
    /* JADX WARN: Removed duplicated region for block: B:207:0x08db  */
    /* JADX WARN: Removed duplicated region for block: B:210:0x08e7  */
    /* JADX WARN: Removed duplicated region for block: B:211:0x08ed  */
    /* JADX WARN: Removed duplicated region for block: B:230:0x0a8a  */
    /* JADX WARN: Removed duplicated region for block: B:233:0x0a96  */
    /* JADX WARN: Removed duplicated region for block: B:234:0x0a9c  */
    /* JADX WARN: Removed duplicated region for block: B:245:0x0b2d  */
    /* JADX WARN: Removed duplicated region for block: B:246:0x0b33  */
    /* JADX WARN: Removed duplicated region for block: B:249:0x0b46  */
    /* JADX WARN: Removed duplicated region for block: B:250:0x0b49  */
    /* JADX WARN: Removed duplicated region for block: B:253:0x0baa  */
    /* JADX WARN: Removed duplicated region for block: B:259:0x0bd5  */
    /* JADX WARN: Removed duplicated region for block: B:262:0x0bee  */
    /* JADX WARN: Removed duplicated region for block: B:263:0x0bfe  */
    /* JADX WARN: Removed duplicated region for block: B:266:0x0c2d  */
    /* JADX WARN: Removed duplicated region for block: B:270:0x0ccb  */
    /* JADX WARN: Removed duplicated region for block: B:273:0x0cd7  */
    /* JADX WARN: Removed duplicated region for block: B:274:0x0cdd  */
    /* JADX WARN: Removed duplicated region for block: B:285:0x0dc9  */
    /* JADX WARN: Removed duplicated region for block: B:289:0x0dd7  */
    /* JADX WARN: Removed duplicated region for block: B:293:0x0e15  */
    /* JADX WARN: Removed duplicated region for block: B:294:0x0e25  */
    /* JADX WARN: Removed duplicated region for block: B:297:0x0e83  */
    /* JADX WARN: Removed duplicated region for block: B:298:0x0e85  */
    /* JADX WARN: Removed duplicated region for block: B:301:0x0e8c  */
    /* JADX WARN: Removed duplicated region for block: B:302:0x0e99  */
    /* JADX WARN: Removed duplicated region for block: B:305:0x0ef4  */
    /* JADX WARN: Removed duplicated region for block: B:309:0x0f26  */
    /* JADX WARN: Removed duplicated region for block: B:310:0x0f3e  */
    /* JADX WARN: Removed duplicated region for block: B:313:0x0f51  */
    /* JADX WARN: Removed duplicated region for block: B:316:0x0f5a  */
    /* JADX WARN: Removed duplicated region for block: B:319:0x0f9e  */
    /* JADX WARN: Removed duplicated region for block: B:320:0x0fb2  */
    /* JADX WARN: Removed duplicated region for block: B:323:0x0fc7  */
    /* JADX WARN: Removed duplicated region for block: B:325:0x0fcd  */
    /* JADX WARN: Removed duplicated region for block: B:376:0x1228  */
    /* JADX WARN: Removed duplicated region for block: B:377:0x123c  */
    /* JADX WARN: Removed duplicated region for block: B:380:0x1251  */
    /* JADX WARN: Removed duplicated region for block: B:384:0x125e  */
    /* JADX WARN: Removed duplicated region for block: B:386:0x12cc  */
    /* JADX WARN: Removed duplicated region for block: B:389:0x12d8  */
    /* JADX WARN: Removed duplicated region for block: B:390:0x12de  */
    /* JADX WARN: Removed duplicated region for block: B:393:0x1311  */
    /* JADX WARN: Removed duplicated region for block: B:397:0x1327  */
    /* JADX WARN: Removed duplicated region for block: B:401:0x136c  */
    /* JADX WARN: Removed duplicated region for block: B:406:0x137a  */
    /* JADX WARN: Removed duplicated region for block: B:418:0x13f8  */
    /* JADX WARN: Removed duplicated region for block: B:455:0x15e0  */
    /* JADX WARN: Removed duplicated region for block: B:467:0x160e  */
    /* JADX WARN: Removed duplicated region for block: B:470:0x161e  */
    /* JADX WARN: Removed duplicated region for block: B:471:0x1620  */
    /* JADX WARN: Removed duplicated region for block: B:474:0x164a  */
    /* JADX WARN: Removed duplicated region for block: B:475:0x1664  */
    /* JADX WARN: Removed duplicated region for block: B:478:0x168d  */
    /* JADX WARN: Removed duplicated region for block: B:479:0x16a1  */
    /* JADX WARN: Removed duplicated region for block: B:482:0x16ca  */
    /* JADX WARN: Removed duplicated region for block: B:483:0x16de  */
    /* JADX WARN: Removed duplicated region for block: B:502:0x178d  */
    /* JADX WARN: Removed duplicated region for block: B:503:0x17a1  */
    /* JADX WARN: Removed duplicated region for block: B:513:0x1867  */
    /* JADX WARN: Removed duplicated region for block: B:516:0x188c  */
    /* JADX WARN: Removed duplicated region for block: B:544:0x1a64  */
    /* JADX WARN: Removed duplicated region for block: B:547:0x1a99  */
    /* JADX WARN: Removed duplicated region for block: B:555:0x1adb  */
    /* JADX WARN: Removed duplicated region for block: B:559:0x1ae6  */
    /* JADX WARN: Removed duplicated region for block: B:792:0x26b9  */
    /* JADX WARN: Removed duplicated region for block: B:877:0x2bf4  */
    /* JADX WARN: Removed duplicated region for block: B:880:0x2c78  */
    /* JADX WARN: Removed duplicated region for block: B:884:0x2cfd  */
    /* JADX WARN: Removed duplicated region for block: B:888:0x2d0b A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:892:0x2d45  */
    /* JADX WARN: Removed duplicated region for block: B:893:0x2d55  */
    /* JADX WARN: Removed duplicated region for block: B:896:0x2d83  */
    /* JADX WARN: Removed duplicated region for block: B:897:0x2d96  */
    /* JADX WARN: Removed duplicated region for block: B:900:0x2de7  */
    /* JADX WARN: Removed duplicated region for block: B:904:0x2df7 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:908:0x2ecd  */
    /* JADX WARN: Removed duplicated region for block: B:911:0x2ed9  */
    /* JADX WARN: Removed duplicated region for block: B:912:0x2edd  */
    /* JADX WARN: Removed duplicated region for block: B:915:0x2f0a  */
    /* JADX WARN: Removed duplicated region for block: B:919:0x2f20 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:923:0x2fad  */
    /* JADX WARN: Removed duplicated region for block: B:927:0x2fb9 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:931:0x2ff5  */
    /* JADX WARN: Removed duplicated region for block: B:935:0x3001 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:939:0x3042  */
    /* JADX WARN: Removed duplicated region for block: B:943:0x3052 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:947:0x30f5  */
    /* JADX WARN: Removed duplicated region for block: B:950:0x3101  */
    /* JADX WARN: Removed duplicated region for block: B:951:0x3107  */
    /* JADX WARN: Removed duplicated region for block: B:954:0x313a  */
    /* JADX WARN: Removed duplicated region for block: B:958:0x3150  */
    /* JADX WARN: Removed duplicated region for block: B:963:0x3199  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void invoke(androidx.compose.foundation.layout.BoxWithConstraintsScope r180, androidx.compose.runtime.Composer r181, int r182) {
        /*
            Method dump skipped, instructions count: 14262
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$YearScreen$13$1.invoke(androidx.compose.foundation.layout.BoxWithConstraintsScope, androidx.compose.runtime.Composer, int):void");
    }
}
