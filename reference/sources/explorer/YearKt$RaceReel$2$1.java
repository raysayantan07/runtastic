package explorer;

import androidx.compose.runtime.snapshots.SnapshotStateMap;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$RaceReel$2$1", f = "Year.kt", i = {0}, l = {4062}, m = "invokeSuspend", n = {"i"}, s = {"I$0"})
/* loaded from: /tmp/classes6.dex */
final class YearKt$RaceReel$2$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ RaceBook $book;
    final /* synthetic */ List<Finish> $cards;
    final /* synthetic */ int[] $colors;
    final /* synthetic */ int $focus;
    final /* synthetic */ SnapshotStateMap<Integer, RaceGlass> $images;
    final /* synthetic */ Map<Finish, RaceGlass> $previews;
    int I$0;
    Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$RaceReel$2$1(SnapshotStateMap<Integer, RaceGlass> snapshotStateMap, int i, List<Finish> list, Map<Finish, RaceGlass> map, RaceBook raceBook, int[] iArr, Continuation<? super YearKt$RaceReel$2$1> continuation) {
        super(2, continuation);
        this.$images = snapshotStateMap;
        this.$focus = i;
        this.$cards = list;
        this.$previews = map;
        this.$book = raceBook;
        this.$colors = iArr;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$RaceReel$2$1(this.$images, this.$focus, this.$cards, this.$previews, this.$book, this.$colors, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Removed duplicated region for block: B:23:0x00d4  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x013a  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:35:0x0126 -> B:36:0x012b). Please report as a decompilation issue!!! */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.Object invokeSuspend(java.lang.Object r17) {
        /*
            Method dump skipped, instructions count: 340
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.YearKt$RaceReel$2$1.invokeSuspend(java.lang.Object):java.lang.Object");
    }
}
