package explorer;

import android.view.View;
import androidx.compose.foundation.layout.BoxWithConstraintsScope;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.State;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Lambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Job;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n¢\u0006\u0004\b\u0003\u0010\u0004"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/layout/BoxWithConstraintsScope;", "invoke", "(Landroidx/compose/foundation/layout/BoxWithConstraintsScope;Landroidx/compose/runtime/Composer;I)V"}, k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class YearKt$GoalShelf$6 extends Lambda implements Function3<BoxWithConstraintsScope, Composer, Integer, Unit> {
    final /* synthetic */ boolean $active;
    final /* synthetic */ GoalBook $book;
    final /* synthetic */ int $count;
    final /* synthetic */ MutableFloatState $dx$delegate;
    final /* synthetic */ Function0<Float> $flight;
    final /* synthetic */ MutableState<Boolean> $grid$delegate;
    final /* synthetic */ MutableState<Job> $landing$delegate;
    final /* synthetic */ MutableFloatState $liftDepth$delegate;
    final /* synthetic */ MutableFloatState $pull$delegate;
    final /* synthetic */ List<Effort> $runs;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ List<MutableFloatState> $shades;
    final /* synthetic */ State<Float> $spread$delegate;
    final /* synthetic */ SnapshotStateMap<Integer, CardThrow> $throws;
    final /* synthetic */ int $top;
    final /* synthetic */ MutableFloatState $twist$delegate;
    final /* synthetic */ View $view;
    final /* synthetic */ MutableState<Job> $xJob$delegate;
    final /* synthetic */ MutableState<Job> $yJob$delegate;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$GoalShelf$6(boolean z, int i, CoroutineScope coroutineScope, GoalBook goalBook, View view, State<Float> state, Function0<Float> function0, MutableFloatState mutableFloatState, MutableState<Boolean> mutableState, MutableState<Job> mutableState2, SnapshotStateMap<Integer, CardThrow> snapshotStateMap, MutableState<Job> mutableState3, MutableFloatState mutableFloatState2, MutableFloatState mutableFloatState3, MutableFloatState mutableFloatState4, MutableState<Job> mutableState4, int i2, List<? extends MutableFloatState> list, List<Effort> list2) {
        super(3);
        this.$active = z;
        this.$count = i;
        this.$scope = coroutineScope;
        this.$book = goalBook;
        this.$view = view;
        this.$spread$delegate = state;
        this.$flight = function0;
        this.$dx$delegate = mutableFloatState;
        this.$grid$delegate = mutableState;
        this.$xJob$delegate = mutableState2;
        this.$throws = snapshotStateMap;
        this.$landing$delegate = mutableState3;
        this.$liftDepth$delegate = mutableFloatState2;
        this.$twist$delegate = mutableFloatState3;
        this.$pull$delegate = mutableFloatState4;
        this.$yJob$delegate = mutableState4;
        this.$top = i2;
        this.$shades = list;
        this.$runs = list2;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3) {
        invoke((BoxWithConstraintsScope) p1, (Composer) p2, ((Number) p3).intValue());
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean invoke$lambda$10(State<Boolean> state) {
        Object thisObj$iv = state.getValue();
        return ((Boolean) thisObj$iv).booleanValue();
    }

    private static final boolean invoke$lambda$14(State<Boolean> state) {
        Object thisObj$iv = state.getValue();
        return ((Boolean) thisObj$iv).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$15(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:102:0x0598  */
    /* JADX WARN: Removed duplicated region for block: B:103:0x05a3  */
    /* JADX WARN: Removed duplicated region for block: B:112:0x069b  */
    /* JADX WARN: Removed duplicated region for block: B:115:0x06a7  */
    /* JADX WARN: Removed duplicated region for block: B:116:0x06ad  */
    /* JADX WARN: Removed duplicated region for block: B:119:0x06de  */
    /* JADX WARN: Removed duplicated region for block: B:123:0x06f4 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:127:0x0752  */
    /* JADX WARN: Removed duplicated region for block: B:128:0x0754  */
    /* JADX WARN: Removed duplicated region for block: B:131:0x07c2  */
    /* JADX WARN: Removed duplicated region for block: B:134:0x07ce  */
    /* JADX WARN: Removed duplicated region for block: B:135:0x07d4  */
    /* JADX WARN: Removed duplicated region for block: B:138:0x0807  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x081d A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:147:0x0896  */
    /* JADX WARN: Removed duplicated region for block: B:192:0x0a36  */
    /* JADX WARN: Removed duplicated region for block: B:193:0x0a3a  */
    /* JADX WARN: Removed duplicated region for block: B:208:0x0a68  */
    /* JADX WARN: Removed duplicated region for block: B:212:0x0a8d  */
    /* JADX WARN: Removed duplicated region for block: B:216:0x0a9b A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:220:0x0b6f  */
    /* JADX WARN: Removed duplicated region for block: B:224:0x0b89  */
    /* JADX WARN: Removed duplicated region for block: B:228:0x0bfc  */
    /* JADX WARN: Removed duplicated region for block: B:232:0x0c0a  */
    /* JADX WARN: Removed duplicated region for block: B:236:0x0c99  */
    /* JADX WARN: Removed duplicated region for block: B:239:0x0ca5  */
    /* JADX WARN: Removed duplicated region for block: B:240:0x0cab  */
    /* JADX WARN: Removed duplicated region for block: B:243:0x0cde  */
    /* JADX WARN: Removed duplicated region for block: B:247:0x0cf4 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:253:0x0df7  */
    /* JADX WARN: Removed duplicated region for block: B:262:0x0ecc  */
    /* JADX WARN: Removed duplicated region for block: B:265:0x0ee3  */
    /* JADX WARN: Removed duplicated region for block: B:294:0x1021  */
    /* JADX WARN: Removed duplicated region for block: B:297:0x1087  */
    /* JADX WARN: Removed duplicated region for block: B:301:0x1093 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:305:0x1124  */
    /* JADX WARN: Removed duplicated region for block: B:308:0x1130  */
    /* JADX WARN: Removed duplicated region for block: B:309:0x1136  */
    /* JADX WARN: Removed duplicated region for block: B:312:0x1165  */
    /* JADX WARN: Removed duplicated region for block: B:316:0x117b A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:320:0x11c4  */
    /* JADX WARN: Removed duplicated region for block: B:321:0x11d4  */
    /* JADX WARN: Removed duplicated region for block: B:324:0x120e  */
    /* JADX WARN: Removed duplicated region for block: B:333:0x126c  */
    /* JADX WARN: Removed duplicated region for block: B:336:0x128d  */
    /* JADX WARN: Removed duplicated region for block: B:338:0x0da4 A[EDGE_INSN: B:338:0x0da4->B:251:0x0da4 BREAK  A[LOOP:0: B:145:0x0892->B:250:0x0d70], SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:342:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:46:0x0260  */
    /* JADX WARN: Removed duplicated region for block: B:54:0x028c  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x02a8  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x02f1  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x02ff A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:70:0x03fc  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0410  */
    /* JADX WARN: Removed duplicated region for block: B:74:0x043d  */
    /* JADX WARN: Removed duplicated region for block: B:78:0x044b  */
    /* JADX WARN: Removed duplicated region for block: B:81:0x04bb  */
    /* JADX WARN: Removed duplicated region for block: B:85:0x04ce A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:89:0x051f  */
    /* JADX WARN: Removed duplicated region for block: B:93:0x052b  */
    /* JADX WARN: Removed duplicated region for block: B:96:0x0550  */
    /* JADX WARN: Removed duplicated region for block: B:99:0x0559  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void invoke(androidx.compose.foundation.layout.BoxWithConstraintsScope r134, androidx.compose.runtime.Composer r135, int r136) {
        /*
            Method dump skipped, instructions count: 4753
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$GoalShelf$6.invoke(androidx.compose.foundation.layout.BoxWithConstraintsScope, androidx.compose.runtime.Composer, int):void");
    }
}
