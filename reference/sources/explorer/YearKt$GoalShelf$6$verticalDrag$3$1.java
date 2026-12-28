package explorer;

import android.view.View;
import androidx.compose.animation.core.AnimationSpec;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.SuspendAnimationKt;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;
import kotlinx.coroutines.Job;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\u0010\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0007\u0010\u0000\u001a\u00020\u0001*\u00020\u00022\u0006\u0010\u0003\u001a\u00020\u0004H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;", "speed", ""}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$GoalShelf$6$verticalDrag$3$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$GoalShelf$6$verticalDrag$3$1 extends SuspendLambda implements Function3<CoroutineScope, Float, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Boolean> $grid$delegate;
    final /* synthetic */ MutableFloatState $pull$delegate;
    final /* synthetic */ float $px;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ SnapshotStateMap<Integer, CardThrow> $throws;
    final /* synthetic */ View $view;
    final /* synthetic */ MutableState<Job> $yJob$delegate;
    /* synthetic */ float F$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$GoalShelf$6$verticalDrag$3$1(float f, View view, SnapshotStateMap<Integer, CardThrow> snapshotStateMap, CoroutineScope coroutineScope, MutableFloatState mutableFloatState, MutableState<Boolean> mutableState, MutableState<Job> mutableState2, Continuation<? super YearKt$GoalShelf$6$verticalDrag$3$1> continuation) {
        super(3, continuation);
        this.$px = f;
        this.$view = view;
        this.$throws = snapshotStateMap;
        this.$scope = coroutineScope;
        this.$pull$delegate = mutableFloatState;
        this.$grid$delegate = mutableState;
        this.$yJob$delegate = mutableState2;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        return invoke((CoroutineScope) obj, ((Number) obj2).floatValue(), (Continuation<? super Unit>) obj3);
    }

    public final Object invoke(CoroutineScope coroutineScope, float f, Continuation<? super Unit> continuation) {
        YearKt$GoalShelf$6$verticalDrag$3$1 yearKt$GoalShelf$6$verticalDrag$3$1 = new YearKt$GoalShelf$6$verticalDrag$3$1(this.$px, this.$view, this.$throws, this.$scope, this.$pull$delegate, this.$grid$delegate, this.$yJob$delegate, continuation);
        yearKt$GoalShelf$6$verticalDrag$3$1.F$0 = f;
        return yearKt$GoalShelf$6$verticalDrag$3$1.invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                float speed = this.F$0;
                if (YearKt.GoalShelf_942rkJo$lambda$194(this.$pull$delegate) > this.$px * 0.085f || speed > 850.0f) {
                    YearKt.actionTap(this.$view);
                    this.$throws.clear();
                    YearKt.GoalShelf_942rkJo$lambda$189(this.$grid$delegate, true);
                }
                this.$yJob$delegate.setValue(BuildersKt.launch$default(this.$scope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(speed, this.$px, this.$pull$delegate, null), 3, (Object) null));
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$GoalShelf$6$verticalDrag$3$1$1", f = "Year.kt", i = {}, l = {1174}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$GoalShelf$6$verticalDrag$3$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MutableFloatState $pull$delegate;
        final /* synthetic */ float $px;
        final /* synthetic */ float $speed;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(float f, float f2, MutableFloatState mutableFloatState, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$speed = f;
            this.$px = f2;
            this.$pull$delegate = mutableFloatState;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$speed, this.$px, this.$pull$delegate, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object $result) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    float fGoalShelf_942rkJo$lambda$194 = YearKt.GoalShelf_942rkJo$lambda$194(this.$pull$delegate);
                    float fCoerceIn = RangesKt.coerceIn(this.$speed, -this.$px, this.$px);
                    AnimationSpec animationSpecSpring = AnimationSpecKt.spring(0.45f, 156.0f, Boxing.boxFloat(0.3f));
                    final MutableFloatState mutableFloatState = this.$pull$delegate;
                    this.label = 1;
                    if (SuspendAnimationKt.animate(fGoalShelf_942rkJo$lambda$194, 0.0f, fCoerceIn, animationSpecSpring, new Function2<Float, Float, Unit>() { // from class: explorer.YearKt.GoalShelf.6.verticalDrag.3.1.1.1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(2);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                            invoke(((Number) p1).floatValue(), ((Number) p2).floatValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(float x, float f) {
                            mutableFloatState.setFloatValue(x);
                        }
                    }, (Continuation) this) == coroutine_suspended) {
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
