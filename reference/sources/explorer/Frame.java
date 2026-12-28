package explorer;

import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Runner.kt */
@Metadata(d1 = {"\u0000.\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0010\n\u0002\u0010\u0014\n\u0002\b\u0006\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0010\u000e\n\u0000\b\u0086\b\u0018\u00002\u00020\u0001B/\u0012\b\b\u0002\u0010\u0002\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0004\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0005\u001a\u00020\u0003\u0012\b\b\u0002\u0010\u0006\u001a\u00020\u0003¢\u0006\u0004\b\u0007\u0010\bJ\u0010\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0003H\u0002J\u000e\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u0003J\u0011\u0010\u0011\u001a\u00020\u00002\u0006\u0010\u0012\u001a\u00020\u0000H\u0086\u0002J\u0006\u0010\u0013\u001a\u00020\u0014J\t\u0010\u0015\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0016\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0017\u001a\u00020\u0003HÆ\u0003J\t\u0010\u0018\u001a\u00020\u0003HÆ\u0003J1\u0010\u0019\u001a\u00020\u00002\b\b\u0002\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00032\b\b\u0002\u0010\u0005\u001a\u00020\u00032\b\b\u0002\u0010\u0006\u001a\u00020\u0003HÆ\u0001J\u0013\u0010\u001a\u001a\u00020\u001b2\b\u0010\u001c\u001a\u0004\u0018\u00010\u0001HÖ\u0003J\t\u0010\u001d\u001a\u00020\u001eHÖ\u0001J\t\u0010\u001f\u001a\u00020 HÖ\u0001R\u0011\u0010\u0002\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\nR\u0011\u0010\u0006\u001a\u00020\u0003¢\u0006\b\n\u0000\u001a\u0004\b\r\u0010\n¨\u0006!"}, d2 = {"Lexplorer/Frame;", "", "x", "Lexplorer/Vector3;", "y", "z", "p", "<init>", "(Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;Lexplorer/Vector3;)V", "getX", "()Lexplorer/Vector3;", "getY", "getZ", "getP", "dir", "v", "at", "times", "b", "matrix", "", "component1", "component2", "component3", "component4", "copy", "equals", "", "other", "hashCode", "", "toString", "", "core"}, k = 1, mv = {2, 1, 0}, xi = 48)
/* loaded from: /tmp/classes2.dex */
public final /* data */ class Frame {
    private final Vector3 p;
    private final Vector3 x;
    private final Vector3 y;
    private final Vector3 z;

    public Frame() {
        this(null, null, null, null, 15, null);
    }

    public static /* synthetic */ Frame copy$default(Frame frame, Vector3 vector3, Vector3 vector32, Vector3 vector33, Vector3 vector34, int i, Object obj) {
        if ((i & 1) != 0) {
            vector3 = frame.x;
        }
        if ((i & 2) != 0) {
            vector32 = frame.y;
        }
        if ((i & 4) != 0) {
            vector33 = frame.z;
        }
        if ((i & 8) != 0) {
            vector34 = frame.p;
        }
        return frame.copy(vector3, vector32, vector33, vector34);
    }

    /* renamed from: component1, reason: from getter */
    public final Vector3 getX() {
        return this.x;
    }

    /* renamed from: component2, reason: from getter */
    public final Vector3 getY() {
        return this.y;
    }

    /* renamed from: component3, reason: from getter */
    public final Vector3 getZ() {
        return this.z;
    }

    /* renamed from: component4, reason: from getter */
    public final Vector3 getP() {
        return this.p;
    }

    public final Frame copy(Vector3 x, Vector3 y, Vector3 z, Vector3 p) {
        Intrinsics.checkNotNullParameter(x, "x");
        Intrinsics.checkNotNullParameter(y, "y");
        Intrinsics.checkNotNullParameter(z, "z");
        Intrinsics.checkNotNullParameter(p, "p");
        return new Frame(x, y, z, p);
    }

    public boolean equals(Object other) {
        if (this == other) {
            return true;
        }
        if (!(other instanceof Frame)) {
            return false;
        }
        Frame frame = (Frame) other;
        return Intrinsics.areEqual(this.x, frame.x) && Intrinsics.areEqual(this.y, frame.y) && Intrinsics.areEqual(this.z, frame.z) && Intrinsics.areEqual(this.p, frame.p);
    }

    public int hashCode() {
        return (((((this.x.hashCode() * 31) + this.y.hashCode()) * 31) + this.z.hashCode()) * 31) + this.p.hashCode();
    }

    public String toString() {
        return "Frame(x=" + this.x + ", y=" + this.y + ", z=" + this.z + ", p=" + this.p + ")";
    }

    public Frame(Vector3 x, Vector3 y, Vector3 z, Vector3 p) {
        Intrinsics.checkNotNullParameter(x, "x");
        Intrinsics.checkNotNullParameter(y, "y");
        Intrinsics.checkNotNullParameter(z, "z");
        Intrinsics.checkNotNullParameter(p, "p");
        this.x = x;
        this.y = y;
        this.z = z;
        this.p = p;
    }

    public /* synthetic */ Frame(Vector3 vector3, Vector3 vector32, Vector3 vector33, Vector3 vector34, int i, DefaultConstructorMarker defaultConstructorMarker) {
        this((i & 1) != 0 ? RunnerKt.X : vector3, (i & 2) != 0 ? RunnerKt.Y : vector32, (i & 4) != 0 ? RunnerKt.Z : vector33, (i & 8) != 0 ? RunnerKt.zero : vector34);
    }

    public final Vector3 getX() {
        return this.x;
    }

    public final Vector3 getY() {
        return this.y;
    }

    public final Vector3 getZ() {
        return this.z;
    }

    public final Vector3 getP() {
        return this.p;
    }

    private final Vector3 dir(Vector3 v) {
        return this.x.times(v.getX()).plus(this.y.times(v.getY())).plus(this.z.times(v.getZ()));
    }

    public final Vector3 at(Vector3 v) {
        Intrinsics.checkNotNullParameter(v, "v");
        return dir(v).plus(this.p);
    }

    public final Frame times(Frame b) {
        Intrinsics.checkNotNullParameter(b, "b");
        return new Frame(dir(b.x), dir(b.y), dir(b.z), at(b.p));
    }

    public final float[] matrix() {
        return new float[]{(float) this.x.getX(), (float) this.x.getY(), (float) this.x.getZ(), 0.0f, (float) this.y.getX(), (float) this.y.getY(), (float) this.y.getZ(), 0.0f, (float) this.z.getX(), (float) this.z.getY(), (float) this.z.getZ(), 0.0f, (float) this.p.getX(), (float) this.p.getY(), (float) this.p.getZ(), 1.0f};
    }
}
