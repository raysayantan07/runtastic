package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.animation.core.EasingKt;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$GoalOverlay$1$1", f = "Year.kt", i = {}, l = {1453, 1455}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$GoalOverlay$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ GoalBook $book;
    final /* synthetic */ MutableState<Boolean> $closing$delegate;
    final /* synthetic */ boolean $detail;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $reveal;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$GoalOverlay$1$1(boolean z, Animatable<Float, AnimationVector1D> animatable, GoalBook goalBook, MutableState<Boolean> mutableState, Continuation<? super YearKt$GoalOverlay$1$1> continuation) {
        super(2, continuation);
        this.$detail = z;
        this.$reveal = animatable;
        this.$book = goalBook;
        this.$closing$delegate = mutableState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$GoalOverlay$1$1(this.$detail, this.$reveal, this.$book, this.$closing$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                if (this.$detail) {
                    if (YearKt.GoalOverlay$lambda$274(this.$closing$delegate)) {
                        this.label = 1;
                        if (Animatable.animateTo$default(this.$reveal, Boxing.boxFloat(0.0f), AnimationSpecKt.tween$default(395, 0, EasingKt.getFastOutSlowInEasing(), 2, (Object) null), (Object) null, (Function1) null, (Continuation) this, 12, (Object) null) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        this.$book.setPage(null);
                        Unit unit = Unit.INSTANCE;
                    } else {
                        this.label = 2;
                        if (Animatable.animateTo$default(this.$reveal, Boxing.boxFloat(1.0f), AnimationSpecKt.tween$default(570, 0, EasingKt.getLinearEasing(), 2, (Object) null), (Object) null, (Function1) null, (Continuation) this, 12, (Object) null) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                    }
                }
                return Unit.INSTANCE;
            case 1:
                ResultKt.throwOnFailure($result);
                this.$book.setPage(null);
                Unit unit2 = Unit.INSTANCE;
                return Unit.INSTANCE;
            case 2:
                ResultKt.throwOnFailure($result);
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
