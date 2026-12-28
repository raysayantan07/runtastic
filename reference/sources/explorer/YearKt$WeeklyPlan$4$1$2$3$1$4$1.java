package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationVector1D;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$WeeklyPlan$4$1$2$3$1$4$1", f = "Year.kt", i = {1, 2, 3}, l = {2152, 2154, 2156, 2157}, m = "invokeSuspend", n = {"$this$LaunchedEffect", "$this$LaunchedEffect", "$this$LaunchedEffect"}, s = {"L$0", "L$0", "L$0"})
/* loaded from: /tmp/classes6.dex */
final class YearKt$WeeklyPlan$4$1$2$3$1$4$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Animatable<Float, AnimationVector1D> $glow;
    final /* synthetic */ boolean $glowing;
    final /* synthetic */ boolean $isCurrent;
    final /* synthetic */ boolean $visible;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$WeeklyPlan$4$1$2$3$1$4$1(boolean z, Animatable<Float, AnimationVector1D> animatable, boolean z2, boolean z3, Continuation<? super YearKt$WeeklyPlan$4$1$2$3$1$4$1> continuation) {
        super(2, continuation);
        this.$glowing = z;
        this.$glow = animatable;
        this.$visible = z2;
        this.$isCurrent = z3;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> yearKt$WeeklyPlan$4$1$2$3$1$4$1 = new YearKt$WeeklyPlan$4$1$2$3$1$4$1(this.$glowing, this.$glow, this.$visible, this.$isCurrent, continuation);
        yearKt$WeeklyPlan$4$1$2$3$1$4$1.L$0 = obj;
        return yearKt$WeeklyPlan$4$1$2$3$1$4$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:29:0x00b5  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x00ff A[RETURN] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:33:0x00fd -> B:27:0x00af). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r17) {
        /*
            Method dump skipped, instructions count: 274
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$WeeklyPlan$4$1$2$3$1$4$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
