package explorer;

import java.util.Map;
import kotlin.Metadata;
import kotlin.collections.MapsKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Reports.kt */
@Metadata(d1 = {"\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0003\n\u0002\u0010$\n\u0002\u0010\u000b\n\u0002\b\u0016\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001Ba\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\u0014\b\u0002\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\b0\u0007\u0012\u0014\b\u0002\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0007\u0012\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\u0004\b\u000b\u0010\fJ\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\u000b\u0010\u0016\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u0017\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0015\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\b0\u0007HÆ\u0003J\u0015\u0010\u0019\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0007HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003HÆ\u0003Jc\u0010\u001b\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\u0014\b\u0002\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\b0\u00072\u0014\b\u0002\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u00072\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u0003HÆ\u0001J\u0013\u0010\u001c\u001a\u00020\b2\b\u0010\u001d\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001e\u001a\u00020\u001fHÖ\u0001J\t\u0010 \u001a\u00020\u0003HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\u000eR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000f\u0010\u000eR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000eR\u001d\u0010\u0006\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\b0\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u0012R\u001d\u0010\t\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00030\u0007¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0012R\u0013\u0010\n\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0014\u0010\u000e¨\u0006!"}, d2 = {"Lexplorer/Connection;", "", "status", "", "sdk", "health", "permissions", "", "", "checkErrors", "error", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;)V", "getStatus", "()Ljava/lang/String;", "getSdk", "getHealth", "getPermissions", "()Ljava/util/Map;", "getCheckErrors", "getError", "component1", "component2", "component3", "component4", "component5", "component6", "copy", "equals", "other", "hashCode", "", "toString", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Connection {
    private final Map<String, String> checkErrors;
    private final String error;
    private final String health;
    private final Map<String, Boolean> permissions;
    private final String sdk;
    private final String status;

    public Connection() {
        this(null, null, null, null, null, null, 63, null);
    }

    public static /* synthetic */ Connection copy$default(Connection connection, String str, String str2, String str3, Map map, Map map2, String str4, int i, Object obj) {
        if ((i & 1) != 0) {
            str = connection.status;
        }
        if ((i & 2) != 0) {
            str2 = connection.sdk;
        }
        if ((i & 4) != 0) {
            str3 = connection.health;
        }
        if ((i & 8) != 0) {
            map = connection.permissions;
        }
        if ((i & 16) != 0) {
            map2 = connection.checkErrors;
        }
        if ((i & 32) != 0) {
            str4 = connection.error;
        }
        Map map3 = map2;
        String str5 = str4;
        return connection.copy(str, str2, str3, map, map3, str5);
    }

    /* renamed from: component1, reason: from getter */
    public final String getStatus() {
        return this.status;
    }

    /* renamed from: component2, reason: from getter */
    public final String getSdk() {
        return this.sdk;
    }

    /* renamed from: component3, reason: from getter */
    public final String getHealth() {
        return this.health;
    }

    public final Map<String, Boolean> component4() {
        return this.permissions;
    }

    public final Map<String, String> component5() {
        return this.checkErrors;
    }

    /* renamed from: component6, reason: from getter */
    public final String getError() {
        return this.error;
    }

    public final Connection copy(String status, String sdk, String health, Map<String, Boolean> permissions, Map<String, String> checkErrors, String error) {
        Intrinsics.checkNotNullParameter(status, "status");
        Intrinsics.checkNotNullParameter(permissions, "permissions");
        Intrinsics.checkNotNullParameter(checkErrors, "checkErrors");
        return new Connection(status, sdk, health, permissions, checkErrors, error);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Connection)) {
            return false;
        }
        Connection connection = (Connection) other;
        return Intrinsics.areEqual(this.status, connection.status) && Intrinsics.areEqual(this.sdk, connection.sdk) && Intrinsics.areEqual(this.health, connection.health) && Intrinsics.areEqual(this.permissions, connection.permissions) && Intrinsics.areEqual(this.checkErrors, connection.checkErrors) && Intrinsics.areEqual(this.error, connection.error);
    }

    public int hashCode() {
        return (((((((((this.status.hashCode() * 31) + (this.sdk == null ? 0 : this.sdk.hashCode())) * 31) + (this.health == null ? 0 : this.health.hashCode())) * 31) + this.permissions.hashCode()) * 31) + this.checkErrors.hashCode()) * 31) + (this.error != null ? this.error.hashCode() : 0);
    }

    public String toString() {
        return "Connection(status=" + this.status + ", sdk=" + this.sdk + ", health=" + this.health + ", permissions=" + this.permissions + ", checkErrors=" + this.checkErrors + ", error=" + this.error + ")";
    }

    public Connection(String status, String sdk, String health, Map<String, Boolean> map, Map<String, String> map2, String error) {
        Intrinsics.checkNotNullParameter(status, "status");
        Intrinsics.checkNotNullParameter(map, "permissions");
        Intrinsics.checkNotNullParameter(map2, "checkErrors");
        this.status = status;
        this.sdk = sdk;
        this.health = health;
        this.permissions = map;
        this.checkErrors = map2;
        this.error = error;
    }

    public /* synthetic */ Connection(String str, String str2, String str3, Map map, Map map2, String str4, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? "Checking" : str, (i & 2) != 0 ? null : str2, (i & 4) != 0 ? null : str3, (i & 8) != 0 ? MapsKt.emptyMap() : map, (i & 16) != 0 ? MapsKt.emptyMap() : map2, (i & 32) != 0 ? null : str4);
    }

    public final String getStatus() {
        return this.status;
    }

    public final String getSdk() {
        return this.sdk;
    }

    public final String getHealth() {
        return this.health;
    }

    public final Map<String, Boolean> getPermissions() {
        return this.permissions;
    }

    public final Map<String, String> getCheckErrors() {
        return this.checkErrors;
    }

    public final String getError() {
        return this.error;
    }
}
