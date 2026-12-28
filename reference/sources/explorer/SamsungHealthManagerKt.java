package explorer;

import com.samsung.android.sdk.health.data.error.AuthorizationException;
import com.samsung.android.sdk.health.data.error.HealthDataException;
import com.samsung.android.sdk.health.data.error.ResolvablePlatformException;
import java.util.concurrent.CancellationException;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: SamsungHealthManager.kt */
@Metadata(d1 = {"\u0000\u0012\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\u001a\u0012\u0010\u0000\u001a\u00020\u00012\n\u0010\u0002\u001a\u00060\u0003j\u0002`\u0004¨\u0006\u0005"}, d2 = {"failure", "", "e", "Ljava/lang/Exception;", "Lkotlin/Exception;", "app_debug"}, k = 2, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes4.dex */
public final class SamsungHealthManagerKt {
    public static final String failure(Exception e) throws Exception {
        String str;
        Intrinsics.checkNotNullParameter(e, "e");
        if (e instanceof CancellationException) {
            throw e;
        }
        HealthDataException healthDataException = e instanceof HealthDataException ? (HealthDataException) e : null;
        Integer code = healthDataException != null ? healthDataException.getErrorCode() : null;
        if (code != null && code.intValue() == 2003) {
            return "Samsung Health blocked app access (2003).";
        }
        String simpleName = e.getClass().getSimpleName();
        Object obj = code == null ? "n/a" : code;
        if (e instanceof RepeatedPageException) {
            str = "Repeated page token. Results are incomplete.";
        } else if ((e instanceof AuthorizationException) || (e instanceof SecurityException)) {
            str = "Check read permissions and Data Read developer mode.";
        } else if (e instanceof ResolvablePlatformException) {
            str = "Select Connect to resolve Samsung Health setup or update.";
        } else {
            str = "Check Samsung Health version, Data Read developer mode and permissions, then refresh.";
        }
        return simpleName + " (code " + obj + "). " + str;
    }
}
