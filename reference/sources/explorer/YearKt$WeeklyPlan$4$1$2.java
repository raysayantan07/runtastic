package explorer;

import android.content.SharedPreferences;
import android.view.View;
import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.foundation.pager.PagerScope;
import androidx.compose.foundation.pager.PagerState;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.FloatState;
import androidx.compose.runtime.IntState;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.State;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.geometry.Rect;
import androidx.compose.ui.graphics.GraphicsLayerModifierKt;
import androidx.compose.ui.graphics.GraphicsLayerScope;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.Dp;
import java.time.LocalDate;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function4;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Lambda;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u0014\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n¢\u0006\u0004\b\u0005\u0010\u0006"}, d2 = {"<anonymous>", "", "Landroidx/compose/foundation/pager/PagerScope;", "page", "", "invoke", "(Landroidx/compose/foundation/pager/PagerScope;ILandroidx/compose/runtime/Composer;I)V"}, k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
final class YearKt$WeeklyPlan$4$1$2 extends Lambda implements Function4<PagerScope, Integer, Composer, Integer, Unit> {
    final /* synthetic */ LocalDate $anchor;
    final /* synthetic */ float $available;
    final /* synthetic */ TrainingBounds $bounds;
    final /* synthetic */ List<BreakDays> $breaks;
    final /* synthetic */ SharedPreferences $completion;
    final /* synthetic */ Density $density;
    final /* synthetic */ Function1<DayEdit, Unit> $detail;
    final /* synthetic */ MutableState<List<WeekSession>> $draft$delegate;
    final /* synthetic */ boolean $editing;
    final /* synthetic */ DateTimeFormatter $fmt;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $fold;
    final /* synthetic */ float $inset;
    final /* synthetic */ Function0<Unit> $marked;
    final /* synthetic */ boolean $mirrorWeek;
    final /* synthetic */ Function1<WeeklyRecord, Unit> $openRecord;
    final /* synthetic */ PagerState $pager;
    final /* synthetic */ boolean $planned;
    final /* synthetic */ boolean $posterMode;
    final /* synthetic */ Function1<LocalDate, List<WeekSession>> $readWeek;
    final /* synthetic */ Map<YearMonth, Map<LocalDate, List<SessionRef>>> $recordings;
    final /* synthetic */ Function2<LocalDate, Boolean, Unit> $recover;
    final /* synthetic */ int $revision;
    final /* synthetic */ Program $running;
    final /* synthetic */ Function1<List<WeekSession>, Unit> $save;
    final /* synthetic */ List<WeekSession> $saved;
    final /* synthetic */ MutableState<Boolean> $saving$delegate;
    final /* synthetic */ MutableIntState $source$delegate;
    final /* synthetic */ List<Animatable<Float, AnimationVector1D>> $tickets;
    final /* synthetic */ LocalDate $today;
    final /* synthetic */ View $view;
    final /* synthetic */ boolean $visible;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    /* JADX WARN: Multi-variable type inference failed */
    YearKt$WeeklyPlan$4$1$2(LocalDate localDate, PagerState pagerState, Program program, int i, boolean z, boolean z2, LocalDate localDate2, Map<YearMonth, ? extends Map<LocalDate, ? extends List<SessionRef>>> map, List<BreakDays> list, boolean z3, Function0<Unit> function0, Function2<? super LocalDate, ? super Boolean, Unit> function2, Function1<? super WeeklyRecord, Unit> function1, Density density, float f, float f2, Function1<? super LocalDate, ? extends List<WeekSession>> function12, MutableState<List<WeekSession>> mutableState, List<Animatable<Float, AnimationVector1D>> list2, Animatable<Float, AnimationVector1D> animatable, boolean z4, TrainingBounds trainingBounds, SharedPreferences sharedPreferences, MutableIntState mutableIntState, View view, boolean z5, List<WeekSession> list3, Function1<? super DayEdit, Unit> function13, Function1<? super List<WeekSession>, Unit> function14, MutableState<Boolean> mutableState2, DateTimeFormatter dateTimeFormatter) {
        super(4);
        this.$anchor = localDate;
        this.$pager = pagerState;
        this.$running = program;
        this.$revision = i;
        this.$editing = z;
        this.$posterMode = z2;
        this.$today = localDate2;
        this.$recordings = map;
        this.$breaks = list;
        this.$visible = z3;
        this.$marked = function0;
        this.$recover = function2;
        this.$openRecord = function1;
        this.$density = density;
        this.$available = f;
        this.$inset = f2;
        this.$readWeek = function12;
        this.$draft$delegate = mutableState;
        this.$tickets = list2;
        this.$fold = animatable;
        this.$mirrorWeek = z4;
        this.$bounds = trainingBounds;
        this.$completion = sharedPreferences;
        this.$source$delegate = mutableIntState;
        this.$view = view;
        this.$planned = z5;
        this.$saved = list3;
        this.$detail = function13;
        this.$save = function14;
        this.$saving$delegate = mutableState2;
        this.$fmt = dateTimeFormatter;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2, Object p3, Object p4) {
        invoke((PagerScope) p1, ((Number) p2).intValue(), (Composer) p3, ((Number) p4).intValue());
        return Unit.INSTANCE;
    }

    /* JADX WARN: Removed duplicated region for block: B:133:0x03e7 A[LOOP:3: B:122:0x03ae->B:133:0x03e7, LOOP_END] */
    /* JADX WARN: Removed duplicated region for block: B:137:0x03f7  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x0407  */
    /* JADX WARN: Removed duplicated region for block: B:143:0x040a  */
    /* JADX WARN: Removed duplicated region for block: B:191:0x07cd  */
    /* JADX WARN: Removed duplicated region for block: B:432:0x1150  */
    /* JADX WARN: Removed duplicated region for block: B:433:0x116e  */
    /* JADX WARN: Removed duplicated region for block: B:452:0x12d8  */
    /* JADX WARN: Removed duplicated region for block: B:455:0x12e4  */
    /* JADX WARN: Removed duplicated region for block: B:456:0x12ea  */
    /* JADX WARN: Removed duplicated region for block: B:529:0x1892  */
    /* JADX WARN: Removed duplicated region for block: B:534:0x193c  */
    /* JADX WARN: Removed duplicated region for block: B:537:0x1962  */
    /* JADX WARN: Removed duplicated region for block: B:541:0x1991  */
    /* JADX WARN: Removed duplicated region for block: B:545:0x19c2  */
    /* JADX WARN: Removed duplicated region for block: B:546:0x19cf  */
    /* JADX WARN: Removed duplicated region for block: B:549:0x19f5  */
    /* JADX WARN: Removed duplicated region for block: B:553:0x1a72  */
    /* JADX WARN: Removed duplicated region for block: B:557:0x1a7e A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:561:0x1a9f  */
    /* JADX WARN: Removed duplicated region for block: B:562:0x1aa2  */
    /* JADX WARN: Removed duplicated region for block: B:565:0x1aea  */
    /* JADX WARN: Removed duplicated region for block: B:569:0x1afa A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:573:0x1ba8  */
    /* JADX WARN: Removed duplicated region for block: B:576:0x1bb4  */
    /* JADX WARN: Removed duplicated region for block: B:577:0x1bba  */
    /* JADX WARN: Removed duplicated region for block: B:580:0x1bed  */
    /* JADX WARN: Removed duplicated region for block: B:584:0x1c03 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:588:0x1c86  */
    /* JADX WARN: Removed duplicated region for block: B:589:0x1ca2  */
    /* JADX WARN: Removed duplicated region for block: B:592:0x1d0a  */
    /* JADX WARN: Removed duplicated region for block: B:595:0x1d16  */
    /* JADX WARN: Removed duplicated region for block: B:596:0x1d1c  */
    /* JADX WARN: Removed duplicated region for block: B:599:0x1d4f  */
    /* JADX WARN: Removed duplicated region for block: B:603:0x1d65 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:607:0x1e5b  */
    /* JADX WARN: Removed duplicated region for block: B:610:0x1e67  */
    /* JADX WARN: Removed duplicated region for block: B:611:0x1e6d  */
    /* JADX WARN: Removed duplicated region for block: B:614:0x1ea0  */
    /* JADX WARN: Removed duplicated region for block: B:618:0x1eb6 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:622:0x1f7b  */
    /* JADX WARN: Removed duplicated region for block: B:625:0x1f87  */
    /* JADX WARN: Removed duplicated region for block: B:626:0x1f8d  */
    /* JADX WARN: Removed duplicated region for block: B:629:0x1fc1  */
    /* JADX WARN: Removed duplicated region for block: B:633:0x1fd7 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:637:0x201c A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:647:0x203b  */
    /* JADX WARN: Removed duplicated region for block: B:650:0x2044  */
    /* JADX WARN: Removed duplicated region for block: B:651:0x2047  */
    /* JADX WARN: Removed duplicated region for block: B:654:0x2080  */
    /* JADX WARN: Removed duplicated region for block: B:667:0x2132  */
    /* JADX WARN: Removed duplicated region for block: B:670:0x2149  */
    /* JADX WARN: Removed duplicated region for block: B:671:0x214c  */
    /* JADX WARN: Removed duplicated region for block: B:676:0x2186  */
    /* JADX WARN: Removed duplicated region for block: B:677:0x2249  */
    /* JADX WARN: Removed duplicated region for block: B:680:0x226f  */
    /* JADX WARN: Removed duplicated region for block: B:681:0x2293  */
    /* JADX WARN: Removed duplicated region for block: B:696:0x23a5  */
    /* JADX WARN: Removed duplicated region for block: B:715:0x24dc  */
    /* JADX WARN: Removed duplicated region for block: B:721:0x2556 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:726:0x2566  */
    /* JADX WARN: Removed duplicated region for block: B:728:0x256a  */
    /* JADX WARN: Removed duplicated region for block: B:730:0x256f  */
    /* JADX WARN: Removed duplicated region for block: B:736:0x25b6  */
    /* JADX WARN: Removed duplicated region for block: B:740:0x25d9 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:743:0x25ff  */
    /* JADX WARN: Removed duplicated region for block: B:747:0x2609  */
    /* JADX WARN: Removed duplicated region for block: B:750:0x2694  */
    /* JADX WARN: Removed duplicated region for block: B:753:0x26a0  */
    /* JADX WARN: Removed duplicated region for block: B:754:0x26a6  */
    /* JADX WARN: Removed duplicated region for block: B:765:0x277e  */
    /* JADX WARN: Removed duplicated region for block: B:933:0x32ba  */
    /* JADX WARN: Removed duplicated region for block: B:939:0x330d  */
    /* JADX WARN: Removed duplicated region for block: B:944:0x33f0  */
    /* JADX WARN: Removed duplicated region for block: B:953:0x03e5 A[SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:981:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void invoke(androidx.compose.foundation.pager.PagerScope r274, int r275, androidx.compose.runtime.Composer r276, int r277) {
        /*
            Method dump skipped, instructions count: 13300
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$WeeklyPlan$4$1$2.invoke(androidx.compose.foundation.pager.PagerScope, int, androidx.compose.runtime.Composer, int):void");
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int invoke$lambda$2(MutableIntState $pressedDay$delegate) {
        IntState $this$getValue$iv = (IntState) $pressedDay$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$4(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int invoke$lambda$7(MutableIntState $open$delegate) {
        IntState $this$getValue$iv = (IntState) $open$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void invoke$lambda$96$lambda$95$showRecord(View view, Function1<? super WeeklyRecord, Unit> function1, LocalDate date, List<SessionRef> list, MutableState<Rect> mutableState) {
        YearKt.selectionTick(view);
        Intrinsics.checkNotNull(date);
        function1.invoke(new WeeklyRecord(date, list, (Rect) mutableState.getValue()));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean invoke$lambda$96$lambda$95$lambda$25(MutableState<Boolean> mutableState) {
        State $this$getValue$iv = (State) mutableState;
        return ((Boolean) $this$getValue$iv.getValue()).booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void invoke$lambda$96$lambda$95$lambda$26(MutableState<Boolean> mutableState, boolean z) {
        Object value$iv = Boolean.valueOf(z);
        mutableState.setValue(value$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$96$lambda$95$lambda$28(MutableFloatState $charge$delegate) {
        FloatState $this$getValue$iv = (FloatState) $charge$delegate;
        return $this$getValue$iv.getFloatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int invoke$lambda$96$lambda$95$lambda$32(MutableIntState $shake$delegate) {
        IntState $this$getValue$iv = (IntState) $shake$delegate;
        return $this$getValue$iv.getIntValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$96$lambda$95$lambda$35(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$96$lambda$95$lambda$36(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$96$lambda$95$lambda$37(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$96$lambda$95$lambda$38(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$96$lambda$95$lambda$39(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$96$lambda$95$lambda$40(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }

    private static final Modifier invoke$lambda$96$lambda$95$bend(Modifier $this$invoke_u24lambda_u2496_u24lambda_u2495_u24bend, final State<Float> state, final State<Float> state2, final State<Float> state3, final float side) {
        return GraphicsLayerModifierKt.graphicsLayer($this$invoke_u24lambda_u2496_u24lambda_u2495_u24bend, new Function1<GraphicsLayerScope, Unit>() { // from class: explorer.YearKt$WeeklyPlan$4$1$2$3$1$bend$1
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
                float force = side < 0.0f ? YearKt$WeeklyPlan$4$1$2.invoke$lambda$96$lambda$95$lambda$38(state) : side > 0.0f ? YearKt$WeeklyPlan$4$1$2.invoke$lambda$96$lambda$95$lambda$40(state2) : YearKt$WeeklyPlan$4$1$2.invoke$lambda$96$lambda$95$lambda$39(state3);
                boolean middle = side == 0.0f;
                $this$graphicsLayer.setTranslationX((-side) * $this$graphicsLayer.toPx-0680j_4(Dp.constructor-impl(7)) * force);
                $this$graphicsLayer.setTranslationY($this$graphicsLayer.toPx-0680j_4(middle ? Dp.constructor-impl(4) : Dp.constructor-impl(1)) * force);
                $this$graphicsLayer.setScaleX(1.0f - ((middle ? 0.055f : 0.085f) * force));
                $this$graphicsLayer.setScaleY(((middle ? -0.11f : 0.07f) * force) + 1.0f);
                $this$graphicsLayer.setRotationZ((middle ? 2.6f : (-side) * 5.2f) * force);
                $this$graphicsLayer.setRotationX(17.0f * force);
                $this$graphicsLayer.setRotationY((-side) * force * 11.0f);
            }
        });
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int invoke$lambda$96$lambda$95$lambda$42(MutableIntState $burst$delegate) {
        IntState $this$getValue$iv = (IntState) $burst$delegate;
        return $this$getValue$iv.getIntValue();
    }

    private static final void invoke$lambda$96$lambda$95$change(View view, MutableState<List<WeekSession>> mutableState, int $i, WeekSession value) {
        YearKt.selectionTick(view);
        Iterable $this$mapIndexed$iv = YearKt.WeeklyPlan$lambda$292(mutableState);
        Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$mapIndexed$iv, 10));
        int index$iv$iv = 0;
        for (Object item$iv$iv : $this$mapIndexed$iv) {
            int index$iv$iv2 = index$iv$iv + 1;
            if (index$iv$iv < 0) {
                CollectionsKt.throwIndexOverflow();
            }
            WeekSession old = (WeekSession) item$iv$iv;
            if ($i == index$iv$iv) {
                old = value;
            }
            destination$iv$iv.add(old);
            index$iv$iv = index$iv$iv2;
        }
        mutableState.setValue((List) destination$iv$iv);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void invoke$lambda$96$lambda$95$lambda$94$tapDay(View view, BreakDays pause, boolean $editing, int $i, boolean planned, WeekSession item, List<WeekSession> list, MutableIntState shake$delegate, MutableIntState open$delegate, MutableState<List<WeekSession>> mutableState, MutableIntState source$delegate) {
        YearKt.selectionTick(view);
        if (pause != null) {
            shake$delegate.setIntValue(invoke$lambda$96$lambda$95$lambda$32(shake$delegate) + 1);
            return;
        }
        if ($editing) {
            if (!planned) {
                int next = (item.getType() + 1) % YearKt.training.size();
                invoke$lambda$96$lambda$95$change(view, mutableState, $i, next == list.get($i).getType() ? list.get($i) : item.m108switch(next));
                return;
            } else if (YearKt.WeeklyPlan$lambda$301(source$delegate) >= 0) {
                mutableState.setValue(YearKt.swapDays(YearKt.WeeklyPlan$lambda$292(mutableState), YearKt.WeeklyPlan$lambda$301(source$delegate), $i));
                source$delegate.setIntValue(-1);
                return;
            } else {
                source$delegate.setIntValue($i);
                return;
            }
        }
        open$delegate.setIntValue(invoke$lambda$7(open$delegate) != $i ? $i : -1);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void invoke$lambda$96$lambda$95$lambda$94$showEditor(View view, Function1<? super DayEdit, Unit> function1, LocalDate date, WeekSession item, final List<WeekSession> list, final boolean $editing, final Function1<? super List<WeekSession>, Unit> function12, final int $i, final MutableState<List<WeekSession>> mutableState) {
        YearKt.actionTap(view);
        Intrinsics.checkNotNull(date);
        function1.invoke(new DayEdit(date, item, new Function1<WeekSession, Unit>() { // from class: explorer.YearKt$WeeklyPlan$4$1$2$3$1$9$showEditor$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            /* JADX WARN: Multi-variable type inference failed */
            {
                super(1);
            }

            public /* bridge */ /* synthetic */ Object invoke(Object p1) {
                invoke((WeekSession) p1);
                return Unit.INSTANCE;
            }

            public final void invoke(WeekSession updated) {
                Intrinsics.checkNotNullParameter(updated, "updated");
                Iterable $this$mapIndexed$iv = list;
                int i = $i;
                Collection destination$iv$iv = new ArrayList(CollectionsKt.collectionSizeOrDefault($this$mapIndexed$iv, 10));
                int index$iv$iv = 0;
                for (Object item$iv$iv : $this$mapIndexed$iv) {
                    int index$iv$iv2 = index$iv$iv + 1;
                    if (index$iv$iv < 0) {
                        CollectionsKt.throwIndexOverflow();
                    }
                    WeekSession v = (WeekSession) item$iv$iv;
                    if (index$iv$iv == i) {
                        v = updated;
                    }
                    destination$iv$iv.add(v);
                    index$iv$iv = index$iv$iv2;
                }
                List next = (List) destination$iv$iv;
                if (!$editing) {
                    function12.invoke(next);
                } else {
                    mutableState.setValue(next);
                }
            }
        }));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final float invoke$lambda$96$lambda$95$lambda$94$lambda$78$lambda$75$lambda$74$lambda$71(State<Float> state) {
        Object thisObj$iv = state.getValue();
        return ((Number) thisObj$iv).floatValue();
    }
}
