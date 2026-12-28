package explorer;

import androidx.compose.foundation.pager.PagerState;
import java.time.LocalDate;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.FunctionReferenceImpl;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes6.dex */
/* synthetic */ class YearKt$YearScreen$13$1$5$3$1$1 extends FunctionReferenceImpl implements Function1<LocalDate, Unit> {
    final /* synthetic */ LocalDate $monday;
    final /* synthetic */ PreviewState $previews;
    final /* synthetic */ CoroutineScope $scope;
    final /* synthetic */ PagerState $sections;
    final /* synthetic */ PagerState $weekPager;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$YearScreen$13$1$5$3$1$1(PreviewState previewState, CoroutineScope coroutineScope, PagerState pagerState, LocalDate localDate, PagerState pagerState2) {
        super(1, Intrinsics.Kotlin.class, "unfoldWeek", "YearScreen$unfoldWeek(Lexplorer/PreviewState;Lkotlinx/coroutines/CoroutineScope;Landroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;Landroidx/compose/foundation/pager/PagerState;Ljava/time/LocalDate;)V", 0);
        this.$previews = previewState;
        this.$scope = coroutineScope;
        this.$weekPager = pagerState;
        this.$monday = localDate;
        this.$sections = pagerState2;
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
        invoke((LocalDate) p1);
        return Unit.INSTANCE;
    }

    public final void invoke(LocalDate p0) {
        Intrinsics.checkNotNullParameter(p0, "p0");
        YearKt.YearScreen$unfoldWeek(this.$previews, this.$scope, this.$weekPager, this.$monday, this.$sections, p0);
    }
}
