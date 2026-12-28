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
@DebugMetadata(c = "explorer.YearKt$YearScreen$13$1$1$1$1$1$1", f = "Year.kt", i = {}, l = {439, 441, 442, 444, 445}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$13$1$1$1$1$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ boolean $entering;
    final /* synthetic */ boolean $fresh;
    final /* synthetic */ int $i;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $motion;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$13$1$1$1$1$1$1(int i, boolean z, Animatable<Float, AnimationVector1D> animatable, boolean z2, Continuation<? super YearKt$YearScreen$13$1$1$1$1$1$1> continuation) {
        super(2, continuation);
        this.$i = i;
        this.$entering = z;
        this.$motion = animatable;
        this.$fresh = z2;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$YearScreen$13$1$1$1$1$1$1(this.$i, this.$entering, this.$motion, this.$fresh, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:31:0x00b9 A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00ba  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x00fa A[RETURN] */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00fb  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r13) {
        /*
            Method dump skipped, instructions count: 274
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$YearScreen$13$1$1$1$1$1$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
