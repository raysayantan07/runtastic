package explorer;

import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.foundation.ScrollState;
import androidx.compose.runtime.MutableState;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$GoalShelf$6$2$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$GoalShelf$6$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Boolean> $grid$delegate;
    final /* synthetic */ int $lastRow;
    final /* synthetic */ float $pitchPx;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ ScrollState $scroll;
    final /* synthetic */ boolean $scrolling;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$GoalShelf$6$2$1(boolean z, ScrollState scrollState, float f, int i, CoroutineScope coroutineScope, MutableState<Boolean> mutableState, Continuation<? super YearKt$GoalShelf$6$2$1> continuation) {
        super(2, continuation);
        this.$scrolling = z;
        this.$scroll = scrollState;
        this.$pitchPx = f;
        this.$lastRow = i;
        this.$scope = coroutineScope;
        this.$grid$delegate = mutableState;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$GoalShelf$6$2$1(this.$scrolling, this.$scroll, this.$pitchPx, this.$lastRow, this.$scope, this.$grid$delegate, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        int row;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                if (YearKt.GoalShelf_942rkJo$lambda$188(this.$grid$delegate) && !this.$scrolling && (row = RangesKt.coerceAtMost(MathKt.roundToInt(RangesKt.coerceIn(MathKt.roundToInt(this.$scroll.getValue() / this.$pitchPx), 0, this.$lastRow) * this.$pitchPx), this.$scroll.getMaxValue())) != this.$scroll.getValue()) {
                    BuildersKt.launch$default(this.$scope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(this.$scroll, row, null), 3, (Object) null);
                }
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$GoalShelf$6$2$1$1", f = "Year.kt", i = {}, l = {1197}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$GoalShelf$6$2$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ ScrollState $scroll;
        final /* synthetic */ int $target;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(ScrollState scrollState, int i, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$scroll = scrollState;
            this.$target = i;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$scroll, this.$target, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object $result) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    this.label = 1;
                    if (this.$scroll.animateScrollTo(this.$target, AnimationSpecKt.spring$default(1.0f, 310.0f, (Object) null, 4, (Object) null), (Continuation) this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    break;
                case 1:
                    ResultKt.throwOnFailure($result);
                    break;
                default:
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            return Unit.INSTANCE;
        }
    }
}
