package explorer;

import java.time.YearMonth;
import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import kotlin.Metadata;
import kotlin.collections.CollectionsKt;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: WorkoutCache.kt */
@Metadata(d1 = {"\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\b\u0004\u001a$\u0010\u0000\u001a\u0010\u0012\f\u0012\n \u0003*\u0004\u0018\u00010\u00020\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00022\u0006\u0010\u0005\u001a\u00020\u0002¨\u0006\u0006"}, d2 = {"prefetchMonths", "", "Ljava/time/YearMonth;", "kotlin.jvm.PlatformType", "visible", "current", "core"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final class WorkoutCacheKt {
    public static final List<YearMonth> prefetchMonths(YearMonth visible, YearMonth current) {
        Intrinsics.checkNotNullParameter(visible, "visible");
        Intrinsics.checkNotNullParameter(current, "current");
        Iterable $this$filter$iv = CollectionsKt.listOf(new YearMonth[]{visible, visible.minusMonths(1L)});
        Collection destination$iv$iv = new ArrayList();
        for (Object element$iv$iv : $this$filter$iv) {
            YearMonth it = (YearMonth) element$iv$iv;
            YearMonth it2 = it.compareTo(current) <= 0 ? 1 : null;
            if (it2 != null) {
                destination$iv$iv.add(element$iv$iv);
            }
        }
        return (List) destination$iv$iv;
    }
}
