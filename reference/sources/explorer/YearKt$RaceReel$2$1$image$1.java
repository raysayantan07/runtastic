package explorer;

import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lexplorer/RaceGlass;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$RaceReel$2$1$image$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$RaceReel$2$1$image$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super RaceGlass>, Object> {
    final /* synthetic */ RaceBook $book;
    final /* synthetic */ List<Finish> $cards;
    final /* synthetic */ int[] $colors;
    final /* synthetic */ int $i;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$RaceReel$2$1$image$1(RaceBook raceBook, List<Finish> list, int i, int[] iArr, Continuation<? super YearKt$RaceReel$2$1$image$1> continuation) {
        super(2, continuation);
        this.$book = raceBook;
        this.$cards = list;
        this.$i = i;
        this.$colors = iArr;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$RaceReel$2$1$image$1(this.$book, this.$cards, this.$i, this.$colors, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super RaceGlass> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                return new RaceGlass(YearKt.racePoster(this.$book, this.$cards.get(this.$i), this.$colors[this.$i % this.$colors.length]));
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
