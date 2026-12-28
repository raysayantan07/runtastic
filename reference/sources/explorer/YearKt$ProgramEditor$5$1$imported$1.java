package explorer;

import android.content.Context;
import android.net.Uri;
import java.io.ByteArrayOutputStream;
import java.io.FileNotFoundException;
import java.io.InputStream;
import java.io.UnsupportedEncodingException;
import java.time.LocalDate;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.io.CloseableKt;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;

/* compiled from: Year.kt */
@Metadata(d1 = {"\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, d2 = {"<anonymous>", "Lexplorer/Program;", "Lkotlinx/coroutines/CoroutineScope;"}, k = 3, mv = {2, 1, 0}, xi = 48)
@DebugMetadata(c = "explorer.YearKt$ProgramEditor$5$1$imported$1", f = "Year.kt", i = {}, l = {}, m = "invokeSuspend", n = {}, s = {})
/* loaded from: /tmp/classes6.dex */
final class YearKt$ProgramEditor$5$1$imported$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Program>, Object> {
    final /* synthetic */ Context $ctx;
    final /* synthetic */ LocalDate $monday;
    final /* synthetic */ Uri $uri;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    YearKt$ProgramEditor$5$1$imported$1(Context context, Uri uri, LocalDate localDate, Continuation<? super YearKt$ProgramEditor$5$1$imported$1> continuation) {
        super(2, continuation);
        this.$ctx = context;
        this.$uri = uri;
        this.$monday = localDate;
    }

    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new YearKt$ProgramEditor$5$1$imported$1(this.$ctx, this.$uri, this.$monday, continuation);
    }

    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Program> continuation) {
        return create(coroutineScope, continuation).invokeSuspend(Unit.INSTANCE);
    }

    public final Object invokeSuspend(Object obj) throws UnsupportedEncodingException, FileNotFoundException {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        switch (this.label) {
            case 0:
                ResultKt.throwOnFailure(obj);
                ByteArrayOutputStream bytes = new ByteArrayOutputStream();
                InputStream inputStreamOpenInputStream = this.$ctx.getContentResolver().openInputStream(this.$uri);
                Intrinsics.checkNotNull(inputStreamOpenInputStream);
                InputStream inputStream = inputStreamOpenInputStream;
                try {
                    InputStream input = inputStream;
                    byte[] buf = new byte[8192];
                    while (true) {
                        int n = input.read(buf);
                        if (n < 0) {
                            Unit unit = Unit.INSTANCE;
                            CloseableKt.closeFinally(inputStream, (Throwable) null);
                            String string = bytes.toString("UTF-8");
                            Intrinsics.checkNotNullExpressionValue(string, "toString(...)");
                            return YearKt.parseProgram(string, this.$monday);
                        }
                        if (!(bytes.size() + n <= 1048576)) {
                            throw new IllegalArgumentException("File exceeds 1 MB.".toString());
                        }
                        bytes.write(buf, 0, n);
                    }
                } finally {
                }
            default:
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
    }
}
