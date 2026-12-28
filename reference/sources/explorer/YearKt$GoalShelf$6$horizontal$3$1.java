package explorer;

import android.view.View;
import androidx.compose.animation.core.AnimationSpec;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.SuspendAnimationKt;
import androidx.compose.runtime.MutableFloatState;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.snapshots.SnapshotStateMap;
import java.util.concurrent.CancellationException;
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
@DebugMetadata(c = "explorer.YearKt$GoalShelf$6$horizontal$3$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$GoalShelf$6$horizontal$3$1 extends SuspendLambda implements Function3<CoroutineScope, Float, Continuation<? super Unit>, Object> {
    final /* synthetic */ GoalBook $book;
    final /* synthetic */ int $count;
    final /* synthetic */ MutableFloatState $dx$delegate;
    final /* synthetic */ MutableState<Job> $landing$delegate;
    final /* synthetic */ MutableFloatState $liftDepth$delegate;
    final /* synthetic */ float $px;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ SnapshotStateMap<Integer, CardThrow> $throws;
    final /* synthetic */ MutableFloatState $twist$delegate;
    final /* synthetic */ View $view;
    final /* synthetic */ MutableState<Job> $xJob$delegate;
    /* synthetic */ float F$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$GoalShelf$6$horizontal$3$1(int i, float f, CoroutineScope coroutineScope, GoalBook goalBook, SnapshotStateMap<Integer, CardThrow> snapshotStateMap, View view, MutableFloatState mutableFloatState, MutableState<Job> mutableState, MutableState<Job> mutableState2, MutableFloatState mutableFloatState2, MutableFloatState mutableFloatState3, Continuation<? super YearKt$GoalShelf$6$horizontal$3$1> continuation) {
        super(3, continuation);
        this.$count = i;
        this.$px = f;
        this.$scope = coroutineScope;
        this.$book = goalBook;
        this.$throws = snapshotStateMap;
        this.$view = view;
        this.$dx$delegate = mutableFloatState;
        this.$xJob$delegate = mutableState;
        this.$landing$delegate = mutableState2;
        this.$liftDepth$delegate = mutableFloatState2;
        this.$twist$delegate = mutableFloatState3;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object obj, Object obj2, Object obj3) {
        return invoke((CoroutineScope) obj, ((Number) obj2).floatValue(), (Continuation<? super Unit>) obj3);
    }

    public final Object invoke(CoroutineScope coroutineScope, float f, Continuation<? super Unit> continuation) {
        YearKt$GoalShelf$6$horizontal$3$1 yearKt$GoalShelf$6$horizontal$3$1 = new YearKt$GoalShelf$6$horizontal$3$1(this.$count, this.$px, this.$scope, this.$book, this.$throws, this.$view, this.$dx$delegate, this.$xJob$delegate, this.$landing$delegate, this.$liftDepth$delegate, this.$twist$delegate, continuation);
        yearKt$GoalShelf$6$horizontal$3$1.F$0 = f;
        return yearKt$GoalShelf$6$horizontal$3$1.invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                float speed = this.F$0;
                float projected = YearKt.GoalShelf_942rkJo$lambda$191(this.$dx$delegate) + (0.125f * speed);
                if (this.$count != 1 && Math.abs(projected) > this.$px * 0.27f) {
                    float start = YearKt.GoalShelf_942rkJo$lambda$191(this.$dx$delegate);
                    int card = RangesKt.coerceIn(this.$book.getFront(), 0, this.$count - 1);
                    int next = (card + 1) % this.$count;
                    CardThrow toss = new CardThrow(start);
                    this.$throws.put(Boxing.boxInt(card), toss);
                    this.$throws.remove(Boxing.boxInt(next));
                    Job jobGoalShelf_942rkJo$lambda$204 = YearKt.GoalShelf_942rkJo$lambda$204(this.$landing$delegate);
                    if (jobGoalShelf_942rkJo$lambda$204 != null) {
                        Job.DefaultImpls.cancel$default(jobGoalShelf_942rkJo$lambda$204, (CancellationException) null, 1, (Object) null);
                    }
                    this.$liftDepth$delegate.setFloatValue(1.0f - RangesKt.coerceAtMost((Math.abs(start) / this.$px) * 1.5f, 1.0f));
                    this.$twist$delegate.setFloatValue(0.0f);
                    float impulse = RangesKt.coerceIn(Math.abs(speed) / this.$px, 0.0f, 6.0f);
                    this.$landing$delegate.setValue(BuildersKt.launch$default(this.$scope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass2(projected, impulse, this.$liftDepth$delegate, this.$twist$delegate, null), 3, (Object) null));
                    this.$book.setFront(next);
                    this.$dx$delegate.setFloatValue(0.0f);
                    YearKt.selectionTick(this.$view);
                    BuildersKt.launch$default(this.$scope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass3(projected, start, this.$px, speed, this.$throws, card, toss, null), 3, (Object) null);
                } else {
                    this.$xJob$delegate.setValue(BuildersKt.launch$default(this.$scope, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(speed, this.$dx$delegate, null), 3, (Object) null));
                }
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$GoalShelf$6$horizontal$3$1$1", f = "Year.kt", i = {}, l = {1127}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$GoalShelf$6$horizontal$3$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ MutableFloatState $dx$delegate;
        final /* synthetic */ float $speed;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(float f, MutableFloatState mutableFloatState, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$speed = f;
            this.$dx$delegate = mutableFloatState;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$speed, this.$dx$delegate, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        public final Object invokeSuspend(Object $result) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    float fGoalShelf_942rkJo$lambda$191 = YearKt.GoalShelf_942rkJo$lambda$191(this.$dx$delegate);
                    float f = this.$speed;
                    AnimationSpec animationSpecSpring = AnimationSpecKt.spring(0.59f, 193.0f, Boxing.boxFloat(0.35f));
                    final MutableFloatState mutableFloatState = this.$dx$delegate;
                    this.label = 1;
                    if (SuspendAnimationKt.animate(fGoalShelf_942rkJo$lambda$191, 0.0f, f, animationSpecSpring, new Function2<Float, Float, Unit>() { // from class: explorer.YearKt.GoalShelf.6.horizontal.3.1.1.1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(2);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                            invoke(((Number) p1).floatValue(), ((Number) p2).floatValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(float x, float f2) {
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

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$GoalShelf$6$horizontal$3$1$2", f = "Year.kt", i = {}, l = {1143}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$GoalShelf$6$horizontal$3$1$2, reason: invalid class name */
    static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ float $impulse;
        final /* synthetic */ MutableFloatState $liftDepth$delegate;
        final /* synthetic */ float $projected;
        final /* synthetic */ MutableFloatState $twist$delegate;
        private /* synthetic */ Object L$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass2(float f, float f2, MutableFloatState mutableFloatState, MutableFloatState mutableFloatState2, Continuation<? super AnonymousClass2> continuation) {
            super(2, continuation);
            this.$projected = f;
            this.$impulse = f2;
            this.$liftDepth$delegate = mutableFloatState;
            this.$twist$delegate = mutableFloatState2;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            Continuation<Unit> anonymousClass2 = new AnonymousClass2(this.$projected, this.$impulse, this.$liftDepth$delegate, this.$twist$delegate, continuation);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* compiled from: Year.kt */
        @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
        @DebugMetadata(c = "explorer.YearKt$GoalShelf$6$horizontal$3$1$2$1", f = "Year.kt", i = {}, l = {1141}, m = "invokeSuspend", n = {}, s = {})
        /* renamed from: explorer.YearKt$GoalShelf$6$horizontal$3$1$2$1, reason: invalid class name */
        static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
            final /* synthetic */ float $impulse;
            final /* synthetic */ MutableFloatState $liftDepth$delegate;
            int label;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            AnonymousClass1(float f, MutableFloatState mutableFloatState, Continuation<? super AnonymousClass1> continuation) {
                super(2, continuation);
                this.$impulse = f;
                this.$liftDepth$delegate = mutableFloatState;
            }

            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                return new AnonymousClass1(this.$impulse, this.$liftDepth$delegate, continuation);
            }

            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
            }

            public final Object invokeSuspend(Object $result) {
                Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                switch (this.label) {
                    case 0:
                        ResultKt.throwOnFailure($result);
                        float fGoalShelf_942rkJo$lambda$198 = YearKt.GoalShelf_942rkJo$lambda$198(this.$liftDepth$delegate);
                        float f = (-2.0f) - this.$impulse;
                        AnimationSpec animationSpecSpring = AnimationSpecKt.spring(0.46f, 186.0f, Boxing.boxFloat(0.001f));
                        final MutableFloatState mutableFloatState = this.$liftDepth$delegate;
                        this.label = 1;
                        if (SuspendAnimationKt.animate(fGoalShelf_942rkJo$lambda$198, 0.0f, f, animationSpecSpring, new Function2<Float, Float, Unit>() { // from class: explorer.YearKt.GoalShelf.6.horizontal.3.1.2.1.1
                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            {
                                super(2);
                            }

                            public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                                invoke(((Number) p1).floatValue(), ((Number) p2).floatValue());
                                return Unit.INSTANCE;
                            }

                            public final void invoke(float v, float f2) {
                                mutableFloatState.setFloatValue(v);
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

        public final Object invokeSuspend(Object $result) {
            Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
            switch (this.label) {
                case 0:
                    ResultKt.throwOnFailure($result);
                    CoroutineScope $this$launch = (CoroutineScope) this.L$0;
                    BuildersKt.launch$default($this$launch, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(this.$impulse, this.$liftDepth$delegate, null), 3, (Object) null);
                    float fSignum = Math.signum(this.$projected) * ((this.$impulse * 7.0f) + 43.0f);
                    AnimationSpec animationSpecSpring = AnimationSpecKt.spring(0.43f, 210.0f, Boxing.boxFloat(0.01f));
                    final MutableFloatState mutableFloatState = this.$twist$delegate;
                    this.label = 1;
                    if (SuspendAnimationKt.animate(0.0f, 0.0f, fSignum, animationSpecSpring, new Function2<Float, Float, Unit>() { // from class: explorer.YearKt.GoalShelf.6.horizontal.3.1.2.2
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(2);
                        }

                        public /* bridge */ /* synthetic */ Object invoke(Object p1, Object p2) {
                            invoke(((Number) p1).floatValue(), ((Number) p2).floatValue());
                            return Unit.INSTANCE;
                        }

                        public final void invoke(float v, float f) {
                            mutableFloatState.setFloatValue(v);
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

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$GoalShelf$6$horizontal$3$1$3", f = "Year.kt", i = {0}, l = {1152, 1158}, m = "invokeSuspend", n = {"edge"}, s = {"F$0"})
    /* renamed from: explorer.YearKt$GoalShelf$6$horizontal$3$1$3, reason: invalid class name */
    static final class AnonymousClass3 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $card;
        final /* synthetic */ float $projected;
        final /* synthetic */ float $px;
        final /* synthetic */ float $speed;
        final /* synthetic */ float $start;
        final /* synthetic */ SnapshotStateMap<Integer, CardThrow> $throws;
        final /* synthetic */ CardThrow $toss;
        float F$0;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass3(float f, float f2, float f3, float f4, SnapshotStateMap<Integer, CardThrow> snapshotStateMap, int i, CardThrow cardThrow, Continuation<? super AnonymousClass3> continuation) {
            super(2, continuation);
            this.$projected = f;
            this.$start = f2;
            this.$px = f3;
            this.$speed = f4;
            this.$throws = snapshotStateMap;
            this.$card = i;
            this.$toss = cardThrow;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass3(this.$projected, this.$start, this.$px, this.$speed, this.$throws, this.$card, this.$toss, continuation);
        }

        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Removed duplicated region for block: B:13:0x009a  */
        /* JADX WARN: Removed duplicated region for block: B:18:0x00db  */
        /*
            Code decompiled incorrectly, please refer to instructions dump.
            To view partially-correct add '--show-bad-code' argument
        */
        public final java.lang.Object invokeSuspend(java.lang.Object r14) {
            /*
                Method dump skipped, instructions count: 244
                To view this dump add '--comments-level debug' option
            */
            throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$GoalShelf$6$horizontal$3$1.AnonymousClass3.invokeSuspend(java.lang.Object):java.lang.Object");
        }
    }
}
