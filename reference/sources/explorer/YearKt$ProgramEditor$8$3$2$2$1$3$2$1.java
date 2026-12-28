package explorer;

import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.FunctionReferenceImpl;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Year.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
/* synthetic */ class YearKt$ProgramEditor$8$3$2$2$1$3$2$1 extends FunctionReferenceImpl implements Function1<WeekSession, Unit> {
    final /* synthetic */ int $d;
    final /* synthetic */ MutableState<Program> $draft$delegate;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$ProgramEditor$8$3$2$2$1$3$2$1(int i, MutableState<Program> mutableState) {
        super(1, Intrinsics.Kotlin.class, "update", "ProgramEditor$lambda$423$lambda$422$lambda$421$lambda$420$update(ILandroidx/compose/runtime/MutableState;Lexplorer/WeekSession;)V", 0);
        this.$d = i;
        this.$draft$delegate = mutableState;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
        invoke((WeekSession) p1);
        return Unit.INSTANCE;
    }

    public final void invoke(WeekSession p0) {
        Intrinsics.checkNotNullParameter(p0, "p0");
        YearKt.ProgramEditor$lambda$423$lambda$422$lambda$421$lambda$420$update(this.$d, this.$draft$delegate, p0);
    }
}
