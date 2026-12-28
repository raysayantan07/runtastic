package explorer;

import android.content.SharedPreferences;
import android.view.View;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import java.time.LocalDate;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Ref;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1", f = "Year.kt", i = {1}, l = {2250, 2260}, m = "invokeSuspend", n = {"start"}, s = {"J$0"})
/* loaded from: /tmp/classes6.dex */
final class YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableIntState $burst$delegate;
    final /* synthetic */ MutableFloatState $charge$delegate;
    final /* synthetic */ SharedPreferences $completion;
    final /* synthetic */ LocalDate $date;
    final /* synthetic */ Ref.BooleanRef $held;
    final /* synthetic */ int $i;
    final /* synthetic */ MutableState<Boolean> $manualDone$delegate;
    final /* synthetic */ Function0<Unit> $marked;
    final /* synthetic */ MutableIntState $pressedDay$delegate;
    final /* synthetic */ String $stamp;
    final /* synthetic */ LocalDate $today;
    final /* synthetic */ View $view;
    long J$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1(Ref.BooleanRef booleanRef, LocalDate localDate, LocalDate localDate2, View view, int i, SharedPreferences sharedPreferences, String str, Function0<Unit> function0, MutableIntState mutableIntState, MutableFloatState mutableFloatState, MutableState<Boolean> mutableState, MutableIntState mutableIntState2, Continuation<? super YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1> continuation) {
        super(2, continuation);
        this.$held = booleanRef;
        this.$date = localDate;
        this.$today = localDate2;
        this.$view = view;
        this.$i = i;
        this.$completion = sharedPreferences;
        this.$stamp = str;
        this.$marked = function0;
        this.$pressedDay$delegate = mutableIntState;
        this.$charge$delegate = mutableFloatState;
        this.$manualDone$delegate = mutableState;
        this.$burst$delegate = mutableIntState2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1(this.$held, this.$date, this.$today, this.$view, this.$i, this.$completion, this.$stamp, this.$marked, this.$pressedDay$delegate, this.$charge$delegate, this.$manualDone$delegate, this.$burst$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions count limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    /* JADX WARN: Removed duplicated region for block: B:17:0x008a  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00a8  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:16:0x0088 -> B:21:0x009e). Please report as a decompilation issue!!! */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:18:0x009a -> B:21:0x009e). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r11) {
        /*
            Method dump skipped, instructions count: 266
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$WeeklyPlan$4$1$2$3$1$9$gestures$3$1$1$1$job$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
