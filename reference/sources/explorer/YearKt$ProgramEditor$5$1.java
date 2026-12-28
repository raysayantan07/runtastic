package explorer;

import android.content.Context;
import androidx.compose.runtime.MutableIntState;
import androidx.compose.runtime.MutableState;
import java.time.LocalDate;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$ProgramEditor$5$1", f = "Year.kt", i = {}, l = {2775}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$ProgramEditor$5$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Boolean> $adjusting$delegate;
    final /* synthetic */ List<BreakDays> $breaks;
    final /* synthetic */ MutableState<Boolean> $confirm$delegate;
    final /* synthetic */ Context $ctx;
    final /* synthetic */ MutableIntState $day$delegate;
    final /* synthetic */ MutableState<Program> $draft$delegate;
    final /* synthetic */ MutableState<String> $errorText$delegate;
    final /* synthetic */ LocalDate $monday;
    final /* synthetic */ Program $old;
    final /* synthetic */ MutableState<Boolean> $reviewing$delegate;
    final /* synthetic */ MutableIntState $week$delegate;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$ProgramEditor$5$1(Program program, List<BreakDays> list, Context context, LocalDate localDate, MutableState<Boolean> mutableState, MutableState<Boolean> mutableState2, MutableState<Program> mutableState3, MutableIntState mutableIntState, MutableIntState mutableIntState2, MutableState<Boolean> mutableState4, MutableState<String> mutableState5, Continuation<? super YearKt$ProgramEditor$5$1> continuation) {
        super(2, continuation);
        this.$old = program;
        this.$breaks = list;
        this.$ctx = context;
        this.$monday = localDate;
        this.$adjusting$delegate = mutableState;
        this.$reviewing$delegate = mutableState2;
        this.$draft$delegate = mutableState3;
        this.$week$delegate = mutableIntState;
        this.$day$delegate = mutableIntState2;
        this.$confirm$delegate = mutableState4;
        this.$errorText$delegate = mutableState5;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$ProgramEditor$5$1(this.$old, this.$breaks, this.$ctx, this.$monday, this.$adjusting$delegate, this.$reviewing$delegate, this.$draft$delegate, this.$week$delegate, this.$day$delegate, this.$confirm$delegate, this.$errorText$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x0059  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x00aa  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r10) throws java.lang.Throwable {
        /*
            Method dump skipped, instructions count: 246
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$ProgramEditor$5$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
