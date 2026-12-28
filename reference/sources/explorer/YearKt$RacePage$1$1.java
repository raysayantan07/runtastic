package explorer;

import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.animation.core.Easing;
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
@DebugMetadata(c = "explorer.YearKt$RacePage$1$1", f = "Year.kt", i = {}, l = {4255, 4259, 4264}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$RacePage$1$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ RaceBook $book;
    final /* synthetic */ MutableState<Boolean> $closing$delegate;
    final /* synthetic */ boolean $fromCard;
    final /* synthetic */ Animatable<Float, AnimationVector1D> $reveal;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$RacePage$1$1(Animatable<Float, AnimationVector1D> animatable, boolean z, RaceBook raceBook, MutableState<Boolean> mutableState, Continuation<? super YearKt$RacePage$1$1> continuation) {
        super(2, continuation);
        this.$reveal = animatable;
        this.$fromCard = z;
        this.$book = raceBook;
        this.$closing$delegate = mutableState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$RacePage$1$1(this.$reveal, this.$fromCard, this.$book, this.$closing$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object $result2;
        Object objAnimateTo$default;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        try {
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    $result2 = $result;
                    if (YearKt.RacePage$lambda$692(this.$closing$delegate)) {
                        Animatable<Float, AnimationVector1D> animatable = this.$reveal;
                        Float fBoxFloat = Boxing.boxFloat(0.0f);
                        int i = this.$fromCard ? 650 : 310;
                        this.label = 1;
                        if (Animatable.animateTo$default(animatable, fBoxFloat, AnimationSpecKt.tween$default(i, 0, (Easing) null, 6, (Object) null), (Object) null, (Function1) null, (Continuation) this, 12, (Object) null) == coroutine_suspended) {
                            return coroutine_suspended;
                        }
                        this.$book.setOpen(false);
                        this.$book.setLaunchFace(null);
                        Unit unit = Unit.INSTANCE;
                    }
                    if (!this.$fromCard) {
                        this.label = 3;
                        return Animatable.animateTo$default(this.$reveal, Boxing.boxFloat(1.0f), AnimationSpecKt.spring$default(0.74f, 160.0f, (Object) null, 4, (Object) null), (Object) null, (Function1) null, (Continuation) this, 12, (Object) null) == coroutine_suspended ? coroutine_suspended : Unit.INSTANCE;
                    }
                    this.$book.setOpening(true);
                    this.label = 2;
                    objAnimateTo$default = Animatable.animateTo$default(this.$reveal, Boxing.boxFloat(1.0f), AnimationSpecKt.tween$default(1120, 0, EasingKt.getLinearEasing(), 2, (Object) null), (Object) null, (Function1) null, (Continuation) this, 12, (Object) null);
                    if (objAnimateTo$default == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    this.$book.setOpening(false);
                case 1:
                    ResultKt.throwOnFailure($result);
                    this.$book.setOpen(false);
                    this.$book.setLaunchFace(null);
                    Unit unit2 = Unit.INSTANCE;
                case 2:
                    $result2 = $result;
                    ResultKt.throwOnFailure($result2);
                    objAnimateTo$default = $result2;
                    this.$book.setOpening(false);
                case 3:
                    ResultKt.throwOnFailure($result);
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
        } catch (Throwable th) {
            this.$book.setOpening(false);
            throw th;
        }
    }
}
