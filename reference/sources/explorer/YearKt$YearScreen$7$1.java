package explorer;

import android.view.View;
import androidx.compose.animation.core.Animatable;
import androidx.compose.animation.core.AnimationSpecKt;
import androidx.compose.animation.core.AnimationVector1D;
import androidx.compose.animation.core.EasingKt;
import androidx.compose.foundation.lazy.LazyListItemInfo;
import androidx.compose.foundation.lazy.LazyListLayoutInfo;
import androidx.compose.foundation.lazy.LazyListState;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.Iterator;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.CoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.ranges.RangesKt;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineStart;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$YearScreen$7$1", f = "Year.kt", i = {}, l = {315}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$YearScreen$7$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ Animatable<Float, AnimationVector1D> $fold;
    final /* synthetic */ LocalDate $gridMonday;
    final /* synthetic */ boolean $historyMode;
    final /* synthetic */ PreviewState $previews;
    final /* synthetic */ int $rowCount;
    final /* synthetic */ LocalDate $shown;
    final /* synthetic */ View $view;
    final /* synthetic */ LazyListState $weeks;
    private /* synthetic */ Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$7$1(PreviewState previewState, LocalDate localDate, LocalDate localDate2, boolean z, Animatable<Float, AnimationVector1D> animatable, int i, LazyListState lazyListState, View view, Continuation<? super YearKt$YearScreen$7$1> continuation) {
        super(2, continuation);
        this.$previews = previewState;
        this.$shown = localDate;
        this.$gridMonday = localDate2;
        this.$historyMode = z;
        this.$fold = animatable;
        this.$rowCount = i;
        this.$weeks = lazyListState;
        this.$view = view;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        Continuation<Unit> yearKt$YearScreen$7$1 = new YearKt$YearScreen$7$1(this.$previews, this.$shown, this.$gridMonday, this.$historyMode, this.$fold, this.$rowCount, this.$weeks, this.$view, continuation);
        yearKt$YearScreen$7$1.L$0 = obj;
        return yearKt$YearScreen$7$1;
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object $result) {
        Object element$iv;
        Object $result2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure($result);
                CoroutineScope $this$LaunchedEffect = (CoroutineScope) this.L$0;
                this.$previews.setTarget(null);
                int target = (int) ChronoUnit.WEEKS.between(this.$shown, this.$gridMonday);
                if (this.$historyMode || ((Number) this.$fold.getValue()).floatValue() > 0.0f) {
                    int index = RangesKt.coerceIn(target, 0, this.$rowCount - 1);
                    LazyListLayoutInfo layout = this.$weeks.getLayoutInfo();
                    Iterable $this$firstOrNull$iv = layout.getVisibleItemsInfo();
                    Iterator it = $this$firstOrNull$iv.iterator();
                    while (true) {
                        if (it.hasNext()) {
                            element$iv = it.next();
                            LazyListItemInfo it2 = (LazyListItemInfo) element$iv;
                            LazyListItemInfo it3 = it2.getIndex() == index ? 1 : null;
                            if (it3 != null) {
                            }
                        } else {
                            element$iv = null;
                        }
                    }
                    LazyListItemInfo item = (LazyListItemInfo) element$iv;
                    if (item == null || item.getOffset() < 0 || item.getOffset() + item.getSize() > layout.getViewportEndOffset()) {
                        BuildersKt.launch$default($this$LaunchedEffect, (CoroutineContext) null, (CoroutineStart) null, new AnonymousClass1(this.$weeks, index, null), 3, (Object) null);
                    }
                    YearKt.selectionTick(this.$view);
                    Animatable<Float, AnimationVector1D> animatable = this.$fold;
                    float f = this.$historyMode ? 1.0f : 0.0f;
                    this.label = 1;
                    if (Animatable.animateTo$default(animatable, Boxing.boxFloat(f), AnimationSpecKt.tween$default(590, 0, EasingKt.getLinearEasing(), 2, (Object) null), (Object) null, (Function1) null, (Continuation) this, 12, (Object) null) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                    $result2 = $result;
                }
                return Unit.INSTANCE;
            case 1:
                $result2 = $result;
                ResultKt.throwOnFailure($result2);
                return Unit.INSTANCE;
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }

    /* compiled from: Year.kt */
    @Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
    @DebugMetadata(c = "explorer.YearKt$YearScreen$7$1$1", f = "Year.kt", i = {}, l = {313}, m = "invokeSuspend", n = {}, s = {})
    /* renamed from: explorer.YearKt$YearScreen$7$1$1, reason: invalid class name */
    static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ int $index;
        final /* synthetic */ LazyListState $weeks;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        AnonymousClass1(LazyListState lazyListState, int i, Continuation<? super AnonymousClass1> continuation) {
            super(2, continuation);
            this.$weeks = lazyListState;
            this.$index = i;
        }

        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new AnonymousClass1(this.$weeks, this.$index, continuation);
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
                    if (LazyListState.scrollToItem$default(this.$weeks, this.$index, 0, (Continuation) this, 2, (Object) null) == coroutine_suspended) {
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
