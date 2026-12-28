package explorer;

import android.net.Uri;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.FunctionReferenceImpl;

/* compiled from: MainActivity.kt */
@Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
/* synthetic */ class MainActivity$onCreate$1$create$1$1 extends FunctionReferenceImpl implements Function1<Uri, Unit> {
    MainActivity$onCreate$1$create$1$1(Object obj) {
        super(1, obj, DashboardModel.class, "export", "export(Landroid/net/Uri;)V", 0);
    }

    public /* bridge */ /* synthetic */ Object invoke(Object p1) {
        invoke((Uri) p1);
        return Unit.INSTANCE;
    }

    public final void invoke(Uri p0) {
        ((DashboardModel) this.receiver).export(p0);
    }
}
