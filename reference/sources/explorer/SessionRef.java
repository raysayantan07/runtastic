package explorer;

import java.time.Instant;
import kotlin.Metadata;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: CalendarRun.kt */
@Metadata(d1 = {"\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\b\u000f\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\b\u0086\b\u0018\u00002\u00020\u0001B!\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\b\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\u0004\b\u0007\u0010\bJ\t\u0010\u0010\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0011\u001a\u00020\u0005HÆ\u0003J\u000b\u0010\u0012\u001a\u0004\u0018\u00010\u0005HÆ\u0003J)\u0010\u0013\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\n\b\u0002\u0010\u0006\u001a\u0004\u0018\u00010\u0005HÆ\u0001J\u0013\u0010\u0014\u001a\u00020\u00152\b\u0010\u0016\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u0017\u001a\u00020\u0018HÖ\u0001J\t\u0010\u0019\u001a\u00020\u0005HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\fR\u0013\u0010\u0006\u001a\u0004\u0018\u00010\u0005¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\fR\u0011\u0010\u000e\u001a\u00020\u00058F¢\u0006\u0006\u001a\u0004\b\u000f\u0010\f¨\u0006\u001a"}, d2 = {"Lexplorer/SessionRef;", "", "start", "Ljava/time/Instant;", "type", "", "uid", "<init>", "(Ljava/time/Instant;Ljava/lang/String;Ljava/lang/String;)V", "getStart", "()Ljava/time/Instant;", "getType", "()Ljava/lang/String;", "getUid", "title", "getTitle", "component1", "component2", "component3", "copy", "equals", "", "other", "hashCode", "", "toString", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class SessionRef {
    private final Instant start;
    private final String type;
    private final String uid;

    public static /* synthetic */ SessionRef copy$default(SessionRef sessionRef, Instant instant, String str, String str2, int i, Object obj) {
        if ((i & 1) != 0) {
            instant = sessionRef.start;
        }
        if ((i & 2) != 0) {
            str = sessionRef.type;
        }
        if ((i & 4) != 0) {
            str2 = sessionRef.uid;
        }
        return sessionRef.copy(instant, str, str2);
    }

    /* renamed from: component1, reason: from getter */
    public final Instant getStart() {
        return this.start;
    }

    /* renamed from: component2, reason: from getter */
    public final String getType() {
        return this.type;
    }

    /* renamed from: component3, reason: from getter */
    public final String getUid() {
        return this.uid;
    }

    public final SessionRef copy(Instant start, String type, String uid) {
        Intrinsics.checkNotNullParameter(start, "start");
        Intrinsics.checkNotNullParameter(type, "type");
        return new SessionRef(start, type, uid);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof SessionRef)) {
            return false;
        }
        SessionRef sessionRef = (SessionRef) other;
        return Intrinsics.areEqual(this.start, sessionRef.start) && Intrinsics.areEqual(this.type, sessionRef.type) && Intrinsics.areEqual(this.uid, sessionRef.uid);
    }

    public int hashCode() {
        return (((this.start.hashCode() * 31) + this.type.hashCode()) * 31) + (this.uid == null ? 0 : this.uid.hashCode());
    }

    public String toString() {
        return "SessionRef(start=" + this.start + ", type=" + this.type + ", uid=" + this.uid + ")";
    }

    public SessionRef(Instant start, String type, String uid) {
        Intrinsics.checkNotNullParameter(start, "start");
        Intrinsics.checkNotNullParameter(type, "type");
        this.start = start;
        this.type = type;
        this.uid = uid;
    }

    public final Instant getStart() {
        return this.start;
    }

    public final String getType() {
        return this.type;
    }

    public final String getUid() {
        return this.uid;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue
    java.lang.NullPointerException: Cannot invoke "java.util.List.iterator()" because the return value of "jadx.core.dex.visitors.regions.SwitchOverStringVisitor$SwitchData.getNewCases()" is null
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.restoreSwitchOverString(SwitchOverStringVisitor.java:109)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visitRegion(SwitchOverStringVisitor.java:66)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterativeStepInternal(DepthRegionTraversal.java:77)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterativeStepInternal(DepthRegionTraversal.java:82)
    	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseIterative(DepthRegionTraversal.java:31)
    	at jadx.core.dex.visitors.regions.SwitchOverStringVisitor.visit(SwitchOverStringVisitor.java:60)
     */
    /* JADX WARN: Removed duplicated region for block: B:17:0x002e A[ORIG_RETURN, RETURN] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final java.lang.String getTitle() {
        /*
            r2 = this;
            java.lang.String r0 = r2.type
            int r1 = r0.hashCode()
            switch(r1) {
                case -1586487546: goto L22;
                case -83499381: goto L16;
                case 75532016: goto La;
                default: goto L9;
            }
        L9:
            goto L2e
        La:
            java.lang.String r1 = "OTHER"
            boolean r0 = r0.equals(r1)
            if (r0 != 0) goto L13
            goto L9
        L13:
            java.lang.String r0 = "Strength training"
            goto L30
        L16:
            java.lang.String r1 = "TRACK_RUNNING"
            boolean r0 = r0.equals(r1)
            if (r0 != 0) goto L1f
            goto L9
        L1f:
            java.lang.String r0 = "Track run"
            goto L30
        L22:
            java.lang.String r1 = "TREADMILL"
            boolean r0 = r0.equals(r1)
            if (r0 != 0) goto L2b
            goto L9
        L2b:
            java.lang.String r0 = "Treadmill"
            goto L30
        L2e:
            java.lang.String r0 = "Run"
        L30:
            return r0
        */
        throw new UnsupportedOperationException("Method not decompiled: explorer.SessionRef.getTitle():java.lang.String");
    }
}
