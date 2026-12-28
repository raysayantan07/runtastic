package explorer;

import java.time.Instant;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Model.kt */
@Metadata(d1 = {"\u0000*\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0017\n\u0002\u0010\u000b\n\u0002\b\u0004\b\u0086\b\u0018\u00002\u00020\u0001BM\u0012\b\u0010\u0002\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0005\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\u0007\u001a\u0004\u0018\u00010\b\u0012\b\u0010\t\u001a\u0004\u0018\u00010\u0003\u0012\b\u0010\n\u001a\u0004\u0018\u00010\u000b¢\u0006\u0004\b\f\u0010\rJ\u000b\u0010\u0019\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001a\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001c\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u000b\u0010\u001d\u001a\u0004\u0018\u00010\bHÆ\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0003HÆ\u0003J\u0010\u0010\u001f\u001a\u0004\u0018\u00010\u000bHÆ\u0003¢\u0006\u0002\u0010\u0017Jb\u0010 \u001a\u00020\u00002\n\b\u0002\u0010\u0002\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\u0007\u001a\u0004\u0018\u00010\b2\n\b\u0002\u0010\t\u001a\u0004\u0018\u00010\u00032\n\b\u0002\u0010\n\u001a\u0004\u0018\u00010\u000bHÆ\u0001¢\u0006\u0002\u0010!J\u0013\u0010\"\u001a\u00020#2\b\u0010$\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010%\u001a\u00020\u000bHÖ\u0001J\t\u0010&\u001a\u00020\u0003HÖ\u0001R\u0013\u0010\u0002\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000e\u0010\u000fR\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u000fR\u0013\u0010\u0005\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0011\u0010\u000fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0012\u0010\u000fR\u0013\u0010\u0007\u001a\u0004\u0018\u00010\b¢\u0006\b\n\u0000\u001a\u0004\b\u0013\u0010\u0014R\u0013\u0010\t\u001a\u0004\u0018\u00010\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u0015\u0010\u000fR\u0015\u0010\n\u001a\u0004\u0018\u00010\u000b¢\u0006\n\n\u0002\u0010\u0018\u001a\u0004\b\u0016\u0010\u0017¨\u0006'"}, d2 = {"Lexplorer/Origin;", "", "uid", "", "app", "deviceId", "offset", "updated", "Ljava/time/Instant;", "clientId", "version", "", "<init>", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/time/Instant;Ljava/lang/String;Ljava/lang/Integer;)V", "getUid", "()Ljava/lang/String;", "getApp", "getDeviceId", "getOffset", "getUpdated", "()Ljava/time/Instant;", "getClientId", "getVersion", "()Ljava/lang/Integer;", "Ljava/lang/Integer;", "component1", "component2", "component3", "component4", "component5", "component6", "component7", "copy", "(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/time/Instant;Ljava/lang/String;Ljava/lang/Integer;)Lexplorer/Origin;", "equals", "", "other", "hashCode", "toString", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Origin {
    private final String app;
    private final String clientId;
    private final String deviceId;
    private final String offset;
    private final String uid;
    private final Instant updated;
    private final Integer version;

    public static /* synthetic */ Origin copy$default(Origin origin, String str, String str2, String str3, String str4, Instant instant, String str5, Integer num, int i, Object obj) {
        if ((i & 1) != 0) {
            str = origin.uid;
        }
        if ((i & 2) != 0) {
            str2 = origin.app;
        }
        if ((i & 4) != 0) {
            str3 = origin.deviceId;
        }
        if ((i & 8) != 0) {
            str4 = origin.offset;
        }
        if ((i & 16) != 0) {
            instant = origin.updated;
        }
        if ((i & 32) != 0) {
            str5 = origin.clientId;
        }
        if ((i & 64) != 0) {
            num = origin.version;
        }
        String str6 = str5;
        Integer num2 = num;
        Instant instant2 = instant;
        String str7 = str3;
        return origin.copy(str, str2, str7, str4, instant2, str6, num2);
    }

    /* renamed from: component1, reason: from getter */
    public final String getUid() {
        return this.uid;
    }

    /* renamed from: component2, reason: from getter */
    public final String getApp() {
        return this.app;
    }

    /* renamed from: component3, reason: from getter */
    public final String getDeviceId() {
        return this.deviceId;
    }

    /* renamed from: component4, reason: from getter */
    public final String getOffset() {
        return this.offset;
    }

    /* renamed from: component5, reason: from getter */
    public final Instant getUpdated() {
        return this.updated;
    }

    /* renamed from: component6, reason: from getter */
    public final String getClientId() {
        return this.clientId;
    }

    /* renamed from: component7, reason: from getter */
    public final Integer getVersion() {
        return this.version;
    }

    public final Origin copy(String uid, String app, String deviceId, String offset, Instant updated, String clientId, Integer version) {
        return new Origin(uid, app, deviceId, offset, updated, clientId, version);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Origin)) {
            return false;
        }
        Origin origin = (Origin) other;
        return Intrinsics.areEqual(this.uid, origin.uid) && Intrinsics.areEqual(this.app, origin.app) && Intrinsics.areEqual(this.deviceId, origin.deviceId) && Intrinsics.areEqual(this.offset, origin.offset) && Intrinsics.areEqual(this.updated, origin.updated) && Intrinsics.areEqual(this.clientId, origin.clientId) && Intrinsics.areEqual(this.version, origin.version);
    }

    public int hashCode() {
        return ((((((((((((this.uid == null ? 0 : this.uid.hashCode()) * 31) + (this.app == null ? 0 : this.app.hashCode())) * 31) + (this.deviceId == null ? 0 : this.deviceId.hashCode())) * 31) + (this.offset == null ? 0 : this.offset.hashCode())) * 31) + (this.updated == null ? 0 : this.updated.hashCode())) * 31) + (this.clientId == null ? 0 : this.clientId.hashCode())) * 31) + (this.version != null ? this.version.hashCode() : 0);
    }

    public String toString() {
        return "Origin(uid=" + this.uid + ", app=" + this.app + ", deviceId=" + this.deviceId + ", offset=" + this.offset + ", updated=" + this.updated + ", clientId=" + this.clientId + ", version=" + this.version + ")";
    }

    public Origin(String uid, String app, String deviceId, String offset, Instant updated, String clientId, Integer version) {
        this.uid = uid;
        this.app = app;
        this.deviceId = deviceId;
        this.offset = offset;
        this.updated = updated;
        this.clientId = clientId;
        this.version = version;
    }

    public final String getUid() {
        return this.uid;
    }

    public final String getApp() {
        return this.app;
    }

    public final String getDeviceId() {
        return this.deviceId;
    }

    public final String getOffset() {
        return this.offset;
    }

    public final Instant getUpdated() {
        return this.updated;
    }

    public final String getClientId() {
        return this.clientId;
    }

    public final Integer getVersion() {
        return this.version;
    }
}
